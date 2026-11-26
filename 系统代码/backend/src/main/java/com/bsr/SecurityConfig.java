package com.bsr;
import java.util.*;
import org.springframework.context.annotation.*;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.csrf.*;
import org.springframework.security.web.context.*;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.core.userdetails.*;
import org.springframework.http.HttpMethod;
@Configuration
public class SecurityConfig {
 @Bean PasswordEncoder passwordEncoder(){return new BCryptPasswordEncoder(12);}
 @Bean SecurityContextRepository contexts(){return new HttpSessionSecurityContextRepository();}
 @Bean UserDetailsService users(Db db){return name->{
  var p=db.maybe("SELECT p.*,e.role,e.home_store_id,e.status employee_status FROM principal p LEFT JOIN employee e ON p.employee_id=e.employee_id WHERE p.login_name=?",name);
  if(p==null)throw new UsernameNotFoundException("用户名或密码错误");
  return new Actor(Db.id(p,"principal_id"),name,p.get("password_hash").toString(),nullable(p.get("employee_id")),nullable(p.get("customer_id")),nullable(p.get("contractor_id")),
   p.get("employee_id")!=null?p.get("role").toString():(p.get("customer_id")!=null?"顾客":"分包商"),nullable(p.get("home_store_id")),Input.decimal(p.get("enabled")).intValue()==1&&(p.get("employee_id")==null||"在职".equals(p.get("employee_status"))));
 };}
 private static Long nullable(Object v){return v==null?null:((Number)v).longValue();}
 @Bean SecurityFilterChain filters(HttpSecurity http,SecurityContextRepository contexts) throws Exception {
  return http.securityContext(c->c.securityContextRepository(contexts))
   .csrf(c->c.csrfTokenRepository(CookieCsrfTokenRepository.withHttpOnlyFalse()).csrfTokenRequestHandler(new CsrfTokenRequestAttributeHandler()))
   .authorizeHttpRequests(c->c
    .requestMatchers(HttpMethod.GET,"/","/customer","/customer/","/employee","/employee/","/contractor","/contractor/","/assets/**","/favicon.ico").permitAll()
    .requestMatchers(HttpMethod.HEAD,"/","/customer","/customer/","/employee","/employee/","/contractor","/contractor/","/assets/**","/favicon.ico").permitAll()
    .requestMatchers("/api/auth/csrf","/api/auth/login","/api/auth/register","/api/health").permitAll().anyRequest().authenticated())
   .exceptionHandling(c->c.authenticationEntryPoint((q,s,e)->{s.setStatus(401);s.setContentType("application/json;charset=UTF-8");s.getWriter().write("{\"message\":\"请先登录\"}");})
    .accessDeniedHandler((q,s,e)->{s.setStatus(403);s.setContentType("application/json;charset=UTF-8");s.getWriter().write("{\"message\":\"权限不足或安全令牌失效，请刷新后重试\"}");}))
   .headers(h->h.contentTypeOptions(o->{}).frameOptions(f->f.deny()))
   .logout(l->l.logoutUrl("/api/auth/logout").logoutSuccessHandler((q,s,a)->s.setStatus(204))).build();
 }
}
