<script setup lang="ts">
import BookingPeriodPicker from './BookingPeriodPicker.vue';
import type { Field } from './config';
import { ruleLabels } from './config';
import type { Row } from './api';
defineOptions({name:'FieldEditor'});
const props=defineProps<{fields:Field[];model:Row;options:(field:Field)=>{label:string;value:any}[];bookingSlots?:Row[];bookingStore?:Row;disabled?:boolean}>();
function add(field:Field){const row:Row={};for(const f of field.fields||[])row[f.key]=f.default??(f.type==='array'?[]:'');props.model[field.key].push(row);}
</script>
<template>
 <div class="form-grid">
  <template v-for="field in fields" :key="field.key">
   <div v-if="field.type==='array'" class="array-field full-width">
    <div class="array-heading"><strong>{{field.label}}</strong><el-button size="small" @click="add(field)">＋ 添加一项</el-button></div>
    <el-empty v-if="!model[field.key]?.length" description="暂无明细" :image-size="40"/>
    <div v-for="(row,index) in model[field.key]" :key="index" class="array-row"><div class="array-heading"><span>第 {{Number(index)+1}} 项</span><el-button size="small" text type="danger" @click="model[field.key].splice(Number(index),1)">移除</el-button></div><FieldEditor :fields="field.fields||[]" :model="row" :options="options"/></div>
   </div>
   <div v-else-if="field.type==='booking-period'" class="full-width"><BookingPeriodPicker :model="model" :slots="bookingSlots||[]" :store="bookingStore" :disabled="disabled"/></div>
   <el-form-item v-else :label="field.type==='check'?'':field.label" :class="{'full-width':field.type==='textarea'||field.type==='check'}" :required="field.required&&field.type!=='check'">
    <el-checkbox v-if="field.type==='check'" v-model="model[field.key]">{{field.label}}</el-checkbox>
    <el-select v-else-if="['select','multiple','choice'].includes(field.type||'')" v-model="model[field.key]" :multiple="field.type==='multiple'" filterable clearable :placeholder="'请选择'+field.label" style="width:100%">
     <el-option v-for="option in field.type==='choice'?(field.choices||[]).map(x=>({value:x,label:field.choiceLabels?.[x]||ruleLabels[x]||x})):options(field)" :key="String(option.value)" :label="option.label" :value="option.value"/>
    </el-select>
    <el-input-number v-else-if="field.type==='number'" v-model="model[field.key]" :disabled="field.readonly" :min="0" :precision="['repair_minutes','rent_days','member_count','qty','quantity','capacity','rejected_qty'].includes(field.key)?0:undefined" :step="field.key==='repair_minutes'?15:1" controls-position="right" style="width:100%"/>
    <el-date-picker v-else-if="['date','datetime','month'].includes(field.type||'')" v-model="model[field.key]" :type="field.type==='datetime'?'datetime':field.type==='month'?'month':'date'" :value-format="field.type==='month'?'YYYY-MM':field.type==='datetime'?'YYYY-MM-DD HH:mm:ss':'YYYY-MM-DD'" style="width:100%"/>
    <el-time-select v-else-if="field.type==='time'" v-model="model[field.key]" start="08:00" step="00:15" end="22:00" style="width:100%"/>
    <el-input v-else v-model="model[field.key]" :type="field.type==='textarea'?'textarea':field.type==='password'?'password':'text'" :show-password="field.type==='password'" :rows="3" :autocomplete="field.type==='password'?'new-password':'off'"/>
    <small v-if="field.hint">{{field.hint}}</small>
   </el-form-item>
  </template>
 </div>
</template>
