/* Private messages: no conversation content or credentials in localStorage. */
(function () {
  'use strict';
  let context, active=null, epoch=0;
  const drafts=new Map();
  const esc=value=>String(value??'').replace(/[&<>"']/g,ch=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[ch]));
  const icon='<svg viewBox="0 0 24 24" width="22" height="22" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M21 11.5a8.5 8.5 0 0 1-12.3 7.6L3 21l1.9-5.7A8.5 8.5 0 1 1 21 11.5Z"/><path d="M8 10h8M8 14h5"/></svg>';
  const clock=ts=>new Intl.DateTimeFormat('ru',{hour:'2-digit',minute:'2-digit'}).format(ts);
  const alive=state=>active===state&&state.id===epoch;
  const makeId=()=>{if(typeof crypto!=='undefined'&&typeof crypto.randomUUID==='function')return crypto.randomUUID();const bytes=crypto.getRandomValues(new Uint8Array(16));return Array.from(bytes,b=>b.toString(16).padStart(2,'0')).join('');};
  function timedSignal(parent,ms) {
    const controller=new AbortController();
    const timer=setTimeout(()=>controller.abort(new DOMException('TimeoutError','TimeoutError')),ms);
    let onParentAbort=null;
    if(parent) {
      if(parent.aborted) controller.abort(parent.reason);
      else { onParentAbort=()=>controller.abort(parent.reason); parent.addEventListener('abort',onParentAbort,{once:true}); }
    }
    return {
      signal:controller.signal,
      cleanup(){clearTimeout(timer);if(parent&&onParentAbort)parent.removeEventListener('abort',onParentAbort);}
    };
  }
  const avatar=peer=>`<span class="message-avatar" aria-hidden="true">${esc((peer.name||peer.handle).charAt(0).toUpperCase())}</span>`;
  function stop() {
    epoch++;
    if(active) { clearTimeout(active.timer); active.controller?.abort(); }
    active=null;
    document.documentElement.classList.remove('messages-open');
  }
  const VPS_API='https://api.herstore.fun';
  async function request(body,query='',signal,endpoint='messages') {
    const token=context&&await context.getToken();
    const headers=token?{Authorization:'Bearer '+token}:{};
    if(body) headers['Content-Type']='application/json';
    let response,data;
    const reqSig=timedSignal(signal,15000);
    try {
      const apiPath='/api/'+endpoint+query;
      const isPages=/\.pages\.dev$/i.test(location.hostname||'');
      const primaryUrl=isPages?apiPath:(VPS_API+apiPath);
      const opts={method:body?'POST':'GET',headers,body:body?JSON.stringify(body):undefined,credentials:isPages?'same-origin':'include',cache:'no-store',signal:reqSig.signal};
      try {
        response=await fetch(primaryUrl,opts);
      } catch(_) {
        response=null;
      }
      let ct=(response?.headers?.get('content-type')||'').toLowerCase();
      if(!response || !ct.includes('application/json')) {
        if(!isPages) {
          response=await fetch('https://herstore.pages.dev'+apiPath,{...opts,credentials:'include'});
          ct=(response.headers.get('content-type')||'').toLowerCase();
        }
      }
      if(!ct.includes('application/json')) {
        throw new Error('Сервер API временно недоступен. Попробуйте ещё раз.');
      }
      data=await response.json();
    } catch(error) {
      if(error.name==='AbortError'&&signal?.aborted) throw error;
      if(error.message&&error.message.includes('herstore')) throw error;
      throw new Error(endpoint==='messages'?'Нет связи с сервером. Текст сохранён — можно повторить отправку.':'Нет связи с сервером. Попробуйте ещё раз.');
    } finally {
      reqSig.cleanup();
    }
    if(!response.ok||!data.ok) { const error=new Error(data.error||'Не удалось выполнить запрос.'); error.code=data.code; throw error; }
    return data;
  }
  function showError(state,error) {
    if(!alive(state)||error.name==='AbortError') return;
    const status=state.root.querySelector('[data-chat-status]');
    if(status) { status.textContent=error.message; status.classList.add('is-error'); }
    else state.root.querySelector('[data-message-content]').innerHTML=`<div class="surface-card message-empty"><span class="message-empty-icon">${icon}</span><h2>${error.code==='LOGIN'?'Подтвердите вход':'Сообщения недоступны'}</h2><p>${esc(error.message)}</p>${['LOGIN','PROFILE_REQUIRED'].includes(error.code)?'<a class="m3-btn m3-btn-filled" href="#account">Перейти в аккаунт</a>':'<button class="m3-btn m3-btn-tonal" type="button" data-message-retry>Повторить</button>'}</div>`;
  }
  function schedule(state) {
    clearTimeout(state.timer);
    if(alive(state)) state.timer=setTimeout(()=>{
      if(document.hidden) { schedule(state); return; }
      refresh(state).finally(()=>schedule(state));
    },5000);
  }
  function renderInbox(state,data) {
    state.conversations=data.conversations;
    if(!state.root.querySelector('[data-conversations]')) {
      state.root.querySelector('[data-message-content]').innerHTML=`<section class="surface-card message-start"><h2>Начни разговор</h2><p class="info-text">Нажми «Написать» в профиле или укажи @юзернейм здесь.</p><form data-new-chat><label class="sr-only" for="messageHandle">Юзернейм собеседника</label><input class="m3-input" id="messageHandle" name="handle" placeholder="@юзернейм" autocapitalize="none" autocomplete="off" maxlength="64" required><button class="m3-btn m3-btn-filled" type="submit">${icon}<span>Написать</span></button></form></section><div class="message-list-head"><h2>Твои диалоги</h2><label><input type="checkbox" data-show-blocked> Заблокированные</label></div><div class="conversation-list" data-conversations></div><p class="message-private-note">Видны только участникам переписки. До первого ответа можно отправить 3 сообщения.</p>`;
      const form=state.root.querySelector('[data-new-chat]');
      form.addEventListener('submit',event=>{
        event.preventDefault();
        const handle=form.elements.handle.value.trim().replace(/^@+/,'').toLowerCase();
        if(!/^[a-z0-9_]{3,64}$/.test(handle)) { context.notify('Юзернейм: минимум 3 символа, латиница, цифры или _.'); return; }
        location.hash='#chat='+handle;
      });
      state.root.querySelector('[data-show-blocked]').addEventListener('change',()=>paintInbox(state));
    }
    paintInbox(state);
  }
  function paintInbox(state) {
    if(!alive(state)) return;
    const blocked=state.root.querySelector('[data-show-blocked]').checked;
    const items=state.conversations.filter(item=>!blocked||item.blockedByMe);
    state.root.querySelector('[data-conversations]').innerHTML=items.length?items.map(item=>`<a class="conversation-row surface-card${item.unread?' is-unread':''}" href="#chat=${esc(item.peer.handle)}">${avatar(item.peer)}<span class="conversation-copy"><strong>${esc(item.peer.name)} ${item.blockedByMe?'<span class="conversation-blocked">Заблокирован</span>':''}</strong><small>@${esc(item.peer.handle)}</small><span class="conversation-preview">${item.last?`${item.last.mine?'Вы: ':''}${esc(item.last.text)}`:'Пока нет сообщений'}</span></span><span class="conversation-end">${item.last?`<time datetime="${new Date(item.last.ts).toISOString()}">${clock(item.last.ts)}</time>`:''}${item.unread?'<span class="message-unread-dot" aria-label="Непрочитанное"></span>':''}<span aria-hidden="true">›</span></span></a>`).join(''):`<div class="surface-card message-empty"><span class="message-empty-icon">${icon}</span><h3>${blocked?'Нет заблокированных':'Пока тихо'}</h3><p>${blocked?'Здесь появятся заблокированные профили.':'Твои разговоры появятся здесь. Первое сообщение можно отправить из профиля.'}</p></div>`;
  }
  function setupChat(state,data) {
    state.data=data;
    state.root.querySelector('[data-message-content]').innerHTML=`<section class="surface-card chat-shell"><header class="chat-header"><a class="icon-btn" href="#messages" aria-label="Все диалоги">←</a><a class="chat-person" href="#u=${esc(state.peer)}">${avatar(data.peer)}<span><strong>${esc(data.peer.name)}</strong><small>@${esc(state.peer)}</small><small class="chat-typing" data-chat-typing role="status"></small></span></a><button type="button" class="m3-btn m3-btn-outlined chat-block-btn" data-chat-block></button></header><div class="chat-history"><button type="button" class="m3-btn m3-btn-tonal chat-older" data-chat-older>Загрузить предыдущие</button><div class="chat-log" role="log" aria-label="Переписка" aria-live="polite" aria-relevant="additions text" data-chat-log></div></div><form class="chat-composer" data-chat-form><div class="chat-attachment-draft" data-chat-attachment hidden></div><p class="chat-status" role="status" aria-live="polite" data-chat-status></p><div class="chat-composer-row"><label class="icon-btn chat-photo-btn" aria-label="Прикрепить фотографию" title="Прикрепить фотографию"><svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true"><rect x="3" y="3" width="18" height="18" rx="5"/><circle cx="8" cy="8" r="1.5"/><path d="m3 17 5-5 4 4 4-6 5 7"/></svg><input type="file" accept="image/jpeg,image/png,image/webp" data-chat-photo hidden></label><label class="sr-only" for="chatText">Сообщение</label><textarea id="chatText" class="m3-input" rows="1" maxlength="2000" placeholder="Напиши сообщение…" data-chat-text></textarea><button class="m3-btn m3-btn-filled chat-send" type="submit" aria-label="Отправить сообщение"><svg viewBox="0 0 24 24" width="23" height="23" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m22 2-7 20-4-9-9-4Z"/><path d="M22 2 11 13"/></svg></button></div><div class="chat-composer-hint"><span>Enter — отправить · Shift + Enter — новая строка</span><span data-chat-length>0 / 2000</span></div></form></section>`;
    state.input=state.root.querySelector('[data-chat-text]');
    state.form=state.root.querySelector('[data-chat-form]');
    state.key=context.getUser().handle+':'+state.peer;
    state.input.value=drafts.get(state.key)?.text||'';
    const adjust=()=>{
      const text=state.input.value, old=drafts.get(state.key);
      drafts.set(state.key,{...old,text,id:old?.text===text?old.id:makeId()});
      state.errorUntil=0;
      state.input.style.height='auto'; state.input.style.height=Math.min(140,state.input.scrollHeight+2)+'px';
      state.root.querySelector('[data-chat-length]').textContent=text.length+' / 2000';
      state.form.querySelector('[type=submit]').disabled=state.sending||state.input.disabled||(!text.trim()&&!drafts.get(state.key)?.image);
    };
    state.adjust=adjust;
    state.input.addEventListener('input',adjust);
    state.input.addEventListener('input',()=>{
      if(state.data.sequence>0&&!state.input.disabled&&Date.now()-(state.lastTyping||0)>3000) {
        state.lastTyping=Date.now();request({action:'typing',peer:state.peer,active:Boolean(state.input.value.trim())}).catch(()=>{});
      }
    });
    state.root.querySelector('[data-chat-photo]').addEventListener('change',async event=>{
      const file=event.target.files[0];event.target.value='';if(!file)return;
      try {
        if(!['image/jpeg','image/png','image/webp'].includes(file.type)||file.size>15*1024*1024)throw new Error('Выбери JPG, PNG или WebP размером до 15 МБ.');
        const bitmap=await createImageBitmap(file);
        if(bitmap.width*bitmap.height>50000000){bitmap.close();throw new Error('Слишком большое разрешение фотографии.');}
        const scale=Math.min(1,1280/Math.max(bitmap.width,bitmap.height));
        const canvas=document.createElement('canvas');canvas.width=Math.max(1,Math.round(bitmap.width*scale));canvas.height=Math.max(1,Math.round(bitmap.height*scale));
        const drawing=canvas.getContext('2d');drawing.fillStyle='#fff';drawing.fillRect(0,0,canvas.width,canvas.height);drawing.drawImage(bitmap,0,0,canvas.width,canvas.height);bitmap.close();
        let data;for(let quality=.82;quality>=.22;quality-=.12){data=canvas.toDataURL('image/jpeg',quality);if(data.length<=180000)break;}
        if(data.length>180000)throw new Error('Фото не удалось сжать. Попробуй изображение поменьше.');
        if(!alive(state))return;
        const previous=drafts.get(state.key)||{text:state.input.value};
        drafts.set(state.key,{...previous,id:makeId(),image:{data,width:canvas.width,height:canvas.height}});
        paintDraft(state);adjust();
      }catch(error){showError(state,error);}
    });
    state.root.querySelector('[data-chat-log]').addEventListener('click',event=>{
      const reply=event.target.closest('[data-reply]');
      if(reply){const message=state.messages.get(reply.dataset.reply);if(!message)return;const draft=drafts.get(state.key)||{text:state.input.value};drafts.set(state.key,{...draft,id:makeId(),replyTo:message.id,replyText:message.text||'Фотография'});paintDraft(state);state.input.focus();}
      const reference=event.target.closest('[data-jump]');
      if(reference){const target=[...state.root.querySelectorAll('[data-message-id]')].find(node=>node.dataset.messageId===reference.dataset.jump);if(target)target.scrollIntoView({block:'nearest',behavior:'smooth'});else context.notify('Сообщение находится выше. Загрузите предыдущие сообщения.');}
      const photo=event.target.closest('[data-chat-image]');
      if(photo&&photo.src.startsWith('data:image/')){const dialog=document.createElement('dialog');dialog.className='chat-photo-dialog';dialog.innerHTML='<button class="m3-btn m3-btn-tonal" type="button">Закрыть</button><img alt="Фотография из переписки">';dialog.querySelector('img').src=photo.src;dialog.querySelector('button').onclick=()=>dialog.close();dialog.onclose=()=>dialog.remove();document.body.appendChild(dialog);dialog.showModal();}
    });
    state.input.addEventListener('keydown',event=>{
      if(event.key==='Enter'&&!event.shiftKey&&!event.isComposing) { event.preventDefault(); state.form.requestSubmit(); }
    });
    state.form.addEventListener('submit',event=>{event.preventDefault();send(state);});
    state.root.querySelector('[data-chat-block]').addEventListener('click',async()=>{
      const blocked=!state.data.blockedByMe;
      if(blocked&&!confirm(`Заблокировать @${state.peer}? Новые сообщения между вами будут недоступны до разблокировки.`)) return;
      const button=state.root.querySelector('[data-chat-block]'); button.disabled=true;
      try { const update=await request({action:'block',peer:state.peer,blocked}); if(alive(state)) { updateChat(state,update); context.notify(blocked?'Пользователь заблокирован':'Пользователь разблокирован'); } }
      catch(error) { showError(state,error); }
      finally { if(alive(state)) button.disabled=false; }
    });
    state.root.querySelector('[data-chat-older]').addEventListener('click',()=>older(state));
    updateChat(state,data); adjust();paintDraft(state);
  }
  function paintDraft(state) {
    const draft=drafts.get(state.key)||{},box=state.root.querySelector('[data-chat-attachment]');
    box.hidden=!draft.image&&!draft.replyTo;
    box.innerHTML=`${draft.image?`<img src="${esc(draft.image.data)}" alt="Фото к отправке">`:''}<span>${draft.replyTo?`<strong>Ответ на сообщение</strong><small>${esc(draft.replyText)}</small>`:draft.image?'Фотография готова к отправке':''}</span><button type="button" class="icon-btn" aria-label="Убрать вложение и ответ">×</button>`;
    box.querySelector('button').onclick=()=>{drafts.set(state.key,{text:state.input.value,id:makeId()});paintDraft(state);state.adjust();};
  }
  function bubble(message) {
    return `<article class="chat-bubble${message.mine?' is-mine':''}" data-message-id="${esc(message.id)}" data-message-sequence="${message.sequence}">${message.reply?`<button type="button" class="chat-quote" data-jump="${esc(message.reply.id)}"><strong>${message.reply.mine?'Вы':'Собеседник'}</strong><span>${esc(message.reply.text||'Фотография')}</span></button>`:''}${message.image?`<img class="chat-image" data-chat-image="${esc(message.id)}" alt="Фотография из переписки" width="${message.image.width}" height="${message.image.height}" loading="lazy">`:''}<span>${esc(message.text)}</span><footer><button class="chat-reply-btn" type="button" data-reply="${esc(message.id)}" aria-label="Ответить на сообщение"><svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true"><path d="m9 5-6 6 6 6M3 11h11a6 6 0 0 1 6 6v2"/></svg></button><time datetime="${new Date(message.ts).toISOString()}">${clock(message.ts)}</time>${message.mine?'<span class="chat-delivery" data-delivery aria-label="Отправлено"></span>':''}</footer></article>`;
  }
  function updateChat(state,data) {
    if(!alive(state)) return;
    state.data=data;
    state.messages||=new Map();
    data.messages.forEach(message=>state.messages.set(message.id,message));
    const history=state.root.querySelector('.chat-history');
    const atEnd=history.scrollHeight-history.scrollTop-history.clientHeight<100;
    const list=[...state.messages.values()].sort((a,b)=>a.sequence-b.sequence);
    const signature=list.map(item=>item.id).join('|');
    if(state.signature!==signature) {
      state.signature=signature;
      const log=state.root.querySelector('[data-chat-log]');
      if(!list.length) log.innerHTML='<p class="chat-welcome">Начни с «Привет»<br><small>До первого ответа можно отправить 3 сообщения.</small></p>';
      else {
        log.querySelector('.chat-welcome')?.remove();
        const present=new Set([...log.querySelectorAll('[data-message-id]')].map(node=>node.dataset.messageId));
        const first=Number(log.firstElementChild?.dataset.messageSequence)||Infinity;
        const missing=list.filter(message=>!present.has(message.id));
        log.insertAdjacentHTML('afterbegin',missing.filter(message=>message.sequence<first).map(bubble).join(''));
        log.insertAdjacentHTML('beforeend',missing.filter(message=>message.sequence>=first).map(bubble).join(''));
      }
      if(atEnd||!state.painted) history.scrollTop=history.scrollHeight;
      state.painted=true;
    }
    state.root.querySelectorAll('[data-chat-image]:not([src])').forEach(image=>{
      if(image.dataset.loading)return;image.dataset.loading='true';
      request(null,`?peer=${encodeURIComponent(state.peer)}&image=${encodeURIComponent(image.dataset.chatImage)}`,state.controller.signal).then(result=>{if(alive(state)&&/^data:image\/(jpeg|png|webp);base64,/.test(result.image?.data||''))image.src=result.image.data;}).catch(()=>{delete image.dataset.loading;image.alt='Фото не загрузилось. Обновите переписку.';});
    });
    state.root.querySelectorAll('[data-delivery]').forEach(mark=>{
      const read=Number(mark.closest('[data-message-sequence]').dataset.messageSequence)<=(data.peerReadSequence||0);
      mark.setAttribute('aria-label',read?'Прочитано':'Отправлено');mark.title=read?'Прочитано':'Отправлено';
      mark.innerHTML=`<svg width="20" height="14" viewBox="0 0 28 20" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><path d="m2 10 5 5L19 3"/>${read?'<path d="m12 14 3 2L27 4"/>':''}</svg>`;
    });
    state.root.querySelector('[data-chat-typing]').textContent=data.typing?'Печатает…':'';
    const older=state.root.querySelector('[data-chat-older]');
    if(state.oldest===undefined) { state.oldest=data.messages[0]?.sequence; state.hasOlder=data.hasOlder; }
    older.hidden=!state.hasOlder;
    const status=state.root.querySelector('[data-chat-status]');
    const locked=data.blockedByMe||data.blockedByPeer||data.privacyLocked||(!data.unlimited&&data.remaining===0);
    if(Date.now()>=(state.errorUntil||0)) {
      status.classList.remove('is-error');
      status.textContent=data.blockedByMe?'Вы заблокировали собеседника. Разблокируйте его, чтобы продолжить.':data.blockedByPeer||data.privacyLocked?'Собеседник ограничил переписку. Отправка недоступна.':data.remaining===0?'Отправлены 3 сообщения. Дождитесь первого ответа.':data.unlimited?'Собеседник ответил — теперь можно общаться без лимита.':data.remaining===null?'Ответьте, чтобы начать общение без лимита.':`До первого ответа можно отправить ещё ${data.remaining} из 3 сообщений.`;
    }
    state.input.disabled=Boolean(locked);
    state.root.querySelector('[data-chat-photo]').disabled=Boolean(locked);
    state.form.querySelector('[type=submit]').disabled=locked||state.sending||(!state.input.value.trim()&&!drafts.get(state.key)?.image);
    state.root.querySelector('[data-chat-block]').textContent=data.blockedByMe?'Разблокировать':'Заблокировать';
    if(data.sequence>0&&state.readSequence!==data.sequence&&!document.hidden) {
      state.readSequence=data.sequence;
      request({action:'read',peer:state.peer,sequence:data.sequence}).catch(()=>{state.readSequence=0;});
    }
  }
  async function send(state) {
    if(!alive(state)||state.sending||state.input.disabled||(!state.input.value.trim()&&!drafts.get(state.key)?.image)) return;
    const draft=drafts.get(state.key)||{text:state.input.value,id:makeId()};
    state.sending=true; state.form.querySelector('[type=submit]').disabled=true; state.errorUntil=0;
    try {
      const data=await request({action:'send',peer:state.peer,text:draft.text,id:draft.id,...(draft.image?{image:draft.image}:{}),...(draft.replyTo?{replyTo:draft.replyTo}:{})});
      if(drafts.get(state.key)?.id===draft.id) drafts.delete(state.key);
      if(!alive(state)) return;
      if(state.input.value===draft.text) { state.input.value=''; state.input.dispatchEvent(new Event('input')); }
      updateChat(state,data);
      paintDraft(state);
      state.root.querySelector('.chat-history').scrollTop=state.root.querySelector('.chat-history').scrollHeight;
    } catch(error) { state.errorUntil=Date.now()+4500; showError(state,error); context.notify?.(error.message); if(['WAIT_REPLY','BLOCKED'].includes(error.code)) state.refreshAfterSend=true; }
    finally { state.sending=false; if(alive(state)) { state.form.querySelector('[type=submit]').disabled=state.input.disabled||(!state.input.value.trim()&&!drafts.get(state.key)?.image); if(state.refreshAfterSend) { state.refreshAfterSend=false;refresh(state); } } }
  }
  async function older(state) {
    const button=state.root.querySelector('[data-chat-older]'); button.disabled=true;
    try {
      const data=await request(null,`?peer=${encodeURIComponent(state.peer)}&before=${state.oldest}`);
      if(!alive(state)) return;
      const history=state.root.querySelector('.chat-history'),height=history.scrollHeight;
      state.oldest=data.messages[0]?.sequence||state.oldest; state.hasOlder=data.hasOlder;
      updateChat(state,data); history.scrollTop+=history.scrollHeight-height;
    } catch(error) { showError(state,error); }
    finally { if(alive(state)) button.disabled=false; }
  }
  async function refresh(state) {
    if(!alive(state)||state.loading||state.sending) return;
    state.loading=true;
    try {
      const data=await request(null,state.peer?'?peer='+encodeURIComponent(state.peer):'',state.controller.signal);
      if(!alive(state)) return;
      if(data.user?.handle!==context.getUser()?.handle) { const error=new Error('Подтвердите вход в нужный профиль в разделе «Аккаунт».');error.code='LOGIN';throw error; }
      if(state.peer) { if(!state.input) setupChat(state,data); else updateChat(state,data); }
      else renderInbox(state,data);
    } catch(error) { showError(state,error); }
    finally { state.loading=false; }
  }
  async function mount(root,peer) {
    stop();
    document.documentElement.classList.add('messages-open');
    const state=active={root,peer,id:epoch,controller:new AbortController()};
    root.innerHTML=`<div class="settings-page messages-page"><div class="settings-head"><a class="m3-btn m3-btn-tonal" href="#account">← Аккаунт</a><h1>${peer?'Переписка':'Сообщения'}</h1></div><div data-message-content><div class="surface-card message-empty" aria-busy="true">Загружаем сообщения…</div></div></div>`;
    root.addEventListener('click',event=>{if(alive(state)&&event.target.closest('[data-message-retry]')) refresh(state);},{signal:state.controller.signal});
    if(context.waitAuth) await context.waitAuth();
    if(!alive(state)) return;
    if(!context.getUser()) { const error=new Error('Войдите или создайте профиль HerStore, чтобы написать.');error.code='LOGIN';showError(state,error);return; }
    refresh(state).finally(()=>schedule(state));
  }
  document.addEventListener('visibilitychange',()=>{if(active&&!document.hidden) refresh(active);});
  window.HSMessages={configure(value){context=value;},mount,stop,request,isOpen(){return Boolean(active);},refreshActive(){if(active)refresh(active);},clear(){stop();drafts.clear();}};
})();
