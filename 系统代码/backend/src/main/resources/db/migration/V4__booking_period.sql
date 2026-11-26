ALTER TABLE contract ADD COLUMN planned_start_at DATETIME;
ALTER TABLE contract ADD COLUMN planned_return_at DATETIME;
ALTER TABLE contract ADD CONSTRAINT ck_contract_planned_period CHECK (
 (planned_start_at IS NULL AND planned_return_at IS NULL) OR
 (planned_start_at IS NOT NULL AND planned_return_at IS NOT NULL AND planned_return_at>planned_start_at)
);
