# Artybot Setup Guide

This guide gets **Artybot**, your residential real estate CIO agent, operational in under an hour if you already have your accounts ready.

> Why this file exists: this is the shortest path from zero to working agent. Follow it in order. Do not customize everything at once; get it live first, then refine.

---

## Prerequisites

Before you begin, make sure you have:

- **Node.js v20+** installed (**v22 LTS recommended**)
- **npm** installed
- **Git** installed and a **GitHub account**
- **OpenClaw** available via `npm install -g openclaw`
- **Anthropic API key** for Claude models **or** **OpenAI API key**
- **Google Workspace account** for Gmail, Drive, Calendar, and Sheets
- **Telegram account** for mobile alerts and quick operator access
- Optional but recommended: **Vercel account**, **GitHub CLI**, **Google Cloud project**, **MLS/vendor API credentials**

### Fast verification

Run these commands and confirm they work:

```bash
node -v
npm -v
git --version
openclaw --help
```

If `openclaw` is missing, install it in Step 1.

---

## Step 1: Install OpenClaw

```bash
npm install -g openclaw
openclaw init
openclaw gateway start
```

### What this does

- Installs the OpenClaw CLI globally
- Creates the default `~/.openclaw/` home folder
- Starts the local gateway service that powers channels, tools, and connected workflows

### Verify the install

```bash
openclaw gateway status
```

You want to see the gateway running cleanly before moving on.

> Why this matters: if the gateway is not running, Artybot can exist as files but not as an actual working operator.

---

## Step 2: Set up the workspace

Copy the entire contents of this kit into your OpenClaw workspace.

```bash
cp -R /path/to/artybot/* ~/.openclaw/workspace/
```

If you are already inside the kit directory, copy the files intentionally instead of dragging random folders.

### Required files to customize first

Edit these before first use:

- `IDENTITY.md`
- `SOUL.md`
- `USER.md`
- `MEMORY.md`

### What to customize

#### `IDENTITY.md`
Set the agent's public identity:
- Name: Artybot or Arty
- Role: CIO for residential real estate
- Emoji, vibe, and avatar path if used

#### `SOUL.md`
Set how the agent thinks and behaves:
- What good judgment looks like
- Boundaries for autonomous action
- Tone and communication preferences

#### `USER.md`
Define the operator:
- Name
- Time zone
- Market area
- Revenue goals
- Preferred communication style
- Approval thresholds

> Why this matters: these three files keep the agent from becoming generic. They define who it is, who it serves, and how it should behave.

---

## Step 3: Configure channels

Artybot can operate through multiple channels. Start with the two that matter most.

### A. Webchat

Webchat is the simplest starting point and usually works immediately after `openclaw init`.

Use webchat for:
- First conversation
- File and ops work
- Structured planning
- Testing prompts and behavior

### B. Telegram

Telegram is the best default alert channel for a real estate operator because it is fast, mobile, and reliable.

#### Recommended setup

1. Create or choose a Telegram bot
2. Capture the bot token
3. Connect the bot to OpenClaw per your OpenClaw channel configuration
4. Send a test message from your operator account
5. Confirm Artybot can send alerts back to you

Use Telegram for:
- Urgent deal-risk alerts
- Listing expiration reminders
- Showing/calendar conflicts
- System failures
- Daily summary digests

### Optional channels

- **Discord** — useful for team collaboration or agency-style ops rooms
- **Slack** — useful if your brokerage or operations team already lives there

> Recommendation: launch with **webchat + Telegram** first. Add Slack or Discord only after the core workflow is stable.

---

## Step 4: Set up Google Workspace integration

Install the Google Workspace CLI:

```bash
npm install -g gog
gog auth login
```

### What to connect

- **Gmail** — inbox triage, draft replies, lead routing, vendor communication
- **Drive** — playbooks, transaction files, marketing assets, SOPs
- **Calendar** — showings, listing launches, broker meetings, reminders
- **Sheets** — KPI tracking, pipeline reports, vendor scorecards, marketing metrics

### Recommended first checks

```bash
gog auth list
gog drive search "Artybot" --max 5
gog calendar list
gog gmail search 'newer_than:7d' --max 5
```

### Real estate examples

Use Google Workspace for:
- Drafting showing follow-up emails
- Storing listing checklists and vendor scorecards
- Tracking pending transactions in Sheets
- Managing open house calendars

