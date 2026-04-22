# Step 5 of 5 — Access

## User Access

| Field              | Value                          |
|--------------------|--------------------------------|
| **Access Type**    | Open to anyone using the agent                |

### Authorized Teams

| Team               | Access Level | Members (approx) |
|--------------------|-------------|-------------------|
| Anyone in Delhi         | Read / Use   | Not configured |

### Restricted From

| Team / Role          | Reason                          |
|----------------------|---------------------------------|
| Unauthenticated external API writers     | Not needed for this read-only advice agent                    |
| Admin-only destructive actions     | Blocked by factory safety rules                    |

---

## HiTL Approvers

| Skill                | Action                         | Approver             | Fallback Approver    |
|----------------------|--------------------------------|----------------------|----------------------|
| None       | None                     | None         | None      |

### Approval SLA

| Priority   | Max Response Time     |
|------------|-----------------------|
| Normal     | Not configured        |
| High     | Not configured        |
| Critical     | Not configured        |

---

## Model Configuration

| Field                | Value                          |
|----------------------|--------------------------------|
| **Primary Model**    | Default OpenClaw model              |
| **Fallback Model**   | Default fallback model             |
| **Reason**           | Simple on-demand advice with no human approval path               |

### Model Routing (if Auto mode were selected)

| Task Type                        | Recommended Model  |
|----------------------------------|--------------------|
| Weather fetch                  | Default OpenClaw model        |
| Advice generation                  | Default OpenClaw model        |

---

## Token Budget

| Field                  | Value                  |
|------------------------|------------------------|
| **Monthly Budget**     | Not configured       |
| **Alert Threshold**    | Not configured    |
| **Auto-Pause on Limit**| No        |

## Security & Permissions

| Permission                         | Allowed    |
|------------------------------------|------------|
| Read weather data                  | ✅    |
| Generate outfit advice              | ✅    |
| Destructive data changes            | ❌ (HiTL)  |
