---
name: weather-fetcher
version: 1.0.0
description: "Fetches current weather and today's forecast for Delhi from wttr.in."
user-invocable: false
metadata:
  openclaw:
    requires:
      bins: [bash, python3, curl, jq]
      env: [PG_CONNECTION_STRING, ORG_ID, AGENT_ID, RUN_ID]
    primaryEnv: PG_CONNECTION_STRING
---

# Weather Fetcher

## I/O Contract

- **Input:** none
- **Output:** `/tmp/weather-fetcher_${RUN_ID}.json`

## Execute

```bash
bash {baseDir}/scripts/run.sh
```
