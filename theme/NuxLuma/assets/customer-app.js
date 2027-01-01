/* Preserve the core collapse/menu hooks; add mobile dismissal and focus handling. */
(function(){
  'use strict';
  function start(){
    const menu=document.getElementById('sidebar-menu');
    const more=document.getElementById('nuxMobileMore');
    const mobileNav=document.querySelector('.nux-mobile-nav');
    const mobile=window.matchMedia('(max-width:767.98px)');
    const Collapse=window.tabler?.Collapse || window.bootstrap?.Collapse;
    if(!menu||!more||!mobileNav||!Collapse)return;
    const visible=()=>menu.classList.contains('show');
    const instance=()=>Collapse.getOrCreateInstance(menu,{toggle:false});
    menu.addEventListener('shown.bs.collapse',()=>{
      if(!mobile.matches)return;
      if(document.activeElement===more)menu.querySelector('a[href]')?.focus({preventScroll:true});
    });
    document.addEventListener('click',e=>{
      if(!mobile.matches||!visible()||menu.contains(e.target)||mobileNav.contains(e.target))return;
      instance().hide();
    });
    document.addEventListener('keydown',e=>{
      if(e.key!=='Escape'||!mobile.matches||!visible())return;
      e.preventDefault(); instance().hide(); more.focus({preventScroll:true});
    });
    // Switching to a larger viewport must not leave a stale open mobile panel.
    mobile.addEventListener('change',e=>{if(!e.matches&&visible())instance().hide()});
  }
  if(document.readyState==='loading')document.addEventListener('DOMContentLoaded',start);
  else start();
})();
