package com.bsr;
import java.util.*;
import java.math.*;
import org.springframework.stereotype.Service;
import org.springframework.security.crypto.password.PasswordEncoder;
@Service
public class CatalogService {
 private final Db db;private final Audit audit;private final PasswordEncoder encoder;
 public CatalogService(Db db,Audit audit,PasswordEncoder encoder){this.db=db;this.audit=audit;this.encoder=encoder;}
 private record Entity(String table,String key,List<String> fields){}
 private static Entity entity(String resource){return switch(resource){
  case "stores"->new Entity("store","store_id",List.of("store_name","address","phone","resort_area","is_main_store","peak_staff_base","offpeak_staff_base","open_time","close_time","status"));
  case "customers"->new Entity("customer","customer_id",List.of("name","email","phone","address","birth_year","height_cm","weight_kg","shoe_size","member_points","member_level","risk_flag","risk_note"));
  case "employees"->new Entity("employee","employee_id",List.of("employee_no","name","phone","email","address","role","home_store_id","position","hire_date","rotation_note","base_salary","status"));
  case "contractors"->new Entity("contractor","contractor_id",List.of("contractor_name","address","phone","email","current_hourly_rate","status"));
  case "suppliers"->new Entity("supplier","supplier_id",List.of("supplier_name","contact","phone","email","address","cooperation_status"));
  case "categories"->new Entity("equip_category","category_id",List.of("category_name","need_skill_flag","is_unique_item","safety_stock"));
  case "equipment"->new Entity("equipment","equipment_id",List.of("equipment_name","description","retail_price","daily_rate","storage_location","aging_alert"));
  case "slots"->new Entity("booking_capacity","slot_id",List.of("store_id","start_at","capacity"));
  default->throw new Problem(400,"此资源不支持直接维护，请使用业务操作");};}
 public List<Map<String,Object>> list(Actor a,String resource,String search,Long store){
  if(store!=null&&a.staff())a.store(store);String scope=store==null?"":store.toString();String where;List<Map<String,Object>> rows;
  switch(resource){
   case "booking_requests":{if(a.customerId()!=null)rows=db.list("SELECT r.application_id,r.application_no,r.store_id,r.customer_id,r.planned_start_at,r.planned_return_at,r.estimated_total,r.status,r.contract_id,t.status contract_status,r.review_note,r.created_at FROM booking_request r LEFT JOIN contract t ON r.contract_id=t.contract_id WHERE r.customer_id=? ORDER BY r.application_id DESC",a.customerId());else{a.requireStaff();String scopeSql=a.admin()?"":" WHERE r.store_id=?";String q="SELECT r.application_id,r.application_no,r.store_id,r.customer_id,c.name,r.planned_start_at,r.planned_return_at,r.estimated_total,r.status,r.contract_id,t.status contract_status,r.review_note,r.created_at FROM booking_request r JOIN customer c ON r.customer_id=c.customer_id LEFT JOIN contract t ON r.contract_id=t.contract_id"+scopeSql+" ORDER BY r.application_id DESC";rows=a.admin()?db.list(q):db.list(q,a.storeId());}break;}

   case "signings":{a.requireStaff();rows=a.admin()?db.list("SELECT o.offer_id,o.offer_no,o.store_id,o.customer_id,c.name,o.status,o.prepared_at,o.expires_at,o.contract_id FROM rental_offer o JOIN customer c ON o.customer_id=c.customer_id ORDER BY o.offer_id DESC"):db.list("SELECT o.offer_id,o.offer_no,o.store_id,o.customer_id,c.name,o.status,o.prepared_at,o.expires_at,o.contract_id FROM rental_offer o JOIN customer c ON o.customer_id=c.customer_id WHERE o.store_id=? ORDER BY o.offer_id DESC",a.storeId());break;}
   case "stores":return db.list("SELECT * FROM store ORDER BY store_id");
   case "skills":return db.list("SELECT * FROM skill_level ORDER BY sort_order");
   case "categories":return db.list("SELECT * FROM equip_category ORDER BY category_id");
   case "equipment":{
    if(a.staff()&&!a.admin())store=a.storeId();String columns=a.staff()?"*":"equipment_id,equipment_name,description,category_id,skill_id,daily_rate,current_store_id,status,lock_flag";where=store==null?"1=1":"current_store_id="+store;
    if(!a.staff())where+=" AND status='可租' AND lock_flag=0 AND in_transfer_id IS NULL AND (scrap_status IS NULL OR scrap_status<>'待审批')";rows=db.list("SELECT "+columns+" FROM equipment WHERE "+where+" ORDER BY equipment_id");break;
   }
   case "customers":{if(a.customerId()!=null)return db.list("SELECT * FROM customer WHERE customer_id=?",a.customerId());a.requireStaff();rows=a.admin()?db.list("SELECT * FROM customer WHERE status='正常' ORDER BY customer_id DESC"):db.list("SELECT DISTINCT c.* FROM customer c LEFT JOIN contract t ON c.customer_id=t.customer_id WHERE (t.store_id=? OR c.created_store_id=?) AND c.status='正常' ORDER BY c.customer_id DESC",a.storeId(),a.storeId());break;}
   case "employees":{a.requireStaff();String cols=a.manager()?"*":"employee_id,name,home_store_id,role,position,status";rows=a.admin()?db.list("SELECT "+cols+" FROM employee ORDER BY employee_id"):db.list("SELECT "+cols+" FROM employee WHERE home_store_id=? ORDER BY employee_id",a.storeId());break;}
   case "suppliers":{a.requireStaff();rows=db.list("SELECT * FROM supplier ORDER BY supplier_id");break;}
   case "contractors":{a.requireStaff();rows=db.list("SELECT * FROM contractor ORDER BY contractor_id");break;}
   case "contracts":{if(a.customerId()!=null)rows=db.list("SELECT c.*,u.name FROM contract c JOIN customer u ON c.customer_id=u.customer_id WHERE c.customer_id=? ORDER BY c.contract_id DESC",a.customerId());else{a.requireStaff();rows=a.admin()&&store==null?db.list("SELECT c.*,u.name FROM contract c JOIN customer u ON c.customer_id=u.customer_id ORDER BY c.contract_id DESC"):db.list("SELECT c.*,u.name FROM contract c JOIN customer u ON c.customer_id=u.customer_id WHERE c.store_id=? ORDER BY c.contract_id DESC",a.admin()?store:a.storeId());}break;}
   case "slots":{if(a.staff()&&!a.admin())store=a.storeId();rows=store==null?db.list("SELECT * FROM booking_capacity WHERE start_at>=CURRENT_DATE ORDER BY start_at"):db.list("SELECT * FROM booking_capacity WHERE store_id=? AND start_at>=CURRENT_DATE ORDER BY start_at",store);break;}
   case "maintenance":{if(a.contractorId()!=null)rows=db.list("SELECT * FROM maint_order WHERE contractor_id=? ORDER BY mo_id DESC",a.contractorId());else{a.requireStaff();rows=a.admin()&&store==null?db.list("SELECT * FROM maint_order ORDER BY mo_id DESC"):db.list("SELECT * FROM maint_order WHERE store_id=? ORDER BY mo_id DESC",a.admin()?store:a.storeId());}break;}
   case "purchases":{a.requireStaff();rows=a.admin()&&store==null?db.list("SELECT * FROM purchase_order ORDER BY po_id DESC"):db.list("SELECT * FROM purchase_order WHERE store_id=? ORDER BY po_id DESC",a.admin()?store:a.storeId());break;}
   case "transfers":{a.requireStaff();rows=a.admin()&&store==null?db.list("SELECT * FROM transfer ORDER BY transfer_id DESC"):db.list("SELECT * FROM transfer WHERE from_store_id=? OR to_store_id=? ORDER BY transfer_id DESC",a.admin()?store:a.storeId(),a.admin()?store:a.storeId());break;}
   case "stocktakes":{a.requireStaff();rows=a.admin()&&store==null?db.list("SELECT * FROM stocktake ORDER BY stocktake_id DESC"):db.list("SELECT * FROM stocktake WHERE store_id=? ORDER BY stocktake_id DESC",a.admin()?store:a.storeId());break;}
   case "shifts":{a.requireStaff();rows=a.admin()?db.list("SELECT s.*,e.name FROM shift s JOIN employee e ON s.employee_id=e.employee_id ORDER BY shift_date DESC"):a.manager()?db.list("SELECT s.*,e.name FROM shift s JOIN employee e ON s.employee_id=e.employee_id WHERE s.store_id=? ORDER BY shift_date DESC",a.storeId()):db.list("SELECT s.*,e.name FROM shift s JOIN employee e ON s.employee_id=e.employee_id WHERE s.employee_id=? ORDER BY shift_date DESC",a.employeeId());break;}
   case "requests":{a.requireStaff();rows=a.admin()?db.list("SELECT * FROM shift_request ORDER BY request_id DESC"):a.manager()?db.list("SELECT r.* FROM shift_request r JOIN shift s ON r.shift_id=s.shift_id WHERE s.store_id=? ORDER BY request_id DESC",a.storeId()):db.list("SELECT * FROM shift_request WHERE applicant_id=? ORDER BY request_id DESC",a.employeeId());break;}
   case "payments":{a.requireStaff();rows=a.admin()&&store==null?db.list("SELECT * FROM payment ORDER BY payment_id DESC"):db.list("SELECT * FROM payment WHERE store_id=? ORDER BY payment_id DESC",a.admin()?store:a.storeId());break;}
   case "compensations":{a.requireStaff();rows=a.admin()?db.list("SELECT * FROM compensation ORDER BY comp_id DESC"):db.list("SELECT c.* FROM compensation c JOIN contract_item i ON c.item_id=i.item_id WHERE i.return_store_id=? ORDER BY c.comp_id DESC",a.storeId());break;}
   case "salaries":{a.requireManager();rows=a.admin()?db.list("SELECT r.*,e.name FROM salary_result r JOIN employee e ON r.employee_id=e.employee_id ORDER BY result_id DESC"):db.list("SELECT r.*,e.name FROM salary_result r JOIN employee e ON r.employee_id=e.employee_id WHERE e.home_store_id=? ORDER BY result_id DESC",a.storeId());break;}
   case "closes":{a.requireManager();rows=a.admin()?db.list("SELECT * FROM period_close ORDER BY close_id DESC"):db.list("SELECT * FROM period_close WHERE store_id=? ORDER BY close_id DESC",a.storeId());break;}
   case "rules":{a.requireAdmin();rows=db.list("SELECT * FROM business_rule ORDER BY rule_key");break;}
   case "audit":{a.requireAdmin();rows=db.list("SELECT * FROM audit_log ORDER BY log_id DESC LIMIT 1000");break;}
   case "accounts":{a.requireAdmin();rows=db.list("SELECT principal_id,login_name,employee_id,customer_id,contractor_id,enabled FROM principal ORDER BY principal_id");break;}
   default:throw new Problem(404,"资源不存在");
  }
  if(search!=null&&!search.isBlank())rows=rows.stream().filter(r->r.values().stream().anyMatch(v->v!=null&&v.toString().toLowerCase(Locale.ROOT).contains(search.toLowerCase(Locale.ROOT)))).toList();
  if(resource.equals("customers"))audit.log(a,"customer",null,"查询",null,Map.of("count",rows.size()));return rows;
 }
 public long save(Actor a,Map<String,Object>b){a.requireStaff();String resource=Input.need(b,"resource");Entity e=entity(resource);Long id=Input.optionalId(b,"id");
  if(List.of("stores","employees","contractors","categories").contains(resource))a.requireAdmin();else if(!resource.equals("customers"))a.requireManager();
  if(resource.equals("equipment"))Problem.require(id!=null,"新设备必须通过采购验收入库");if(resource.equals("slots"))a.store(Input.num(b,"store_id"));
  Map<String,Object>before=id==null?null:db.one("SELECT * FROM "+e.table+" WHERE "+e.key+"=? FOR UPDATE",id);
  if(resource.equals("equipment"))a.store(Db.id(before,"current_store_id"));if(resource.equals("slots")&&before!=null){a.store(Db.id(before,"store_id"));Problem.require(Input.num(b,"capacity")>=Db.id(before,"reserved"),"名额上限不能小于已预约人数");Problem.require(Db.id(before,"reserved")==0||Input.text(b,"start_at").replace('T',' ').equals(before.get("start_at").toString()),"已有预约的时段不能更改到店时间");}
  if(resource.equals("customers")){if(before!=null&&!a.admin()&&(before.get("created_store_id")==null||Db.id(before,"created_store_id")!=a.storeId()))Problem.require(db.maybe("SELECT contract_id FROM contract WHERE customer_id=? AND store_id=?",id,a.storeId())!=null,"超出客户档案维护范围");Problem.require(Input.need(b,"email").matches("[^\\s@]+@[^\\s@]+\\.[^\\s@]+"),"邮箱格式错误");}
  if(resource.equals("employees")){Problem.require(List.of("前台员工","门店店长","总部管理员").contains(Input.need(b,"role")),"员工角色无效");if(id!=null&&Objects.equals(a.employeeId(),id))Problem.require(Objects.equals(before.get("role"),b.get("role"))&&"在职".equals(b.get("status")),"不能自行改变角色或停用本人");}
  for(String k:List.of("daily_rate","retail_price","base_salary","current_hourly_rate"))if(b.containsKey(k))Input.money(b,k);
  if(resource.equals("categories")&&id!=null){Problem.require(Input.num(b,"safety_stock")>=0,"库存阈值不能为负");if(Input.num(b,"need_skill_flag")==0)Problem.require(db.maybe("SELECT equipment_id FROM equipment WHERE category_id=? AND skill_id IS NOT NULL",id)==null,"已有绑定技能等级的装备，不能更改为配件类别");}
  if(resource.equals("employees")&&id==null&&Input.text(b,"employee_no").isBlank())b.put("employee_no",Input.no("EMP"));
  List<String> fields=e.fields.stream().filter(b::containsKey).toList();Problem.require(!fields.isEmpty(),"没有可保存字段");List<Object> values=new ArrayList<>();for(String f:fields){Object v=b.get(f);if(v instanceof String s&&s.isBlank())v=null;values.add(v);}
  if(id==null&&resource.equals("customers")){fields=new ArrayList<>(fields);fields.add("created_store_id");values.add(a.storeId());}
  if(id==null){id=db.insert("INSERT INTO "+e.table+"("+String.join(",",fields)+") VALUES("+String.join(",",Collections.nCopies(fields.size(),"?"))+")",values.toArray());}else{values.add(id);db.exec("UPDATE "+e.table+" SET "+String.join(",",fields.stream().map(f->f+"=?").toList())+" WHERE "+e.key+"=?",values.toArray());}
  audit.log(a,e.table,id,resource.equals("contractors")?"维护费率档案":"维护档案",before,b);return id;
 }
 public long account(Actor a,Map<String,Object>b){a.requireAdmin();Long id=Input.optionalId(b,"principal_id");String password=Input.text(b,"password");if(id==null||!password.isBlank())Problem.require(password.length()>=12&&password.length()<=72,"密码应为 12–72 位");
  if(id==null){Long employee=Input.optionalId(b,"employee_id"),customer=Input.optionalId(b,"customer_id"),contractor=Input.optionalId(b,"contractor_id");Problem.require((employee==null?0:1)+(customer==null?0:1)+(contractor==null?0:1)==1,"账户须且仅能绑定一种身份");id=db.insert("INSERT INTO principal(login_name,password_hash,employee_id,customer_id,contractor_id) VALUES(?,?,?,?,?)",Input.need(b,"login_name"),encoder.encode(password),employee,customer,contractor);}else{Problem.require(id!=a.principalId(),"不能在此停用或重设本人账户");db.exec("UPDATE principal SET enabled=? WHERE principal_id=?",Input.num(b,"enabled"),id);if(!password.isBlank())db.exec("UPDATE principal SET password_hash=? WHERE principal_id=?",encoder.encode(password),id);}
  audit.log(a,"principal",id,"账户授权",null,Map.of("principal_id",id,"login_name",Input.text(b,"login_name")));return id;
 }
 public long merge(Actor a,Map<String,Object>b){a.requireManager();Problem.require(Input.yes(b,"verified"),"请核实两份档案确为同一人");long from=Input.num(b,"from_customer_id"),to=Input.num(b,"to_customer_id");Problem.require(from!=to,"源与目标档案不能相同");var first=db.one("SELECT * FROM customer WHERE customer_id=? FOR UPDATE",Math.min(from,to));var second=db.one("SELECT * FROM customer WHERE customer_id=? FOR UPDATE",Math.max(from,to));if(!a.admin())for(long id:List.of(from,to))Problem.require(db.maybe("SELECT contract_id FROM contract WHERE customer_id=? AND store_id<>?",id,a.storeId())==null,"跨店档案合并需要总部权限");
  Problem.require(db.maybe("SELECT principal_id FROM principal WHERE customer_id=?",from)==null,"源档案已有登录账户，需总部先核对账户身份，禁止直接合并");Problem.require("正常".equals(first.get("status"))&&"正常".equals(second.get("status")),"仅正常档案可合并");db.exec("UPDATE contract SET customer_id=? WHERE customer_id=?",to,from);db.exec("UPDATE compensation SET customer_id=? WHERE customer_id=?",to,from);long points=Db.id(db.one("SELECT member_points FROM customer WHERE customer_id=?",from),"member_points");db.exec("UPDATE customer SET member_points=member_points+? WHERE customer_id=?",points,to);db.exec("UPDATE customer SET status='已合并',merged_to_customer_id=?,member_points=0 WHERE customer_id=?",to,from);audit.log(a,"customer",from,"核实合并",List.of(first,second),b);return to;
 }
}
