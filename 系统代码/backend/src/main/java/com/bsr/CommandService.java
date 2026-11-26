package com.bsr;
import java.util.*;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import com.fasterxml.jackson.databind.*;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
@Service
public class CommandService {
 private final Db db;private final Audit audit;private final RentalService rental;private final LedgerService ledger;private final OperationsService ops;private final PeopleService people;private final CatalogService catalog;private final Rules rules;private final ReportService reports;private final ObjectMapper json;private final BookingAdminService booking;private final SigningService signing;private final BookingRequestService applications;
 public CommandService(Db db,Audit audit,RentalService rental,LedgerService ledger,OperationsService ops,PeopleService people,CatalogService catalog,Rules rules,ReportService reports,ObjectMapper json,BookingAdminService booking,SigningService signing,BookingRequestService applications){this.db=db;this.audit=audit;this.rental=rental;this.ledger=ledger;this.ops=ops;this.people=people;this.catalog=catalog;this.rules=rules;this.reports=reports;this.json=json;this.booking=booking;this.signing=signing;this.applications=applications;}
 @Transactional public Map<String,Object> execute(Actor a,String request,String action,Map<String,Object>b){Problem.require(request!=null&&request.length()>=12&&request.length()<=64,"需要 12–64 位业务请求号");db.one("SELECT principal_id FROM principal WHERE principal_id=? FOR UPDATE",a.principalId());String digest;
  try{var sorted=json.copy().configure(SerializationFeature.ORDER_MAP_ENTRIES_BY_KEYS,true);digest=HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest((action+sorted.writeValueAsString(b)).getBytes(StandardCharsets.UTF_8)));}catch(Exception e){throw new IllegalArgumentException(e);}
  var previous=db.maybe("SELECT * FROM request_log WHERE request_id=?",request);if(previous!=null){Problem.require(Db.id(previous,"principal_id")==a.principalId()&&digest.equals(previous.get("digest")),"请求号已用于其他内容，请核查原操作");try{return json.readValue(previous.get("result_ref").toString(),new com.fasterxml.jackson.core.type.TypeReference<>(){});}catch(Exception e){throw new IllegalArgumentException(e);}}
  Object result=switch(action){
   case "catalog.save"->catalog.save(a,b);case "account.save"->catalog.account(a,b);case "customer.merge"->catalog.merge(a,b);case "slots.generate"->booking.generate(a,b);
   case "rental.prepare"->signing.prepare(a,b);case "signing.deliver"->signing.deliver(a,b);case "signing.cancel"->signing.cancel(a,b);
   case "rental.create"->rental.create(a,b,false);case "booking.apply"->applications.apply(a,b);case "booking.review"->applications.review(a,b);case "booking.withdraw"->applications.withdraw(a,b);case "booking.create"->{a.requireStaff();yield rental.create(a,b,true);}case "rental.checkout"->rental.checkout(a,b);case "rental.cancel"->rental.cancel(a,b);case "rental.return"->rental.returnItem(a,b);case "rental.adjust"->rental.adjust(a,b);case "rental.complete"->rental.complete(a,b);case "compensation.create"->rental.compensate(a,b);
   case "payment.record"->ledger.record(a,b);case "payment.reverse"->ledger.reverse(a,b);
   case "maintenance.create"->ops.maintenance(a,b);case "maintenance.assign"->ops.assign(a,b);case "maintenance.work"->ops.work(a,b);case "maintenance.accept"->ops.acceptRepair(a,b);
   case "purchase.create"->ops.purchase(a,b);case "purchase.receive"->ops.receive(a,b);case "transfer.create"->ops.transfer(a,b);case "transfer.dispatch"->ops.dispatch(a,b);case "transfer.receive"->ops.receiveTransfer(a,b);case "scrap.request"->ops.scrap(a,b,false);case "scrap.approve"->ops.scrap(a,b,true);case "stocktake.prepare"->ops.prepareStocktake(a,b);case "stocktake.record"->ops.recordStocktake(a,b);case "stocktake.create"->ops.stocktake(a,b);case "stocktake.approve"->ops.reconcileStock(a,b);
   case "shift.create"->people.shift(a,b);case "shift.request"->people.request(a,b);case "shift.approve"->people.decide(a,b);case "salary.approve"->people.salary(a,Input.num(b,"employee_id"),Input.need(b,"period"),true);case "period.close"->reports.close(a,b);
   case "rule.approve"->{rules.approve(a,b);yield Input.text(b,"rule_key");}
   default->throw new Problem(404,"业务操作不存在");};
  var out=Map.of("result",result,"request_id",request,"message","操作成功");db.exec("INSERT INTO request_log(request_id,digest,result_ref,principal_id) VALUES(?,?,?,?)",request,digest,audit.json(out),a.principalId());return out;
 }
}
