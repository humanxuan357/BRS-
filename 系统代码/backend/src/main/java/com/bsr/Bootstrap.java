package com.bsr;
import java.util.*;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.stereotype.Component;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.transaction.annotation.Transactional;
@Component @ConditionalOnProperty(name="bsr.bootstrap-enabled",havingValue="true",matchIfMissing=true)
public class Bootstrap implements ApplicationRunner {
 private final Db db;private final PasswordEncoder encoder;private final String password;private final boolean demo;
 public Bootstrap(Db db,PasswordEncoder encoder,@Value("${bsr.bootstrap-password:}")String password,@Value("${bsr.demo:false}")boolean demo){this.db=db;this.encoder=encoder;this.password=password;this.demo=demo;}
 @Override @Transactional public void run(ApplicationArguments args){if(db.maybe("SELECT principal_id FROM principal")!=null)return;Problem.require(password.length()>=12&&password.length()<=72,"首次启动必须设置 BSR_ADMIN_PASSWORD（12–72 位）");
  long east=db.insert("INSERT INTO store(store_name,address,resort_area,is_main_store) VALUES('BSR 东店','度假区东侧服务中心','BSR 滑雪度假区',1)");long west=db.insert("INSERT INTO store(store_name,address,resort_area) VALUES('BSR 西店','度假区西侧服务中心','BSR 滑雪度假区')");
  long admin=db.insert("INSERT INTO employee(employee_no,name,role,home_store_id,position,hire_date) VALUES('EMP-ADMIN','总部管理员','总部管理员',?,'总部运营',CURRENT_DATE)",east);String hash=encoder.encode(password);db.insert("INSERT INTO principal(login_name,password_hash,employee_id) VALUES('admin',?,?)",hash,admin);
  String[] cats={"双板","雪靴","雪杖","单板","头盔","护目镜"};for(int i=0;i<cats.length;i++)db.insert("INSERT INTO equip_category(category_name,need_skill_flag,is_unique_item,safety_stock) VALUES(?,?,?,?)",cats[i],i<4?1:0,i==2?0:1,3);
  if(!demo)return;
  long manager=db.insert("INSERT INTO employee(employee_no,name,role,home_store_id,position,hire_date,base_salary) VALUES('EMP-EAST-MGR','东店店长','门店店长',?,'门店运营',CURRENT_DATE,6000)",east);long clerk=db.insert("INSERT INTO employee(employee_no,name,role,home_store_id,position,hire_date,base_salary) VALUES('EMP-WEST-CLERK','西店前台','前台员工',?,'租赁服务',CURRENT_DATE,4000)",west);long customer=db.insert("INSERT INTO customer(name,email,phone) VALUES('演示顾客','guest@bsr.example','13800000000')");long contractor=db.insert("INSERT INTO contractor(contractor_name,current_hourly_rate) VALUES('雪具维修工作室',120)");
  db.insert("INSERT INTO principal(login_name,password_hash,employee_id) VALUES('manager',?,?)",hash,manager);db.insert("INSERT INTO principal(login_name,password_hash,employee_id) VALUES('clerk',?,?)",hash,clerk);db.insert("INSERT INTO principal(login_name,password_hash,customer_id) VALUES('guest@bsr.example',?,?)",hash,customer);db.insert("INSERT INTO principal(login_name,password_hash,contractor_id) VALUES('repair',?,?)",hash,contractor);
  long supplier=db.insert("INSERT INTO supplier(supplier_name,contact) VALUES('雪山装备供应商','演示供应商')");for(long store:List.of(east,west)){long po=db.insert("INSERT INTO purchase_order(po_no,supplier_id,supplier_name,purchase_date,item_detail,total_amount,accept_status,accept_date,accept_employee_id,store_id,stock_in_date,remark) VALUES(?,?,?,CURRENT_DATE,'[]',18000,'验收合格',CURRENT_DATE,?,?,CURRENT_DATE,'演示初始验收记录')",Input.no("DEMO"),supplier,"雪山装备供应商",admin,store);for(int category=1;category<=6;category++){long line=db.insert("INSERT INTO purchase_line(po_id,category_id,qty,price,accepted_qty) VALUES(?,?,3,1000,3)",po,category);for(int n=1;n<=3;n++)db.insert("INSERT INTO equipment(equipment_id,equipment_name,category_id,skill_id,purchase_date,purchase_cost,retail_price,daily_rate,store_id,current_store_id,purchase_line_id,storage_location) VALUES(?,?,?,?,CURRENT_DATE,1000,1500,?,?,?,?,?)",store*10000+category*100+n,cats[category-1]+" · "+n,category,category<=4?Math.min(n,3):null,category<=4?80:30,store,store,line,"A区 / "+category+"号架");}}
 }
}
