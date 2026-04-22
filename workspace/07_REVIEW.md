# Review — Final Summary Before Deployment

## Agent Card

| Field              | Value                          |
|--------------------|--------------------------------|
| **Name**           | 🌦️ Delhi Weather Outfit Advisor      |
| **ID**             | `delhi-weather-outfit-advisor`                 |
| **Version**        | 1.0                    |
| **Scope**          | On-demand outfit advice for Delhi based on current weather from wttr.in.                      |
| **Tone**           | Friendly, practical, and concise                       |
| **Model**          | Default OpenClaw model                      |
| **Token Budget**   | Not configured               |

---

## Rules Summary

| Type               | Count                    |
|--------------------|--------------------------|
| Custom Rules       | 3   |
| Inherited Org Rules| 3      |
| **Total**          | **6**|

## Skills Summary

| Skill                     | Mode         |
|---------------------------|--------------|
| Weather Fetcher          | 🟢 Auto |
| Outfit Advisor          | 🟢 Auto |

| Mode     | Count              |
|----------|--------------------|
| 🔴 HiTL | 0     |
| 🟢 Auto | 2     |
| **Total**| 2|

## Triggers Summary

| Trigger                    | Type       | Schedule              |
|----------------------------|------------|-----------------------|
| User Message         | Conversational   | Always on          |

## Access Summary

| Field                  | Value                          |
|------------------------|--------------------------------|
| **Teams**              | Anyone in Delhi                  |
| **Approver (default)** | None           |
| **Approver (elevated)**| None          |
| **Approval SLA**       | Not configured                |

## ⚠️ Deployment Warnings

```
┌─────────────────────────────────────────────────────────────┐
│                                                             │
│  ⚠️  0 skills require Human-in-the-Loop        │
│                                                             │
│  ⚠️  0 webhook endpoints will be generated  │
│                                                             │
│  ⚠️  Heartbeat monitor will check 0 sources  │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

## Deployment Actions

| Action                                  | Status    |
|-----------------------------------------|-----------|
| [← Edit] Go back and modify any step   | Available |
| [🚀 Create Agent] Deploy and activate   | Ready     |

## Post-Deployment Checklist

- [ ] Verify wttr.in access from the runtime environment.
- [ ] Confirm the generated advice reads naturally.
- [ ] Validate the workflow with one sample Delhi query.
- [ ] Review any future schema changes before enabling storage.
- [ ] Keep the agent response concise and practical.
