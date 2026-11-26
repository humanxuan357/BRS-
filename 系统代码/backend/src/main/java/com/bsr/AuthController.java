package com.bsr;
import java.util.*;
import java.util.concurrent.*;
import jakarta.servlet.http.*;
import org.springframework.web.bind.annotation.*;
import org.springframework.security.core.*;
import org.springframework.security.core.context.*;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.userdetails.*;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.context.SecurityContextRepository;
import org.springframework.security.web.csrf.CsrfToken;
import org.springframework.transaction.support.TransactionTemplate;
@RestController @RequestMapping("/api")
public class AuthController {
 private final Db db;private final UserDetailsService users;private final PasswordEncoder encoder;private final SecurityContextRepository contexts;private final Audit audit;private final TransactionTemplate tx;
 private final Map<String,long[]> attempts=new ConcurrentHashMap<>();
 public AuthController(Db db,UserDetailsService users,PasswordEncoder encoder,SecurityContextRepository contexts,Audit audit,TransactionTemplate tx){this.db=db;this.users=users;this.encoder=encoder;this.contexts=contexts;this.audit=audit;this.tx=tx;}
 @GetMapping("/health") Map<String,Object> health(){return Map.of("status","UP","system","BSR");}
 @GetMapping("/auth/csrf") Map<String,String> csrf(CsrfToken token){return Map.of("token",token.getToken());}
 @GetMapping("/auth/me") Map<String,Object> me(Authentication auth){Actor a=(Actor)users.loadUserByUsername(auth.getName());if(!a.enabled())throw new Problem(401,"账户已停用");return a.publicView();}
 @PostMapping("/auth/login") Map<String,Object> login(@RequestBody Map<String,Object>b,HttpServletRequest request,HttpServletResponse response){
  String key=request.getRemoteAddr();long now=System.currentTimeMillis();long[] attempt=attempts.compute(key,(k,v)->v==null||now-v[0]>300000?new long[]{now,0}:v);
  synchronized(attempt){if(++attempt[1]>20)throw new Problem(429,"登录尝试过多，请五分钟后重试");}
  Actor a;try{a=(Actor)users.loadUserByUsername(Input.need(b,"login_name"));}catch(UsernameNotFoundException e){throw new Problem(401,"用户名或密码错误");}
  if(!a.enabled()||!encoder.matches(Input.need(b,"password"),a.password()))throw new Problem(401,"用户名或密码错误");
  request.getSession(true);request.changeSessionId();SecurityContext c=SecurityContextHolder.createEmptyContext();c.setAuthentication(UsernamePasswordAuthenticationToken.authenticated(a,null,a.getAuthorities()));SecurityContextHolder.setContext(c);contexts.saveContext(c,request,response);
  attempts.remove(key);audit.log(a,"principal",a.principalId(),"登录",null,Map.of("login_name",a.loginName()));return a.publicView();
 }
 @PostMapping("/auth/register") Map<String,Object> register(@RequestBody Map<String,Object>b){
  String password=Input.need(b,"password");Problem.require(password.length()>=12&&password.length()<=72,"密码长度应为 12–72 位");String email=Input.need(b,"email").toLowerCase(Locale.ROOT);Problem.require(email.matches("[^\\s@]+@[^\\s@]+\\.[^\\s@]+"),"邮箱格式错误");
  return tx.execute(s->{long id=db.insert("INSERT INTO customer(name,email,phone) VALUES(?,?,?)",Input.need(b,"name"),email,Input.text(b,"phone"));db.insert("INSERT INTO principal(login_name,password_hash,customer_id) VALUES(?,?,?)",email,encoder.encode(password),id);return Map.of("customer_id",id,"message","注册成功，请登录");});
 }
}
