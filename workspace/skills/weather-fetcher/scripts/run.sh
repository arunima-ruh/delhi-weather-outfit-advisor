#!/usr/bin/env bash
# Auto-generated script for weather-fetcher
# DO NOT MODIFY — this script is executed verbatim by the OpenClaw agent
set -euo pipefail

SKILL_ID="weather-fetcher"
export SKILL_ID
PROJECT_ROOT="${PROJECT_ROOT:-$(cd "$(dirname "$0")/../../.." && pwd)}"
export PROJECT_ROOT

# ── Environment validation ────────────────────────────────────────────────────
: "${RUN_ID:?ERROR: RUN_ID not set}"
: "${PG_CONNECTION_STRING:?ERROR: PG_CONNECTION_STRING not set}"
: "${ORG_ID:?ERROR: ORG_ID not set}"
: "${AGENT_ID:?ERROR: AGENT_ID not set}"

# ── File paths ────────────────────────────────────────────────────────────────
OUTPUT_FILE="/tmp/weather-fetcher_${RUN_ID}.json"
export OUTPUT_FILE

# ── Input validation ──────────────────────────────────────────────────────────
# no input required

# ── Main logic ────────────────────────────────────────────────────────────────
# Body pre-authored by the Scripter agent. See .pipeline/skill-logic.json.
API_KEY="${WTTR_IN_API_KEY:-}"

HTTP_STATUS=$(curl -sS -o /tmp/${SKILL_ID}_raw_${RUN_ID}.json -w "%{http_code}" \
  -X GET "https://wttr.in/Delhi?format=j1" \
  -H "Content-Type: application/json")

if [ "$HTTP_STATUS" != "200" ]; then
  echo "ERROR: wttr.in returned HTTP $HTTP_STATUS"
  cat /tmp/${SKILL_ID}_raw_${RUN_ID}.json
  exit 1
fi

jq '{
  city: "Delhi",
  temp_c: .current_condition[0].temp_C,
  feels_like_c: .current_condition[0].FeelsLikeC,
  humidity: .current_condition[0].humidity,
  description: .current_condition[0].weatherDesc[0].value,
  max_c: .weather[0].maxtempC,
  min_c: .weather[0].mintempC,
  chance_of_rain: (.weather[0].hourly[0].chanceofrain | tonumber)
}' /tmp/${SKILL_ID}_raw_${RUN_ID}.json > "$OUTPUT_FILE"

RECORD_COUNT=$(jq 'length' "$OUTPUT_FILE")
echo "Fetched $RECORD_COUNT record from wttr.in"

# ── Output validation ─────────────────────────────────────────────────────────
[ -s "${OUTPUT_FILE}" ] || { echo "ERROR: output empty: ${OUTPUT_FILE}" >&2; exit 1; }

echo "OK: weather-fetcher complete"
