package com.bsr;
import java.sql.*;
import java.nio.charset.StandardCharsets;
import java.util.Map;
import java.util.List;
import org.springframework.boot.SpringApplication;
import org.springframework.core.io.ClassPathResource;
/** Disposable H2 preview for visual QA. Never starts or touches a MySQL instance. */
public class LocalPreview {
 public static void main(String[] args)throws Exception {
  String url="jdbc:h2:mem:bsr_preview;MODE=MySQL;DATABASE_TO_LOWER=TRUE;DB_CLOSE_DELAY=-1";
  String schema=new String(new ClassPathResource("db/migration/V1__schema.sql").getInputStream().readAllBytes(),StandardCharsets.UTF_8).replace(" ENGINE=InnoDB","").replace(" STORED","").replace(" JSON"," CLOB");
  try(var c=DriverManager.getConnection(url,"sa","");var s=c.createStatement()){for(String command:schema.split(";"))if(!command.isBlank())s.execute(command);}
  for(String version:List.of("V4__booking_period.sql","V5__signing_workflow.sql","V6__booking_applications.sql","V7__stocktake_snapshot.sql")){try(var c=DriverManager.getConnection(url,"sa","");var s=c.createStatement()){String migration=new String(new ClassPathResource("db/migration/"+version).getInputStream().readAllBytes(),StandardCharsets.UTF_8).replace(" ENGINE=InnoDB","").replace(" JSON"," CLOB");for(String sql:migration.split(";"))if(!sql.isBlank())s.execute(sql);}}
  String password=System.getenv("BSR_PREVIEW_PASSWORD");if(password==null)throw new IllegalArgumentException("Set BSR_PREVIEW_PASSWORD");
  var app=new SpringApplication(BsrApplication.class);app.setDefaultProperties(Map.of("spring.datasource.url",url,"spring.datasource.username","sa","spring.datasource.password","","spring.flyway.enabled","false","bsr.bootstrap-password",password,"bsr.demo","true","server.address","127.0.0.1","server.port","8080"));
  app.run("--spring.datasource.url="+url,"--spring.datasource.username=sa","--spring.datasource.password=","--spring.flyway.enabled=false","--bsr.demo=true","--bsr.bootstrap-password="+password);
 }
}
