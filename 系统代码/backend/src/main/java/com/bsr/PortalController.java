package com.bsr;

import org.springframework.core.io.ClassPathResource;
import org.springframework.core.io.Resource;
import org.springframework.http.CacheControl;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

/** Serves the customer, employee and contractor pages alongside the authenticated API. */
@Controller
public class PortalController {
 @GetMapping("/")
 public String home(){return "redirect:/employee";}

 @GetMapping({"/customer","/customer/","/employee","/employee/","/contractor","/contractor/"})
 public ResponseEntity<Resource> portal(){
  return ResponseEntity.ok().contentType(MediaType.TEXT_HTML)
   .cacheControl(CacheControl.noStore()).body(new ClassPathResource("static/index.html"));
 }
}
