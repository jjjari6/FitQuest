#!/usr/bin/env bash
set -euo pipefail

BASE_URL="${BASE_URL:-http://localhost:3000}"
USER_ID="${USER_ID:-550e8400-e29b-41d4-a716-446655440001}"

echo "1/5 Health"
curl -fsS "$BASE_URL/" >/dev/null

echo "2/5 GET store"
curl -fsS "$BASE_URL/api/store" >/dev/null

echo "3/5 GET workouts"
curl -fsS "$BASE_URL/api/workouts" >/dev/null

echo "4/5 GET dashboard"
curl -fsS "$BASE_URL/api/dashboard/$USER_ID" >/dev/null

echo "5/5 POST notification"
curl -fsS -X POST "$BASE_URL/api/notifications" \
  -H "Content-Type: application/json" \
  -d "{\"user_id\":\"$USER_ID\",\"title\":\"Prototype 2 Smoke Test\",\"message\":\"API write endpoint works\",\"notification_type\":\"reminder\"}" \
  >/dev/null

echo "PASS: FitQuest API smoke test completed successfully."
