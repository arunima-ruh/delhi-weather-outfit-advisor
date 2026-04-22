---
name: outfit-advisor
version: 1.0.0
description: "Applies pure Python rules to recommend umbrella today, layers recommended, sunscreen, or light clothing."
user-invocable: false
metadata:
  openclaw:
    requires:
      bins: [bash, python3]
      env: [PG_CONNECTION_STRING, ORG_ID, AGENT_ID, RUN_ID]
    primaryEnv: PG_CONNECTION_STRING
---

# Outfit Advisor

## I/O Contract

- **Input:** `/tmp/weather-fetcher_${RUN_ID}.json`
- **Output:** `/tmp/outfit-advisor_${RUN_ID}.json`

## Execute

```bash
bash {baseDir}/scripts/run.sh
```
