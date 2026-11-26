const s=require('./session');
const pad=n=>String(n).padStart(2,'0');
function date(value){const d=value instanceof Date?value:new Date(String(value).replace(' ','T'));return d.getFullYear()+'-'+pad(d.getMonth()+1)+'-'+pad(d.getDate());}
function normalized(value){return String(value||'').replace('T',' ').slice(0,19);}
function stamp(day,hour,minute){if(!day)return '';const d=new Date(day+'T00:00:00');d.setHours(Number(hour),Number(minute),0,0);return date(d)+' '+pad(d.getHours())+':'+pad(d.getMinutes())+':00';}
function at(value){return new Date(normalized(value).replace(' ','T')).getTime();}
function startSlots(slots,store,now=Date.now()){return slots.filter(x=>Number(x.store_id)===Number(store)&&at(x.start_at)>now&&Number(x.capacity)>Number(x.reserved)).sort((a,b)=>at(a.start_at)-at(b.start_at));}
function validEnd(start,end,store){if(!start||!end||at(end)<=at(start)||at(end)-at(start)>365*86400000)return false;const clock=end.slice(11,19);return clock>=String(store.open_time||'08:00:00')&&clock<=String(store.close_time||'22:00:00');}
function monthDays(month,selected,allowed,min,max){const [y,m]=month.split('-').map(Number),offset=new Date(y,m-1,1).getDay(),last=new Date(y,m,0).getDate();const result=Array.from({length:offset},(_,i)=>({key:'blank'+i,blank:true}));for(let n=1;n<=last;n++){const d=month+'-'+pad(n);result.push({key:d,date:d,day:n,selected:d===selected,disabled:!!((min&&d<min)||(max&&d>max)||(allowed&&!allowed.includes(d)))});}return result;}
async function lookups(force=false){const app=getApp();if(!force&&app.globalData.lookups)return app.globalData.lookups;const names=['stores','categories','skills','equipment','slots'];const lists=await Promise.all(names.map(x=>s.api('/data/'+x)));const out={};names.forEach((n,i)=>out[n]=lists[i]);app.globalData.lookups=out;return out;}
function label(lists,type,id){const keys={stores:['store_id','store_name'],categories:['category_id','category_name'],skills:['skill_id','skill_name']},k=keys[type];const row=(lists[type]||[]).find(x=>Number(x[k[0]])===Number(id));return row?row[k[1]]:'—';}
function equipment(lists){return lists.equipment.map(e=>({...e,store:label(lists,'stores',e.current_store_id),category:label(lists,'categories',e.category_id),skill:e.skill_id?label(lists,'skills',e.skill_id):'通用配件',price:Number(e.daily_rate).toFixed(2)}));}
function eligibleEquipment(lists,storeId,skillId,start,end){
 const store=(lists.stores||[]).find(x=>Number(x.store_id)===Number(storeId));
 if(!store||store.status!=='营业中'||!skillId||at(start)<=Date.now()||!validEnd(start,end,store))return [];
 if(!startSlots(lists.slots,storeId).some(x=>normalized(x.start_at)===start))return [];
 return equipment(lists).filter(e=>Number(e.current_store_id)===Number(storeId)&&e.status==='可租'&&!Number(e.lock_flag)&&(!e.skill_id||Number(e.skill_id)===Number(skillId)));
}
function draftKey(){const u=s.getUser();return 'bsr_drafts:'+s.base()+':'+(u&&u.customer_id);}
function drafts(){const now=Date.now();return (wx.getStorageSync(draftKey())||[]).filter(d=>now-d.savedAt<86400000);}
function saveDraft(d){const all=drafts().filter(x=>x.requestId!==d.requestId);all.unshift({...d,savedAt:Date.now()});wx.setStorageSync(draftKey(),all.slice(0,20));}
function deleteDraft(id){wx.setStorageSync(draftKey(),drafts().filter(d=>d.requestId!==id));}
function error(e){wx.showToast({title:e.message||'暂时无法加载',icon:'none',duration:3000});}
module.exports={pad,date,normalized,stamp,at,startSlots,validEnd,monthDays,lookups,label,equipment,eligibleEquipment,drafts,saveDraft,deleteDraft,error};
