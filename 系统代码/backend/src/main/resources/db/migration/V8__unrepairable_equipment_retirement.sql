INSERT INTO audit_log(actor_type,module,table_name,record_id,action,before_value,after_value,is_high_risk)
SELECT '系统','equipment','equipment',e.equipment_id,'历史无法修复自动报废',
       '{"status":"待处理"}',
       CONCAT('{"status":"已报废","scrap_status":"维修报废","mo_id":',m.mo_id,'}'),0
FROM equipment e JOIN maint_order m ON m.equipment_id=e.equipment_id
WHERE e.status='待处理' AND e.lock_flag=0 AND e.in_transfer_id IS NULL
  AND m.status='无法修复'
  AND NOT EXISTS (SELECT 1 FROM maint_order newer WHERE newer.equipment_id=m.equipment_id AND newer.mo_id>m.mo_id);

UPDATE equipment e
SET status='已报废',scrap_status='维修报废',
    scrap_reason=(SELECT LEFT(CONCAT('维修单 ',m.mo_no,' 判定无法修复：',COALESCE(NULLIF(m.remark,''),m.fault_desc)),255)
                  FROM maint_order m WHERE m.equipment_id=e.equipment_id ORDER BY m.mo_id DESC LIMIT 1),
    scrap_residual_value=COALESCE(scrap_residual_value,0)
WHERE e.status='待处理' AND e.lock_flag=0 AND e.in_transfer_id IS NULL
  AND EXISTS (SELECT 1 FROM maint_order m WHERE m.equipment_id=e.equipment_id AND m.status='无法修复'
              AND NOT EXISTS (SELECT 1 FROM maint_order newer WHERE newer.equipment_id=m.equipment_id AND newer.mo_id>m.mo_id));
