package com.bsr;
import java.time.*;
import java.time.temporal.ChronoUnit;
import java.util.Map;

/** Exact agreed booking times; daily pricing remains rounded up to complete days. */
public record BookingPeriod(LocalDateTime start,LocalDateTime end,int days) {
 public static BookingPeriod read(Map<String,Object> body){
  if(Input.text(body,"planned_start_at").isBlank()&&Input.text(body,"planned_return_at").isBlank())return null;
  LocalDateTime start,end;
  try {start=LocalDateTime.parse(Input.need(body,"planned_start_at").replace(' ','T'));end=LocalDateTime.parse(Input.need(body,"planned_return_at").replace(' ','T'));}
  catch(DateTimeException e){throw new Problem(400,"请从日历选择完整的起始和归还日期、时间");}
  Problem.require(start.isAfter(LocalDateTime.now()),"起始时间须晚于当前时间");
  Problem.require(end.isAfter(start),"归还时间须晚于起始时间");
  for(var at:new LocalDateTime[]{start,end})Problem.require(at.getSecond()==0&&at.getNano()==0&&(at.getMinute()==0||at.getMinute()==30),"分钟只能选择 00 或 30");
  long days=(ChronoUnit.MINUTES.between(start,end)+1439)/1440;
  Problem.require(days>=1&&days<=365,"租期应为 1–365 天");
  return new BookingPeriod(start,end,(int)days);
 }
 public void validateHours(Map<String,Object> store){
  LocalTime open=LocalTime.parse(store.get("open_time").toString()),close=LocalTime.parse(store.get("close_time").toString());
  Problem.require("营业中".equals(store.get("status")),"门店当前未营业");
  Problem.require(!start.toLocalTime().isBefore(open)&&start.toLocalTime().isBefore(close),"起始时间须在门店营业时段内");
  Problem.require(!end.toLocalTime().isBefore(open)&&!end.toLocalTime().isAfter(close),"归还时间须在门店营业时段内");
 }
}
