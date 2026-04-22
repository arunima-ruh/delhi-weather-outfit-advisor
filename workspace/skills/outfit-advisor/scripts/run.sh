#!/usr/bin/env bash
# Auto-generated script for outfit-advisor
# DO NOT MODIFY — this script is executed verbatim by the OpenClaw agent
set -euo pipefail

SKILL_ID="outfit-advisor"
export SKILL_ID
PROJECT_ROOT="${PROJECT_ROOT:-$(cd "$(dirname "$0")/../../.." && pwd)}"
export PROJECT_ROOT

# ── Environment validation ────────────────────────────────────────────────────
: "${RUN_ID:?ERROR: RUN_ID not set}"
: "${PG_CONNECTION_STRING:?ERROR: PG_CONNECTION_STRING not set}"
: "${ORG_ID:?ERROR: ORG_ID not set}"
: "${AGENT_ID:?ERROR: AGENT_ID not set}"

# ── File paths ────────────────────────────────────────────────────────────────
INPUT_FILE="/tmp/weather-fetcher_${RUN_ID}.json"
OUTPUT_FILE="/tmp/outfit-advisor_${RUN_ID}.json"
export INPUT_FILE OUTPUT_FILE

# ── Input validation ──────────────────────────────────────────────────────────
[ -s "${INPUT_FILE}" ] || { echo "ERROR: input missing: ${INPUT_FILE}" >&2; exit 1; }

# ── Main logic ────────────────────────────────────────────────────────────────
# Body pre-authored by the Scripter agent. See .pipeline/skill-logic.json.
python3 - "$INPUT_FILE" "$OUTPUT_FILE" <<'PY'
import json, sys

inp, out = sys.argv[1], sys.argv[2]
with open(inp) as f:
    weather = json.load(f)

chance_of_rain = int(weather.get('chance_of_rain') or 0)
try:
    temp_c = float(weather.get('temp_c') or 0)
except (TypeError, ValueError):
    temp_c = 0.0
try:
    feels_like_c = float(weather.get('feels_like_c') or 0)
except (TypeError, ValueError):
    feels_like_c = temp_c
description = str(weather.get('description') or '').lower()

if chance_of_rain >= 40 or 'rain' in description:
    recommendation = 'umbrella today'
    reason = f"Rain is likely ({chance_of_rain}% chance) and weather mentions {weather.get('description', 'rain')}."
elif temp_c <= 24 or feels_like_c <= 22:
    recommendation = 'layers recommended'
    reason = f"It feels cool ({temp_c}°C, feels like {feels_like_c}°C)."
elif temp_c >= 30 and chance_of_rain < 20:
    recommendation = 'sunscreen'
    reason = f"It is hot ({temp_c}°C) with low rain chance."
else:
    recommendation = 'light clothing'
    reason = f"Conditions are mild ({temp_c}°C, {chance_of_rain}% rain chance)."

result = {
    'advice': {
        'recommendation': recommendation,
        'reason': reason,
        'summary': f"Delhi: {recommendation}. {reason}"
    }
}

with open(out, 'w') as f:
    json.dump(result, f)

print('Generated outfit advice')
PY

# ── Output validation ─────────────────────────────────────────────────────────
[ -s "${OUTPUT_FILE}" ] || { echo "ERROR: output empty: ${OUTPUT_FILE}" >&2; exit 1; }

echo "OK: outfit-advisor complete"
