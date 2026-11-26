CREATE TABLE booking_request (
 application_id INT AUTO_INCREMENT PRIMARY KEY, application_no VARCHAR(40) NOT NULL UNIQUE,
 store_id INT NOT NULL,customer_id INT NOT NULL,submitted_by INT NOT NULL,
 planned_start_at DATETIME NOT NULL,planned_return_at DATETIME NOT NULL,
 application_body JSON NOT NULL,estimated_total DECIMAL(12,2) NOT NULL,
 status VARCHAR(20) NOT NULL DEFAULT '待核实',contract_id INT,
 reviewed_by INT,reviewed_at DATETIME,review_note VARCHAR(500),
 created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY(store_id) REFERENCES store(store_id),FOREIGN KEY(customer_id) REFERENCES customer(customer_id),
 FOREIGN KEY(submitted_by) REFERENCES principal(principal_id),FOREIGN KEY(contract_id) REFERENCES contract(contract_id),
 FOREIGN KEY(reviewed_by) REFERENCES employee(employee_id),
 CHECK(planned_return_at>planned_start_at),CHECK(estimated_total>=0),
 CHECK(status IN ('待核实','已确认','已驳回','已撤回','已过期'))
) ENGINE=InnoDB;
CREATE INDEX ix_booking_review ON booking_request(store_id,status,planned_start_at);
