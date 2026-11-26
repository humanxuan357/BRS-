package com.bsr;
import java.util.*;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.stereotype.Service;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.transaction.annotation.Transactional;

@Service
public class BookingRequestService {
 private final Db db;private final RentalService rental;private final Audit audit;private final ObjectMapper json;
 public BookingRequestService(Db db,RentalService rental,Audit audit,ObjectMapper json){this.db=db;this.rental=rental;this.audit=audit;this.json=json;}
 public long apply(Actor actor,Map<String,Object> input){
  Problem.authorize(actor.staff()||actor.customerId()!=null,"仅顾客或员工可提交预约申请");
  var body=new LinkedHashMap<String,Object>(input);long store=Input.num(body,"store_id");if(actor.staff())actor.store(store);
  long customer=actor.customerId()==null?Input.num(body,"customer_id"):actor.customerId();body.put("customer_id",customer);
  db.one("SELECT customer_id FROM customer WHERE customer_id=? AND status='正常'",customer);
  BookingPeriod period=BookingPeriod.read(body);Problem.require(period!=null,"请先选择起始时间和归还时间");
  period.validateHours(db.one("SELECT * FROM store WHERE store_id=?",store));
  var slot=db.one("SELECT * FROM booking_capacity WHERE slot_id=?",Input.num(body,"slot_id"));
  Problem.require(Db.id(slot,"store_id")==store&&RentalService.time(slot.get("start_at")).equals(period.start()),"起始时间与门店开放时段不一致");
  var quote=rental.quote(actor,body);if(body.containsKey("quoted_total"))Problem.require(Input.decimal(body.get("quoted_total")).compareTo(Input.decimal(quote.get("total_amount")))==0,"预估价格已变化，请重新核价");
  body.put("rent_days",period.days());body.put("quoted_total",quote.get("total_amount"));body.put("deposit_amount",0);
  long id=db.insert("INSERT INTO booking_request(application_no,store_id,customer_id,submitted_by,planned_start_at,planned_return_at,application_body,estimated_total) VALUES(?,?,?,?,?,?,?,?)",Input.no("APP"),store,customer,actor.principalId(),period.start(),period.end(),audit.json(body),quote.get("total_amount"));
  audit.log(actor,"booking_request",id,"提交预约申请待核实",null,Map.of("store_id",store,"customer_id",customer));return id;
 }
 public Map<String,Object> owned(Actor actor,long id,boolean lock){var request=db.one("SELECT * FROM booking_request WHERE application_id=?"+(lock?" FOR UPDATE":""),id);if(actor.staff())actor.store(Db.id(request,"store_id"));else Problem.authorize(Objects.equals(actor.customerId(),Db.id(request,"customer_id")),"无权查看该预约申请");return request;}
 public long review(Actor actor,Map<String,Object> input){
  actor.requireStaff();var request=owned(actor,Input.num(input,"application_id"),true);Problem.require("待核实".equals(request.get("status")),"申请已经处理");
  String note=Input.need(input,"review_note");boolean approved=Input.yes(input,"approved");Long contract=null;
  if(approved){
   Problem.require(Input.yes(input,"verified"),"请先核实顾客信息、装备与到店安排");
   Map<String,Object> body;try{body=json.readValue(request.get("application_body").toString(),new com.fasterxml.jackson.core.type.TypeReference<>(){});}catch(Exception e){throw new IllegalStateException(e);}
   var customer=db.one("SELECT risk_flag FROM customer WHERE customer_id=?",request.get("customer_id"));if(Input.decimal(customer.get("risk_flag")).intValue()!=0)Problem.require(Input.yes(input,"risk_ack"),"风险客户须核实风险说明");body.put("risk_ack",Input.yes(input,"risk_ack"));
   contract=rental.create(actor,body,true);
  }
  db.exec("UPDATE booking_request SET status=?,contract_id=?,reviewed_by=?,reviewed_at=CURRENT_TIMESTAMP,review_note=? WHERE application_id=?",approved?"已确认":"已驳回",contract,actor.employeeId(),note,request.get("application_id"));
  audit.log(actor,"booking_request",Db.id(request,"application_id"),approved?"核实确认预约":"驳回预约申请",request,Map.of("review_note",note));return Db.id(request,"application_id");
 }
 public long withdraw(Actor actor,Map<String,Object> input){var request=owned(actor,Input.num(input,"application_id"),true);Problem.require("待核实".equals(request.get("status")),"仅待核实申请可撤回；已确认预约请在订单中取消");db.exec("UPDATE booking_request SET status='已撤回',review_note=? WHERE application_id=?",Input.need(input,"reason"),request.get("application_id"));audit.log(actor,"booking_request",Db.id(request,"application_id"),"撤回预约申请",request,input);return Db.id(request,"application_id");}
 @Scheduled(fixedDelay=60000,initialDelay=60000) @Transactional public void expire(){for(var row:db.list("SELECT * FROM booking_request WHERE status='待核实' AND planned_start_at<CURRENT_TIMESTAMP FOR UPDATE")){db.exec("UPDATE booking_request SET status='已过期',review_note='起始时间已过，未获员工确认' WHERE application_id=?",row.get("application_id"));audit.log(null,"booking_request",Db.id(row,"application_id"),"未确认申请到期",row,null);}}
}
