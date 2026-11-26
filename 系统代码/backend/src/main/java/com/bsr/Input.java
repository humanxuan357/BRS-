package com.bsr;
import java.math.*;
import java.time.*;
import java.util.*;
public final class Input {
 private Input(){}
 public static String text(Map<String,Object> b,String k){Object v=b.get(k);return v==null?"":v.toString().trim();}
 public static String need(Map<String,Object>b,String k){String s=text(b,k);if(s.isBlank())throw new Problem(400,"请填写 "+k);return s;}
 public static long num(Map<String,Object>b,String k){try{return Long.parseLong(need(b,k));}catch(NumberFormatException e){throw new Problem(400,k+" 必须为整数");}}
 public static Long optionalId(Map<String,Object>b,String k){return text(b,k).isBlank()?null:num(b,k);}
 public static BigDecimal money(Map<String,Object>b,String k){try{BigDecimal x=new BigDecimal(text(b,k).isBlank()?"0":text(b,k));Problem.require(x.signum()>=0 && x.scale()<=2,k+" 必须为非负金额，最多两位小数");return x.setScale(2);}catch(NumberFormatException e){throw new Problem(400,k+" 金额格式错误");}}
 public static BigDecimal decimal(Object x){return x==null?BigDecimal.ZERO:new BigDecimal(x.toString());}
 public static LocalDate date(Map<String,Object>b,String k){try{return LocalDate.parse(need(b,k));}catch(DateTimeException e){throw new Problem(400,k+" 日期格式应为 YYYY-MM-DD");}}
 @SuppressWarnings("unchecked") public static List<Map<String,Object>> rows(Map<String,Object>b,String k){Object v=b.get(k);if(!(v instanceof List<?>))throw new Problem(400,k+" 必须为列表");return (List<Map<String,Object>>)v;}
 public static List<Long> ids(Map<String,Object>b,String k){Object v=b.get(k);if(!(v instanceof List<?> l)||l.isEmpty())throw new Problem(400,"请选择装备");return l.stream().map(x->Long.valueOf(x.toString())).sorted().toList();}
 public static String no(String prefix){return prefix+UUID.randomUUID().toString().replace("-","").substring(0,20).toUpperCase();}
 public static boolean yes(Map<String,Object>b,String k){return Boolean.TRUE.equals(b.get(k))||"true".equals(text(b,k));}
}
