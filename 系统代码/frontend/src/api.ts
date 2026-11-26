export type Row = Record<string, any>;
let csrf='';
export async function token(){const r=await fetch('/api/auth/csrf',{credentials:'same-origin'});csrf=(await r.json()).token;}
export async function api(path:string,body?:any,requestId?:string):Promise<any>{
 if(body!==undefined&&!csrf)await token();
 const form=body instanceof FormData;
 const response=await fetch('/api'+path,{method:body===undefined?'GET':'POST',credentials:'same-origin',headers:{...(body===undefined||form?{}:{'Content-Type':'application/json'}),...(body===undefined?{}:{'X-XSRF-TOKEN':csrf}),...(requestId?{'X-Request-Id':requestId}:{})},...(body===undefined?{}:{body:form?body:JSON.stringify(body)})});
 if(!response.ok){const result=await response.json().catch(()=>({message:'服务暂时不可用'}));throw new Error(result.message||'请求失败');}
 return response.status===204?null:response.json();
}
export const command=(action:string,body:Row,id:string=crypto.randomUUID())=>api('/commands/'+action,body,id);
export function download(path:string){const a=document.createElement('a');a.href='/api'+path;a.download='';a.click();}
