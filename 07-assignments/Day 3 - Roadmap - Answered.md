# Roadmap: RouteLogic Velocity (Answered)

> **Module 4 · ★ Deliverable 4.** Answered copy of `04-roadmap/roadmap-prd-prototype.md`. The original template is unchanged.
> Scenario B · RouteLogic Velocity · 4-week pilot, 3 accounts · 2 engineers, 1 designer, 1 CS lead.
> Scores and lanes below come from the Roadmap Builder export. The AI baseline still needs its own LLM run in a fresh chat, so the override answers are marked to fill in.

> **Builds on:** [Day 2 Hypothesis & Metrics](./Day%202%20-%20Hypothesis%20and%20Metrics%20-%20Answered.md) (the anchors below) and [Day 1 Problem Hook](./Day%201%20-%20Problem%20Hook%20and%20Value%20Proposition%20-%20Answered.md). **Feeds into:** [Day 3 Simplified PRD](./Day%203%20-%20Simplified%20PRD%20-%20Answered.md), which details the Now feature (B3).

## Pre-work · Strategic anchors

| Anchor | Answer | Source |
|---|---|---|
| **Persona** | Fleet coordinator (dispatcher) who assigns routes and closes out the shift | M2, UXR-02, UXR-09 |
| **Primary success metric** | Shift-handoff completion for coordinators: 31% → 45% or higher in 6 weeks | M3, Hypothesis |
| **Moment of misery** | The compliance step takes 14.6 minutes against a 3-minute benchmark, so coordinators run dispatch in WhatsApp | M2, M3 Snapshot 2 |
| **Guardrail metric** | Compliance check completeness must not drop below the current rate | M3, Hypothesis |

## Step 1 · Human baseline

**Instinctive quick wins (before the AI):**
- **B1 One-Click Compliance Checklist.** It targets the largest gap in the workflow: +11.6 minutes over benchmark, and the step where the workflow loses 23 points.
- **B3 Shift Handoff Wizard.** It targets the second-largest gap (+6.8 minutes) and the 31% handoff completion.

**Unlisted feature to consider adding:** *Reassignment push to drivers* (fixes the 8–15 minute delay in BUG-2044, a Critical bug from UXR-02). It is not in the backlog.

## Step 2 · Scores (Roadmap Builder export)

| Feature | Value | Effort | Quadrant | Decision | Rationale |
|---|---|---|---|---|---|
| B1 One-Click Compliance Checklist | 5 | 3 | Major Project | Next | _add your rationale_ |
| B2 Smart Daily Report Auto-Fill | _blank_ | _blank_ | _blank_ | _blank_ | _score this, or leave it out with a reason_ |
| B3 Shift Handoff Wizard | 5 | 2 | Quick Win | Now | _add your rationale_ |
| B4 Mobile-First Coordinator Dashboard | 2 | 5 | Time Sinker | Cut | _add your rationale_ |
| B5 Step Progress Indicator | 2 | 1 | Fill-In | Later | _add your rationale_ |
| B6 Driver Alert Notifications | 2 | 4 | Time Sinker | Cut | _add your rationale_ |
| B7 Contextual AI ETA Display | 1 | 2 | Fill-In | Later | _add your rationale_ |
| B8 Fleet Analytics Manager View | 1 | 4 | Time Sinker | Cut | _add your rationale_ |
| B9 Compliance Audit Trail Export | 2 | 2 | Fill-In | Later | _add your rationale_ |
| B10 In-App Coordinator Training | 2 | 2 | Fill-In | Later | _add your rationale_ |

**Check before you submit:**
- **B2 is unscored.** Score it, or record why it is left out.
- **Rationales are empty.** The builder asks for one line per feature.

## Step 3 · Override and decide

**Where did you override the AI?** _(feature, old vs. new score, why)_
_Fill in once you have the AI baseline. Two cases to check against your evidence:_
- **B6 Driver Alert Notifications (scored Value 2, Cut):** BUG-2044 is a Critical bug, and drivers act on stale routes (UXR-02). Cutting B6 needs a reason that the pilot metric is more important. Otherwise it belongs in Next.
- **B1 One-Click Compliance Checklist (scored Next, not Now):** it has the highest Value (5) and is the direct test of the primary metric. Moving it to Now or keeping it in Next needs a stated reason. Your draft says Now.

**Did the AI over-value a Sales or Engineering request that the M2 interviews don't support?**
_Fill in. Check B8 Fleet Analytics Manager View (Sales): managers already rate Reporting 4.5, so the research doesn't show a need. Cut is consistent with that._

**Did it underweight something the M3 cohort or funnel data strongly supports?**
_Fill in. Check B9 Compliance Audit Trail Export (Value 2, Later) against the guardrail. If the pilot changes compliance logging, an audit export may be needed to keep completeness._

## Step 4 · Roadmap lanes (builder)

| Lane | Features |
|---|---|
| **Now** (pilot, 4 weeks, 3 accounts) | B3 Shift Handoff Wizard |
| **Next** (GA release, weeks 5–8) | B1 One-Click Compliance Checklist |
| **Later** (backlog) | B5 Step Progress Indicator, B7 Contextual AI ETA Display, B9 Compliance Audit Trail Export, B10 In-App Coordinator Training |
| **Cut list** | B4 Mobile-First Coordinator Dashboard, B6 Driver Alert Notifications, B8 Fleet Analytics Manager View |

**My "Now" lane (this sprint):** _Fill in. The builder has only B3 in Now. Decide whether B1 belongs in the pilot with it, since the pilot is 4 weeks and the team is 2 engineers._

**What I cut, and the "no" I am protecting the scope from:** _Fill in. The cut list includes B6, which I would challenge against BUG-2044. Your "no" should be specific: for example, no manager dashboards during the pilot._

**Prototype / roadmap screenshot:** _Not yet created. Take a screenshot of the builder's roadmap once the rationales are filled in._

---

**Builder note:** the anchor fields in the builder show the labels twice ("Moment of misery: Moment of misery: …" and "Guardrail metric: Guardrail metric: …"). Remove the repeated label in the builder so the export reads cleanly.
