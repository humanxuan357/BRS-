package com.bsr;
import java.util.Map;
import org.springframework.http.*;
import org.springframework.web.bind.annotation.*;
import org.springframework.dao.*;
@RestControllerAdvice
public class Errors {
 private final Audit audit;
 public Errors(Audit audit){this.audit=audit;}
 @ExceptionHandler(Problem.class) ResponseEntity<?> problem(Problem e){if(e.status==403){var auth=org.springframework.security.core.context.SecurityContextHolder.getContext().getAuthentication();if(auth!=null&&auth.getPrincipal() instanceof Actor a)audit.log(a,"security",null,"越权拒绝",null,Map.of("reason",e.getMessage()));}return ResponseEntity.status(e.status).body(Map.of("message",e.getMessage()));}
 @ExceptionHandler(DataIntegrityViolationException.class) ResponseEntity<?> integrity(Exception e){return ResponseEntity.status(409).body(Map.of("message","记录冲突或约束校验失败，请检查编号、邮箱、排班、库存和凭据是否重复"));}
 @ExceptionHandler(ConcurrencyFailureException.class) ResponseEntity<?> concurrent(Exception e){return ResponseEntity.status(409).body(Map.of("message","记录正在被其他用户处理，请保留原请求号后重试"));}
 @ExceptionHandler({IllegalArgumentException.class,org.springframework.http.converter.HttpMessageNotReadableException.class}) ResponseEntity<?> invalid(Exception e){return ResponseEntity.badRequest().body(Map.of("message","输入格式不正确，请检查字段"));}
}