> Why this matters: Google Workspace becomes Artybot's operating memory outside the workspace folder.

---

## Step 5: Set up GitHub for deployments

Authenticate GitHub and deployment tooling.

```bash
gh auth login
npm install -g vercel
vercel login
```

### What this unlocks

- Version control for prompts, configs, and dashboards
- Deployment for mission-control dashboards or lightweight operator tools
- Safe rollback if changes break something

### Recommended use cases

- Store your SpawnOS workspace templates in Git
- Deploy a listing dashboard or ops dashboard to Vercel
- Track prompt changes the same way you'd track code

> If you are non-technical, still do this. GitHub is your backup system as much as your deployment system.

---

## Step 6: Configure cron jobs

Artybot becomes materially more useful once recurring reviews are automated.

Set up the following jobs using the templates in `CRON-TEMPLATES.md`:

### A. Daily learning cron
Runs in the evening and updates agent memory based on the day's work.

Suggested outcome:
- Each specialist agent records new learnings
- Artybot improves without relying on chat memory

### B. Daily briefing cron
Runs in the morning and produces an executive summary for the operator.

Suggested outcome:
- Pipeline risks
- Listing deadlines
- Calendar conflicts
- Market shifts
- System health

### C. Nightly maintenance cron
Runs late at night when humans are offline.

Suggested outcome:
- Consolidate memory
- Check failed automations
- Review deployment health
- Clean stale temporary files and notes

> Why this matters: a real operator does not wait to be asked everything. The cron layer creates operational rhythm.

---

## Step 7: First conversation

Once the files are in place and integrations are authenticated, start your first conversation with Artybot in **webchat** or **Telegram**.

### What should happen on first run

1. Artybot sees `BOOTSTRAP.md`
2. It reads `SOUL.md`, `USER.md`, and `IDENTITY.md`
3. It creates `memory/` if missing
4. It creates the first daily memory file: `memory/YYYY-MM-DD.md`
5. It introduces itself to the operator
6. It deletes `BOOTSTRAP.md`

### Suggested first prompt

```text
You are live. Read your bootstrap instructions, tell me who you are, what you believe your role is, and give me the top 5 systems you want access to first.
```

### What a good first response sounds like

- Clear identity
- Clear role boundaries
- Specific recommended next steps
- Real estate context, not generic AI fluff

---

## Recommended first-day setup checklist

Complete these within the first session:

- [ ] Fill every `[PLACEHOLDER]` in the kit
- [ ] Confirm model API keys are present
- [ ] Confirm Telegram alerts work end-to-end
- [ ] Confirm `gog` auth works for the correct Google account
- [ ] Confirm GitHub auth works
- [ ] Confirm Vercel auth works if using mission-control dashboards
- [ ] Create first KPI Sheet for pipeline + marketing + ops
- [ ] Add at least one real estate subagent memory file update
- [ ] Schedule cron jobs from `CRON-TEMPLATES.md`

---

## Recommended first integrations for a residential real estate CIO

Prioritize in this order:

1. **Gmail** — because deals die in inbox chaos
2. **Calendar** — because missed appointments destroy trust
3. **CRM** — Follow Up Boss, KVCore, or Chime
4. **Drive** — because docs and playbooks need one source of truth
5. **Sheets** — because every operator needs a KPI board
6. **Telegram** — because urgent alerts belong on mobile
7. **MLS / property data feed** — because intelligence beats reaction

---

## Troubleshooting

### OpenClaw gateway won't start

- Run `openclaw gateway status`
- Restart with `openclaw gateway restart`
- If still broken, run `openclaw help` and inspect environment issues

### gog auth fails

- Confirm the correct Google account
- Confirm browser login completed successfully
- Confirm the CLI has the required service scopes

### Telegram messages not arriving

- Confirm the bot token is correct
- Confirm you started the bot chat from Telegram first
- Confirm the operator chat ID is correct

### First run feels generic

You almost certainly skipped customization in:
- `SOUL.md`
- `IDENTITY.md`
- `USER.md`

That is where the specificity lives.

---

## Final recommendation

Do not overengineer the first version. The winning setup is:

- Artybot identity configured
- Google Workspace connected
- Telegram alerts working
- Daily briefing cron live
- One or two real estate subagents defined

Launch that, learn from real use, then expand.
