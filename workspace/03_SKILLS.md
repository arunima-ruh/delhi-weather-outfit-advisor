# Step 3 of 5 — Skills

## Plain English Description (Input)

```
On-demand outfit advice for Delhi based on current weather from wttr.in.
```

## Added Skills

| #    | Skill ID          | Skill Name           | Mode   | Risk Level | Description                |
|------|-------------------|----------------------|--------|------------|----------------------------|
| S1   | `weather-fetcher`  | Weather Fetcher     | Auto  | Low  | Fetches current weather and today's forecast for Delhi from wttr.in.    |
| S2   | `outfit-advisor`  | Outfit Advisor     | Auto  | Low  | Applies pure Python rules to recommend umbrella today, layers recommended, sunscreen, or light clothing.    |

## Execution Mode Summary

| Mode  | Count          | Skill IDs                  |
|-------|----------------|----------------------------|
| HiTL  | 0 | None |
| Auto  | 2 | weather-fetcher, outfit-advisor |

## HiTL Skills — Approval Details

| Skill ID          | Action Requiring Approval        | Approver              |
|-------------------|----------------------------------|-----------------------|
| None | None | None |

## Skill Dependencies (Execution Order)

```
weather-fetcher
    ↓
outfit-advisor
```

## Skills Not Found in Library — Custom Built

| Skill ID              | Reason for Custom Build                |
|-----------------------|----------------------------------------|
| `weather-fetcher`        | wttr.in fetch and normalization is specific to this agent.                            |
| `outfit-advisor`        | Recommendation logic is custom and domain-specific.                            |

## ClawHub Skills Considered but Not Added

| Skill Name        | Relevance | Reason Not Added                    |
|-------------------|-----------|-------------------------------------|
| None — all suggestions accepted  | TBD     | No alternative library skills were needed.                          |
