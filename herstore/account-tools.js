(function(){
  'use strict';
  let context,timer,preferences,owner;
  const esc=value=>String(value??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
  const api=(endpoint,body,query='')=>window.HSMessages.request(body,query,undefined,endpoint);
  const pending=()=>{try{return sessionStorage.getItem('herstore_app_flow')||'';}catch(_){return '';}};
  const fail=(box,error)=>{if(box.isConnected){box.textContent=error.message||'Не удалось загрузить данные.';box.setAttribute('role','status');}};
  async function mountLogin(root,id){
    root.innerHTML='<div class="settings-page"><div class="settings-head"><a class="m3-btn m3-btn-tonal" href="#/">В каталог</a><h1>Вход в приложение</h1></div><section class="surface-card" data-native-login><p role="status">Проверяем запрос…</p></section></div>';
    const box=root.querySelector('[data-native-login]');
    if(!/^[A-Za-z0-9_-]{32}$/.test(id)){fail(box,new Error('Некорректная ссылка входа.'));return;}
    try{
      const flow=await api('app-auth',null,'?flow='+encodeURIComponent(id));if(!box.isConnected)return;
      try{sessionStorage.setItem('herstore_app_flow',id);}catch(_){}
      const user=context.getUser();
      box.innerHTML=`<h2>Подключить ${esc(flow.device)}</h2><p class="info-text">Разрешайте вход, только если вы сами нажали «Войти через браузер» в приложении HerStore на этом устройстве.</p>${user?`<p>Профиль: <strong>@${esc(user.handle)}</strong></p><button type="button" class="m3-btn m3-btn-filled" data-approve>Подтвердить и открыть приложение</button><a class="m3-btn m3-btn-text" href="#account">Сменить или подтвердить аккаунт</a>`:'<p>Сначала войдите через Google или Telegram и создайте профиль. Затем вернитесь к подтверждению.</p><a class="m3-btn m3-btn-filled" href="#account">Войти или зарегистрироваться</a>'}<p class="info-text" role="status" data-login-status></p>`;
      box.querySelector('[data-approve]')?.addEventListener('click',async event=>{
        event.target.disabled=true;
        try{
          const result=await api('app-auth',{action:'approve',id});if(!box.isConnected)return;
          if(!/^herstore:\/\/auth\?/.test(result.callback||''))throw new Error('Некорректная ссылка возврата в приложение.');
          try{sessionStorage.removeItem('herstore_app_flow');}catch(_){}
          const link=document.createElement('a');link.className='m3-btn m3-btn-filled';link.textContent='Открыть HerStore';link.href=result.callback;
          const status=box.querySelector('[data-login-status]');status.textContent='Вход подтверждён. Если приложение не открылось, нажмите кнопку ниже.';status.appendChild(link);
          location.href=result.callback;
        }catch(error){box.querySelector('[data-login-status]').textContent=error.message;event.target.disabled=false;}
      });
    }catch(error){fail(box,error);}
  }
  async function mountAccount(root){
    const flow=pending();
    if(flow){const link=document.createElement('a');link.className='m3-btn m3-btn-filled app-login-return';link.href='#app-login='+flow;link.textContent='Продолжить вход в приложение';root.prepend(link);}
    const user=context.getUser();if(!user)return;
    const box=document.createElement('section');box.className='surface-card account-tools';box.innerHTML='<h2>Приватность и устройства</h2><p role="status">Загружаем настройки…</p>';root.querySelector('.settings-page')?.appendChild(box);
    try{
      const data=await api('store');if(!box.isConnected||context.getUser()?.handle!==user.handle)return;
      preferences=data.preferences;owner=user.handle;
      box.innerHTML=`<h2>Приватность и обновления</h2><form data-preferences><label for="messagePolicy">Кто может писать мне</label><select id="messagePolicy" class="m3-input" name="messagePolicy"><option value="everyone">Все с профилем HerStore</option><option value="initiated">Только после моего первого сообщения</option><option value="none">Никто</option></select><fieldset><legend>Следить за обновлениями</legend>${[['hermax','HerMax'],['hergram','HerGram'],['hertok','HerTok'],['herlauncher','HerLauncher']].map(([id,name])=>`<label class="subscription-choice"><input type="checkbox" name="subscription" value="${id}" ${preferences.subscriptions?.includes(id)?'checked':''}> ${name}</label>`).join('')}</fieldset><p class="info-text">На сайте новые версии проверяются, пока он открыт. В Android-приложении доступна также периодическая фоновая проверка; мгновенные push-уведомления не используются.</p><button class="m3-btn m3-btn-filled" type="submit">Сохранить настройки</button><p role="status" data-preference-status></p></form><h2>Приложения с доступом</h2><div data-devices><p class="info-text">Загружаем устройства…</p></div>`;
      box.querySelector('select').value=preferences.messagePolicy||'everyone';
      box.querySelector('form').addEventListener('submit',async event=>{
        event.preventDefault();const button=event.target.querySelector('button');button.disabled=true;
        try{const result=await api('store',{messagePolicy:event.target.elements.messagePolicy.value,subscriptions:[...event.target.querySelectorAll('[name=subscription]:checked')].map(input=>input.value)});preferences=result.preferences;box.querySelector('[data-preference-status]').textContent='Настройки сохранены.';checkUpdates();}catch(error){box.querySelector('[data-preference-status]').textContent=error.message;}finally{button.disabled=false;}
      });
      const devices=box.querySelector('[data-devices]');
      try{
        const sessions=await api('app-auth');if(!devices.isConnected)return;
        devices.innerHTML=sessions.sessions.length?sessions.sessions.map(session=>`<div class="device-row"><span><strong>${esc(session.device)}</strong><small>Подключено ${new Date(session.createdAt).toLocaleDateString('ru')}</small></span><button class="m3-btn m3-btn-outlined" type="button" data-revoke="${esc(session.id)}">Отключить</button></div>`).join(''):'<p class="info-text">Мобильные приложения ещё не подключены.</p>';
        devices.addEventListener('click',async event=>{
          const button=event.target.closest('[data-revoke]');if(!button||!confirm('Завершить сеанс этого приложения?'))return;button.disabled=true;
          try{await api('app-auth',{action:'revoke',id:button.dataset.revoke});button.closest('.device-row').remove();context.notify('Устройство отключено');}catch(error){context.notify(error.message);button.disabled=false;}
        });
      }catch(error){fail(devices,error);}
    }catch(error){fail(box,error);}
  }
  async function checkUpdates(){
    const user=context?.getUser();if(!user||document.hidden)return;
    try{
      if(owner!==user.handle||!preferences){const data=await api('store');preferences=data.preferences;owner=user.handle;}
      if(!preferences.subscriptions?.length)return;
      const data=await api('store',null,'?catalog=1');
      const changed=[];
      for(const app of data.apps.filter(app=>preferences.subscriptions.includes(app.id))){
        const key='herstore_seen_'+user.handle+'_'+app.id,previous=localStorage.getItem(key);
        if(previous&&previous!==app.version)changed.push(`${app.name} ${app.version}`);
        localStorage.setItem(key,app.version);
      }
      if(changed.length)context.notify('Доступны обновления: '+changed.join(', '));
    }catch(_){}
  }
  window.HSAccount={configure(value){context=value;clearInterval(timer);timer=setInterval(checkUpdates,60000);checkUpdates();},mountAccount,mountLogin,pending,clear(){preferences=null;owner=null;}};
})();
