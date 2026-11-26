DELIMITER $$
CREATE TRIGGER equipment_skill_insert BEFORE INSERT ON equipment FOR EACH ROW
BEGIN
 DECLARE needs_skill INT;
 SELECT need_skill_flag INTO needs_skill FROM equip_category WHERE category_id=NEW.category_id;
 IF needs_skill=0 AND NEW.skill_id IS NOT NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Accessory equipment cannot have a skill level'; END IF;
 IF needs_skill=1 AND NEW.skill_id IS NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='This equipment requires a skill level'; END IF;
END$$
CREATE TRIGGER equipment_skill_update BEFORE UPDATE ON equipment FOR EACH ROW
BEGIN
 DECLARE needs_skill INT;
 SELECT need_skill_flag INTO needs_skill FROM equip_category WHERE category_id=NEW.category_id;
 IF needs_skill=0 AND NEW.skill_id IS NOT NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Accessory equipment cannot have a skill level'; END IF;
 IF needs_skill=1 AND NEW.skill_id IS NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='This equipment requires a skill level'; END IF;
END$$
CREATE TRIGGER category_skill_update BEFORE UPDATE ON equip_category FOR EACH ROW
BEGIN
 IF NEW.need_skill_flag=0 AND EXISTS(SELECT 1 FROM equipment WHERE category_id=NEW.category_id AND skill_id IS NOT NULL) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Existing equipment has a skill level'; END IF;
 IF NEW.need_skill_flag=1 AND EXISTS(SELECT 1 FROM equipment WHERE category_id=NEW.category_id AND skill_id IS NULL) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Existing equipment has no skill level'; END IF;
END$$
CREATE TRIGGER audit_no_update BEFORE UPDATE ON audit_log FOR EACH ROW BEGIN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Audit records are append only'; END$$
CREATE TRIGGER audit_no_delete BEFORE DELETE ON audit_log FOR EACH ROW BEGIN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Audit records cannot be deleted'; END$$
CREATE TRIGGER payment_no_delete BEFORE DELETE ON payment FOR EACH ROW BEGIN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Ledger entries cannot be deleted'; END$$
CREATE TRIGGER payment_no_overwrite BEFORE UPDATE ON payment FOR EACH ROW
BEGIN
 IF NOT(NEW.payment_id<=>OLD.payment_id) OR NOT(NEW.payment_no<=>OLD.payment_no) OR NOT(NEW.contract_id<=>OLD.contract_id)
 OR NOT(NEW.source_type<=>OLD.source_type) OR NOT(NEW.source_id<=>OLD.source_id) OR NOT(NEW.flow_direction<=>OLD.flow_direction)
 OR NOT(NEW.biz_category<=>OLD.biz_category) OR NOT(NEW.amount<=>OLD.amount) OR NOT(NEW.count_in_revenue<=>OLD.count_in_revenue)
 OR NOT(NEW.pay_channel<=>OLD.pay_channel) OR NOT(NEW.receipt_ref<=>OLD.receipt_ref) OR NOT(NEW.pay_status<=>OLD.pay_status)
 OR NOT(NEW.occurred_at<=>OLD.occurred_at) OR NOT(NEW.store_id<=>OLD.store_id) OR NOT(NEW.employee_id<=>OLD.employee_id)
 OR NOT(NEW.reversal_of<=>OLD.reversal_of) OR NOT(NEW.refund_of<=>OLD.refund_of) OR NOT(NEW.remark<=>OLD.remark)
 OR NOT(NEW.created_at<=>OLD.created_at) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Append a reversal instead of overwriting a ledger entry'; END IF;
 IF OLD.settle_status='已结算' AND (NOT(NEW.settle_status<=>OLD.settle_status) OR NOT(NEW.settle_period<=>OLD.settle_period)) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='A closed ledger period cannot be changed'; END IF;
END$$
CREATE TRIGGER salary_no_update BEFORE UPDATE ON salary_result FOR EACH ROW BEGIN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Approved salary snapshots are immutable'; END$$
CREATE TRIGGER salary_no_delete BEFORE DELETE ON salary_result FOR EACH ROW BEGIN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Approved salary snapshots cannot be deleted'; END$$
CREATE TRIGGER close_no_update BEFORE UPDATE ON period_close FOR EACH ROW BEGIN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Closed period snapshots are immutable'; END$$
CREATE TRIGGER close_no_delete BEFORE DELETE ON period_close FOR EACH ROW BEGIN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Closed period snapshots cannot be deleted'; END$$
DELIMITER ;
