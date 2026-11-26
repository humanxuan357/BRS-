const s = require('../../utils/session'), m = require('../../utils/model');
Page({
  data: { logged: false, profile: null, drafts: [], development: s.localDevelopment, base: '', error: '', loggingOut: false },
  async onShow() {
    if (!s.requireUser()) return;
    this.setData({ logged: true, error: '' });
    try {
      this.setData({ base: s.base() });
      await s.current();
      const rows = await s.api('/data/customers');
      this.setData({ profile: rows[0] || {}, drafts: m.drafts() });
    } catch (e) { this.setData({ error: e.message, logged: !!s.getUser() }); }
  },
  orders() { wx.switchTab({ url: '/pages/orders/index' }); },
  stores() { wx.navigateTo({ url: '/pages/stores/index' }); },
  draft(e) { wx.navigateTo({ url: '/pages/booking/index?draft=' + e.currentTarget.dataset.id }); },
  async logout() {
    if (this.data.loggingOut) return;
    const ok = await new Promise(resolve => wx.showModal({ title: '退出顾客账号', content: '退出后会清理本机预约草稿。提交结果待核对时，请先查看我的订单。', success: r => resolve(r.confirm), fail: () => resolve(false) }));
    if (!ok) return;
    this.setData({ loggingOut: true });
    try { await s.logout(); }
    catch (e) { m.error(e); }
    finally { this.setData({ logged: false, profile: null, drafts: [], loggingOut: false }); s.goLogin(); }
  },
  async settings() {
    const result = await new Promise(resolve => wx.showModal({ title: '本机联调服务地址', editable: true, placeholderText: 'http://127.0.0.1:8088', content: this.data.base, success: resolve, fail: () => resolve({ confirm: false }) }));
    if (!result.confirm) return;
    try { s.setBase(result.content); wx.showToast({ title: '已切换，请重新登录', icon: 'none' }); s.goLogin(); }
    catch (e) { m.error(e); }
  },
  privacy() { wx.showModal({ title: '资料使用说明', content: 'BSR仅使用你主动填写的邮箱、姓名和联系资料办理顾客登录、预约核实和租赁服务，联系电话可选填。本版本不读取微信头像、手机号、相册或定位；复制门店地址和拨打门店电话仅在你点击时执行。如需查询、更正或删除个人资料，请联系19313008856@163.com。', showCancel: false }); }
});
