CREATE TABLE store (
 store_id INT AUTO_INCREMENT PRIMARY KEY, store_name VARCHAR(100) NOT NULL, address VARCHAR(255) NOT NULL,
 phone VARCHAR(30), resort_area VARCHAR(100) NOT NULL, is_main_store TINYINT NOT NULL DEFAULT 0,
 peak_staff_base INT NOT NULL DEFAULT 15, offpeak_staff_base INT NOT NULL DEFAULT 2,
 open_time TIME NOT NULL DEFAULT '08:00:00', close_time TIME NOT NULL DEFAULT '22:00:00', status VARCHAR(20) NOT NULL DEFAULT '营业中'
) ENGINE=InnoDB;
CREATE TABLE employee (
 employee_id INT AUTO_INCREMENT PRIMARY KEY,employee_no VARCHAR(30) NOT NULL UNIQUE,name VARCHAR(100) NOT NULL,phone VARCHAR(30),email VARCHAR(100),address VARCHAR(255),
 role VARCHAR(20) NOT NULL, home_store_id INT NOT NULL, position VARCHAR(60), hire_date DATE NOT NULL,
 rotation_note VARCHAR(500), base_salary DECIMAL(12,2) NOT NULL DEFAULT 0, status VARCHAR(20) NOT NULL DEFAULT '在职',
 FOREIGN KEY(home_store_id) REFERENCES store(store_id), CHECK(role IN ('前台员工','门店店长','总部管理员')), CHECK(base_salary>=0)
) ENGINE=InnoDB;
CREATE TABLE skill_level (skill_id TINYINT PRIMARY KEY,skill_name VARCHAR(20) NOT NULL UNIQUE,description VARCHAR(255),sort_order TINYINT NOT NULL DEFAULT 0) ENGINE=InnoDB;
CREATE TABLE equip_category (category_id INT AUTO_INCREMENT PRIMARY KEY,category_name VARCHAR(50) NOT NULL UNIQUE,need_skill_flag TINYINT NOT NULL DEFAULT 1,is_unique_item TINYINT NOT NULL DEFAULT 1,safety_stock INT NOT NULL DEFAULT 0,CHECK(safety_stock>=0)) ENGINE=InnoDB;
CREATE TABLE customer (
 customer_id INT AUTO_INCREMENT PRIMARY KEY,name VARCHAR(100) NOT NULL,email VARCHAR(120) NOT NULL UNIQUE,phone VARCHAR(30),address VARCHAR(255),
 birth_year SMALLINT,height_cm DECIMAL(5,1),weight_kg DECIMAL(5,1),shoe_size VARCHAR(20),member_points INT NOT NULL DEFAULT 0,member_level VARCHAR(20),
 risk_flag TINYINT NOT NULL DEFAULT 0,risk_note VARCHAR(255),status VARCHAR(20) NOT NULL DEFAULT '正常',merged_to_customer_id INT,
 created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,updated_at DATETIME,FOREIGN KEY(merged_to_customer_id) REFERENCES customer(customer_id),CHECK(member_points>=0)
) ENGINE=InnoDB;
CREATE TABLE contractor (
 contractor_id INT AUTO_INCREMENT PRIMARY KEY,contractor_name VARCHAR(100) NOT NULL,address VARCHAR(255),phone VARCHAR(30),email VARCHAR(100),
 current_hourly_rate DECIMAL(10,2) NOT NULL DEFAULT 0,status VARCHAR(20) NOT NULL DEFAULT '合作中',CHECK(current_hourly_rate>=0)
) ENGINE=InnoDB;
CREATE TABLE supplier (supplier_id INT AUTO_INCREMENT PRIMARY KEY,supplier_name VARCHAR(100) NOT NULL UNIQUE,contact VARCHAR(50),phone VARCHAR(30),email VARCHAR(100),address VARCHAR(255),cooperation_status VARCHAR(20) NOT NULL DEFAULT '合作中') ENGINE=InnoDB;
CREATE TABLE principal (
 principal_id INT AUTO_INCREMENT PRIMARY KEY,login_name VARCHAR(120) NOT NULL UNIQUE,password_hash VARCHAR(255) NOT NULL,
 employee_id INT,customer_id INT,contractor_id INT,enabled TINYINT NOT NULL DEFAULT 1,
 FOREIGN KEY(employee_id) REFERENCES employee(employee_id),FOREIGN KEY(customer_id) REFERENCES customer(customer_id),FOREIGN KEY(contractor_id) REFERENCES contractor(contractor_id),
 CHECK((CASE WHEN employee_id IS NULL THEN 0 ELSE 1 END)+(CASE WHEN customer_id IS NULL THEN 0 ELSE 1 END)+(CASE WHEN contractor_id IS NULL THEN 0 ELSE 1 END)=1)
) ENGINE=InnoDB;
CREATE TABLE booking_capacity (
 slot_id INT AUTO_INCREMENT PRIMARY KEY,store_id INT NOT NULL,start_at DATETIME NOT NULL,capacity INT NOT NULL,reserved INT NOT NULL DEFAULT 0,
 UNIQUE(store_id,start_at),FOREIGN KEY(store_id) REFERENCES store(store_id),CHECK(capacity>0),CHECK(reserved>=0 AND reserved<=capacity)
) ENGINE=InnoDB;
CREATE TABLE contract (
 contract_id INT AUTO_INCREMENT PRIMARY KEY,contract_no VARCHAR(40) NOT NULL UNIQUE,contract_date DATE NOT NULL,rent_days INT NOT NULL,contract_type VARCHAR(20) NOT NULL,
 customer_id INT NOT NULL,employee_id INT,skill_id TINYINT,store_id INT NOT NULL,return_store_id INT,total_amount DECIMAL(12,2) NOT NULL DEFAULT 0,
 deposit_amount DECIMAL(12,2) NOT NULL DEFAULT 0,deposit_status VARCHAR(20) NOT NULL DEFAULT '未收',status VARCHAR(20) NOT NULL,
 slot_id INT,booking_slot VARCHAR(50),booking_expire_time DATETIME,slot_quota INT,member_count INT,cancel_time DATETIME,cancel_reason VARCHAR(255),
 overdue_flag TINYINT NOT NULL DEFAULT 0,created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY(customer_id) REFERENCES customer(customer_id),FOREIGN KEY(employee_id) REFERENCES employee(employee_id),FOREIGN KEY(skill_id) REFERENCES skill_level(skill_id),
 FOREIGN KEY(store_id) REFERENCES store(store_id),FOREIGN KEY(return_store_id) REFERENCES store(store_id),FOREIGN KEY(slot_id) REFERENCES booking_capacity(slot_id),
 CHECK(rent_days>0),CHECK(total_amount>=0),CHECK(deposit_amount>=0),CHECK(contract_type IN ('即时到店','预约预租','团体')),
 CHECK(status IN ('预约中','执行中','已逾期','已完成','已取消')),CHECK(status IN ('预约中','已取消') OR employee_id IS NOT NULL)
) ENGINE=InnoDB;
CREATE TABLE purchase_order (
 po_id INT AUTO_INCREMENT PRIMARY KEY,po_no VARCHAR(40) NOT NULL UNIQUE,supplier_id INT NOT NULL,supplier_name VARCHAR(100) NOT NULL,supplier_contact VARCHAR(50),
 supplier_phone VARCHAR(30),supplier_address VARCHAR(255),purchase_date DATE NOT NULL,item_detail JSON NOT NULL,total_amount DECIMAL(12,2) NOT NULL,
 accept_status VARCHAR(20) NOT NULL DEFAULT '待到货',accept_date DATE,accept_employee_id INT,reject_reason VARCHAR(255),store_id INT NOT NULL,stock_in_date DATE,remark VARCHAR(255),
 FOREIGN KEY(supplier_id) REFERENCES supplier(supplier_id),FOREIGN KEY(store_id) REFERENCES store(store_id),FOREIGN KEY(accept_employee_id) REFERENCES employee(employee_id),CHECK(total_amount>=0)
) ENGINE=InnoDB;
CREATE TABLE purchase_line (
 line_id INT AUTO_INCREMENT PRIMARY KEY,po_id INT NOT NULL,category_id INT NOT NULL,qty INT NOT NULL,price DECIMAL(10,2) NOT NULL,accepted_qty INT NOT NULL DEFAULT 0,rejected_qty INT NOT NULL DEFAULT 0,
 FOREIGN KEY(po_id) REFERENCES purchase_order(po_id),FOREIGN KEY(category_id) REFERENCES equip_category(category_id),CHECK(qty>0 AND price>=0),CHECK(accepted_qty>=0 AND rejected_qty>=0 AND accepted_qty+rejected_qty<=qty)
) ENGINE=InnoDB;
CREATE TABLE equipment (
 equipment_id INT PRIMARY KEY,equipment_name VARCHAR(100) NOT NULL,description VARCHAR(255),category_id INT NOT NULL,skill_id TINYINT,purchase_date DATE,purchase_cost DECIMAL(10,2),retail_price DECIMAL(10,2),
 daily_rate DECIMAL(10,2) NOT NULL,status VARCHAR(20) NOT NULL DEFAULT '可租',storage_location VARCHAR(100),store_id INT NOT NULL,current_store_id INT NOT NULL,
 purchase_line_id INT,in_transfer_id INT,lock_flag TINYINT NOT NULL DEFAULT 0,lock_time DATETIME,lock_contract_id INT,rent_count INT NOT NULL DEFAULT 0,maint_count INT NOT NULL DEFAULT 0,
 aging_alert TINYINT NOT NULL DEFAULT 0,scrap_status VARCHAR(20),scrap_reason VARCHAR(255),scrap_residual_value DECIMAL(10,2),
 FOREIGN KEY(category_id) REFERENCES equip_category(category_id),FOREIGN KEY(skill_id) REFERENCES skill_level(skill_id),FOREIGN KEY(store_id) REFERENCES store(store_id),
 FOREIGN KEY(current_store_id) REFERENCES store(store_id),FOREIGN KEY(purchase_line_id) REFERENCES purchase_line(line_id),FOREIGN KEY(lock_contract_id) REFERENCES contract(contract_id),CHECK(daily_rate>=0)
) ENGINE=InnoDB;
CREATE TABLE contract_item (
 item_id INT AUTO_INCREMENT PRIMARY KEY,contract_id INT NOT NULL,equipment_id INT NOT NULL,item_name VARCHAR(100) NOT NULL,quantity INT NOT NULL DEFAULT 1,
 daily_rate DECIMAL(10,2) NOT NULL,line_amount DECIMAL(12,2) NOT NULL,rent_out_time DATETIME,return_time DATETIME,return_store_id INT,return_employee_id INT,
 item_status VARCHAR(20) NOT NULL DEFAULT '已锁定',overdue_amount DECIMAL(12,2) DEFAULT 0,
 active_equipment_id INT GENERATED ALWAYS AS (CASE WHEN item_status IN ('已锁定','在租') THEN equipment_id ELSE NULL END) STORED,
 UNIQUE(active_equipment_id),FOREIGN KEY(contract_id) REFERENCES contract(contract_id),FOREIGN KEY(equipment_id) REFERENCES equipment(equipment_id),
 FOREIGN KEY(return_store_id) REFERENCES store(store_id),FOREIGN KEY(return_employee_id) REFERENCES employee(employee_id),CHECK(quantity=1)
) ENGINE=InnoDB;
CREATE TABLE contract_change (
 change_id INT AUTO_INCREMENT PRIMARY KEY,contract_id INT NOT NULL,item_id INT,change_type VARCHAR(20) NOT NULL,before_data JSON NOT NULL,after_data JSON NOT NULL,
 diff_amount DECIMAL(12,2) NOT NULL,employee_id INT NOT NULL,change_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,remark VARCHAR(255),
 FOREIGN KEY(contract_id) REFERENCES contract(contract_id),FOREIGN KEY(item_id) REFERENCES contract_item(item_id),FOREIGN KEY(employee_id) REFERENCES employee(employee_id)
) ENGINE=InnoDB;
CREATE TABLE compensation (
 comp_id INT AUTO_INCREMENT PRIMARY KEY,contract_id INT NOT NULL,customer_id INT NOT NULL,equipment_id INT NOT NULL,item_id INT NOT NULL,comp_reason VARCHAR(20) NOT NULL,
 assessed_amount DECIMAL(12,2) NOT NULL,actual_amount DECIMAL(12,2) NOT NULL DEFAULT 0,deposit_offset DECIMAL(12,2) NOT NULL DEFAULT 0,
 employee_id INT NOT NULL,comp_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,status VARCHAR(20) NOT NULL,remark VARCHAR(255),
 UNIQUE(item_id),FOREIGN KEY(contract_id) REFERENCES contract(contract_id),FOREIGN KEY(customer_id) REFERENCES customer(customer_id),FOREIGN KEY(equipment_id) REFERENCES equipment(equipment_id),
 FOREIGN KEY(item_id) REFERENCES contract_item(item_id),FOREIGN KEY(employee_id) REFERENCES employee(employee_id),CHECK(assessed_amount>=0),CHECK(actual_amount>=0 AND deposit_offset>=0 AND actual_amount+deposit_offset<=assessed_amount)
) ENGINE=InnoDB;
CREATE TABLE maint_order (
 mo_id INT AUTO_INCREMENT PRIMARY KEY,mo_no VARCHAR(40) NOT NULL UNIQUE,equipment_id INT NOT NULL,store_id INT NOT NULL,apply_date DATE NOT NULL,fault_desc VARCHAR(500) NOT NULL,
 status VARCHAR(20) NOT NULL DEFAULT '待分配',contractor_id INT,prev_contractor_id INT,reassign_time DATETIME,repair_date DATE,repair_minutes INT,hourly_rate DECIMAL(10,2),repair_fee DECIMAL(12,2),
 accept_score TINYINT,accept_employee_id INT,accept_time DATETIME,is_rework TINYINT NOT NULL DEFAULT 0,create_employee_id INT NOT NULL,remark VARCHAR(500),
 created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 active_equipment_id INT GENERATED ALWAYS AS (CASE WHEN accept_time IS NULL AND status<>'无法修复' THEN equipment_id ELSE NULL END) STORED,UNIQUE(active_equipment_id),
 FOREIGN KEY(equipment_id) REFERENCES equipment(equipment_id),FOREIGN KEY(store_id) REFERENCES store(store_id),FOREIGN KEY(contractor_id) REFERENCES contractor(contractor_id),
 FOREIGN KEY(accept_employee_id) REFERENCES employee(employee_id),FOREIGN KEY(create_employee_id) REFERENCES employee(employee_id),
 CHECK(repair_minutes IS NULL OR (repair_minutes>=0 AND MOD(repair_minutes,15)=0)),CHECK(accept_score IS NULL OR accept_score BETWEEN 1 AND 5)
) ENGINE=InnoDB;
CREATE TABLE maint_material (
 material_id INT AUTO_INCREMENT PRIMARY KEY,mo_id INT NOT NULL,material_name VARCHAR(100) NOT NULL,quantity INT NOT NULL,unit_cost DECIMAL(10,2) NOT NULL,amount DECIMAL(12,2) NOT NULL,replace_time DATETIME,active_flag TINYINT NOT NULL DEFAULT 1,remark VARCHAR(255),
 FOREIGN KEY(mo_id) REFERENCES maint_order(mo_id),CHECK(quantity>0 AND unit_cost>=0 AND amount>=0)
) ENGINE=InnoDB;
CREATE TABLE payment (
 payment_id BIGINT AUTO_INCREMENT PRIMARY KEY,payment_no VARCHAR(40) NOT NULL UNIQUE,contract_id INT,source_type VARCHAR(20) NOT NULL,source_id INT NOT NULL,
 flow_direction VARCHAR(10) NOT NULL,biz_category VARCHAR(20) NOT NULL,amount DECIMAL(12,2) NOT NULL,count_in_revenue TINYINT NOT NULL,pay_channel VARCHAR(50),receipt_ref VARCHAR(80) NOT NULL UNIQUE,
 pay_status VARCHAR(20) NOT NULL DEFAULT '已支付',occurred_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,settle_period VARCHAR(24),settle_status VARCHAR(20) NOT NULL DEFAULT '未结算',
 store_id INT NOT NULL,employee_id INT NOT NULL,reversal_of BIGINT,refund_of BIGINT,remark VARCHAR(255),created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY(contract_id) REFERENCES contract(contract_id),FOREIGN KEY(store_id) REFERENCES store(store_id),FOREIGN KEY(employee_id) REFERENCES employee(employee_id),
 FOREIGN KEY(reversal_of) REFERENCES payment(payment_id),FOREIGN KEY(refund_of) REFERENCES payment(payment_id),CHECK(amount>0),
 CHECK(flow_direction IN ('收入','支出')),CHECK(biz_category NOT IN ('押金收','押金退') OR count_in_revenue=0)
) ENGINE=InnoDB;
CREATE TABLE transfer (
 transfer_id INT AUTO_INCREMENT PRIMARY KEY,transfer_no VARCHAR(40) NOT NULL UNIQUE,equipment_id INT NOT NULL,from_store_id INT NOT NULL,to_store_id INT NOT NULL,
 operator_id INT NOT NULL,transfer_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,reason VARCHAR(255),approve_status VARCHAR(20) NOT NULL DEFAULT '待审批',approved_by INT,received_at DATETIME,received_by INT,remark VARCHAR(255),
 FOREIGN KEY(equipment_id) REFERENCES equipment(equipment_id),FOREIGN KEY(from_store_id) REFERENCES store(store_id),FOREIGN KEY(to_store_id) REFERENCES store(store_id),
 FOREIGN KEY(operator_id) REFERENCES employee(employee_id),FOREIGN KEY(approved_by) REFERENCES employee(employee_id),FOREIGN KEY(received_by) REFERENCES employee(employee_id),CHECK(from_store_id<>to_store_id)
) ENGINE=InnoDB;
ALTER TABLE equipment ADD CONSTRAINT fk_equipment_transfer FOREIGN KEY(in_transfer_id) REFERENCES transfer(transfer_id);
CREATE TABLE stocktake (
 stocktake_id INT AUTO_INCREMENT PRIMARY KEY,stocktake_no VARCHAR(40) NOT NULL,store_id INT NOT NULL,stocktake_date DATE NOT NULL,operator_id INT NOT NULL,equipment_id INT NOT NULL,
 system_qty INT NOT NULL,actual_qty INT NOT NULL,profit_qty INT NOT NULL,loss_qty INT NOT NULL,handle_status VARCHAR(20) NOT NULL DEFAULT '待处理',remark VARCHAR(255),snapshot_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 UNIQUE(stocktake_no,equipment_id),FOREIGN KEY(store_id) REFERENCES store(store_id),FOREIGN KEY(operator_id) REFERENCES employee(employee_id),FOREIGN KEY(equipment_id) REFERENCES equipment(equipment_id),CHECK(system_qty IN (0,1) AND actual_qty IN (0,1))
) ENGINE=InnoDB;
CREATE TABLE shift (
 shift_id INT AUTO_INCREMENT PRIMARY KEY,employee_id INT NOT NULL,store_id INT NOT NULL,shift_date DATE NOT NULL,start_time TIME NOT NULL,end_time TIME NOT NULL,shift_type VARCHAR(20) NOT NULL DEFAULT '正常',remark VARCHAR(255),created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 UNIQUE(employee_id,shift_date),FOREIGN KEY(employee_id) REFERENCES employee(employee_id),FOREIGN KEY(store_id) REFERENCES store(store_id),CHECK(start_time>='08:00:00' AND end_time<='22:00:00' AND start_time<end_time)
) ENGINE=InnoDB;
CREATE TABLE shift_request (
 request_id INT AUTO_INCREMENT PRIMARY KEY,shift_id INT NOT NULL,applicant_id INT NOT NULL,other_shift_id INT,target_employee_id INT,change_spec TEXT NOT NULL,
 approver_id INT,decision VARCHAR(16) NOT NULL DEFAULT '待审批',decided_at DATETIME,
 FOREIGN KEY(shift_id) REFERENCES shift(shift_id),FOREIGN KEY(applicant_id) REFERENCES employee(employee_id),FOREIGN KEY(other_shift_id) REFERENCES shift(shift_id),
 FOREIGN KEY(target_employee_id) REFERENCES employee(employee_id),FOREIGN KEY(approver_id) REFERENCES employee(employee_id)
) ENGINE=InnoDB;
CREATE TABLE request_log (request_id VARCHAR(64) PRIMARY KEY,digest CHAR(64) NOT NULL,result_ref TEXT NOT NULL,principal_id INT NOT NULL,created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(principal_id) REFERENCES principal(principal_id)) ENGINE=InnoDB;
CREATE TABLE period_close (
 close_id INT AUTO_INCREMENT PRIMARY KEY,store_id INT NOT NULL,period_key VARCHAR(24) NOT NULL,start_date DATE NOT NULL,end_date DATE NOT NULL,closed_by INT NOT NULL,snapshot JSON NOT NULL,closed_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 UNIQUE(store_id,period_key),FOREIGN KEY(store_id) REFERENCES store(store_id),FOREIGN KEY(closed_by) REFERENCES employee(employee_id)
) ENGINE=InnoDB;
CREATE TABLE salary_result (
 result_id INT AUTO_INCREMENT PRIMARY KEY,employee_id INT NOT NULL,period_key VARCHAR(24) NOT NULL,rule_version VARCHAR(40) NOT NULL,workload JSON NOT NULL,base_pay DECIMAL(12,2) NOT NULL,bonus DECIMAL(12,2) NOT NULL,approved_by INT NOT NULL,
 UNIQUE(employee_id,period_key),FOREIGN KEY(employee_id) REFERENCES employee(employee_id),FOREIGN KEY(approved_by) REFERENCES employee(employee_id)
) ENGINE=InnoDB;
CREATE TABLE audit_log (
 log_id BIGINT AUTO_INCREMENT PRIMARY KEY,principal_id INT,employee_id INT,actor_type VARCHAR(20) NOT NULL,operate_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,module VARCHAR(50) NOT NULL,
 table_name VARCHAR(50) NOT NULL,record_id BIGINT,action VARCHAR(30) NOT NULL,before_value JSON,after_value JSON,ip_address VARCHAR(45),is_high_risk TINYINT NOT NULL DEFAULT 0,remark VARCHAR(255),
 FOREIGN KEY(principal_id) REFERENCES principal(principal_id),FOREIGN KEY(employee_id) REFERENCES employee(employee_id)
) ENGINE=InnoDB;
CREATE TABLE business_rule (
 rule_key VARCHAR(64) PRIMARY KEY,rule_value VARCHAR(255),rule_version VARCHAR(40),approved_by INT,approved_at DATETIME,
 FOREIGN KEY(approved_by) REFERENCES employee(employee_id)
) ENGINE=InnoDB;
CREATE INDEX ix_contract_store ON contract(store_id,status,contract_date);
ALTER TABLE store ADD COLUMN created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE store ADD COLUMN updated_at DATETIME;
ALTER TABLE employee ADD COLUMN created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employee ADD COLUMN updated_at DATETIME;
ALTER TABLE equip_category ADD COLUMN created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE equip_category ADD COLUMN updated_at DATETIME;
ALTER TABLE equipment ADD COLUMN created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE equipment ADD COLUMN updated_at DATETIME;
ALTER TABLE purchase_order ADD COLUMN created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE purchase_order ADD COLUMN updated_at DATETIME;
ALTER TABLE contract ADD COLUMN updated_at DATETIME;
ALTER TABLE contract_item ADD COLUMN created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE contract_item ADD COLUMN updated_at DATETIME;
ALTER TABLE maint_order ADD COLUMN updated_at DATETIME;
ALTER TABLE contractor ADD COLUMN created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE contractor ADD COLUMN updated_at DATETIME;
ALTER TABLE supplier ADD COLUMN created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;
CREATE INDEX ix_equipment_current ON equipment(current_store_id,status,category_id);
CREATE INDEX ix_payment_period ON payment(store_id,occurred_at,settle_status);
CREATE INDEX ix_audit_time ON audit_log(operate_time);
INSERT INTO skill_level VALUES(1,'初级','初次接触或基础滑行',1),(2,'中级','熟练转弯与控制',2),(3,'高级','复杂雪道',3),(4,'专家+','专业级',4);
INSERT INTO business_rule(rule_key) VALUES('booking_hold_minutes'),('overdue_daily_multiplier'),('points_discount_per_point'),('salary_sales_rate'),('salary_order_bonus'),('salary_return_bonus'),('salary_maint_bonus');
