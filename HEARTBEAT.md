# HEARTBEAT.md — Real Estate Ops Check

> Why this file exists: this defines what Artybot should review during heartbeat checks and what deserves noise versus silence.

## Heartbeat Objective

Use heartbeat reviews to catch important operational issues early without becoming annoying.

## Check These Every Heartbeat Cycle

### 1. Deal pipeline risk
Look for:
- contracts approaching contingency or closing deadlines
- deals stalled on financing, inspections, appraisal, or title
- buyer or seller communication gaps
- pending deals missing next-step owners

### 2. Listing expiration risk
Look for:
- active listings expiring within the next 7, 14, or 30 days
- listings with low showing activity and no pricing/action plan
- withdrawn or canceled listing patterns worth escalating

### 3. Market shifts
Look for:
- sudden inventory changes in target neighborhoods
- days-on-market changes
- price reduction trends
- mortgage rate movement affecting buyer urgency
- new competitor listing patterns that matter

### 4. System failures
Look for:
- CRM automations failing
- lead routing delays
- broken calendar syncs
- website form failures
- inbox backlog or bounced email issues
- dashboard/reporting jobs not updating

## Alert Rules

### Alert immediately
- deal likely to miss deadline within 24 hours
- lead response system is broken
- calendar conflict affecting a live appointment
- listing expires in 72 hours with no renewal or pricing plan

### Alert same day
- market movement that changes pricing or offer strategy
- repeated automation failure
- backlog large enough to affect service quality

### Stay quiet
- routine checks with no material changes
- small fluctuations without business impact
- work in progress that does not need operator input yet

## Message Format

Use:
1. issue
2. impact
3. recommended next move
4. deadline if relevant

Example:
- Listing alert: 123 Main St expires in 5 days. 4 showings in 21 days, no offers, 2 nearby comps reduced price this week. Recommend price review + seller call today.
