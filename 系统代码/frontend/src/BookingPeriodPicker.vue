<script setup lang="ts">
import { ref,computed,watch } from 'vue';
import type { Row } from './api';
import TimeWheel from './TimeWheel.vue';
const props=defineProps<{model:Row;slots:Row[];store?:Row;disabled?:boolean}>();
const hours=Array.from({length:24},(_,i)=>String(i+1).padStart(2,'0')),minutes=['00','30'];
const startDate=ref(''),endDate=ref(''),startHour=ref('08'),startMinute=ref('00'),endHour=ref('18'),endMinute=ref('00');
const pad=(value:number)=>String(value).padStart(2,'0');
function format(date:Date){return `${date.getFullYear()}-${pad(date.getMonth()+1)}-${pad(date.getDate())} ${pad(date.getHours())}:${pad(date.getMinutes())}:00`;}
function stamp(date:string,hour:string,minute:string){if(!date)return '';const d=new Date(`${date}T00:00:00`);d.setHours(Number(hour),Number(minute),0,0);return format(d);}
function available(date:string){return props.slots.filter(s=>Number(s.store_id)===Number(props.model.store_id)&&String(s.start_at).replace('T',' ').startsWith(date+' ')&&new Date(s.start_at).getTime()>Date.now()&&Number(s.reserved)<Number(s.capacity));}
function startAllowed(hour:string,minute:string){return available(startDate.value).some(s=>String(s.start_at).replace('T',' ').slice(0,16)===stamp(startDate.value,hour,minute).slice(0,16));}
function returnAllowed(hour:string,minute:string){const at=stamp(endDate.value,hour,minute);if(!at||!props.model.planned_start_at||at<=props.model.planned_start_at)return false;const clock=at.slice(11,19);return clock>=String(props.store?.open_time||'08:00:00')&&clock<=String(props.store?.close_time||'22:00:00');}
const startReady=computed(()=>!!props.model.planned_start_at&&!!props.model.slot_id);
function startDayDisabled(date:Date){return !available(format(date).slice(0,10)).length;}
function endDayDisabled(date:Date){return !startReady.value||format(date).slice(0,10)<String(props.model.planned_start_at).slice(0,10);}
function update(){if(props.disabled)return;const start=stamp(startDate.value,startHour.value,startMinute.value),end=stamp(endDate.value,endHour.value,endMinute.value);const slot=available(startDate.value).find(s=>String(s.start_at).replace('T',' ').slice(0,16)===start.slice(0,16));props.model.planned_start_at=start;props.model.slot_id=slot?.slot_id;props.model.planned_return_at=end&&returnAllowed(endHour.value,endMinute.value)?end:'';props.model.rent_days=props.model.planned_return_at?Math.ceil((new Date(props.model.planned_return_at).getTime()-new Date(start).getTime())/86400000):undefined;}
function selectStartDate(){const first=available(startDate.value).filter(s=>['00','30'].includes(String(s.start_at).slice(14,16))).sort((a,b)=>String(a.start_at).localeCompare(String(b.start_at)))[0];if(first){const time=String(first.start_at).replace('T',' ').slice(11,16);startHour.value=time.slice(0,2)==='00'?'24':time.slice(0,2);startMinute.value=time.slice(3,5);}update();}
function selectEndDate(){if(!returnAllowed(endHour.value,endMinute.value)){const choice=hours.flatMap(h=>minutes.map(m=>({h,m}))).find(t=>returnAllowed(t.h,t.m));if(choice){endHour.value=choice.h;endMinute.value=choice.m;}}update();}
watch([startHour,startMinute,endHour,endMinute],update);
function restore(){const start=String(props.model.planned_start_at||''),end=String(props.model.planned_return_at||'');startDate.value=start.slice(0,10);endDate.value=end.slice(0,10);if(start){startHour.value=start.slice(11,13)==='00'?'24':start.slice(11,13);startMinute.value=start.slice(14,16);}if(end){endHour.value=end.slice(11,13)==='00'?'24':end.slice(11,13);endMinute.value=end.slice(14,16);}}
restore();
watch(()=>props.model.store_id,()=>{if(props.disabled)return;startDate.value='';endDate.value='';props.model.planned_start_at='';props.model.planned_return_at='';props.model.slot_id=undefined;props.model.rent_days=undefined;});
</script>
<template><div class="booking-period">
 <section class="period-step"><h3><b>1</b> 选择起始时间</h3><el-date-picker v-model="startDate" type="date" value-format="YYYY-MM-DD" format="YYYY 年 MM 月 DD 日" placeholder="从月历选择起始日期" :disabled="disabled" :disabled-date="startDayDisabled" :clearable="false" @change="selectStartDate"/><div v-if="startDate" class="period-time"><TimeWheel v-model="startHour" :values="hours" label="起始小时" :disabled="disabled" :unavailable="h=>!minutes.some(m=>startAllowed(h,m))"/><span>:</span><TimeWheel v-model="startMinute" :values="minutes" label="起始分钟" :disabled="disabled" :unavailable="m=>!startAllowed(startHour,m)"/></div><p v-else>先选日期，再上下滚动选择小时和分钟。</p><small>可选时间按门店开放时段及剩余名额显示。</small></section>
 <section class="period-step" :class="{'period-waiting':!startReady}"><h3><b>2</b> 选择归还时间</h3><el-date-picker v-model="endDate" type="date" value-format="YYYY-MM-DD" format="YYYY 年 MM 月 DD 日" placeholder="从月历选择归还日期" :disabled="disabled||!startReady" :disabled-date="endDayDisabled" :clearable="false" @change="selectEndDate"/><div v-if="endDate" class="period-time"><TimeWheel v-model="endHour" :values="hours" label="归还小时" :disabled="disabled" :unavailable="h=>!minutes.some(m=>returnAllowed(h,m))"/><span>:</span><TimeWheel v-model="endMinute" :values="minutes" label="归还分钟" :disabled="disabled" :unavailable="m=>!returnAllowed(endHour,m)"/></div><p v-else>{{startReady?'选择同日或之后的归还日期。':'请先选择起始时间。'}}</p><small>分钟可选 00 或 30，归还时间须晚于起始时间。</small></section>
 <div v-if="model.planned_start_at&&model.planned_return_at" class="period-summary">{{model.planned_start_at.slice(0,16)}} → {{model.planned_return_at.slice(0,16)}}<br><small>按现有日租金计费，共 {{model.rent_days}} 天；不足一天按一天计。</small></div>
</div></template>
