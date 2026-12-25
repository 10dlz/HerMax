/* Private HerStore messages. All identity checks and limits run on the server. */
const DATABASE = 'https://hermax-app-default-rtdb.europe-west1.firebasedatabase.app';
const API_KEY = 'AIzaSyCNgBSYNdVmwewbW-8yybKvpxweZZjLhsY';
export const SERVICE_UID = 'herstore-message-backend';
export const ALLOWED_ORIGINS = new Set([
  'https://herstore.fun',
  'https://www.herstore.fun',
  'https://herstore-app.web.app',
  'https://hermax-app.web.app',
  'https://herstore.pages.dev',
  'https://api.herstore.fun',
]);
export function isAllowedOrigin(request, url) {
  const origin = request.headers.get('Origin');
  if (!origin) return true;
  return origin === url.origin || ALLOWED_ORIGINS.has(origin);
}
const SESSION = '__Host-herstore_messages';
const encoder = new TextEncoder();
let serviceCache = null;
export class ApiError extends Error {
  constructor(status, code, message) { super(message); this.status = status; this.code = code; }
}
export const fail = (status, code, message) => { throw new ApiError(status, code, message); };
export function json(value, status = 200, extra = {}) {
  return new Response(JSON.stringify(value), {status, headers:{'Content-Type':'application/json; charset=utf-8', 'Cache-Control':'no-store, private', 'X-Content-Type-Options':'nosniff', ...extra}});
}
const bytes64 = bytes => btoa(String.fromCharCode(...new Uint8Array(bytes))).replace(/=/g,'').replace(/\+/g,'-').replace(/\//g,'_');
const encode64 = text => bytes64(encoder.encode(text));
function decode64(value) { return new TextDecoder().decode(Uint8Array.from(atob(value.replace(/-/g,'+').replace(/_/g,'/')), ch=>ch.charCodeAt(0))); }
export async function hash(value) { return bytes64(await crypto.subtle.digest('SHA-256', encoder.encode(value))); }
async function hmac(key, message) {
  const imported = await crypto.subtle.importKey('raw', key, {name:'HMAC', hash:'SHA-256'}, false, ['sign']);
  return new Uint8Array(await crypto.subtle.sign('HMAC', imported, encoder.encode(message)));
}
function equal(a, b) {
  if (a.length !== b.length) return false;
  let difference = 0;
  for(let i=0;i<a.length;i++) difference |= a.charCodeAt(i)^b.charCodeAt(i);
  return difference === 0;
}
async function remote(url, options={}) {
  try { return await fetch(url, {...options, signal:AbortSignal.timeout(9000)}); }
  catch (_) { fail(503, 'NETWORK', 'Сервер временно недоступен. Попробуйте ещё раз.'); }
}
async function serviceToken(env) {
  if (!env.FIREBASE_MESSAGING_KEY) fail(503,'NOT_CONFIGURED','Личные сообщения ещё подключаются. Попробуйте немного позже.');
  if (serviceCache?.source === env.FIREBASE_MESSAGING_KEY && serviceCache.expires > Date.now()) return serviceCache.token;
  let credentials;
  try { credentials = JSON.parse(env.FIREBASE_MESSAGING_KEY); } catch (_) { fail(503,'NOT_CONFIGURED','Сервер сообщений не настроен.'); }
  const now = Math.floor(Date.now()/1000);
  const header = encode64(JSON.stringify({alg:'RS256',typ:'JWT',...(credentials.private_key_id?{kid:credentials.private_key_id}:{})}));
  const payload = encode64(JSON.stringify({iss:credentials.client_email, sub:credentials.client_email, aud:'https://identitytoolkit.googleapis.com/google.identity.identitytoolkit.v1.IdentityToolkit', iat:now, exp:now+3600, uid:SERVICE_UID}));
  const privateBytes = Uint8Array.from(atob(credentials.private_key.replace(/-----[^-]+-----|\s/g,'')), ch=>ch.charCodeAt(0));
  const signingKey = await crypto.subtle.importKey('pkcs8', privateBytes, {name:'RSASSA-PKCS1-v1_5',hash:'SHA-256'}, false, ['sign']);
  const signature = bytes64(await crypto.subtle.sign('RSASSA-PKCS1-v1_5', signingKey, encoder.encode(`${header}.${payload}`)));
  const response = await remote(`https://identitytoolkit.googleapis.com/v1/accounts:signInWithCustomToken?key=${API_KEY}`, {method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({token:`${header}.${payload}.${signature}`,returnSecureToken:true})});
  const data = await response.json();
  if (!response.ok || !data.idToken) fail(503,'STORAGE_AUTH','Сервер сообщений временно недоступен.');
  serviceCache = {source:env.FIREBASE_MESSAGING_KEY,token:data.idToken,expires:Date.now()+3000000};
  return data.idToken;
}
export async function database(env, path, options={}) {
  const {query, ...init} = options;
  let response;
  for(let attempt=0;attempt<2;attempt++) {
    const token = await serviceToken(env);
    // Realtime Database accepts Firebase ID tokens through `auth`;
    // Authorization: Bearer is reserved for Google OAuth access tokens.
    const params = new URLSearchParams({...query,auth:token});
    response = await remote(`${DATABASE}/${path}.json?${params}`, {...init, headers:{'Content-Type':'application/json',...init.headers}});
    if (response.status!==401) break;
    serviceCache = null;
  }
  if (!response.ok && response.status!==412) fail(503,'STORAGE','Не удалось сохранить данные. Попробуйте ещё раз.');
  return response;
}
export const read = async (env,path,query) => (await database(env,path,{query})).json();
export const write = (env,path,value,headers={}) => database(env,path,{method:'PUT',headers,body:JSON.stringify(value)});
const cleanHandle = value => typeof value==='string' && /^[a-z0-9_]{3,64}$/.test(value) ? value : fail(400,'HANDLE','Укажите корректный @юзернейм.');
export function publicUser(account) {
  return {handle:account.handle, name:String(account.name || account.handle).slice(0,80), avatar:typeof account.avatar==='string'?account.avatar:''};
}
export async function person(env, handle) {
  cleanHandle(handle);
  const account = await read(env, `herstore/accounts/${handle}`);
  if (!account || account.handle!==handle) fail(404,'NO_PROFILE','Такой профиль не найден.');
  const raw = Number.isSafeInteger(account.tgId) && account.tgId>0 ? `telegram:${account.tgId}` : typeof account.uid==='string' && account.uid ? `google:${account.uid}` : null;
  if (!raw) fail(404,'NO_PROFILE','У этого профиля не настроен вход.');
  return {...publicUser(account), id:await hash(raw), raw};
}
async function sessionKey(env) { return crypto.subtle.digest('SHA-256',encoder.encode('HerStore messages session v1\n'+env.TELEGRAM_BOT_TOKEN)); }
export async function signSession(env, tgId, now = Date.now()) {
  const payload = encode64(JSON.stringify({id:tgId,exp:Math.floor(now/1000)+604800}));
  return `${payload}.${bytes64(await hmac(await sessionKey(env),payload))}`;
}
async function sessionIdentity(env, request) {
  if (!env.TELEGRAM_BOT_TOKEN) return null;
  const cookie = request.headers.get('Cookie')?.split(';').map(s=>s.trim()).find(s=>s.startsWith(SESSION+'='))?.slice(SESSION.length+1);
  if (!cookie || cookie.length>1000) return null;
  try {
    const [payload,signature,...extra] = cookie.split('.');
    if (extra.length || !equal(signature,bytes64(await hmac(await sessionKey(env),payload)))) return null;
    const data = JSON.parse(decode64(payload));
    if (!Number.isSafeInteger(data.id) || data.id<=0 || data.exp<Math.floor(Date.now()/1000)) return null;
    return `tg_${data.id}`;
  } catch (_) { return null; }
}
export async function authenticate(env, request) {
  const authorization = request.headers.get('Authorization');
  if (authorization) {
    if(authorization.startsWith('Bearer HS1.')) {
      const token=authorization.slice(7), parts=token.split('.');
      if(parts.length!==3 || !/^[A-Za-z0-9_-]{32}$/.test(parts[1]) || !/^[A-Za-z0-9_-]{43}$/.test(parts[2])) fail(401,'LOGIN','Войдите в приложение заново.');
      const session=await read(env,`herstorePrivate/devices/${parts[1]}`);
      if(!session || session.revoked || session.accessExpires<Date.now() || !equal(session.accessHash,await hash(token))) fail(401,'LOGIN','Сеанс приложения завершён. Войдите заново.');
      const user=await person(env,session.handle);
      if(user.id!==session.owner) fail(401,'LOGIN','Профиль сеанса изменился.');
      return {...user,sessionId:parts[1]};
    }
    if (!/^Bearer [A-Za-z0-9._-]{20,8000}$/.test(authorization)) fail(401,'LOGIN','Войдите в аккаунт заново.');
    const response = await remote(`https://identitytoolkit.googleapis.com/v1/accounts:lookup?key=${API_KEY}`, {method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({idToken:authorization.slice(7)})});
    const data = await response.json();
    const verified = response.ok && data.users?.[0];
    if (!verified || verified.disabled || verified.localId===SERVICE_UID) fail(401,'LOGIN','Войдите в аккаунт заново.');
    const mapping = await read(env, `herstore/uidMap/${encodeURIComponent(verified.localId)}`);
    if (!mapping?.handle) fail(403,'PROFILE_REQUIRED','Сначала создайте профиль в аккаунте.');
    const user = await person(env,mapping.handle);
    if (user.raw!==`google:${verified.localId}`) fail(403,'PROFILE_REQUIRED','Не удалось подтвердить владельца профиля.');
    return user;
  }
  const uid = await sessionIdentity(env,request);
  if (!uid) fail(401,'LOGIN','Для ЛС подтвердите вход в разделе «Аккаунт».');
  const mapping = await read(env,`herstore/uidMap/${uid}`);
  if (!mapping?.handle) fail(403,'PROFILE_REQUIRED','Сначала создайте профиль в аккаунте.');
  const user = await person(env,mapping.handle);
  if (user.raw!==`telegram:${uid.slice(3)}`) fail(403,'PROFILE_REQUIRED','Не удалось подтвердить владельца профиля.');
  return user;
}
export async function verifyTelegram(env, user, now=Date.now()) {
  if (!env.TELEGRAM_BOT_TOKEN) fail(503,'TELEGRAM_NOT_CONFIGURED','Вход через Telegram ещё подключается.');
  if (!user || !Number.isSafeInteger(user.id) || user.id<=0 || !/^[a-f0-9]{64}$/.test(user.hash || '') || !Number.isSafeInteger(user.auth_date)) fail(401,'TELEGRAM_INVALID','Telegram не подтвердил вход. Попробуйте ещё раз.');
  if (Math.abs(Math.floor(now/1000)-user.auth_date)>300) fail(401,'TELEGRAM_EXPIRED','Подтверждение Telegram устарело. Войдите ещё раз.');
  const allowed = ['id','first_name','last_name','username','photo_url','auth_date'];
  if (Object.keys(user).some(key=>key!=='hash' && !allowed.includes(key))) fail(401,'TELEGRAM_INVALID','Некорректное подтверждение Telegram.');
  const check = allowed.filter(key=>user[key]!==undefined).sort().map(key=>`${key}=${user[key]}`).join('\n');
  const secret = await crypto.subtle.digest('SHA-256',encoder.encode(env.TELEGRAM_BOT_TOKEN));
  const expected = Array.from(await hmac(secret,check),b=>b.toString(16).padStart(2,'0')).join('');
  if (!equal(expected,user.hash)) fail(401,'TELEGRAM_INVALID','Telegram не подтвердил вход.');
}
async function telegramLogin(env, telegram) {
  await verifyTelegram(env,telegram);
  const uid = `tg_${telegram.id}`;
  const mapping = await read(env,`herstore/uidMap/${uid}`);
  let account = mapping?.handle && await read(env,`herstore/accounts/${cleanHandle(mapping.handle)}`);
  if (!account || account.tgId!==telegram.id) {
    account = null;
    const preferred = String(telegram.username || uid).toLowerCase();
    for(const handle of [...new Set([/^[a-z0-9_]{3,24}$/.test(preferred)?preferred:uid,uid])]) {
      const response = await database(env,`herstore/accounts/${handle}`,{headers:{'X-Firebase-ETag':'true'}});
      const existing = await response.json();
      if (existing && existing.tgId!==telegram.id) continue;
      const candidate = existing || {uid,handle,name:[telegram.first_name,telegram.last_name].filter(Boolean).join(' ').slice(0,80)||handle,tgId:telegram.id,createdAt:Date.now()};
      if (!existing) {
        const saved = await write(env,`herstore/accounts/${handle}`,candidate,{'If-Match':response.headers.get('ETag')});
        if(saved.status===412) continue;
      }
      account = candidate; break;
    }
    if (!account) fail(409,'PROFILE_CONFLICT','Не удалось создать профиль. Обратитесь к разработчику.');
  }
  await write(env,`herstore/uidMap/${uid}`,{handle:account.handle,name:account.name,tgId:telegram.id});
  return {account, cookie:`${SESSION}=${await signSession(env,telegram.id)}; HttpOnly; Secure; SameSite=None; Path=/; Max-Age=604800`};
}
const threadId = async (a,b) => hash([a,b].sort().join(':'));
function initialThread(me,peer) {
  return {meta:{members:[me.id,peer.id].sort(),handles:{[me.id]:me.handle,[peer.id]:peer.handle},blocked:{},responded:false,initialCount:0,sequence:0,read:{},createdAt:Date.now(),updatedAt:Date.now()},messages:{}};
}
function membership(thread,me,peer) {
  if (!thread?.meta || !thread.meta.members.includes(me.id) || !thread.meta.members.includes(peer.id) || thread.meta.members.length!==2) fail(403,'FORBIDDEN','Нет доступа к диалогу.');
}
export function mutateThread(thread, me, peer, command, now=Date.now()) {
  membership(thread,me,peer);
  const meta = thread.meta;
  meta.blocked ||= {}; meta.read ||= {}; thread.messages ||= {};
  if (command.action==='block') {
    if (typeof command.blocked!=='boolean') fail(400,'BLOCK','Некорректное действие.');
    if(command.blocked) meta.blocked[me.id]=true; else delete meta.blocked[me.id];
    return thread;
  }
  if (command.action==='read') {
    if (!Number.isSafeInteger(command.sequence) || command.sequence<0 || command.sequence>meta.sequence) fail(400,'READ','Некорректный номер сообщения.');
    meta.read[me.id]=Math.max(meta.read[me.id]||0,command.sequence);
    return thread;
  }
  const text = typeof command.text==='string' ? command.text.trim() : '';
  if ((!text&&!command.attachment) || text.length>2000 || !/^[a-zA-Z0-9_-]{16,80}$/.test(command.id||'')) fail(400,'MESSAGE','Напишите до 2000 символов или прикрепите фотографию.');
  const duplicate = thread.messages[command.id];
  if (duplicate) {
    if(duplicate.sender!==me.id || duplicate.text!==text || (duplicate.image?.hash||'')!==(command.attachment?.hash||'') || (duplicate.reply?.id||'')!==(command.replyTo||'')) fail(409,'DUPLICATE','Этот идентификатор уже использован.');
    return thread;
  }
  if (meta.blocked[me.id] || meta.blocked[peer.id]) fail(403,'BLOCKED','Нельзя отправить сообщение: в диалоге действует блокировка.');
  if(peer.messagePolicy==='none' || (peer.messagePolicy==='initiated' && meta.initiator!==peer.id && !meta.responded)) fail(403,'PRIVACY','Собеседник ограничил входящие сообщения в настройках приватности.');
  const referenced=command.replyTo&&thread.messages[command.replyTo];
  if(command.replyTo&&!referenced) fail(400,'REPLY','Сообщение для ответа не найдено в этом диалоге.');
  if (!meta.initiator) meta.initiator=me.id;
  if (!meta.responded && meta.initiator===me.id && meta.initialCount>=3) fail(409,'WAIT_REPLY','Вы отправили 3 сообщения. Дождитесь первого ответа собеседника.');
  if (meta.last?.sender===me.id && now-meta.last.ts<700) fail(429,'TOO_FAST','Подождите секунду перед отправкой.');
  if (meta.initiator!==me.id) meta.responded=true;
  if (!meta.responded && meta.initiator===me.id) meta.initialCount++;
  const message = {id:command.id,sender:me.id,text,ts:now,sequence:++meta.sequence};
  if(command.attachment) message.image=command.attachment;
  if(referenced) message.reply={id:referenced.id,text:referenced.text.slice(0,180),image:Boolean(referenced.image),sender:referenced.sender};
  thread.messages[command.id]=message;
  meta.last={id:message.id,sender:me.id,text:text||(message.image?'Фотография':''),ts:now,sequence:meta.sequence}; meta.updatedAt=now; meta.read[me.id]=meta.sequence;
  return thread;
}
async function transaction(env,id,me,peer,command) {
  for(let attempt=0;attempt<7;attempt++) {
    const response = await database(env,`herstorePrivate/threads/${id}`,{headers:{'X-Firebase-ETag':'true'}});
    const value = (await response.json()) || initialThread(me,peer);
    mutateThread(value,me,peer,command);
    const saved = await write(env,`herstorePrivate/threads/${id}`,value,{'If-Match':response.headers.get('ETag')});
    if (saved.status!==412) return value;
  }
  fail(409,'CONFLICT','Диалог обновился одновременно. Попробуйте ещё раз.');
}
function view(thread,me,peer,before) {
  const meta = thread?.meta || initialThread(me,peer).meta;
  const all = Object.values(thread?.messages || {}).filter(message=>!before || message.sequence<before).sort((a,b)=>a.sequence-b.sequence);
  const messages = all.slice(-50).map(message=>({...message,mine:message.sender===me.id,sender:undefined,...(message.reply?{reply:{...message.reply,mine:message.reply.sender===me.id,sender:undefined}}:{})}));
  return {peer:publicUser(peer),messages,hasOlder:all.length>50,sequence:meta.sequence,peerReadSequence:meta.read?.[peer.id]||0,privacyLocked:peer.messagePolicy==='none'||(peer.messagePolicy==='initiated'&&meta.initiator!==peer.id&&!meta.responded),remaining:meta.responded?null:meta.initiator && meta.initiator!==me.id?null:Math.max(0,3-meta.initialCount),unlimited:meta.responded,blockedByMe:Boolean(meta.blocked?.[me.id]),blockedByPeer:Boolean(meta.blocked?.[peer.id])};
}
export async function validatePhoto(image,id) {
  if(!image || typeof image.data!=='string' || image.data.length>180000 || !/^data:image\/(jpeg|png|webp);base64,[A-Za-z0-9+/]+={0,2}$/.test(image.data)) fail(400,'PHOTO','Фото слишком большое или имеет неподдерживаемый формат.');
  const bytes=Uint8Array.from(atob(image.data.split(',')[1]),c=>c.charCodeAt(0));
  const mime=image.data.slice(5,image.data.indexOf(';'));
  const valid=mime==='image/jpeg'?bytes[0]===255&&bytes[1]===216&&bytes[2]===255:mime==='image/png'?[137,80,78,71,13,10,26,10].every((b,i)=>bytes[i]===b):new TextDecoder().decode(bytes.slice(0,4))==='RIFF'&&new TextDecoder().decode(bytes.slice(8,12))==='WEBP';
  let width=0,height=0;
  if(valid&&mime==='image/png'&&bytes.length>=24){const view=new DataView(bytes.buffer);width=view.getUint32(16);height=view.getUint32(20);}
  if(valid&&mime==='image/jpeg')for(let i=2;i+8<bytes.length;){
    if(bytes[i++]!==255)break;while(bytes[i]===255)i++;const marker=bytes[i++];
    if(marker===217||marker===218)break;if(marker===0||marker===216||marker===1||(marker>=208&&marker<=215))continue;
    const length=(bytes[i]<<8)|bytes[i+1];if(length<2||i+length>bytes.length)break;
    if([192,193,194,195,197,198,199,201,202,203,205,206,207].includes(marker)){height=(bytes[i+3]<<8)|bytes[i+4];width=(bytes[i+5]<<8)|bytes[i+6];break;}i+=length;
  }
  if(valid&&mime==='image/webp'&&bytes.length>=30){
    const kind=new TextDecoder().decode(bytes.slice(12,16));
    if(kind==='VP8X'){width=1+bytes[24]+(bytes[25]<<8)+(bytes[26]<<16);height=1+bytes[27]+(bytes[28]<<8)+(bytes[29]<<16);}
    else if(kind==='VP8 '&&bytes[23]===157&&bytes[24]===1&&bytes[25]===42){width=(bytes[26]|bytes[27]<<8)&16383;height=(bytes[28]|bytes[29]<<8)&16383;}
    else if(kind==='VP8L'&&bytes[20]===47){width=1+bytes[21]+((bytes[22]&63)<<8);height=1+(bytes[22]>>6)+(bytes[23]<<2)+((bytes[24]&15)<<10);}
  }
  if(!valid || !Number.isInteger(image.width) || !Number.isInteger(image.height) || width!==image.width || height!==image.height || width<1 || height<1 || width>1920 || height>1920) fail(400,'PHOTO','Некорректная фотография.');
  return {id,mime,width:image.width,height:image.height,hash:await hash(image.data)};
}
async function indexes(env,id,me,peer,both) {
  const timestamp=Date.now();
  await write(env,`herstorePrivate/inboxes/${me.id}/${id}`,{peer:peer.handle,updatedAt:timestamp});
  if(both) await write(env,`herstorePrivate/inboxes/${peer.id}/${id}`,{peer:me.handle,updatedAt:timestamp});
}
async function inbox(env,me) {
  const refs = await read(env,`herstorePrivate/inboxes/${me.id}`);
  const entries = Object.entries(refs||{})
    .filter(([,ref])=>ref && typeof ref==='object')
    .sort((a,b)=>(Number(b[1].updatedAt)||0)-(Number(a[1].updatedAt)||0))
    .slice(0,60);
  const results=[];
  // Bound concurrency; inbox reads only metadata, never entire histories.
  for(let i=0;i<entries.length;i+=8) {
    results.push(...await Promise.all(entries.slice(i,i+8).map(async ([id,ref])=>{
      try {
        const meta = await read(env,`herstorePrivate/threads/${id}/meta`);
        if(!meta || !Array.isArray(meta.members) || !meta.members.includes(me.id)) return null;
        const other=meta.members.find(member=>member!==me.id);
        const peerHandle=(other && meta.handles?.[other]) || ref.peer;
        if(!other || !peerHandle) return null;
        const peer=await person(env,String(peerHandle).trim().replace(/^@+/,'').toLowerCase());
        if(peer.id!==other) return null;
        return {id,peer:publicUser(peer),last:meta.last?{text:meta.last.text,ts:meta.last.ts,mine:meta.last.sender===me.id}:null,unread:meta.last && meta.last.sender!==me.id && (meta.read?.[me.id]||0)<meta.sequence,unreadCount:(meta.last && meta.last.sender!==me.id && (meta.read?.[me.id]||0)<meta.sequence)?Math.max(1,(meta.sequence||0)-(meta.read?.[me.id]||0)):0,blockedByMe:Boolean(meta.blocked?.[me.id]),blockedByPeer:Boolean(meta.blocked?.[other]),updatedAt:meta.updatedAt||ref.updatedAt||0};
      } catch (_) {
        return null;
      }
    })));
  }
  return results.filter(Boolean).sort((a,b)=>b.updatedAt-a.updatedAt);
}
export async function onRequest(context) {
  const {request,env}=context;
  try {
    const url=new URL(request.url);
    if(!['GET','POST'].includes(request.method)) return json({ok:false,code:'METHOD',error:'Метод не поддерживается.'},405,{Allow:'GET, POST'});
    let body={};
    if(request.method==='POST') {
      const native=!request.headers.has('Origin')&&request.headers.get('Authorization')?.startsWith('Bearer HS1.');
      const origin=request.headers.get('Origin');
      if((!native&&!isAllowedOrigin(request,url)) || (request.headers.get('Sec-Fetch-Site')==='cross-site'&&(!origin||!ALLOWED_ORIGINS.has(origin)))) fail(403,'ORIGIN','Запрос с другого сайта запрещён.');
      if(!request.headers.get('Content-Type')?.startsWith('application/json')) fail(415,'JSON','Ожидается JSON.');
      if(Number(request.headers.get('Content-Length')||0)>200000) fail(413,'SIZE','Слишком большой запрос.');
      const raw=await request.text();
      if(raw.length>200000) fail(413,'SIZE','Слишком большой запрос.');
      try { body=JSON.parse(raw); } catch(_) { fail(400,'JSON','Некорректный JSON.'); }
      if(!body || typeof body!=='object' || Array.isArray(body)) fail(400,'JSON','Некорректный запрос.');
      if(native&&!['send','block','read','typing'].includes(body.action)) fail(403,'ORIGIN','Это действие доступно на сайте.');
      if(body.action==='logout') return json({ok:true},200,{'Set-Cookie':`${SESSION}=; HttpOnly; Secure; SameSite=None; Path=/; Max-Age=0`});
      if(body.action==='telegram-login') {
        const result=await telegramLogin(env,body.user);
        return json({ok:true,user:publicUser(result.account),tgId:result.account.tgId,uid:`tg_${result.account.tgId}`},200,{'Set-Cookie':result.cookie});
      }
    }
    const me=await authenticate(env,request);
    if(request.method==='POST' && body.action==='avatar') {
      if(!me.raw.startsWith('telegram:')) fail(403,'FORBIDDEN','Используйте настройки Google-профиля.');
      if(typeof body.avatar!=='string' || body.avatar.length>180000 || !/^(assets\/cats\/[a-z_]+\.webp|data:image\/(webp|png|jpeg);base64,[A-Za-z0-9+/=]+)$/.test(body.avatar)) fail(400,'AVATAR','Некорректная фотография.');
      await database(env,`herstore/accounts/${me.handle}`,{method:'PATCH',body:JSON.stringify({avatar:body.avatar})});
      return json({ok:true});
    }
    const peerHandle=request.method==='POST'?body.peer:url.searchParams.get('peer');
    if(!peerHandle) {
      if(request.method==='POST') fail(400,'ACTION','Не указан собеседник.');
      return json({ok:true,user:publicUser(me),conversations:await inbox(env,me)});
    }
    const peer=await person(env,cleanHandle(String(peerHandle).trim().replace(/^@+/,'').toLowerCase()));
    const preferences=await read(env,`herstorePrivate/preferences/${peer.id}`);
    peer.messagePolicy=preferences?.messagePolicy||'everyone';
    if(me.id===peer.id) fail(400,'SELF','Нельзя написать самому себе.');
    const id=await threadId(me.id,peer.id);
    let thread;
    const imageId=url.searchParams.get('image');
    if(request.method==='GET'&&imageId) {
      if(!/^[a-zA-Z0-9_-]{16,80}$/.test(imageId)) fail(400,'PHOTO','Некорректный идентификатор.');
      thread=await read(env,`herstorePrivate/threads/${id}`);
      membership(thread,me,peer);
      if(!thread.messages?.[imageId]?.image) fail(404,'PHOTO','Фотография не найдена.');
      const image=await read(env,`herstorePrivate/media/${id}/${imageId}`);
      if(!image) fail(404,'PHOTO','Фотография не найдена.');
      return json({ok:true,image});
    }
    if(request.method==='POST') {
      if(body.action==='typing') {
        if(typeof body.active!=='boolean') fail(400,'TYPING','Некорректный статус.');
        thread=await read(env,`herstorePrivate/threads/${id}`);
        membership(thread,me,peer);
        if(thread.meta.blocked?.[me.id]||thread.meta.blocked?.[peer.id]||peer.messagePolicy==='none') fail(403,'BLOCKED','Переписка ограничена.');
        await write(env,`herstorePrivate/typing/${id}/${me.id}`,body.active?Date.now()+6500:0);
        return json({ok:true});
      }
      if(!['send','block','read'].includes(body.action)) fail(400,'ACTION','Неизвестное действие.');
      // Never accept client-supplied internal attachment metadata.
      delete body.attachment;
      if(body.action==='send'&&body.image) body.attachment=await validatePhoto(body.image,body.id);
      thread=await transaction(env,id,me,peer,body);
      // Rejected sends never touch either inbox. A retry with the same message
      // ID repairs an interrupted index update without duplicating the text.
      if(body.action==='send') {
        if(body.attachment) await write(env,`herstorePrivate/media/${id}/${body.id}`,{data:body.image.data});
        await indexes(env,id,me,peer,true);
        await write(env,`herstorePrivate/typing/${id}/${me.id}`,0);
      }
      else if(body.action==='block') await indexes(env,id,me,peer,false);
    } else {
      thread=await read(env,`herstorePrivate/threads/${id}`);
      if(thread) membership(thread,me,peer);
    }
    const before=Number(url.searchParams.get('before'))||0;
    const typing=thread&&!thread.meta.blocked?.[me.id]&&!thread.meta.blocked?.[peer.id]&&peer.messagePolicy!=='none' ? await read(env,`herstorePrivate/typing/${id}/${peer.id}`) : 0;
    return json({ok:true,user:publicUser(me),...view(thread,me,peer,before),typing:Boolean(typing>Date.now())});
  } catch(error) {
    return json({ok:false,code:error instanceof ApiError?error.code:'INTERNAL',error:error instanceof ApiError?error.message:'Не удалось выполнить запрос. Попробуйте ещё раз.'},error instanceof ApiError?error.status:500);
  }
}
