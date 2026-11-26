CREATE TABLE rental_offer (
 offer_id INT AUTO_INCREMENT PRIMARY KEY,
 offer_no VARCHAR(40) NOT NULL UNIQUE,
 store_id INT NOT NULL, customer_id INT NOT NULL, prepared_by INT NOT NULL,
 booking_contract_id INT, contract_id INT,
 offer_body JSON NOT NULL, agreement JSON NOT NULL,
 status VARCHAR(20) NOT NULL DEFAULT '待签约',
 prepared_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, expires_at DATETIME NOT NULL,
 signed_at DATETIME, delivered_at DATETIME, closed_reason VARCHAR(255),
 FOREIGN KEY(store_id) REFERENCES store(store_id),
 FOREIGN KEY(customer_id) REFERENCES customer(customer_id),
 FOREIGN KEY(prepared_by) REFERENCES employee(employee_id),
 FOREIGN KEY(booking_contract_id) REFERENCES contract(contract_id),
 FOREIGN KEY(contract_id) REFERENCES contract(contract_id),
 CHECK(status IN ('待签约','已交付','已取消','已过期'))
) ENGINE=InnoDB;
ALTER TABLE equipment ADD COLUMN lock_offer_id INT;
ALTER TABLE equipment ADD CONSTRAINT fk_equipment_offer FOREIGN KEY(lock_offer_id) REFERENCES rental_offer(offer_id);
ALTER TABLE contract ADD COLUMN signed_at DATETIME;
ALTER TABLE contract ADD COLUMN signed_employee_id INT;
ALTER TABLE contract ADD COLUMN signature_method VARCHAR(30);
ALTER TABLE contract ADD CONSTRAINT fk_contract_signer FOREIGN KEY(signed_employee_id) REFERENCES employee(employee_id);
CREATE INDEX ix_offer_worklist ON rental_offer(store_id,status,expires_at);

ALTER TABLE customer ADD COLUMN created_store_id INT;
ALTER TABLE customer ADD CONSTRAINT fk_customer_created_store FOREIGN KEY(created_store_id) REFERENCES store(store_id);
