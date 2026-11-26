package com.bsr;

import java.nio.charset.StandardCharsets;
import java.util.regex.Pattern;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.WebMvcTest;
import org.springframework.context.annotation.Import;
import org.springframework.core.io.ClassPathResource;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;
import static org.hamcrest.Matchers.containsString;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;
import static org.junit.jupiter.api.Assertions.*;

@WebMvcTest(PortalController.class)
@Import(SecurityConfig.class)
class PortalAccessTest {
 @Autowired MockMvc http;
 @MockitoBean Db db;
 @MockitoBean Audit audit;

 @Test void publicWorkspacesAndTheirScriptLoadWithoutAuthentication()throws Exception {
  http.perform(get("/")).andExpect(status().is3xxRedirection()).andExpect(redirectedUrl("/employee"));
  for(String route:new String[]{"/customer","/customer/","/employee","/contractor","/employee/","/contractor/"})
   http.perform(get(route)).andExpect(status().isOk()).andExpect(content().contentTypeCompatibleWith("text/html"))
    .andExpect(content().string(containsString("id=\"app\"")));
  String html=new String(new ClassPathResource("static/index.html").getInputStream().readAllBytes(),StandardCharsets.UTF_8);
  var script=Pattern.compile("src=\"(/assets/[^\"]+\\.js)\"").matcher(html);
  assertTrue(script.find(),"Built workspace script must be included in the backend package");
  http.perform(get(script.group(1))).andExpect(status().isOk());
 }

 @Test void publishingLoginDoesNotExposeBusinessDataOrDisableCsrf()throws Exception {
  for(String route:new String[]{"/api/auth/me","/api/data/customers","/api/data/equipment","/api/data/booking_requests","/api/data/maintenance","/api/events"})
   http.perform(get(route)).andExpect(status().isUnauthorized());
  http.perform(post("/api/auth/login").contentType("application/json").content("{}"))
   .andExpect(status().isForbidden());
 }
}
