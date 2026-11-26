const config = require('../config');
let user=null,cookies={},csrf='',pendingToken=null,redirecting=false,env='release';
try{env=wx.getAccountInfoSync().miniProgram.envVersion;}catch(e){env='release';}
const development=env==='develop';
const cloudConfig=config.cloudHosting||{};
const usingCloud=cloudConfig.enabled&&(!development||cloudConfig.useInDevelopment);
const localDevelopment=development&&!usingCloud;
let initializedCloud='';
let simulator=true;
if(development){try{const info=wx.getDeviceInfo?wx.getDeviceInfo():wx.getSystemInfoSync();simulator=info.platform==='devtools';}catch(e){}}
function loopback(url){return /^https?:\/\/(localhost|127\.[\d.]+|\[::1\])(?=[:/]|$)/i.test(url);}
function cloudTarget(){
 if(!usingCloud)return null;
 const environmentId=String(cloudConfig.environmentId||''),serviceName=String(cloudConfig.serviceName||'');
 if(!/^[a-z][a-z0-9-]{2,89}$/.test(environmentId)||!/^[a-z][a-z0-9-]{0,19}$/.test(serviceName))throw Error('云端服务配置尚未完成，请联系门店');
 return {environmentId,serviceName};
}

function base(){
 const target=cloudTarget();if(target)return 'cloudrun://'+target.environmentId+'/'+target.serviceName;
 let candidate=config.productionBaseUrl;
 if(development){const custom=wx.getStorageSync('bsr_dev_base');candidate=custom&&(!loopback(custom)||simulator)?custom:(simulator?config.developmentBaseUrl:config.developmentLanBaseUrl);}
 const url=String(candidate||'').replace(/\/+$/,'');
 if(development&&!simulator&&(!url||loopback(url)))throw Error('手机无法连接电脑的127.0.0.1。请在电脑运行“05_网页/手机调试.cmd”，连接同一Wi-Fi后重新编译扫码。');
 if(!url)throw Error('尚未配置小程序服务地址，请联系门店');
 if(!development&&(!/^https:\/\//.test(url)||/^https:\/\/(localhost|\d+\.\d+\.\d+\.\d+)(:|\/|$)/.test(url)))throw Error('正式版本需要合法的 HTTPS 服务域名');
 return url;
}
function key(){return 'bsr_session:'+base();}
function persist(){wx.setStorageSync(key(),{user,cookies});}
function restore(){try{const saved=wx.getStorageSync(key());user=saved.user||null;cookies=saved.cookies||{};}catch(e){user=null;cookies={};}}
function clear(purgeDrafts=false){const old=user;try{wx.removeStorageSync(key());if(purgeDrafts&&old)wx.removeStorageSync('bsr_drafts:'+base()+':'+old.customer_id);}catch(e){}user=null;cookies={};csrf='';try{getApp().globalData.selection=[];getApp().globalData.lookups=null;}catch(e){}}
function absorb(res){
 let lines=res.cookies||[];
 if(!lines.length){const h=res.header||{},name=Object.keys(h).find(k=>k.toLowerCase()==='set-cookie');const raw=name&&h[name];if(raw)lines=Array.isArray(raw)?raw:String(raw).split(/,(?=\s*[^;,=\s]+=)/);}
 lines.forEach(line=>{const first=String(line).split(';')[0],at=first.indexOf('=');if(at<0)return;const name=first.slice(0,at).trim(),value=first.slice(at+1);if(value&&!/max-age=0(?:;|$)/i.test(line))cookies[name]=value;else delete cookies[name];});
 persist();
}
function connectionError(detail){
 const cause=String(detail&&detail.errMsg||'request:fail');
 let message=usingCloud?'服务暂时无法连接，请稍后重试':'连接失败，请检查网络后重试';
 if(/url not in domain list|domain.*(list|invalid)|不在.*合法域名/i.test(cause))message='本机调试尚未允许服务地址，请在开发者工具“详情 → 本地设置”开启“不校验合法域名”后重新编译';
 else if(/timeout|timed out/i.test(cause))message='服务响应超时，请稍后重试';
 else if(/ssl|certificate/i.test(cause))message='服务的安全连接不可用，请联系门店';
 else if(development&&!usingCloud)message='无法连接本机服务，请先运行“05_网页”中的“打开顾客小程序.cmd”后重试';
 if(development){wx.setStorageSync('bsr_last_network_error',{time:new Date().toISOString(),base:base(),cause});console.error('[BSR network]',cause);message+='（'+cause+'）';}
 const e=Error(message);e.uncertain=true;e.network=true;return e;
}
function raw(path,body,requestId){return new Promise((resolve,reject)=>{
 let target,url;try{target=cloudTarget();if(!target)url=base()+'/api'+path;}catch(e){reject(e);return;}
 const options={method:body===undefined?'GET':'POST',data:body,timeout:target?60000:15000,header:{'content-type':'application/json',Cookie:Object.keys(cookies).map(k=>k+'='+cookies[k]).join('; '),...(body===undefined?{}:{'X-XSRF-TOKEN':csrf}),...(requestId?{'X-Request-Id':requestId}:{})},success(res){absorb(res);if(res.statusCode>=200&&res.statusCode<300){resolve(res.statusCode===204?null:res.data);return;}const e=Error((res.data&&res.data.message)||'服务暂时不可用');e.status=res.statusCode;e.uncertain=res.statusCode>=500;if(e.status===401){clear();if(!path.startsWith('/auth/'))goLogin();}reject(e);},fail(detail){reject(connectionError(detail));}};
 try{
  if(target){
   if(!wx.cloud||typeof wx.cloud.callContainer!=='function'||typeof wx.cloud.init!=='function')throw Error('当前微信版本不支持云端服务，请升级微信');
   if(initializedCloud!==target.environmentId){wx.cloud.init({env:target.environmentId,traceUser:false});initializedCloud=target.environmentId;}
   wx.cloud.callContainer({...options,config:{env:target.environmentId},path:'/api'+path,header:{...options.header,'X-WX-SERVICE':target.serviceName}});
  }else wx.request({...options,url});
 }catch(e){reject(connectionError({errMsg:e.errMsg||e.message||String(e)}));}
 });}
function token(){if(!pendingToken)pendingToken=raw('/auth/csrf').then(r=>{csrf=r.token;}).finally(()=>{pendingToken=null;});return pendingToken;}
async function api(path,body,id){if(body!==undefined&&!csrf)await token();return raw(path,body,id);}
async function login(email,password){await token();const me=await api('/auth/login',{login_name:email.trim().toLowerCase(),password});if(!me.customer_id){await api('/auth/logout',{});clear();throw Error('请使用顾客邮箱登录，员工请使用门店工作台');}user=me;persist();csrf='';await token();return me;}
async function current(){try{const me=await api('/auth/me');if(!me.customer_id){clear();goLogin();throw Error('请使用顾客账号登录');}user=me;persist();return me;}catch(e){if(e.status===401)goLogin();throw e;}}
async function logout(){try{await api('/auth/logout',{});}finally{clear(true);}}
function goLogin(){const pages=getCurrentPages();if(redirecting||(pages.length&&pages[pages.length-1].route==='pages/login/index'))return;redirecting=true;wx.reLaunch({url:'/pages/login/index',complete(){redirecting=false;}});}
function requireUser(){if(user)return true;goLogin();return false;}
function setBase(url){if(!development)throw Error('当前版本不可修改服务地址');if(usingCloud)throw Error('当前开发版本已连接云服务，请先关闭云端开发模式再切换本机服务');const parsed=String(url||'').trim().replace(/\/+$/,'');if(!/^https?:\/\/[^\s?#]+$/.test(parsed)||parsed.endsWith('/api'))throw Error('请填写 http(s) 服务地址，不含 /api、参数或空格');clear();wx.setStorageSync('bsr_dev_base',parsed);restore();}
function id(){return 'mp-'+Date.now().toString(36)+'-'+Array.from({length:24},()=>Math.floor(Math.random()*16).toString(16)).join('');}
module.exports={api,token,login,current,logout,restore,goLogin,requireUser,getUser:()=>user,base,setBase,development,localDevelopment,id};
