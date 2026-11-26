package com.bsr;

import java.time.*;
import java.time.temporal.ChronoUnit;
import java.util.*;
import org.springframework.stereotype.Service;

@Service
public class BookingAdminService {
 private final Db db;
 private final Audit audit;
 public BookingAdminService(Db db, Audit audit) { this.db=db; this.audit=audit; }

 public Map<String,Object> generate(Actor actor, Map<String,Object> body) {
  actor.requireManager();
  long storeId=Input.num(body,"store_id"); actor.store(storeId);
  LocalDate first, last;
  try { first=LocalDate.parse(Input.need(body,"start_date")); last=LocalDate.parse(Input.need(body,"end_date")); }
  catch (java.time.format.DateTimeParseException e) { throw new Problem(400,"请填写有效的开始和结束日期"); }
  Problem.require(!first.isBefore(LocalDate.now())&&!last.isBefore(first)&&ChronoUnit.DAYS.between(first,last)<31,"日期须从今天起，范围最多 31 天");
  long interval=Input.num(body,"interval_minutes"), capacity=Input.num(body,"capacity");
  Problem.require(List.of(15L,30L,60L,120L).contains(interval),"时段间隔支持 15、30、60、120 分钟");
  Problem.require(capacity>0&&capacity<=Integer.MAX_VALUE,"时段容量必须为正整数");
  // Serializes generation for a store, including requests from different managers.
  var store=db.one("SELECT * FROM store WHERE store_id=? FOR UPDATE",storeId);
  Problem.require("营业中".equals(store.get("status")),"门店未营业，不能生成到店时段");
  LocalTime open=LocalTime.parse(store.get("open_time").toString()), close=LocalTime.parse(store.get("close_time").toString());
  long minutes=ChronoUnit.MINUTES.between(open,close);
  Problem.require(minutes>0&&minutes%interval==0,"请核对营业时间，营业时长须能按所选间隔划分");
  int created=0, skipped=0;
  LocalDateTime now=LocalDateTime.now();
  for(LocalDate date=first;!date.isAfter(last);date=date.plusDays(1)) {
   LocalDateTime end=date.atTime(close);
   for(LocalDateTime at=date.atTime(open);at.isBefore(end);at=at.plusMinutes(interval)) {
    if(!at.isAfter(now)||db.maybe("SELECT slot_id FROM booking_capacity WHERE store_id=? AND start_at=?",storeId,at)!=null) { skipped++; continue; }
    db.insert("INSERT INTO booking_capacity(store_id,start_at,capacity) VALUES(?,?,?)",storeId,at,capacity); created++;
   }
  }
  Map<String,Object> result=Map.of("created",created,"skipped",skipped,"store_id",storeId);
  audit.log(actor,"booking_capacity",null,"批量设置到店时段",null,Map.of("parameters",body,"result",result));
  return result;
 }
}
