package com.bsr;
import java.math.*;
import java.util.*;
import org.springframework.stereotype.Service;
@Service
public class Rules {
 private final Db db;private final Audit audit;
 public Rules(Db db,Audit audit){this.db=db;this.audit=audit;}
 public BigDecimal value(String key){var r=db.one("SELECT * FROM business_rule WHERE rule_key=?",key);if(r.get("rule_value")==null)throw new Problem(409,"业务规则尚未核定："+key);return new BigDecimal(r.get("rule_value").toString());}
 public void approve(Actor a,Map<String,Object>b){a.requireAdmin();String key=Input.need(b,"rule_key");var before=db.one("SELECT * FROM business_rule WHERE rule_key=? FOR UPDATE",key);BigDecimal v=new BigDecimal(Input.need(b,"rule_value"));Problem.require(v.signum()>=0&&v.scale()<=6,"规则值须非负，最多六位小数");
  if(key.equals("booking_hold_minutes"))Problem.require(v.stripTrailingZeros().scale()<=0&&v.signum()>0&&v.compareTo(new BigDecimal(1440))<=0,"预约保留时间应为 1–1440 整数分钟");
  if(key.endsWith("_rate"))Problem.require(v.compareTo(BigDecimal.ONE)<=0,"销售提成比例应在 0 到 1 之间");
  if(key.equals("points_discount_per_point")||key.endsWith("_bonus"))Problem.require(v.scale()<=2,"金额类规则最多两位小数");
  db.exec("UPDATE business_rule SET rule_value=?,rule_version=?,approved_by=?,approved_at=CURRENT_TIMESTAMP WHERE rule_key=?",v.toPlainString(),Input.need(b,"rule_version"),a.employeeId(),key);audit.log(a,"business_rule",null,"核定规则",before,b);
 }
}
