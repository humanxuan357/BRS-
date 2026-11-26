package com.bsr;
import java.math.*;
import java.util.*;
import org.springframework.stereotype.Service;
@Service
public class LedgerService {
 private final Db db;private final Audit audit;
 public LedgerService(Db db,Audit audit){this.db=db;this.audit=audit;}
 public BigDecimal deposit(long contract){return Input.decimal(db.one("SELECT COALESCE(SUM(CASE WHEN flow_direction='收入' THEN amount ELSE -amount END),0) n FROM payment WHERE contract_id=? AND biz_category IN ('押金收','押金退')",contract).get("n"))
  .subtract(Input.decimal(db.one("SELECT COALESCE(SUM(deposit_offset),0) n FROM compensation WHERE contract_id=?",contract).get("n")));}
 public BigDecimal rentalPaid(long id){return Input.decimal(db.one("SELECT COALESCE(SUM(CASE WHEN flow_direction='收入' THEN amount ELSE -amount END),0) n FROM payment WHERE contract_id=? AND source_type='租赁合同' AND biz_category NOT IN ('押金收','押金退')",id).get("n"));}
 public Map<String,Object> balances(long id){var c=db.one("SELECT * FROM contract WHERE contract_id=?",id);BigDecimal due=Input.decimal(c.get("total_amount")).add(Input.decimal(db.one("SELECT COALESCE(SUM(overdue_amount),0) n FROM contract_item WHERE contract_id=?",id).get("n")));
  return Map.of("deposit_balance",deposit(id),"rental_due",due,"rental_paid",rentalPaid(id),"rental_outstanding",due.subtract(rentalPaid(id)),"billing_pending",db.one("SELECT COUNT(*) n FROM contract_item WHERE contract_id=? AND overdue_amount IS NULL",id).get("n"),"compensation_due",db.one("SELECT COALESCE(SUM(assessed_amount-actual_amount-deposit_offset),0) n FROM compensation WHERE contract_id=?",id).get("n"));}
 public long record(Actor a,Map<String,Object>b){a.requireStaff();Problem.require(Input.yes(b,"verified"),"请先确认实际款项已核实");
  long store=Input.num(b,"store_id");a.store(store);String type=Input.need(b,"source_type"),cat=Input.need(b,"biz_category");long source=Input.num(b,"source_id");BigDecimal amount=Input.money(b,"amount");Problem.require(amount.signum()>0,"金额必须大于零");
  Long contract=null;String direction;int revenue;Map<String,Object> comp=null;
  switch(type){
   case "租赁合同"->{var c=db.one("SELECT * FROM contract WHERE contract_id=? FOR UPDATE",source);contract=source;Problem.require(!"已完成".equals(c.get("status")),"已完成合同不能直接追加收退款，请先核查更正影响");
    if(!a.admin()&&!Objects.equals(a.storeId(),Db.id(c,"store_id")))Problem.require(db.maybe("SELECT item_id FROM contract_item WHERE contract_id=? AND return_store_id=?",source,store)!=null,"异店仅可处理已由本店受理归还的合同款项");
    Problem.require(List.of("租金","差价","退款","押金收","押金退","逾期费").contains(cat),"合同流水类别不合法");
    direction=List.of("退款","押金退").contains(cat)?"支出":"收入";revenue=cat.startsWith("押金")?0:1;
    if(cat.equals("押金退"))Problem.require(amount.compareTo(deposit(source))<=0,"实退押金超过可用余额");
    if(cat.equals("押金收"))Problem.require(amount.add(deposit(source)).compareTo(Input.decimal(c.get("deposit_amount")))<=0,"实收押金超过约定押金");
    if(List.of("租金","差价","逾期费").contains(cat)){BigDecimal due=Input.decimal(c.get("total_amount")).add(Input.decimal(db.one("SELECT COALESCE(SUM(overdue_amount),0) n FROM contract_item WHERE contract_id=?",source).get("n")));Problem.require(rentalPaid(source).add(amount).compareTo(due)<=0,"收款超过合同尚欠租金及已核定逾期费用");}
   }
   case "赔偿单"->{comp=db.one("SELECT * FROM compensation WHERE comp_id=? FOR UPDATE",source);contract=Db.id(comp,"contract_id");db.one("SELECT contract_id FROM contract WHERE contract_id=? FOR UPDATE",contract);
    var item=db.one("SELECT return_store_id FROM contract_item WHERE item_id=?",comp.get("item_id"));a.store(Db.id(item,"return_store_id"));Problem.require(cat.equals("赔偿金"),"赔偿单仅可登记赔偿金");
    Problem.require(amount.compareTo(Input.decimal(comp.get("assessed_amount")).subtract(Input.decimal(comp.get("actual_amount"))).subtract(Input.decimal(comp.get("deposit_offset"))))<=0,"实赔金额超过待赔金额");direction="收入";revenue=1;
   }
   case "采购订单"->{a.requireManager();var p=db.one("SELECT * FROM purchase_order WHERE po_id=? FOR UPDATE",source);a.store(Db.id(p,"store_id"));Problem.require(store==Db.id(p,"store_id"),"采购付款门店不匹配");Problem.require(cat.equals("采购支出"),"采购单仅可登记采购支出");direction="支出";revenue=0;
    BigDecimal paid=Input.decimal(db.one("SELECT COALESCE(SUM(CASE WHEN flow_direction='支出' THEN amount ELSE -amount END),0) n FROM payment WHERE source_type='采购订单' AND source_id=?",source).get("n"));Problem.require(paid.add(amount).compareTo(Input.decimal(p.get("total_amount")))<=0,"付款超过采购金额");
   }
   case "维修单"->{a.requireManager();var m=db.one("SELECT * FROM maint_order WHERE mo_id=? FOR UPDATE",source);a.store(Db.id(m,"store_id"));Problem.require(store==Db.id(m,"store_id"),"维修付款门店不匹配");Problem.require(m.get("accept_time")!=null&&cat.equals("维修费"),"维修需验收通过后登记维修费");direction="支出";revenue=0;
    BigDecimal due=Input.decimal(m.get("repair_fee")).add(Input.decimal(db.one("SELECT COALESCE(SUM(amount),0) n FROM maint_material WHERE mo_id=? AND active_flag=1",source).get("n")));BigDecimal paid=Input.decimal(db.one("SELECT COALESCE(SUM(CASE WHEN flow_direction='支出' THEN amount ELSE -amount END),0) n FROM payment WHERE source_type='维修单' AND source_id=?",source).get("n"));Problem.require(paid.add(amount).compareTo(due)<=0,"付款超过维修应付金额");
   }
   default->throw new Problem(400,"不支持的来源单据");
  }
  Long refund=Input.optionalId(b,"refund_of");if(direction.equals("支出")&&type.equals("租赁合同")){
   Problem.require(refund!=null,"退款必须关联原收款流水");var original=db.one("SELECT * FROM payment WHERE payment_id=? FOR UPDATE",refund);Problem.require(Objects.equals(original.get("contract_id"),contract.intValue())||Objects.equals(Input.decimal(original.get("contract_id")),new BigDecimal(contract)),"原收款不属于此合同");
   Problem.require("收入".equals(original.get("flow_direction")),"只能关联收入流水");Problem.require(cat.equals("押金退")=="押金收".equals(original.get("biz_category")),"押金与租金退款不得混用");
   BigDecimal used=Input.decimal(db.one("SELECT COALESCE(SUM(amount),0) n FROM payment WHERE refund_of=? OR reversal_of=?",refund,refund).get("n"));Problem.require(used.add(amount).compareTo(Input.decimal(original.get("amount")))<=0,"退款超过原流水可退余额");
  }else Problem.require(refund==null,"此类别不接受退款关联");
  Problem.require(db.maybe("SELECT close_id FROM period_close WHERE store_id=? AND CURRENT_DATE BETWEEN start_date AND end_date",store)==null,"当前日期所属期间已封存，请在开放期间登记更正");
  long id=db.insert("INSERT INTO payment(payment_no,contract_id,source_type,source_id,flow_direction,biz_category,amount,count_in_revenue,pay_channel,receipt_ref,store_id,employee_id,refund_of,remark) VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?,?)",
   Input.no("PAY"),contract,type,source,direction,cat,amount,revenue,Input.need(b,"pay_channel"),Input.need(b,"receipt_ref"),store,a.employeeId(),refund,Input.text(b,"remark"));
  if(comp!=null)refreshComp(source);if(contract!=null)refreshDeposit(contract);audit.log(a,"payment",id,"登记实收实退",null,b);return id;
 }
 public long reverse(Actor a,Map<String,Object>b){a.requireManager();Problem.require(Input.yes(b,"verified"),"请核实实际更正收退款");long original=Input.num(b,"payment_id");var p=db.one("SELECT * FROM payment WHERE payment_id=? FOR UPDATE",original);a.store(Db.id(p,"store_id"));Problem.require(p.get("reversal_of")==null,"更正流水不可再次更正");Problem.require(db.maybe("SELECT payment_id FROM payment WHERE reversal_of=? OR refund_of=?",original,original)==null,"该流水已有退款或更正，请核对对应明细");
  if(p.get("contract_id")!=null){long c=Db.id(p,"contract_id");db.one("SELECT contract_id FROM contract WHERE contract_id=? FOR UPDATE",c);Problem.require(!"已完成".equals(db.one("SELECT status FROM contract WHERE contract_id=?",c).get("status")),"已完成合同需先核实更正影响，禁止直接冲销");if("押金收".equals(p.get("biz_category")))Problem.require(deposit(c).compareTo(Input.decimal(p.get("amount")))>=0,"押金已退还或抵扣，不能全额冲销");}
  Problem.require(db.maybe("SELECT close_id FROM period_close WHERE store_id=? AND CURRENT_DATE BETWEEN start_date AND end_date",p.get("store_id"))==null,"当前期间已封存，不能登记更正");
  long id=db.insert("INSERT INTO payment(payment_no,contract_id,source_type,source_id,flow_direction,biz_category,amount,count_in_revenue,pay_channel,receipt_ref,store_id,employee_id,reversal_of,remark) VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?,?)",Input.no("REV"),p.get("contract_id"),p.get("source_type"),p.get("source_id"),"收入".equals(p.get("flow_direction"))?"支出":"收入",p.get("biz_category"),p.get("amount"),p.get("count_in_revenue"),Input.need(b,"pay_channel"),Input.need(b,"receipt_ref"),p.get("store_id"),a.employeeId(),original,Input.need(b,"remark"));
  if("赔偿单".equals(p.get("source_type")))refreshComp(Db.id(p,"source_id"));if(p.get("contract_id")!=null)refreshDeposit(Db.id(p,"contract_id"));audit.log(a,"payment",id,"反向更正",p,b);return id;
 }
 public void refreshComp(long id){BigDecimal paid=Input.decimal(db.one("SELECT COALESCE(SUM(CASE WHEN flow_direction='收入' THEN amount ELSE -amount END),0) n FROM payment WHERE source_type='赔偿单' AND source_id=?",id).get("n"));var c=db.one("SELECT * FROM compensation WHERE comp_id=?",id);BigDecimal cleared=paid.add(Input.decimal(c.get("deposit_offset")));db.exec("UPDATE compensation SET actual_amount=?,status=? WHERE comp_id=?",paid,cleared.compareTo(Input.decimal(c.get("assessed_amount")))>=0?"已赔付":cleared.signum()>0?"部分赔付":"待赔付",id);}
 public void refreshDeposit(long id){BigDecimal balance=deposit(id);boolean received=db.maybe("SELECT payment_id FROM payment WHERE contract_id=? AND biz_category='押金收'",id)!=null;boolean offset=db.maybe("SELECT comp_id FROM compensation WHERE contract_id=? AND deposit_offset>0",id)!=null;db.exec("UPDATE contract SET deposit_status=? WHERE contract_id=?",!received?"未收":balance.signum()>0?"已收":offset?"已抵扣":"已退",id);}
}
