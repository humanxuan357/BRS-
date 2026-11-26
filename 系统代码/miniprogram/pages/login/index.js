const s = require('../../utils/session');

Page({
  data: { register: false, email: '', password: '', name: '', phone: '', busy: false, checking: false, error: '', agreed: false, development: s.localDevelopment },
  async onLoad() { await this.checkConnection(); },
  async checkConnection() {
    this.setData({ checking: true, error: '' });
    try {
      await s.api('/health');
      if (s.getUser()) {
        await s.current();
        wx.reLaunch({ url: '/pages/home/index' });
      }
    } catch (e) {
      this.setData({ error: e.status === 401 ? '登录已过期，请重新登录' : e.message });
    } finally { this.setData({ checking: false }); }
  },
  field(e) { this.setData({ [e.currentTarget.dataset.key]: e.detail.value, error: '' }); },
  switchMode() { if (!this.data.busy && !this.data.checking) this.setData({ register: !this.data.register, password: '', error: '' }); },
  agreement(e) { this.setData({ agreed: e.detail.value.includes('yes') }); },
  async submit() {
    if (this.data.busy || this.data.checking) return;
    const { email, password, name, phone, register, agreed } = this.data;
    if (!email.trim() || !password) { this.setData({ error: '请填写邮箱和密码' }); return; }
    if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email.trim())) { this.setData({ error: '请填写有效的邮箱地址' }); return; }
    if (register && (password.length < 12 || password.length > 72)) { this.setData({ error: '密码长度应为12–72位' }); return; }
    if (register && (!name.trim() || !agreed)) { this.setData({ error: '请填写姓名并确认资料使用说明' }); return; }
    this.setData({ busy: true, error: '' });
    try {
      if (register) {
        await s.api('/auth/register', { name: name.trim(), email: email.trim(), phone: phone.trim(), password });
        this.setData({ register: false });
        wx.showToast({ title: '账户已创建', icon: 'success' });
      }
      await s.login(email, password);
      this.setData({ password: '' });
      wx.reLaunch({ url: '/pages/home/index' });
    } catch (e) { this.setData({ error: e.status === 409 && register && /记录冲突或约束校验失败/.test(e.message) ? '该邮箱已注册，请切换登录或更换邮箱。如果上次注册时网络中断，可直接尝试登录。' : e.message }); }
    finally { this.setData({ busy: false }); }
  },
  async settings() {
    if (this.data.busy || this.data.checking) return;
    let base = ''; try { base = s.base(); } catch (e) {}
    const result = await new Promise(resolve => wx.showModal({ title: '本机联调服务地址', editable: true, placeholderText: 'http://127.0.0.1:8088', content: base, success: resolve, fail: () => resolve({ confirm: false }) }));
    if (!result.confirm) return;
    try { s.setBase(result.content); this.setData({ password: '', error: '' }); wx.showToast({ title: '服务地址已更新', icon: 'none' }); }
    catch (e) { this.setData({ error: e.message }); }
  },
  privacy() { wx.showModal({ title: '资料使用说明', content: '邮箱用于顾客登录和身份识别，姓名、联系电话用于门店核实预约及租赁服务。联系电话可选填，资料仅供相关业务人员按权限处理。当前版本不读取微信手机号、头像或定位。如需查询、更正或删除个人资料，请联系19313008856@163.com。', showCancel: false }); }
});
