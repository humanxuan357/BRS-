package com.bsr;
import java.util.*;
import org.springframework.security.core.*;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;
public record Actor(long principalId,String loginName,String password,Long employeeId,Long customerId,Long contractorId,String role,Long storeId,boolean enabled) implements UserDetails {
 public Collection<? extends GrantedAuthority> getAuthorities(){return List.of(new SimpleGrantedAuthority("ROLE_"+role));}
 public String getPassword(){return password;}public String getUsername(){return loginName;}public boolean isEnabled(){return enabled;}
 public boolean staff(){return employeeId!=null;}public boolean admin(){return "总部管理员".equals(role);}public boolean manager(){return admin()||"门店店长".equals(role);}
 public void requireStaff(){if(!staff())throw new Problem(403,"仅限 BSR 员工操作");}
 public void requireManager(){if(!manager())throw new Problem(403,"需要店长或总部权限");}
 public void requireAdmin(){if(!admin())throw new Problem(403,"需要总部管理员权限");}
 public void store(long id){requireStaff();if(!admin()&&!Objects.equals(storeId,id))throw new Problem(403,"超出授权门店范围");}
 public Map<String,Object> publicView(){var m=new LinkedHashMap<String,Object>();m.put("principal_id",principalId);m.put("login_name",loginName);m.put("role",role);m.put("employee_id",employeeId);m.put("customer_id",customerId);m.put("contractor_id",contractorId);m.put("store_id",storeId);return m;}
}
