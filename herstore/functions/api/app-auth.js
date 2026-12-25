/* Browser-to-native authorization. No passwords or access tokens in callbacks. */
import {ApiError,fail,json,hash,database,read,write,authenticate,publicUser,isAllowedOrigin} from './messages.js';
const random=(bytes=32)=>{const b=crypto.getRandomValues(new Uint8Array(bytes));return btoa(String.fromCharCode(...b)).replace(/=/g,'').replace(/\+/g,'-').replace(/\//g,'_');};
const validId=value=>typeof value==='string'&&/^[A-Za-z0-9_-]{32}$/.test(value);
async function cas(env,path,mutate) {
  for(let i=0;i<7;i++) {
    const response=await database(env,path,{headers:{'X-Firebase-ETag':'true'}});
    const next=await mutate(await response.json());
    const saved=await write(env,path,next,{'If-Match':response.headers.get('ETag')});
    if(saved.status!==412)return next;
  }
  fail(409,'CONFLICT','Повторите запрос.');
}
async function session(env,me,device) {
  const id=random(24),accessToken='HS1.'+id+'.'+random(),refreshToken='HSR1.'+id+'.'+random();
  const record={owner:me.id,handle:me.handle,device:String(device||'HerStore').slice(0,80),createdAt:Date.now(),accessExpires:Date.now()+3600000,refreshExpires:Date.now()+2592000000,accessHash:await hash(accessToken),refreshHash:await hash(refreshToken)};
  await write(env,`herstorePrivate/devices/${id}`,record);
  await write(env,`herstorePrivate/deviceOwners/${me.id}/${id}`,true);
  return {accessToken,refreshToken,expiresAt:record.accessExpires,user:publicUser(me),sessionId:id};
}
export async function onRequest({request,env}) {
  try {
    const url=new URL(request.url);
    if(!['GET','POST'].includes(request.method)) fail(405,'METHOD','Метод не поддерживается.');
    let body={};
    if(request.method==='POST') {
      if(!request.headers.get('Content-Type')?.startsWith('application/json')) fail(415,'JSON','Ожидается JSON.');
      const raw=await request.text();if(raw.length>8000)fail(413,'SIZE','Слишком большой запрос.');
      try{body=JSON.parse(raw);}catch(_){fail(400,'JSON','Некорректный JSON.');}
      if(!body||typeof body!=='object'||Array.isArray(body))fail(400,'JSON','Некорректный запрос.');
      // Native exchange has no cookies/ambient authority. All browser changes
      // require a same-origin request and independently verified profile.
      if(!isAllowedOrigin(request,url)) fail(403,'ORIGIN','Запрос с другого сайта запрещён.');
      if(body.action==='begin') {
        if(!/^[A-Za-z0-9_-]{43}$/.test(body.challenge||'')||!/^[A-Za-z0-9_-]{32,96}$/.test(body.state||''))fail(400,'PKCE','Некорректные параметры входа.');
        const ip=request.headers.get('CF-Connecting-IP');
        if(ip) await cas(env,`herstorePrivate/authRate/${await hash(ip)}`,record=>{
          const current=record&&record.expires>Date.now()?record:{count:0,expires:Date.now()+300000};
          if(current.count>=10)fail(429,'RATE','Слишком много попыток входа. Подождите несколько минут.');
          return {...current,count:current.count+1};
        });
        const id=random(24);
        await write(env,`herstorePrivate/authFlows/${id}`,{challenge:body.challenge,state:body.state,device:String(body.device||'HerStore').slice(0,80),expires:Date.now()+300000,status:'pending'});
        const publicOrigin = url.hostname === 'api.herstore.fun' ? 'https://herstore.fun' : url.origin;
        return json({ok:true,id,url:publicOrigin+'/#app-login='+id});
      }
      if(body.action==='exchange') {
        if(!validId(body.id)||!/^[A-Za-z0-9_-]{43,128}$/.test(body.verifier||'')||!/^[A-Za-z0-9_-]{43}$/.test(body.code||''))fail(400,'PKCE','Некорректные параметры входа.');
        const consumed=await cas(env,`herstorePrivate/authFlows/${body.id}`,async flow=>{
          if(!flow||flow.status!=='approved'||flow.expires<Date.now()||flow.challenge!==await hash(body.verifier)||flow.codeHash!==await hash(body.code))fail(401,'CODE','Код недействителен или уже использован.');
          return {...flow,status:'consumed',codeHash:null};
        });
        const {person}=await import('./messages.js');
        const me=await person(env,consumed.handle);
        if(me.id!==consumed.owner)fail(401,'LOGIN','Профиль изменился.');
        return json({ok:true,...await session(env,me,consumed.device)});
      }
      if(body.action==='refresh') {
        const parts=String(body.refreshToken||'').split('.');
        if(parts.length!==3||parts[0]!=='HSR1'||!validId(parts[1])||!/^[A-Za-z0-9_-]{43}$/.test(parts[2]))fail(401,'LOGIN','Войдите заново.');
        const accessToken='HS1.'+parts[1]+'.'+random(),refreshToken='HSR1.'+parts[1]+'.'+random();
        const updated=await cas(env,`herstorePrivate/devices/${parts[1]}`,async record=>{
          if(!record||record.revoked||record.refreshExpires<Date.now()||record.refreshHash!==await hash(body.refreshToken))fail(401,'LOGIN','Сеанс завершён. Войдите заново.');
          return {...record,accessHash:await hash(accessToken),refreshHash:await hash(refreshToken),accessExpires:Date.now()+3600000};
        });
        return json({ok:true,accessToken,refreshToken,expiresAt:updated.accessExpires});
      }
      if((!request.headers.get('Origin') || !isAllowedOrigin(request,url)) && !request.headers.get('Authorization')?.startsWith('Bearer HS1.'))fail(403,'ORIGIN','Подтвердите вход на сайте.');
    }
    if(request.method==='GET'&&url.searchParams.has('flow')) {
      const id=url.searchParams.get('flow');if(!validId(id))fail(400,'FLOW','Некорректный запрос.');
      const flow=await read(env,`herstorePrivate/authFlows/${id}`);
      if(!flow||flow.expires<Date.now()||flow.status!=='pending')fail(410,'EXPIRED','Запрос входа истёк. Начните вход в приложении заново.');
      return json({ok:true,device:flow.device});
    }
    const me=await authenticate(env,request);
    if(body.action==='approve') {
      if(!validId(body.id))fail(400,'FLOW','Некорректный запрос.');
      const code=random();
      const approved=await cas(env,`herstorePrivate/authFlows/${body.id}`,async flow=>{
        if(!flow||flow.status!=='pending'||flow.expires<Date.now())fail(410,'EXPIRED','Запрос входа истёк.');
        return {...flow,status:'approved',owner:me.id,handle:me.handle,codeHash:await hash(code),expires:Date.now()+60000};
      });
      return json({ok:true,callback:'herstore://auth?'+new URLSearchParams({id:body.id,code,state:approved.state})});
    }
    if(body.action==='revoke') {
      if(!validId(body.id))fail(400,'SESSION','Некорректный сеанс.');
      await cas(env,`herstorePrivate/devices/${body.id}`,record=>{
        if(!record||record.owner!==me.id)fail(403,'FORBIDDEN','Нет доступа к сеансу.');
        return {...record,revoked:true,accessHash:null,refreshHash:null};
      });
      return json({ok:true});
    }
    if(request.method!=='GET')fail(400,'ACTION','Неизвестное действие.');
    const refs=await read(env,`herstorePrivate/deviceOwners/${me.id}`);
    const sessions=[];
    for(const id of Object.keys(refs||{}).slice(-100)) {
      const record=await read(env,`herstorePrivate/devices/${id}`);
      if(record&&record.owner===me.id&&!record.revoked&&record.refreshExpires>Date.now()) sessions.push({id,device:record.device,createdAt:record.createdAt,current:id===me.sessionId});
    }
    return json({ok:true,user:publicUser(me),sessions:sessions.sort((a,b)=>b.createdAt-a.createdAt)});
  } catch(error) {return json({ok:false,code:error instanceof ApiError?error.code:'INTERNAL',error:error instanceof ApiError?error.message:'Не удалось выполнить вход.'},error instanceof ApiError?error.status:500);}
}
