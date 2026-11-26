-- MySQL 8: open the next 90 calendar days in each operating store.
-- Existing time slots, capacities and reservation counts remain unchanged.
SET @bsr_previous_time_zone = @@SESSION.time_zone;
SET SESSION time_zone = '+08:00';
INSERT IGNORE INTO booking_capacity (store_id, start_at, capacity)
WITH RECURSIVE
  bsr_days(n) AS (SELECT 0 UNION ALL SELECT n + 1 FROM bsr_days WHERE n < 89),
  bsr_steps(n) AS (SELECT 0 UNION ALL SELECT n + 1 FROM bsr_steps WHERE n < 47)
SELECT s.store_id,
       TIMESTAMP(DATE_ADD(CURRENT_DATE, INTERVAL d.n DAY), ADDTIME(s.open_time, SEC_TO_TIME(t.n * 1800))),
       5
FROM store s CROSS JOIN bsr_days d CROSS JOIN bsr_steps t
WHERE s.status = '营业中'
  AND ADDTIME(s.open_time, SEC_TO_TIME(t.n * 1800)) < s.close_time
  AND TIMESTAMP(DATE_ADD(CURRENT_DATE, INTERVAL d.n DAY), ADDTIME(s.open_time, SEC_TO_TIME(t.n * 1800))) > CURRENT_TIMESTAMP;
SET SESSION time_zone = @bsr_previous_time_zone;
