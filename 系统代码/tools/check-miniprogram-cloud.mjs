import {isIP} from 'node:net';
import {createRequire} from 'node:module';
import {writeFileSync} from 'node:fs';
import {fileURLToPath,pathToFileURL} from 'node:url';
import {resolve} from 'node:path';

export function verifyRegisteredAccount(record,appid){
 if(record&&record.appid===appid&&record.accountType==='sandbox')throw Error('当前AppID属于小程序测试号。请先注册小程序账号并核实正式AppID，再上传老师使用的体验版。');
 if(!record||record.appid!==appid||record.accountType!=='registered')throw Error('这个AppID尚未核实为正式注册的小程序账号，请先核对公众平台并更新账号记录。');
 return true;
}

export function publicServiceUrl(value){
 let url;try{url=new URL(value);}catch{throw Error('请填写完整的公网HTTPS后台地址。');}
 const host=url.hostname.replace(/^\[|\]$/g,'');
 if(url.protocol!=='https:'||url.username||url.password||url.search||url.hash||url.pathname!=='/'||url.port)throw Error('请使用标准443端口的HTTPS域名，不含/api、路径、账号或参数。');
 if(isIP(host)||!host.includes('.')||/(^|\.)(localhost|local|test|invalid)$/.test(host))throw Error('发布版本必须使用公网服务域名，不能使用本机地址、局域网地址或IP。');
 return url.origin;
}

export async function verifyCloudService(value,fetcher=fetch){
 const base=publicServiceUrl(value),checks=[];
 const request=async path=>fetcher(base+'/api'+path,{redirect:'error',signal:AbortSignal.timeout(15000)});
 const health=await request('/health');
 if(!health.ok)throw Error('公网后台健康检查失败：HTTP '+health.status);
 const system=await health.json();
 if(system.status!=='UP'||system.system!=='BSR')throw Error('该地址尚未接入BSR后台。');
 checks.push('公网HTTPS与BSR健康检查通过');
 const csrf=await request('/auth/csrf');
 if(!csrf.ok)throw Error('无法获取登录安全令牌：HTTP '+csrf.status);
 const token=await csrf.json(),cookies=csrf.headers.getSetCookie();
 if(!token.token||!cookies.some(x=>/^XSRF-TOKEN=/i.test(x)))throw Error('后台的登录令牌或Cookie被代理过滤，请修复后再上传。');
 checks.push('登录令牌与Cookie正常返回');
 const me=await request('/auth/me');
 if(me.status!==401)throw Error('匿名身份检查结果异常，请确认后台认证配置。');
 checks.push('未登录时仍受账户权限保护');
 return {base,checks};
}

export function applyCloudService(base){
 const configPath=fileURLToPath(new URL('../miniprogram/config.js',import.meta.url));
 const require=createRequire(import.meta.url);delete require.cache[require.resolve(configPath)];
 const config=require(configPath);config.productionBaseUrl=publicServiceUrl(base);
 writeFileSync(configPath,'// Development URLs are used only in development builds.\nmodule.exports = '+JSON.stringify(config,null,2)+';\n','utf8');
 return configPath;
}

if(process.argv[1]&&pathToFileURL(resolve(process.argv[1])).href===import.meta.url){
 const args=process.argv.slice(2),at=args.indexOf('--url');
 try{
  const config=JSON.parse(JSON.stringify(createRequire(import.meta.url)('../miniprogram/config.js')));
  const result=await verifyCloudService(at<0?config.productionBaseUrl:args[at+1]);
  if(args.includes('--apply'))applyCloudService(result.base);
  console.log(JSON.stringify({status:'passed',...result,configurationSaved:args.includes('--apply')},null,2));
 }catch(e){console.error('暂不能上传小程序开发版本：'+e.message);process.exitCode=1;}
}
