import { toRaw } from 'vue';
import type { Field } from './config';
import type { Row } from './api';

export function defaults(fields: readonly Field[]): Row {
 const out: Row = {};
 for (const field of fields) {
  out[field.key] = field.default !== undefined ? structuredClone(toRaw(field.default))
   : field.type === 'array' || field.type === 'multiple' ? []
   : field.type === 'number' ? (field.required ? 0 : undefined)
   : field.type === 'check' ? false : '';
 }
 return out;
}
