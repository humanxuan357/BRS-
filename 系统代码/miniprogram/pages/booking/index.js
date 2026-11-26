const s = require('../../utils/session'), m = require('../../utils/model');
const hours = Array.from({ length: 24 }, (_, i) => m.pad(i + 1)), minutes = ['00', '30'];

Page({
  data: {
    busy: false, saving: false, error: '', stores: [], storeIndex: 0, skills: [], skillIndex: 0,
    equipment: [], ids: [], days: [], startDate: '', endDate: '', startValue: [8, 0], endValue: [15, 0],
    hours, minutes, start: '', end: '', slotId: null, rentDays: 0, quote: null, pending: false,
    drafts: [], showDrafts: false, requestId: '', storeReady: false, periodReady: false, choicesReady: false, endMax: ''
  },
  onLoad(query) { this.restoreId = query.draft; },
  onShow() { if (s.requireUser()) this.load(); },
  async load() {
    this.setData({ busy: true, error: '' });
    try {
      const previousStore = this.data.stores[this.data.storeIndex];
      const previousSkill = this.data.skills[this.data.skillIndex];
      this.lists = await m.lookups(true);
      const stores = [{ store_id: null, store_name: '请选择预约门店' }, ...this.lists.stores.filter(x => x.status === '营业中')];
      const skills = [{ skill_id: null, skill_name: '请选择本次滑雪技能' }, ...this.lists.skills];
      const storeId = previousStore ? previousStore.store_id : getApp().globalData.bookingStore;
      this.setData({ stores, skills, storeIndex: Math.max(0, stores.findIndex(x => x.store_id && Number(x.store_id) === Number(storeId))), skillIndex: previousSkill ? Math.max(0, skills.findIndex(x => x.skill_id && Number(x.skill_id) === Number(previousSkill.skill_id))) : 0, drafts: m.drafts() });
      if (this.restoreId) {
        const draft = m.drafts().find(x => x.requestId === this.restoreId);
        if (draft) this.restore(draft);
        this.restoreId = null;
      }
      if (!this.data.requestId) this.setData({ requestId: s.id() });
      if (!this.data.pending) this.setData({ quote: null });
      this.refreshChoices();
    } catch (e) { this.setData({ error: e.message }); }
    finally { this.setData({ busy: false }); }
  },
  refreshChoices() {
    const store = this.data.stores[this.data.storeIndex];
    this.slots = store && store.store_id ? m.startSlots(this.lists.slots, store.store_id) : [];
    this.setData({ storeReady: !!(store && store.store_id), days: [...new Set(this.slots.map(x => m.normalized(x.start_at).slice(0, 10)))] });
    this.update();
  },
  resetQuote() { if (!this.data.pending) { this.submittedBody = null; this.setData({ quote: null, error: '', requestId: s.id() }); } },
  changeCriteria(values) {
    if (this.data.pending || this.data.saving) return;
    this.setData({ ...values, ids: [] });
    this.resetQuote();
    this.refreshChoices();
  },
  store(e) { if (this.data.pending || this.data.saving) return; const selected = this.data.stores[Number(e.detail.value)]; getApp().globalData.bookingStore = selected && selected.store_id; this.changeCriteria({ storeIndex: Number(e.detail.value), skillIndex: 0, startDate: '', endDate: '', start: '', end: '', quote: null }); },
  skill(e) { this.changeCriteria({ skillIndex: Number(e.detail.value) }); },
  toggle(e) {
    if (this.data.pending || this.data.saving || !this.data.choicesReady) return;
    const id = Number(e.currentTarget.dataset.id);
    if (!this.data.equipment.some(x => Number(x.equipment_id) === id)) return;
    const ids = this.data.ids.includes(id) ? this.data.ids.filter(x => x !== id) : [...this.data.ids, id];
    this.setData({ ids }); this.resetQuote(); this.refreshEquipment();
  },
  startDay(e) {
    if (this.data.pending || this.data.saving) return;
    const day = e.detail.date, slot = (this.slots || []).find(x => m.normalized(x.start_at).startsWith(day));
    if (!slot) return;
    const at = m.normalized(slot.start_at), h = Number(at.slice(11, 13));
    this.changeCriteria({ startDate: day, startValue: [(h === 0 ? 24 : h) - 1, Number(at.slice(14, 16)) === 30 ? 1 : 0], endDate: '', end: '' });
  },
  endDay(e) {
    if (this.data.pending || this.data.saving || !this.data.start) return;
    const day = e.detail.date, store = this.data.stores[this.data.storeIndex];
    let value = this.data.endValue, end = m.stamp(day, hours[value[0]], minutes[value[1]]);
    if (!m.validEnd(this.data.start, end, store)) {
      const options = [];
      hours.forEach((h, i) => minutes.forEach((mi, j) => { if (m.validEnd(this.data.start, m.stamp(day, h, mi), store)) options.push([i, j]); }));
      if (!options.length) { m.error(Error('当天没有可选的归还时间')); return; }
      value = options[0];
    }
    this.changeCriteria({ endDate: day, endValue: value });
  },
  wheel(e) {
    if (this.data.pending || this.data.saving) return;
    const key = e.currentTarget.dataset.kind === 'start' ? 'startValue' : 'endValue';
    this.changeCriteria({ [key]: e.detail.value });
  },
  update() {
    if (this.data.pending && this.submittedBody) {
      const b = this.submittedBody;
      this.setData({ start: b.planned_start_at, end: b.planned_return_at, slotId: b.slot_id, rentDays: b.rent_days, periodReady: true });
      this.refreshEquipment(); return;
    }
    const sv = this.data.startValue, ev = this.data.endValue;
    const start = m.stamp(this.data.startDate, hours[sv[0]], minutes[sv[1]]);
    const slot = (this.slots || []).find(x => m.normalized(x.start_at) === start && m.at(x.start_at) > Date.now());
    const end = m.stamp(this.data.endDate, hours[ev[0]], minutes[ev[1]]);
    const store = this.data.stores[this.data.storeIndex] || {};
    const valid = !!slot && m.validEnd(start, end, store);
    const endLimit = this.data.startDate ? new Date(this.data.startDate + 'T12:00:00') : null;
    if (endLimit) endLimit.setDate(endLimit.getDate() + 365);
    this.setData({ start: slot ? start : '', slotId: slot ? slot.slot_id : null, end: valid ? end : '', rentDays: valid ? Math.ceil((m.at(end) - m.at(start)) / 86400000) : 0, periodReady: valid, endMax: endLimit ? m.date(endLimit) : '' });
    this.refreshEquipment();
  },
  refreshEquipment() {
    if (!this.lists) return;
    if (this.data.pending) {
      const all = m.equipment(this.lists);
      this.setData({ choicesReady: true, equipment: this.data.ids.map(id => ({ ...(all.find(x => Number(x.equipment_id) === Number(id)) || { equipment_id: id, equipment_name: '装备 #' + id, skill: '原申请装备' }), selected: true })) });
      return;
    }
    const store = this.data.stores[this.data.storeIndex], skill = this.data.skills[this.data.skillIndex];
    const ready = !!(store && store.store_id && skill && skill.skill_id && this.data.periodReady);
    const eligible = ready ? m.eligibleEquipment(this.lists, store.store_id, skill.skill_id, this.data.start, this.data.end) : [];
    const ids = this.data.ids.filter(id => eligible.some(x => Number(x.equipment_id) === Number(id)));
    if (ids.length !== this.data.ids.length) this.resetQuote();
    this.setData({ choicesReady: ready, ids, equipment: eligible.map(x => ({ ...x, selected: ids.includes(x.equipment_id) })) });
  },
  payload() {
    const store = this.data.stores[this.data.storeIndex], skill = this.data.skills[this.data.skillIndex];
    if (!store || !store.store_id) throw Error('请先选择预约门店');
    if (!this.data.start || !this.data.end || !this.data.slotId || m.at(this.data.start) <= Date.now()) throw Error('请选择完整有效的起始和归还时间');
    if (!skill || !skill.skill_id) throw Error('请选择本次滑雪技能');
    if (!this.data.ids.length) throw Error('请从符合条件的装备中选择所需装备');
    const available = m.eligibleEquipment(this.lists, store.store_id, skill.skill_id, this.data.start, this.data.end);
    if (this.data.ids.some(id => !available.some(x => Number(x.equipment_id) === Number(id)))) throw Error('装备可用情况已变化，请重新选择');
    return { store_id: store.store_id, equipment_ids: this.data.ids.slice(), planned_start_at: this.data.start, planned_return_at: this.data.end, slot_id: this.data.slotId, rent_days: this.data.rentDays, skill_id: skill.skill_id, use_points: 0, deposit_amount: 0 };
  },
  async quote() {
    if (this.data.busy || this.data.pending || this.data.saving) return;
    let requestId;
    this.setData({ busy: true, error: '' });
    try {
      this.payload(); requestId = this.data.requestId;
      const [equipment, slots] = await Promise.all([s.api('/data/equipment'), s.api('/data/slots')]);
      if (requestId !== this.data.requestId) return;
      this.lists.equipment = equipment; this.lists.slots = slots; this.refreshChoices();
      if (requestId !== this.data.requestId) throw Error('装备或时段已变化，请重新选择后核价');
      const q = await s.api('/rental/quote', this.payload());
      if (requestId === this.data.requestId) this.setData({ quote: { ...q, totalText: Number(q.total_amount).toFixed(2) } });
    } catch (e) { if (!requestId || requestId === this.data.requestId || !this.data.ids.length) this.setData({ error: e.message }); }
    finally { this.setData({ busy: false }); }
  },
  snapshot() {
    const store = this.data.stores[this.data.storeIndex], skill = this.data.skills[this.data.skillIndex];
    return { requestId: this.data.requestId, storeId: store && store.store_id, skillId: skill && skill.skill_id, ids: this.data.ids, startDate: this.data.startDate, endDate: this.data.endDate, startValue: this.data.startValue, endValue: this.data.endValue, skillIndex: this.data.skillIndex, pending: this.data.pending, submittedBody: this.submittedBody || null, quote: this.data.quote };
  },
  save() {
    if (this.data.saving || this.data.busy) return;
    if (!this.data.requestId) this.setData({ requestId: s.id() });
    m.saveDraft(this.snapshot()); this.setData({ drafts: m.drafts() }); wx.showToast({ title: '草稿已保存在本机', icon: 'none' });
  },
  draftPanel() { this.setData({ showDrafts: !this.data.showDrafts, drafts: m.drafts() }); },
  editDraft(e) {
    if (this.data.pending || this.data.saving) return;
    const draft = m.drafts().find(x => x.requestId === e.currentTarget.dataset.id);
    if (!draft) return;
    this.restore(draft); this.refreshChoices(); this.setData({ showDrafts: false });
  },
  restore(d) {
    this.submittedBody = d.submittedBody || null;
    const skillId = d.skillId || (this.submittedBody && this.submittedBody.skill_id);
    this.setData({ storeIndex: Math.max(0, this.data.stores.findIndex(x => x.store_id && Number(x.store_id) === Number(d.storeId))), skillIndex: skillId ? Math.max(0, this.data.skills.findIndex(x => Number(x.skill_id) === Number(skillId))) : (d.skillIndex || 0), ids: (d.ids || []).map(Number), startDate: d.startDate || '', endDate: d.endDate || '', startValue: d.startValue || [8, 0], endValue: d.endValue || [15, 0], pending: !!d.pending, quote: d.pending ? d.quote : null, requestId: d.requestId || s.id(), error: '' });
  },
  deleteDraft(e) { if (!this.data.pending) { m.deleteDraft(e.currentTarget.dataset.id); this.setData({ drafts: m.drafts() }); } },
  async submit() {
    if (this.data.saving || this.data.busy) return;
    if (!this.data.pending && !this.data.quote) { this.setData({ error: '请先计算并核对报价' }); return; }
    this.setData({ saving: true, error: '' });
    try {
      const body = this.data.pending ? this.submittedBody : { ...this.payload(), quoted_total: this.data.quote.total_amount };
      if (!body) { this.setData({ error: '原提交内容丢失，请先联系门店核对，请勿重复提交新申请' }); return; }
      this.submittedBody = JSON.parse(JSON.stringify(body));
      await s.api('/commands/booking.apply', this.submittedBody, this.data.requestId);
      m.deleteDraft(this.data.requestId); getApp().globalData.selection = []; this.submittedBody = null;
      this.setData({ pending: false, ids: [], quote: null, requestId: s.id() });
      await new Promise(resolve => wx.showModal({ title: '预约申请已提交', content: '等待门店员工核实。确认后可在“我的订单”查看预约结果。', showCancel: false, complete: resolve }));
      wx.switchTab({ url: '/pages/orders/index' });
    } catch (e) {
      if (e.uncertain) { this.setData({ pending: true, error: '提交结果暂未确认。内容已保留，请重试原申请，或在我的订单中核对。' }); m.saveDraft(this.snapshot()); }
      else { this.setData({ pending: false, error: e.message }); this.submittedBody = null; }
    } finally { this.setData({ saving: false }); }
  },
  onUnload() { if (this.data.pending && s.getUser()) m.saveDraft(this.snapshot()); }
});
