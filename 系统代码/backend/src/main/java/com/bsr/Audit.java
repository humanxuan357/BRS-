package com.bsr;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.stereotype.Component;
@Component
public class Audit {
 private final Db db;private final ObjectMapper json;private final org.springframework.context.ApplicationEventPublisher events;
 public Audit(Db db,ObjectMapper json,org.springframework.context.ApplicationEventPublisher events){this.db=db;this.json=json;this.events=events;}
 public String json(Object x){try{return json.writeValueAsString(x);}catch(Exception e){throw new IllegalArgumentException(e);}}
 public void log(Actor a,String table,Long id,String action,Object before,Object after){
  db.insert("INSERT INTO audit_log(principal_id,employee_id,actor_type,module,table_name,record_id,action,before_value,after_value,is_high_risk) VALUES(?,?,?,?,?,?,?,?,?,?)",
   a==null?null:a.principalId(),a==null?null:a.employeeId(),a==null?"系统":a.staff()?"员工":a.role(),table,table,id,action,before==null?null:json(before),after==null?null:json(after),action.contains("授权")||action.contains("费率")||action.contains("导出")?1:0);
  if(table.equals("maint_order")&&id!=null){Long old=null;if(before instanceof java.util.Map<?,?> m&&m.get("contractor_id") instanceof Number n)old=n.longValue();events.publishEvent(new WorkEvents.Changed(id,old));}
 }
}
