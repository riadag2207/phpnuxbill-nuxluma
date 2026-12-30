/* Bridge for PHPNuxBill plugin fragments. Native Tabler provides Bootstrap 5 components.
   Preserve legacy hooks only so existing application behavior keeps working. */
(function(){
'use strict';
const ui=window.tabler;
if(!ui)return;
window.bootstrap=ui.bootstrap||ui;
const $=window.jQuery;
const plugins={modal:ui.Modal,dropdown:ui.Dropdown,collapse:ui.Collapse,tab:ui.Tab,tooltip:ui.Tooltip,popover:ui.Popover,alert:ui.Alert};
if($) Object.entries(plugins).forEach(([name,Type])=>{
 if(!Type || typeof $.fn[name]==='function')return;
 $.fn[name]=function(arg){
  return this.each(function(){
   const opts=arg && typeof arg==='object' ? {...arg}: {};
   const show=opts.show;delete opts.show;
   if(name==='collapse')opts.toggle=false;
   const instance=Type.getOrCreateInstance(this,opts);
   if(typeof arg==='string' && typeof instance[arg]==='function')instance[arg]();
   else if(name==='modal' && show!==false)instance.show();
  });
 };
});
const modeKey='mode';
const media=matchMedia('(prefers-color-scheme: dark)');
function mode(){try{return localStorage.getItem(modeKey)||'system'}catch(e){return 'system'}}
function setColor(value){
 const dark=value==='dark'||(value==='system'&&media.matches);
 document.documentElement.setAttribute('data-bs-theme',dark?'dark':'light');
 document.documentElement.setAttribute('data-tblr-theme',dark?'dark':'light');
 document.body?.classList.toggle('dark-mode',dark);
 const Chart=window.Chart;
 if(Chart?.defaults){
  const ink=dark?'#d7e2f0':'#526477',grid=dark?'rgba(178,191,210,.18)':'rgba(15,23,42,.10)';
  Chart.defaults.color=ink;Chart.defaults.borderColor=grid;
  for(const chart of Object.values(Chart.instances||{})){
   if(!chart?.options)continue;
   chart.options.color=ink;
   if(chart.options.plugins?.legend?.labels)chart.options.plugins.legend.labels.color=ink;
   for(const scale of Object.values(chart.options.scales||{})){
    if(scale.ticks)scale.ticks.color=ink;
    if(scale.grid)scale.grid.color=grid;
   }
   try{chart.update('none')}catch(err){}
  }
 }
 const icon=document.getElementById('toggleIcon');
 if(icon){icon.textContent='';icon.classList.add('ti');icon.classList.toggle('ti-sun',dark);icon.classList.toggle('ti-moon',!dark);icon.closest('a')?.setAttribute('title',dark?'Light mode':'Dark mode');}
}
setColor(mode());
media.addEventListener('change',()=>{if(mode()==='system')setColor('system')});
const aliases={
 '.box,.panel':'card','.box-header,.panel-heading':'card-header','.box-title,.panel-title':'card-title','.box-body,.panel-body':'card-body','.box-footer,.panel-footer':'card-footer','.box-tools':'card-actions',
 '.control-label':'form-label','.help-block':'form-hint','.form-group':'mb-3','.input-group-addon':'input-group-text','.btn-default':'btn-outline-secondary','.btn-xs':'btn-sm','.btn-block':'w-100',
 '.pull-right':'float-end','.pull-left':'float-start','.text-right':'text-end','.text-left':'text-start','.text-bold':'fw-bold','.img-circle':'rounded-circle','.img-responsive':'img-fluid','.table-condensed':'table-sm',
 '.label':'badge','.label-danger':'bg-danger text-white','.label-warning':'bg-warning text-white','.label-success':'bg-success text-white','.label-primary':'bg-primary text-white','.label-info':'bg-info text-white','.label-default':'bg-secondary text-white',
 '.hidden-xs':'d-none d-sm-inline','.hidden':'d-none','.row-no-gutters':'g-0',
 '.pagination>li':'page-item','.pagination>li>a,.pagination>li>span':'page-link','.nav-tabs>li,.nav-pills>li':'nav-item','.nav-tabs>li>a,.nav-pills>li>a':'nav-link'
};
const iconMap={"fa-search":"search","glyphicon-trash":"trash","glyphicon-phone-alt":"phone","ion-android-add":"plus","glyphicon-user":"user","glyphicon-globe":"world","fa-angle-left":"chevron-left","glyphicon-refresh":"refresh","fa-refresh":"refresh","glyphicon-envelope":"mail","glyphicon-download":"download","ion-chatboxes":"messages","fa-download":"download","ion-ios-cart":"shopping-cart","glyphicon-share":"share","glyphicon-print":"printer","fa-wifi":"wifi","fa-clock-o":"clock","glyphicon-qrcode":"qrcode","fa-plus":"plus","glyphicon-map-marker":"map-pin","glyphicon-remove-circle":"circle-x","glyphicon-phone":"device-mobile","fa-database":"database","ion-person":"user","fa-chevron-left":"chevron-left","fa-chevron-right":"chevron-right","ion-reply-all":"arrow-back-up-double","glyphicon-send":"send","fa-check-circle":"circle-check","glyphicon-floppy-disk":"device-floppy","ion-wifi":"wifi","ion-ios-arrow-left":"chevron-left","ion-monitor":"dashboard","fa-ticket":"ticket","fa-map-marker":"map-pin","ion-clock":"clock","ion-settings":"settings","ion-power":"logout","fa-envelope":"mail","fa-envelope-o":"mail","glyphicon-search":"search","glyphicon-lock":"lock","fa-minus":"minus","fa-trash":"trash","fa-spinner":"loader-2","fa-exclamation-circle":"alert-circle","fa-file-pdf-o":"file-type-pdf","fa-print":"printer","fa-upload":"upload","fa-check":"check","fa-mobile":"device-mobile","fa-user":"user","ion-cube":"package","ion-clipboard":"clipboard","ion-android-chat":"message","ion-network":"network","ion-document":"file-text","ion-gear-a":"settings","glyphicon-tasks":"list-details","ion-ios-bookmarks":"book","glyphicon-asterisk":"asterisk","fa-file-text":"file-text","fa-list-alt":"list-details","fa-flag-o":"language","fa-arrow-left":"arrow-left","fa-trash-o":"trash","fa-share":"share","fa-facebook":"brand-facebook","fa-twitter":"brand-twitter","fa-google":"brand-google","fa-warning":"alert-triangle","fa-th":"layout-grid","fa-inbox":"inbox","ion-android-calendar":"calendar","ion-android-people":"users","ion-card":"credit-card","glyphicon-earphone":"phone","glyphicon-road":"road","glyphicon-edit":"pencil","ion-printer":"printer","glyphicon-info-sign":"info-circle","glyphicon-align-left":"align-left","ion-android-print":"printer","fa-undo":"arrow-back-up","fa-file-code":"file-code","fa-history":"history","fa-telegram":"brand-telegram","fa-dropbox":"brand-dropbox","fa-server":"server","fa-chevron-down":"chevron-down","fa-heartbeat":"activity-heartbeat","fa-file-zipper":"file-zip","fa-external-link":"external-link","fa-clock":"clock","fa-credit-card":"credit-card","fa-ban":"ban","fa-sitemap":"sitemap","ion-hammer":"tools","fa-whatsapp":"brand-whatsapp","glyphicon-cog":"settings","glyphicon-log-in":"login","glyphicon-dashboard":"dashboard","glyphicon-stats":"chart-bar","glyphicon-tag":"tag","glyphicon-barcode":"barcode","glyphicon-credit-card":"credit-card","glyphicon-calendar":"calendar","glyphicon-usd":"currency-dollar","glyphicon-comment":"message-circle","glyphicon-bell":"bell","glyphicon-certificate":"certificate","glyphicon-transfer":"arrows-exchange","glyphicon-cloud":"cloud","glyphicon-time":"clock","glyphicon-shield":"shield","glyphicon-menu-hamburger":"menu-2"};
function all(root,selector){const nodes=[];if(root.nodeType===1&&root.matches(selector))nodes.push(root);if(root.querySelectorAll)nodes.push(...root.querySelectorAll(selector));return nodes}
function enhancePlanStatus(root){
 for(const e of all(root,'span[title][style]')){
  const host=e.closest('.nux-plan-cell,.nux-live-status');
  if(!host||e.dataset.nuxConnection||e.textContent.trim()!=='\u2022')continue;
  const title=e.title.toLowerCase(),color=e.style.color.toLowerCase();
  const state=title==='online'&&color==='green'?'online':title==='offline'&&color==='yellow'?'offline':color==='red'?'error':'';
  if(!state)continue;
  e.dataset.nuxConnection=state;
  e.classList.add('nux-connection');
  e.style.removeProperty('color');
  e.textContent=host.dataset[state]||({online:'Online',offline:'Offline',error:'Check failed'}[state]);
 }
}
let navSectionId=0;
function enhance(root){
 enhancePlanStatus(root);
 for(const [selector,names] of Object.entries(aliases)) for(const e of all(root,selector))e.classList.add(...names.split(' '));
 for(const e of all(root,'[class*="col-xs-"],[class*="-offset-"]')){
  for(const c of [...e.classList]){
   const x=c.match(/^col-xs-(\d+)$/);if(x)e.classList.add('col-'+x[1]);
   const y=c.match(/^col-(sm|md|lg|xl)-offset-(\d+)$/);if(y)e.classList.add('offset-'+y[1]+'-'+y[2]);
  }
 }
 for(const e of all(root,'i[class],span.glyphicon,span.fa')){
  if(e.classList.contains('ti'))continue;
  const current=[...e.classList].find(k=>iconMap[k]);
  if(current){e.classList.add('ti','ti-'+iconMap[current]);}
 }
 for(const e of all(root,'[data-toggle],[data-dismiss],[data-target],[data-parent],[data-placement],[data-content],[data-html]')){
  for(const key of ['toggle','dismiss','target','parent','placement','content','html']){
   const v=e.getAttribute('data-'+key);
   if(v!==null&&!['tree','push-menu'].includes(v)&&!e.hasAttribute('data-bs-'+key))e.setAttribute('data-bs-'+key,v);
  }
 }
 for(const e of all(root,'.nav-tabs>li.active>a,.nav-pills>li.active>a')){e.classList.add('active');}
 for(const e of all(root,'select.form-control:not(.select2):not(.select2tag)'))e.classList.add('form-select');
 for(const e of all(root,'.nux-navigation li'))e.classList.add('nav-item');
 for(const e of all(root,'.nux-navigation li>a')){
  e.classList.add('nav-link');
  if(/(?:_route=|#)customers\/?(?:$|[&?])/.test(e.getAttribute('href')||'')){
   const i=e.querySelector('i');if(i){[...i.classList].filter(c=>c.startsWith('ti-')).forEach(c=>i.classList.remove(c));i.classList.add('ti','ti-users');}
  }
 }
 for(const e of all(root,'.nux-navigation .treeview')){
  if(e.dataset.nuxInitialized)continue;
  e.dataset.nuxInitialized='true';
  const a=e.querySelector(':scope>a'),sub=e.querySelector(':scope>.treeview-menu');
  if(!a||!sub)continue;
  const expanded=e.classList.contains('active')||!!sub.querySelector('li.active');
  if(expanded)e.classList.add('active');
  e.classList.toggle('nux-expanded',expanded);a.setAttribute('aria-expanded',String(expanded));a.setAttribute('role','button');
  if(!sub.id)sub.id='nux-nav-section-'+(++navSectionId);
  a.setAttribute('aria-controls',sub.id);
  a.addEventListener('click',ev=>{ev.preventDefault();const next=e.classList.toggle('nux-expanded');a.setAttribute('aria-expanded',String(next));});
  a.addEventListener('keydown',ev=>{if(ev.key===' '){ev.preventDefault();a.click();}});
 }
 for(const group of all(root,'.nux-horizontal-nav .nux-nav-group')){
  const menu=group.querySelector(':scope>.dropdown-menu'),toggle=group.querySelector(':scope>.dropdown-toggle');
  if(!menu||!toggle)continue;
  if(!menu.querySelector('a[href]')){group.hidden=true;continue;}
  for(const a of menu.querySelectorAll('a.nav-link'))a.classList.add('dropdown-item');
  if(menu.querySelector('li.active')){group.classList.add('active');toggle.classList.add('active');}
 }
 for(const a of all(root,'.nux-horizontal-nav li.active>a[href]:not([href="#"])'))a.setAttribute('aria-current','page');
 for(const e of all(root,'.nux-actions>li>a')) e.classList.add('nav-link');
 for(const e of all(root,'[data-widget="collapse"]')){
  if(e.dataset.nuxCollapse)continue;e.dataset.nuxCollapse='true';
  const card=e.closest('.card'),body=card?.querySelector(':scope>.card-body');if(!body)continue;
  e.addEventListener('click',()=>{const hidden=!body.hidden;body.hidden=hidden;e.setAttribute('aria-expanded',String(!hidden));const i=e.querySelector('i');if(i){i.classList.toggle('ti-plus',hidden);i.classList.toggle('ti-minus',!hidden);}});
 }
 for(const e of all(root,'[data-bs-toggle="tooltip"]')){try{ui.Tooltip.getOrCreateInstance(e)}catch(err){}}
 for(const e of all(root,'[data-bs-toggle="popover"]')){try{ui.Popover.getOrCreateInstance(e)}catch(err){}}
}
window.nuxTablerInitNavigation=function(root){if(root){setColor(mode());enhance(root);}};

function compactReportSelectors(){
 if(!$?.fn?.select2)return;
 document.querySelectorAll('select[data-nux-compact-select]').forEach(select=>{
  const $select=$(select);
  if(!$select.data('select2'))$select.select2({width:'100%'});
  if(select.dataset.nuxSummaryReady)return;
  select.dataset.nuxSummaryReady='1';
  const update=()=>{
   const container=select.nextElementSibling;
   if(!container?.classList.contains('select2-container'))return;
   const rendered=container.querySelector('.select2-selection__rendered');if(!rendered)return;
   rendered.querySelector('.nux-selection-summary')?.remove();
   const n=select.selectedOptions.length,total=select.options.length;
   const compact=n>3;container.classList.toggle('nux-select-summary',compact);
   if(compact){const summary=document.createElement('span');summary.className='nux-selection-summary';summary.setAttribute('aria-live','polite');summary.textContent=n===total?(select.dataset.labelAll||'All')+' ('+n+')':n+' '+(select.dataset.labelSelected||'Selected');rendered.prepend(summary);}
  };
  const tools=document.createElement('div');tools.className='nux-select-tools';
  const selectAll=document.createElement('button');selectAll.type='button';selectAll.textContent=select.dataset.labelAll||'All';
  const clear=document.createElement('button');clear.type='button';clear.textContent='Clear';
  selectAll.addEventListener('click',()=>{for(const o of select.options)o.selected=true;$select.trigger('change');});
  clear.addEventListener('click',()=>{$select.val([]).trigger('change');});
  tools.append(selectAll,clear);select.parentElement.append(tools);
  $select.on('change.nuxSummary select2:select.nuxSummary select2:unselect.nuxSummary',()=>setTimeout(update,0));
  update();
 });
}

function start(){
 setColor(mode());
 enhance(document);
 setTimeout(compactReportSelectors,0);
 document.querySelector('.toggle-container')?.addEventListener('click',e=>{
  e.preventDefault(); const current=document.documentElement.getAttribute('data-bs-theme');
  const next=current==='dark'?'light':'dark';
  try{localStorage.setItem(modeKey,next)}catch(err){}setColor(next);
 });
 // Efficient conversion for markup returned by plugin AJAX routes.
 const pending=new Set();let raf=0;
 new MutationObserver(records=>{
  for(const r of records)for(const e of r.addedNodes)if(e.nodeType===1)pending.add(e);
  if(pending.size&&!raf)raf=requestAnimationFrame(()=>{raf=0;for(const e of pending)if(e.isConnected)enhance(e);pending.clear()});
 }).observe(document.body,{childList:true,subtree:true});
}
if(document.readyState==='loading')document.addEventListener('DOMContentLoaded',start);else start();
window.addEventListener('load',()=>{if($?.fn?.select2){$('#personSelect').not('.select2-hidden-accessible').select2({width:'100%'});}});

})();