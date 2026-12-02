import catalog from '../../catalog.json' with {type:'json'};
import {ApiError,fail,json,authenticate,read,write,publicUser} from './messages.js';
let cached;
async function releases() {
  if(cached&&cached.expires>Date.now())return cached.apps;
  const apps=structuredClone(catalog.apps);
  const sources=[['hermax','https://hermax-app.web.app/version.json'],['hergram','https://hermax-app-default-rtdb.europe-west1.firebasedatabase.app/hergram/version.json']];
  await Promise.all(sources.map(async([id,url])=>{
    try {
      const response=await fetch(url,{signal:AbortSignal.timeout(4000)});if(!response.ok)return;
      const data=await response.json(),app=apps.find(a=>a.id===id),version=data.modVersionName||data.version;
      if(!app||typeof version!=='string'||version.length>40)return;
      const changed=app.version!==version;
      app.version=version;
      const apk=data.apkUrl||data.apk||data.url;
      if(typeof apk==='string'&&/^https:\/\//.test(apk))app.apkUrl=apk;
      if(typeof data.sha256==='string'&&/^[a-fA-F0-9]{64}$/.test(data.sha256))app.sha256=data.sha256.toLowerCase();
      else if(changed)app.sha256=''; // Never verify a new release with an old hash.
      if(data.sizeMb)app.sizeMb=String(data.sizeMb).slice(0,40);
      if(data.publishedAt)app.publishedAt=String(data.publishedAt).slice(0,40);
      if(Array.isArray(data.changelog)&&data.changelog.every(x=>typeof x==='string'))app.changelog=[{tag:'v'+version,date:app.publishedAt,items:data.changelog.slice(0,50)},...app.changelog.filter(x=>x.tag!=='v'+version)];
    }catch(_){}
  }));
  cached={apps,expires:Date.now()+60000};return apps;
}
export async function onRequest({request,env}) {
  try {
    const url=new URL(request.url);
    if(request.method==='GET'&&url.searchParams.get('catalog')==='1')return json({ok:true,apps:await releases(),generatedAt:Date.now(),native:{version:'2.0.1',android:'/download/HerStore.apk',sha256:'0517de2266d72a25f6643b8f7c295fc9f27baaeb29fb36489807bcd2990acf81',iosReady:true,ios:'https://github.com/10dlz/HerStore/releases/download/v2.0.1/HerStore.ipa',iosSha256:'29d4e69b5f7ab1f6a319e9d89996024bc2957241ef3c5ec3b7f5cf96d7c9aacd'}});
    if(!['GET','POST'].includes(request.method))fail(405,'METHOD','Метод не поддерживается.');
    const me=await authenticate(env,request),path=`herstorePrivate/preferences/${me.id}`;
    let preferences=await read(env,path)||{messagePolicy:'everyone',subscriptions:[]};
    if(request.method==='POST') {
      const native=request.headers.get('Authorization')?.startsWith('Bearer HS1.');
      if((!native&&request.headers.get('Origin')!==url.origin)||(request.headers.get('Origin')&&request.headers.get('Origin')!==url.origin))fail(403,'ORIGIN','Запрос с другого сайта запрещён.');
      if(!request.headers.get('Content-Type')?.startsWith('application/json'))fail(415,'JSON','Ожидается JSON.');
      const raw=await request.text();if(raw.length>4000)fail(413,'SIZE','Слишком большой запрос.');
      let body;try{body=JSON.parse(raw);}catch(_){fail(400,'JSON','Некорректный JSON.');}
      if(!body||typeof body!=='object'||Array.isArray(body))fail(400,'JSON','Некорректный запрос.');
      if(body.messagePolicy!==undefined&&!['everyone','initiated','none'].includes(body.messagePolicy))fail(400,'PRIVACY','Некорректная настройка.');
      if(body.subscriptions!==undefined&&(!Array.isArray(body.subscriptions)||body.subscriptions.length>4||body.subscriptions.some(id=>!catalog.apps.some(app=>app.id===id))))fail(400,'SUBSCRIPTIONS','Некорректная подписка.');
      preferences={messagePolicy:body.messagePolicy??preferences.messagePolicy??'everyone',subscriptions:[...new Set(body.subscriptions??preferences.subscriptions??[])]};
      await write(env,path,preferences);
    }
    return json({ok:true,user:publicUser(me),preferences});
  }catch(error){return json({ok:false,code:error instanceof ApiError?error.code:'INTERNAL',error:error instanceof ApiError?error.message:'Настройки недоступны.'},error instanceof ApiError?error.status:500);}
}
