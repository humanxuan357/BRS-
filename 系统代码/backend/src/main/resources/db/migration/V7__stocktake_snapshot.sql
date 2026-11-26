ALTER TABLE stocktake ADD COLUMN snapshot_state JSON;
ALTER TABLE shift_request ADD COLUMN decision_note VARCHAR(500);
