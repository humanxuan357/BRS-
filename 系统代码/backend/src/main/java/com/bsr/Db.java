package com.bsr;
import java.util.*;
import org.springframework.stereotype.Component;
@Component
public class Db {
 private final SqlMapper mapper;
 public Db(SqlMapper mapper){this.mapper=mapper;}
 private Map<String,Object> args(String sql,Object... values){
  Map<String,Object> p=new HashMap<>();StringBuilder b=new StringBuilder();int index=0;
  for(char c:sql.toCharArray()){if(c=='?'){b.append("#{p").append(index).append("}");p.put("p"+index,values[index++]);}else b.append(c);}
  if(index!=values.length)throw new IllegalArgumentException("SQL parameter mismatch");p.put("sql",b.toString());return p;
 }
 public List<Map<String,Object>> list(String sql,Object... v){var rows=mapper.query(args(sql,v));for(int i=0;i<rows.size();i++){var row=rows.get(i);if(row==null){row=new HashMap<>();rows.set(i,row);}row.replaceAll((k,value)->{if(value instanceof java.sql.Clob clob)try{return clob.getSubString(1,Math.toIntExact(clob.length()));}catch(java.sql.SQLException e){throw new IllegalStateException(e);}return value;});}return rows;}
 public Map<String,Object> one(String sql,Object... v){var rows=list(sql,v);if(rows.isEmpty())throw new Problem(404,"记录不存在");return rows.get(0);}
 public Map<String,Object> maybe(String sql,Object... v){var rows=list(sql,v);return rows.isEmpty()?null:rows.get(0);}
 public int exec(String sql,Object... v){return mapper.update(args(sql,v));}
 public long insert(String sql,Object... v){var p=args(sql,v);mapper.insert(p);return p.get("generatedId") instanceof Number n?n.longValue():0L;}
 public static long id(Map<String,Object> m,String k){return ((Number)m.get(k)).longValue();}
}
