# TOOLS-CHECKLIST.md — Install + Access Checklist

> Why this file exists: this is the operator's preflight checklist for getting Artybot fully equipped.

## Core installs

```bash
npm install -g openclaw
npm install -g gog          # Google Workspace CLI
npm install -g vercel       # Deploy sites and dashboards
gh auth login               # GitHub CLI authentication
```

## Optional but recommended

```bash
npm install -g clawhub      # Skill marketplace
brew install jq             # JSON processing
npm install puppeteer       # PDF generation / browser scripting inside a project
```

## Accounts and API keys required

### Required model access
- **Anthropic API key** for Claude models **or**
- **OpenAI API key** for GPT models

### Required business tooling
- **Google Cloud / Google Workspace auth** for `gog`
- **Telegram Bot Token** for alert delivery
- **GitHub account** for version control
- **Vercel Token / login** for deployments

### Optional real estate data access
- **Zillow / Redfin API access** if available
- **MLS API / RETS / RESO access** if available through brokerage or vendor
- **CRM API credentials** for Follow Up Boss, KVCore, Chime, or other platform
- **Transaction management API / export access** for Dotloop or SkySlope

## Recommended verification checklist

- [ ] `openclaw` runs successfully
- [ ] `openclaw gateway status` shows healthy
- [ ] `gog auth list` shows the right Google account
- [ ] `gh auth status` succeeds
- [ ] `vercel whoami` succeeds
- [ ] Telegram bot can send and receive a test message
- [ ] Workspace files are copied into `~/.openclaw/workspace/`
- [ ] All `[PLACEHOLDER]` values are replaced in core identity files

## Recommended first external systems to connect

1. Gmail
2. Calendar
3. CRM
4. Google Drive
5. Google Sheets KPI dashboard
6. Telegram
7. MLS or property-data source

## Notes

- If you are unsure whether a tool is truly needed, do not add it yet
- Fewer, well-integrated tools beat a bloated stack
- Every paid tool should justify itself through revenue, cost savings, or reduced risk
