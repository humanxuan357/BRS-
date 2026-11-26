<script setup lang="ts">
import { ref,watch,nextTick,onMounted,onBeforeUnmount } from 'vue';
const props=defineProps<{modelValue:string;values:string[];label:string;disabled?:boolean;unavailable?:(value:string)=>boolean}>();
const emit=defineEmits<{ 'update:modelValue':[value:string] }>();
const wheel=ref<HTMLElement>();let timer:ReturnType<typeof setTimeout>|undefined;
function align(){const index=props.values.indexOf(props.modelValue);if(wheel.value&&index>=0)wheel.value.scrollTop=index*36;}
function choose(value:string){if(props.disabled||props.unavailable?.(value)){void nextTick(align);return;}emit('update:modelValue',value);}
function scroll(){clearTimeout(timer);timer=setTimeout(()=>{if(!wheel.value)return;const index=Math.round(wheel.value.scrollTop/36);const value=props.values[index];if(value)choose(value);},120);}
watch(()=>props.modelValue,()=>void nextTick(align));onMounted(align);onBeforeUnmount(()=>clearTimeout(timer));
</script>
<template><div class="time-wheel-shell"><div class="time-wheel-highlight"/><div ref="wheel" class="time-wheel" :aria-label="label" role="listbox" :aria-disabled="disabled" @scroll="scroll"><button v-for="value in values" :key="value" type="button" role="option" :aria-selected="value===modelValue" :disabled="disabled||unavailable?.(value)" :class="{selected:value===modelValue}" @click="choose(value)">{{value}}</button></div></div></template>
