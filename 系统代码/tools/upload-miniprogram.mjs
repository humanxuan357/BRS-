import {existsSync,mkdirSync,readFileSync,writeFileSync} from 'node:fs';
import {resolve,join} from 'node:path';
import {fileURLToPath} from 'node:url';
import {spawnSync} from 'node:child_process';
import {createRequire} from 'node:module';
import {verifyCloudService,applyCloudService,verifyRegisteredAccount} from './check-miniprogram-cloud.mjs';

const args=process.argv.slice(2),option=(key,fallback)=>{const i=args.indexOf(key);return i<0?fallback:args[i+1];};
const root=fileURLToPath(new URL('../',import.meta.url)),project=join(root,'miniprogram');
try{
 const version=option('--version','1.0.0'),description=option('--desc','BSR滑雪装备预约：云端登录、日历选时与预约申请');
 if(!/^[A-Za-z0-9._-]{1,32}$/.test(version))throw Error('版本号只能包含字母、数字、点、下划线或连字符。');
 const manifest=JSON.parse(readFileSync(join(project,'project.config.json'),'utf8').replace(/^\uFEFF/,''));
 if(!/^wx[a-fA-F0-9]{16}$/.test(manifest.appid))throw Error('请先配置本人的有效小程序AppID。');
 const account=JSON.parse(readFileSync(join(root,'tools/miniprogram-account.json'),'utf8').replace(/^\uFEFF/,''));
 verifyRegisteredAccount(account,manifest.appid);
 const config=createRequire(import.meta.url)('../miniprogram/config.js');
 const result=await verifyCloudService(option('--url',config.productionBaseUrl));
 const devtools=resolve(option('--devtools','D:/微信web开发者工具'));
 const node=join(devtools,'node.exe'),cli=join(devtools,'cli.js');
 if(!existsSync(node)||!existsSync(cli))throw Error('未找到微信开发者工具，请使用--devtools指定安装目录。');
 applyCloudService(result.base);
 const out=join(root,'.local');mkdirSync(out,{recursive:true});
 const info=join(out,'wechat-upload-'+Date.now()+'.json');
 const uploaded=spawnSync(node,[cli,'upload','--project',project,'--version',version,'--desc',description,'--info-output',info,'--lang','zh'],{encoding:'utf8',windowsHide:true,maxBuffer:2*1024*1024});
 const output=(uploaded.stdout||'')+(uploaded.stderr||'');process.stdout.write(output);
 if(uploaded.error||uploaded.status!==0||/\[error\]|TypeError:|×/.test(output))throw Error('开发者工具未完成上传，请查看上方提示。');
 writeFileSync(join(out,'last-upload.local.json'),JSON.stringify({time:new Date().toISOString(),appid:manifest.appid,version,service:result.base,info:existsSync(info)?info:null,status:'uploaded-to-development'},null,2));
 console.log('开发版本已上传。正式版还需在微信公众平台完成基本信息、服务类目、隐私保护指引与备案，提交审核并在通过后发布；公开二维码应在发布后从平台下载。上传本身不等于正式发布。');
}catch(e){console.error(e.message);process.exitCode=1;}
