#!/usr/bin/env bash
set -euo pipefail

# ─────────────────────────────────────────────────────────────────────
# Export all establishment_id=1 data from the local Docker MySQL,
# producing a portable .sql file ready to import on the server.
#
# Usage:
#   ./export_establishment_data.sh
#
# Output: establishment_1_data_<timestamp>.sql
# ─────────────────────────────────────────────────────────────────────

DB_CONTAINER="healthmap_db"
DB_NAME="healthmap"
DB_USER="healthmap_user"
DB_PASS="changeme_secret"
OUTPUT="establishment_1_data_$(date +%Y%m%d_%H%M%S).sql"

# Verify the container is running
if ! docker inspect "$DB_CONTAINER" --format='{{.State.Status}}' 2>/dev/null | grep -q running; then
  echo "ERROR: Container $DB_CONTAINER is not running."
  exit 1
fi

echo "Exporting establishment_id=1 data from $DB_CONTAINER:$DB_NAME → $OUTPUT"

# Helper: wrapper around docker exec mysql
MYSQL_CMD() {
  docker exec -i "$DB_CONTAINER" mysql -u"$DB_USER" -p"$DB_PASS" "$DB_NAME" -e "$*" 2>/dev/null
}
MYSQLDUMP_TABLE() {
  local table="$1" where="$2" extra="${3:-}"
  # shellcheck disable=SC2086
  docker exec -i "$DB_CONTAINER" \
    mysqldump -u"$DB_USER" -p"$DB_PASS" \
      --no-create-info --skip-triggers --compact \
      --where="$where" \
      $extra \
      "$DB_NAME" "$table" 2>/dev/null
}

# ── Schema (CREATE TABLE) for context — only the establishment=1 tables ──
{
  echo "-- ============================================================"
  echo "-- Establishment ID = 1 data export"
  echo "-- Exported: $(date -Iseconds)"
  echo "-- Source:   $DB_NAME on $DB_CONTAINER"
  echo "-- ============================================================"
  echo ""
  echo "SET FOREIGN_KEY_CHECKS = 0;"
  echo ""
} > "$OUTPUT"

# ── 1. Establishments (the root) ──
MYSQLDUMP_TABLE "establishments" "id = 1" "--no-create-info" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# ── 2. Establishment units ──
# Check if establishment_unit has establishment_id
if MYSQL_CMD "SHOW COLUMNS FROM establishment_units LIKE 'establishment_id';" | grep -q establishment_id; then
  MYSQLDUMP_TABLE "establishment_units" "establishment_id = 1" >> "$OUTPUT"
else
  # Fall back to JOIN via establishments
  docker exec -i "$DB_CONTAINER" \
    mysqldump -u"$DB_USER" -p"$DB_PASS" \
      --no-create-info --skip-triggers --compact \
      --where="establishment_id IN (SELECT id FROM establishments WHERE id = 1)" \
      "$DB_NAME" "establishment_units" 2>/dev/null >> "$OUTPUT"
fi
echo "" >> "$OUTPUT"

# ── 3. Rooms (belong to establishment_units → establishment) ──
MYSQLDUMP_TABLE "rooms" "establishment_id = 1" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# ── 4. Beds ──
MYSQLDUMP_TABLE "beds" "establishment_id = 1" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# ── 5. Users ──
MYSQLDUMP_TABLE "users" "establishment_id = 1" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# ── 6. Patients ──
MYSQLDUMP_TABLE "patients" "establishment_id = 1" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# ── 7. Admissions ──
MYSQLDUMP_TABLE "admissions" "establishment_id = 1" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# ── 8. Waiting lists ──
MYSQLDUMP_TABLE "waiting_lists" "establishment_id = 1" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# ── 9. Any other table that has establishment_id ──
OTHER_TABLES=$(
  MYSQL_CMD "SELECT TABLE_NAME FROM INFORMATION_SCHEMA.COLUMNS
              WHERE TABLE_SCHEMA = '$DB_NAME'
                AND COLUMN_NAME = 'establishment_id'
                AND TABLE_NAME NOT IN (
                  'establishments','establishment_units','rooms','beds',
                  'users','patients','admissions','waiting_lists'
                );"
)
for table in $OTHER_TABLES; do
  # Skip header line
  [[ "$table" == "TABLE_NAME" ]] && continue
  echo "-- $table" >> "$OUTPUT"
  MYSQLDUMP_TABLE "$table" "establishment_id = 1" >> "$OUTPUT" 2>/dev/null || true
  echo "" >> "$OUTPUT"
done

# ── Close ──
{
  echo "SET FOREIGN_KEY_CHECKS = 1;"
  echo ""
  echo "-- Export complete."
} >> "$OUTPUT"

echo "Done → $OUTPUT ($(wc -l < "$OUTPUT") lines)"
