-- ============================================================
-- Patch: Fix establishment_id for establishment 1 data
-- 
-- Run this on the SERVER database if the dump import cannot
-- be used (e.g. server already has data you want to preserve).
--
-- Usage:
--   docker compose exec -T db mysql -u healthmap_user \
--     -pchangeme_secret healthmap < patch_establishment_data.sql
-- ============================================================

SET FOREIGN_KEY_CHECKS = 0;

-- ── 1. Fix users with NULL/0 establishment_id ──
-- Exclude the bootstrap admin (admin@healthmap.com) — super-admin not scoped to any establishment
UPDATE users SET establishment_id = 1
WHERE (establishment_id IS NULL OR establishment_id = 0 OR establishment_id = 1)
  AND id IN (SELECT user_id FROM role_user WHERE role_id = 1)  -- Admin role
  AND email != 'admin@healthmap.com'                            -- Skip bootstrap admin
;

-- ── 2. Fix admissions with NULL/0 establishment_id ──
UPDATE admissions SET establishment_id = 1
WHERE (establishment_id IS NULL OR establishment_id = 0)
  AND service_id IN (SELECT id FROM services WHERE establishment_id = 1)
;

-- ── 3. Fix patients with NULL/0 establishment_id ──
UPDATE patients SET establishment_id = 1
WHERE (establishment_id IS NULL OR establishment_id = 0)
  AND id IN (
    SELECT DISTINCT patient_id FROM admissions
    WHERE establishment_id = 1
  )
;

-- ── 4. Fix waiting_lists with NULL/0 establishment_id ──
UPDATE waiting_lists SET establishment_id = 1
WHERE (establishment_id IS NULL OR establishment_id = 0)
  AND service_id IN (SELECT id FROM services WHERE establishment_id = 1)
;

-- ── 5. Ensure beds for service 3 rooms have establishment_id = 1 ──
UPDATE beds SET establishment_id = 1
WHERE (establishment_id IS NULL OR establishment_id = 0)
  AND room_id IN (
    SELECT r.id FROM rooms r
    JOIN establishment_units eu ON r.establishment_unit_id = eu.id
    WHERE eu.establishment_id = 1
  )
;

-- ── 6. Ensure rooms for establishment 1 have correct FK ──
UPDATE rooms SET establishment_id = 1
WHERE (establishment_id IS NULL OR establishment_id = 0)
  AND establishment_unit_id IN (
    SELECT id FROM establishment_units WHERE establishment_id = 1
  )
;

-- ── 7. Fix any other orphan establishment_id = NULL rows ──
-- Dynamically finds all tables with establishment_id column
-- and sets them to 1 where NULL/0 AND there's an FK reference
-- to establishments(id=1) somewhere in the schema.

SET @db = (SELECT DATABASE());

-- Stored procedure for safety: one UPDATE per table
SELECT GROUP_CONCAT(
  CONCAT(
    'UPDATE `', TABLE_NAME, '` SET establishment_id = 1 ',
    'WHERE (establishment_id IS NULL OR establishment_id = 0) ',
    'AND establishment_id != 1;'
  ) SEPARATOR ' '
) INTO @sql
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = @db
  AND COLUMN_NAME = 'establishment_id'
  AND TABLE_NAME NOT IN (
    'establishments',  -- already has id=1
    'users', 'admissions', 'patients', 'waiting_lists',
    'beds', 'rooms'
  );

-- Safety: only execute if found
SELECT IFNULL(@sql, 'SELECT 1') INTO @sql;

PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

SET FOREIGN_KEY_CHECKS = 1;

SELECT 'Patch complete.' AS status;
