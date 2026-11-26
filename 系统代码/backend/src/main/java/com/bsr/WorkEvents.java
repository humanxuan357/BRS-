package com.bsr;
import java.util.*;
import java.util.concurrent.ConcurrentHashMap;
import org.springframework.stereotype.Component;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.transaction.event.*;
@RestController
public class WorkEvents {
 public record Changed(long id,Long previousContractor){}
 private record Subscription(String login,Long contractor,SseEmitter emitter){}
 private final Map<String,Subscription> subscriptions=new ConcurrentHashMap<>();private final Db db;private final UserDetailsService users;
 public WorkEvents(Db db,UserDetailsService users){this.db=db;this.users=users;}
 @GetMapping(value="/api/events",produces="text/event-stream") SseEmitter subscribe(Authentication auth)throws Exception {Actor a=(Actor)users.loadUserByUsername(auth.getName());Problem.authorize(a.enabled()&&a.contractorId()!=null,"仅维修分包商可订阅工单通知");var emitter=new SseEmitter(1800000L);String key=UUID.randomUUID().toString();subscriptions.put(key,new Subscription(a.loginName(),a.contractorId(),emitter));emitter.onCompletion(()->subscriptions.remove(key));emitter.onTimeout(()->subscriptions.remove(key));emitter.onError(e->subscriptions.remove(key));emitter.send(SseEmitter.event().name("connected").data("ready"));return emitter;}
 @TransactionalEventListener(phase=TransactionPhase.AFTER_COMMIT,fallbackExecution=true) public void changed(Changed event){var order=db.maybe("SELECT contractor_id FROM maint_order WHERE mo_id=?",event.id());Long current=order==null||order.get("contractor_id")==null?null:Db.id(order,"contractor_id");subscriptions.forEach((key,s)->{if(Objects.equals(s.contractor,current)||Objects.equals(s.contractor,event.previousContractor()))try{Actor a=(Actor)users.loadUserByUsername(s.login);if(!a.enabled()||!Objects.equals(a.contractorId(),s.contractor)){s.emitter.complete();subscriptions.remove(key);}else s.emitter.send(SseEmitter.event().name("maintenance").data(Map.of("message","维修任务已更新，请查看最新指派与状态")));}catch(Exception ex){s.emitter.complete();subscriptions.remove(key);}});}
}
