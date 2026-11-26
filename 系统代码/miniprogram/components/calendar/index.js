const m = require('../../utils/model');
Component({
  properties: { selected: { type: String, value: '' }, allowed: { type: Array, value: [] }, restricted: { type: Boolean, value: false }, min: { type: String, value: '' }, max: { type: String, value: '' } },
  data: { month: '', days: [], week: ['日', '一', '二', '三', '四', '五', '六'] },
  observers: { 'selected,allowed,restricted,min,max': function () { this.syncMonth(); } },
  lifetimes: { attached() { this.syncMonth(); } },
  methods: {
    syncMonth() {
      const selected = this.data.selected || '', first = (this.data.min || '').slice(0, 7), last = (this.data.max || '').slice(0, 7);
      let month = this.data.month;
      if (!month || (selected && selected !== this.previousSelected)) month = (selected || this.data.min || m.date(new Date())).slice(0, 7);
      if (first && month < first) month = first;
      if (last && month > last) month = last;
      this.previousSelected = selected;
      this.setData({ month }); this.draw();
    },
    draw() { if (this.data.month) this.setData({ days: m.monthDays(this.data.month, this.data.selected, this.data.restricted ? this.data.allowed : null, this.data.min, this.data.max) }); },
    shift(e) {
      const [y, mo] = this.data.month.split('-').map(Number), d = new Date(y, mo - 1 + Number(e.currentTarget.dataset.delta), 1), month = m.date(d).slice(0, 7);
      if ((this.data.min && month < this.data.min.slice(0, 7)) || (this.data.max && month > this.data.max.slice(0, 7))) return;
      this.setData({ month }); this.draw();
    },
    choose(e) { const day = this.data.days.find(d => d.date === e.currentTarget.dataset.date); if (day && !day.disabled) this.triggerEvent('pick', { date: day.date }); }
  }
});
