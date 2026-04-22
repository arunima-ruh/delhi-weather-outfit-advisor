# Workflow — End-to-End Process Flow

## Complete Workflow

```
┌──────────────────────────────────────────────────────────────────────────┐
│   PHASE 1: Ingest Weather                                                │
│   User asks for Delhi outfit advice ← [T1]                               │
│           ↓                                                              │
│   Fetch current Delhi conditions from wttr.in ← [Auto]                  │
│           ↓                                                              │
│   Normalize weather fields into structured JSON ← [Auto]                │
│           ↓                                                              │
│   If weather data is missing → return a short error message             │
│   If weather data is valid → continue to advice generation              │
├──────────────────────────────────────────────────────────────────────────┤
│   PHASE 2: Recommend Outfit                                              │
│   Apply recommendation rules to temperature, rain chance, and summary   │
│           ↓                                                              │
│   Produce a concise outfit recommendation ← [Auto]                     │
│           ↓                                                              │
│   Return the advice and reason to the user ← [Auto]                     │
└──────────────────────────────────────────────────────────────────────────┘
```

## Exception Handling

| Exception                        | Agent Action                          | Escalation           |
|----------------------------------|---------------------------------------|----------------------|
| wttr.in returns non-200 response  | Report that weather data is temporarily unavailable. | None  |
| Weather payload is incomplete     | Use conservative fallback logic or ask the user to try again. | None  |
| Recommendation logic receives invalid values | Coerce safe defaults and continue. | None  |
