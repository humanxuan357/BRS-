const s = require('../../utils/session'), m = require('../../utils/model');
Page({
  data: { busy: false, error: '', stores: [], storeIndex: 0, categories: ['全部类别'], categoryIndex: 0, search: '', equipment: [], shown: [] },
  onShow() { if (s.requireUser()) this.load(); },
  async load() {
    this.setData({ busy: true, error: '' });
    try {
      this.lists = await m.lookups(true);
      const stores = this.lists.stores.filter(x => x.status === '营业中');
      const preferred = getApp().globalData.bookingStore;
      let index = preferred ? Math.max(0, stores.findIndex(x => Number(x.store_id) === Number(preferred))) : this.data.storeIndex;
      index = Math.min(index, Math.max(0, stores.length - 1));
      this.setData({ stores, storeIndex: index, categories: ['全部类别', ...this.lists.categories.map(x => x.category_name)], equipment: m.equipment(this.lists) }); this.filter();
    } catch (e) { this.setData({ error: e.message }); }
    finally { this.setData({ busy: false }); }
  },
  filter() {
    const store = this.data.stores[this.data.storeIndex], category = this.data.categoryIndex ? this.lists.categories[this.data.categoryIndex - 1] : null;
    this.setData({ shown: this.data.equipment.filter(e => (!store || Number(e.current_store_id) === Number(store.store_id)) && (!category || Number(e.category_id) === Number(category.category_id)) && (!this.data.search || e.equipment_name.includes(this.data.search) || String(e.equipment_id).includes(this.data.search))) });
  },
  store(e) { this.setData({ storeIndex: Number(e.detail.value) }); this.filter(); },
  category(e) { this.setData({ categoryIndex: Number(e.detail.value) }); this.filter(); },
  search(e) { this.setData({ search: e.detail.value }); this.filter(); },
  book() {
    const store = this.data.stores[this.data.storeIndex];
    getApp().globalData.bookingStore = store ? store.store_id : null; getApp().globalData.selection = [];
    wx.navigateTo({ url: '/pages/booking/index' });
  },
  async onPullDownRefresh() { await this.load(); wx.stopPullDownRefresh(); }
});
