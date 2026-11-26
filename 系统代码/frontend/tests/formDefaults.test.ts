import test from 'node:test';
import assert from 'node:assert/strict';
import { reactive } from 'vue';
import { actions } from '../src/config.ts';
import { defaults } from '../src/formDefaults.ts';

test('repair form opens from reactive field definitions without a clone error', () => {
 const fields = reactive(actions['maintenance.work'].fields);
 const form = defaults(fields);
 assert.deepEqual(form.materials, []);
 assert.equal(form.repair_minutes, 0);
});

test('material edits do not change defaults or the next opened repair form', () => {
 const fields = reactive(actions['maintenance.work'].fields);
 const first = defaults(fields);
 first.materials.push({ material_name: '检测耗材', quantity: 1, unit_cost: 0 });
 assert.deepEqual(defaults(fields).materials, []);
 assert.deepEqual(actions['maintenance.work'].fields.find(f => f.key === 'materials')?.default, []);
});

test('the existing employee purchase form still opens with an independent lines array', () => {
 const fields = reactive(actions['purchase.create'].fields);
 const first = defaults(fields), second = defaults(fields);
 first.lines.push({ category_id: 1, qty: 1, price: 0 });
 assert.deepEqual(second.lines, []);
});
