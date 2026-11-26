package com.bsr;
import java.time.*;
import java.util.*;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.stereotype.Service;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.transaction.annotation.Transactional;

/** Prepare an immutable agreement before confirming physical signature, funds and delivery. */
@Service
public class SigningService {
 private final Db db;private final Audit audit;private final Rules rules;private final RentalService rental;private final ObjectMapper json;
 public SigningService(Db db,Audit audit,Rules rules,RentalService rental,ObjectMapper json){this.db=db;this.audit=audit;this.rules=rules;this.rental=rental;this.json=json;}
 public Map<String,Object> owned(Actor actor,long id,boolean lock){actor.requireStaff();var offer=db.one("SELECT * FROM rental_offer WHERE offer_id=?"+(lock?" FOR UPDATE":""),id);actor.store(Db.id(offer,"store_id"));return offer;}
 public long prepare(Actor actor,Map<String,Object> input){
  actor.requireStaff();Map<String,Object> body=new LinkedHashMap<>(input);Long booking=Input.optionalId(body,"booking_contract_id");
  Map<String,Object> agreement=new LinkedHashMap<>();long store,customer;List<Long> ids;LocalDateTime expiry=LocalDateTime.now().plusMinutes(rules.value("booking_hold_minutes").longValueExact());
  if(booking!=null){
   var contract=rental.owned(actor,booking,true);Problem.require("预约中".equals(contract.get("status")),"仅未交付预约可转签约");
   Problem.require(RentalService.time(contract.get("booking_expire_time")).isAfter(LocalDateTime.now()),"预约已过期");
   Problem.require(db.maybe("SELECT offer_id FROM rental_offer WHERE booking_contract_id=? AND status='待签约' AND expires_at>CURRENT_TIMESTAMP",booking)==null,"该预约已有待签约合同，请从签约工作台继续办理");
   store=Db.id(contract,"store_id");customer=Db.id(contract,"customer_id");
   var items=db.list("SELECT * FROM contract_item WHERE contract_id=? ORDER BY equipment_id",booking);ids=items.stream().map(i->Db.id(i,"equipment_id")).toList();
   for(var item:items){var e=db.one("SELECT * FROM equipment WHERE equipment_id=? FOR UPDATE",item.get("equipment_id"));Problem.require("已锁定".equals(item.get("item_status"))&&Objects.equals(e.get("lock_contract_id"),contract.get("contract_id")),"预约装备占用已变化");}
   body.put("skill_id",contract.get("skill_id"));body.put("store_id",store);body.put("customer_id",customer);body.put("rent_days",contract.get("rent_days"));body.put("equipment_ids",ids);body.put("deposit_amount",Input.money(body,"deposit_amount"));
   agreement.put("items",items);agreement.put("total_amount",contract.get("total_amount"));agreement.put("rent_days",contract.get("rent_days"));agreement.put("planned_start_at",contract.get("planned_start_at"));agreement.put("planned_return_at",contract.get("planned_return_at"));
   if(RentalService.time(contract.get("booking_expire_time")).isBefore(expiry))expiry=RentalService.time(contract.get("booking_expire_time"));
  }else{
   store=Input.num(body,"store_id");actor.store(store);customer=Input.num(body,"customer_id");ids=Input.ids(body,"equipment_ids");
   var quote=rental.quote(actor,body);if(body.containsKey("quoted_total"))Problem.require(Input.decimal(body.get("quoted_total")).compareTo(Input.decimal(quote.get("total_amount")))==0,"报价已变化，请重新核价");
   body.put("quoted_total",quote.get("total_amount"));agreement.putAll(quote);agreement.put("rent_days",Input.num(body,"rent_days"));
   var items=new ArrayList<Map<String,Object>>();
   for(long id:ids){var e=db.one("SELECT * FROM equipment WHERE equipment_id=? FOR UPDATE",id);Problem.require(Db.id(e,"current_store_id")==store&&"可租".equals(e.get("status"))&&Db.id(e,"lock_flag")==0&&e.get("in_transfer_id")==null&&!"待审批".equals(e.get("scrap_status")),"装备已被占用，请重新选件");items.add(e);}
   agreement.put("items",items);
  }
  var c=db.one("SELECT * FROM customer WHERE customer_id=?",customer);Problem.require("正常".equals(c.get("status")),"客户档案已停用或合并");if(Input.decimal(c.get("risk_flag")).intValue()!=0)Problem.require(Input.yes(body,"risk_ack"),"风险客户须核实风险说明后继续");
  agreement.put("customer",c);agreement.put("store",db.one("SELECT * FROM store WHERE store_id=?",store));agreement.put("skill_id",body.get("skill_id"));agreement.put("deposit_amount",Input.money(body,"deposit_amount"));agreement.put("contract_type",booking==null?Input.text(body,"contract_type"):"预约预租");
  String number=Input.no(booking==null?"BSR":"SIGN");if(booking!=null)agreement.put("contract_no",db.one("SELECT contract_no FROM contract WHERE contract_id=?",booking).get("contract_no"));
  long id=db.insert("INSERT INTO rental_offer(offer_no,store_id,customer_id,prepared_by,booking_contract_id,offer_body,agreement,expires_at) VALUES(?,?,?,?,?,?,?,?)",number,store,customer,actor.employeeId(),booking,audit.json(body),audit.json(agreement),expiry);
  if(booking==null)for(long eq:ids)db.exec("UPDATE equipment SET lock_flag=1,lock_time=CURRENT_TIMESTAMP,lock_offer_id=? WHERE equipment_id=?",id,eq);
  audit.log(actor,"rental_offer",id,"生成待签约合同",null,Map.of("offer_no",number,"equipment_ids",ids));return id;
 }
 public long deliver(Actor actor,Map<String,Object> input){
  var offer=owned(actor,Input.num(input,"offer_id"),true);Problem.require("待签约".equals(offer.get("status"))&&RentalService.time(offer.get("expires_at")).isAfter(LocalDateTime.now()),"待签约合同已结束或过期");
  Problem.require(Input.yes(input,"signature_confirmed"),"请先向顾客提供合同，完成核对及现场签署");Problem.require(Input.yes(input,"delivery_confirmed"),"请逐件核对实物并确认交付");
  Map<String,Object> body;try{body=json.readValue(offer.get("offer_body").toString(),new com.fasterxml.jackson.core.type.TypeReference<>(){});}catch(Exception e){throw new IllegalStateException(e);}
  for(String key:List.of("pay_channel","verified","rent_receipt","deposit_receipt","signature_confirmed","delivery_confirmed"))body.put(key,input.get(key));
  long contract;
  if(offer.get("booking_contract_id")!=null){body.put("contract_id",offer.get("booking_contract_id"));contract=rental.checkout(actor,body);}
  else{
   for(long id:Input.ids(body,"equipment_ids")){var e=db.one("SELECT * FROM equipment WHERE equipment_id=? FOR UPDATE",id);Problem.require(e.get("lock_offer_id")!=null&&Db.id(e,"lock_offer_id")==Db.id(offer,"offer_id"),"实物不再由本待签约合同占用");db.exec("UPDATE equipment SET lock_flag=0,lock_time=NULL,lock_offer_id=NULL WHERE equipment_id=?",id);}
   contract=rental.create(actor,body,false);db.exec("UPDATE contract SET contract_no=? WHERE contract_id=?",offer.get("offer_no"),contract);
  }
  db.exec("UPDATE rental_offer SET status='已交付',signed_at=CURRENT_TIMESTAMP,delivered_at=CURRENT_TIMESTAMP,contract_id=? WHERE offer_id=?",contract,offer.get("offer_id"));
  audit.log(actor,"rental_offer",Db.id(offer,"offer_id"),"确认签署收款及实物交付",offer,Map.of("contract_id",contract));return contract;
 }
 public long cancel(Actor actor,Map<String,Object> body){var offer=owned(actor,Input.num(body,"offer_id"),true);Problem.require("待签约".equals(offer.get("status")),"仅待签约合同可取消");release(offer,"已取消",Input.need(body,"reason"));audit.log(actor,"rental_offer",Db.id(offer,"offer_id"),"取消待签约合同",offer,body);return Db.id(offer,"offer_id");}
 private void release(Map<String,Object> offer,String status,String reason){
  db.exec("UPDATE equipment SET lock_flag=0,lock_time=NULL,lock_offer_id=NULL WHERE lock_offer_id=? AND lock_contract_id IS NULL",offer.get("offer_id"));
  db.exec("UPDATE rental_offer SET status=?,closed_reason=? WHERE offer_id=?",status,reason,offer.get("offer_id"));
 }
 @Scheduled(fixedDelay=60000,initialDelay=60000) @Transactional public void expire(){for(var offer:db.list("SELECT * FROM rental_offer WHERE status='待签约' AND expires_at<CURRENT_TIMESTAMP ORDER BY offer_id FOR UPDATE")){release(offer,"已过期","超过待签约保留期限");audit.log(null,"rental_offer",Db.id(offer,"offer_id"),"待签约到期释放",offer,null);}}
}
