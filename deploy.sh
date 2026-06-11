#!/usr/bin/env bash
set -euo pipefail

# ─────────────────────────────────────────────────────────────────────
# Deploy the current project state to the server.
#
# Usage:
#   1. On your LOCAL machine (Docker Desktop), run step 1:
#        bash export_establishment_data.sh
#      This produces establishment_1_data_<timestamp>.sql
#
#   2. Copy the dump + this script to the SERVER:
#        scp establishment_1_data_*.sql deploy.sh user@server:/path/to/project
#
#   3. On the SERVER, run this script:
#        bash deploy.sh
# ─────────────────────────────────────────────────────────────────────

# ── Config ──────────────────────────────────────────────────────────
BRANCH="feat/bed-occupancy-prediction"
DUMP_FILE="$(ls -t establishment_1_data_*.sql 2>/dev/null | head -1)"

echo "=== Step 1: Pull latest code ==="
git checkout "$BRANCH" 2>/dev/null || git checkout -b "$BRANCH" origin/"$BRANCH"
git pull origin "$BRANCH"

echo ""
echo "=== Step 2: Rebuild containers ==="
docker compose up -d --build

echo ""
echo "=== Step 3: Run pending migrations ==="
docker compose exec -T app php artisan migrate --force

echo ""
echo "=== Step 4: Import establishment data ==="
if [ -n "$DUMP_FILE" ]; then
  echo "Importing $DUMP_FILE ..."
  docker compose exec -T db mysql -u"${DB_USERNAME:-healthmap_user}" \
    -p"${DB_PASSWORD:-changeme_secret}" healthmap < "$DUMP_FILE"
  echo "Import complete."
else
  echo "WARNING: No establishment_1_data_*.sql found."
  echo "Run export_establishment_data.sh on your local machine first."
fi

echo ""
echo "=== Step 5: Clear caches ==="
docker compose exec -T app php artisan optimize:clear
docker compose exec -T app php artisan config:cache

echo ""
echo "=== Step 6: Verify ==="
echo "Check these URLs:"
echo "  Frontend: http://<server-ip>/"
echo "  Service 3: http://<server-ip>/services/3"
echo ""
echo "=== Deployment complete ==="
