# CRON-TEMPLATES.md — Ready-to-Use Recurring Jobs

> Why this file exists: Artybot becomes valuable when recurring reviews happen automatically, not only when a human remembers to ask.

## Before You Enable Cron Jobs

- Make sure OpenClaw is installed and the gateway is stable
- Confirm the workspace files are customized
- Confirm alert channels and Google auth are working
- Start conservative: fewer reliable jobs beat many noisy jobs

---

## 1. Daily Market Briefing (Morning)

**Purpose:** Give the operator a concise view of market movement, listing deadlines, and operational priorities before the day gets messy.

**Suggested schedule:** Weekdays at 7:00 AM local time

**Cron example:**
```cron
0 7 * * 1-5 [PLACEHOLDER: command to trigger Artybot morning briefing]
```

**Should include:**
- new listings and notable comp movement in target areas
- active listings with weak showing activity
- pending deal deadlines in next 7 days
- appointments or calendar conflicts
- follow-up backlog and urgent system failures

---

## 2. Daily Learning per Agent (Evening, Staggered)

**Purpose:** Let each specialist consolidate what it learned so memory compounds over time.

**Suggested schedule:** Stagger between 6:30 PM and 8:30 PM to avoid collisions.

**Example stagger:**
```cron
30 18 * * * [PLACEHOLDER: Scout learning job]
45 18 * * * [PLACEHOLDER: Closer learning job]
00 19 * * * [PLACEHOLDER: Beacon learning job]
15 19 * * * [PLACEHOLDER: Vault learning job]
30 19 * * * [PLACEHOLDER: Pulse learning job]
45 19 * * * [PLACEHOLDER: Nexus learning job]
```

**Should include:**
- what worked
- what failed
- repeatable playbooks worth keeping
- updates to `memory/agents/*.md`

---

## 3. Nightly Maintenance (Deploy + Consolidate)

**Purpose:** Keep the operating system clean and reduce silent breakage.

**Suggested schedule:** Daily at 11:30 PM local time

**Cron example:**
```cron
30 23 * * * [PLACEHOLDER: nightly maintenance command]
```

**Tasks to include:**
- consolidate daily memory into durable notes when needed
- check deployment status for mission-control dashboards
- verify automations ran successfully
- identify stale temp files, failed jobs, or duplicated docs
- prepare next-day priority list if obvious

---

## 4. Weekly Review (Sunday)

**Purpose:** Step back from day-to-day noise and improve the system.

**Suggested schedule:** Sunday at 6:00 PM local time

**Cron example:**
```cron
0 18 * * 0 [PLACEHOLDER: weekly review command]
```

**Should include:**
- 3 wins
- 3 risks
- 3 improvements
- software or vendor ROI review
- stack recommendations: keep / fix / replace

---

## 5. Listing Expiration Alerts

**Purpose:** Catch listing risk before it becomes embarrassment.

**Suggested schedule:** Daily at 8:15 AM

**Cron example:**
```cron
15 8 * * * [PLACEHOLDER: listing expiration scan]
```

**Alert conditions:**
- listings expiring in 30 days
- listings expiring in 14 days
- listings expiring in 7 days
- listings expiring in 3 days with no action plan

**Recommended output:**
- address
- expiration date
- days on market
- showing count or activity note
- recommended next step

---

## 6. Client Follow-Up Reminders

**Purpose:** Protect service quality and prevent lead leakage.

**Suggested schedule:** Every weekday at 4:30 PM

**Cron example:**
```cron
30 16 * * 1-5 [PLACEHOLDER: follow-up reminder scan]
```

**Should include:**
- new leads untouched for > 15 minutes
- warm leads untouched for > 24 hours
- past clients due for check-in
- showing follow-up missing by end of day

---

## Noise Control Rules

- Do not send the same alert repeatedly without new information
- Escalate only when action is actually needed
- Daily summary > constant interruptions for medium-priority items
- Immediate alerts are for deadline, deal, or system risk

## Recommended Rollout Order

1. Daily Market Briefing
2. Listing Expiration Alerts
3. Client Follow-Up Reminders
4. Nightly Maintenance
5. Weekly Review
6. Specialist Daily Learning jobs
