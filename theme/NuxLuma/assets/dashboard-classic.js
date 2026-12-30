/* A visual two-column presentation only for the standard Classic analytics row.
   Native Ultimate .dash-slot containers and order stay intact for Arrange and save.
   Any customized/moved/unknown widgets fall back to the user's actual slot layout. */
(function(){
'use strict';
const dashboard=document.querySelector('.nux-classic-dashboard');
if(!dashboard)return;
const left=['graph_monthly_registered_customers','graph_monthly_sales','voucher_stocks','customer_expired'];
const right=['cron_monitor','mikrotik_cron_monitor','info_payment_gateway','graph_customers_insight','activity_log'];
function sequence(slot){return Array.from(slot.children).filter(x=>x.classList.contains('dash-block')&&x.dataset.empty!=='true').map(x=>x.dataset.widgetName||'');}
function standard(names,expected){return names.every((name,i)=>expected.includes(name)&&(i===0||expected.indexOf(names[i-1])<expected.indexOf(name)));}
function sync(){
 dashboard.querySelectorAll('.nux-classic-row').forEach(row=>{
  const slots=Array.from(row.querySelectorAll(':scope > .nux-dashboard-column > .dash-slot'));
  const a=slots.length===2?sequence(slots[0]):[],b=slots.length===2?sequence(slots[1]):[];
  row.classList.toggle('nux-classic-standard',slots.length===2&&a.includes(left[0])&&a.includes(left[1])&&standard(a,left)&&standard(b,right));
 });
}
sync();
const observer=new MutationObserver(sync);
dashboard.querySelectorAll('.dash-slot').forEach(slot=>observer.observe(slot,{childList:true}));
})();
