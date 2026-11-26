const s = require('../../utils/session'), m = require('../../utils/model');
Page({
  data: { logged: false, name: '', busy: false, error: '', stores: [], pending: 0, confirmed: 0 },
  onShow() { if (s.requireUser()) { this.setData({ logged: true }); this.load(); } },
  async load() {
    if (!s.requireUser()) return;
    this.setData({ busy: true, error: '' });
    try {
      await s.current();
      const [l, requests, profile] = await Promise.all([m.lookups(true), s.api('/data/booking_requests'), s.api('/data/customers')]);
      this.setData({ stores: l.stores.slice(0, 2), name: profile[0] && profile[0].name, pending: requests.filter(x => x.status === '待核实').length, confirmed: requests.filter(x => x.status === '已确认' && x.contract_status === '预约中').length, logged: true });
    } catch (e) { this.setData({ error: e.message, logged: !!s.getUser() }); }
    finally { this.setData({ busy: false }); }
  },
  equipment() { getApp().globalData.bookingStore = null; getApp().globalData.selection = []; wx.navigateTo({ url: '/pages/booking/index' }); },
  orders() { wx.switchTab({ url: '/pages/orders/index' }); },
  stores() { wx.navigateTo({ url: '/pages/stores/index' }); },
  async onPullDownRefresh() { await this.load(); wx.stopPullDownRefresh(); }
});
