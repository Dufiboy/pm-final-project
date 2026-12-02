# Roadmap: RouteLogic Velocity (Answered)

> **Module 4 · ★ Deliverable 4.** Answered copy of `04-roadmap/roadmap-prd-prototype.md`. The original template is unchanged.
> Scenario B · RouteLogic Velocity · 4-week pilot, 3 accounts · 2 engineers, 1 designer, 1 CS lead.
> Drafted from our research and the Day 1 and Day 2 answers. The AI baseline has to come from your own LLM run in a fresh chat, so the override answers below are marked to fill in.

## Pre-work · Strategic anchors

| Anchor | Answer | Source |
|---|---|---|
| **Persona** | Fleet coordinator (dispatcher) who assigns routes and closes out the shift | M2, UXR-02, UXR-09 |
| **Primary success metric** | Shift-handoff completion for coordinators: 31% → 45% or higher in 6 weeks | M3, Hypothesis |
| **Moment of misery** | The compliance step takes 14.6 minutes against a 3-minute benchmark, so coordinators run dispatch in WhatsApp | M2, M3 Snapshot 2 |
| **Guardrail metric** | Compliance check completeness must not drop below the current rate | M3, Hypothesis |

## Step 1 · Human baseline

**Instinctive quick wins (before the AI):**
- **B1 One-Click Compliance Checklist.** It targets the largest gap in the workflow: +11.6 minutes over benchmark, and the step where the workflow loses 23 points. It is the direct test of the primary metric.
- **B3 Shift Handoff Wizard.** It targets the second-largest gap (+6.8 minutes) and the 31% handoff completion. A guided flow is usually a small build.

**Unlisted feature to consider adding:** *Reassignment push to drivers* (fixes the 8–15 minute delay in BUG-2044, a Critical bug from UXR-02). It is not in the backlog. Its link to the primary metric is indirect, so I would add it in the builder and score it honestly rather than treat it as a Now item.

## Step 2 · AI baseline

_Fill in after running the "Senior PM" prompt in a fresh LLM chat with the anchors above. Paste the AI's Value and Effort scores here for comparison._

## Step 3 · Override and decide

**Where did you override the AI?** _(feature, old vs. new score, why)_
_Fill in once you have the AI scores. My expected overrides:_
- **B6 Driver Alert Notifications:** I would expect the AI to score it low on Value because it does not move handoff completion directly. I would raise it to Next, because BUG-2044 is Critical and drivers act on stale routes.
- **B7 Contextual AI ETA Display:** I would expect the AI to score it medium. I would lower it, because only 11% of drivers and 23% of coordinators use AI ETAs.

**Did the AI over-value a Sales or Engineering request that the M2 interviews don't support?**
_Fill in. Candidates to check: B8 Fleet Analytics Manager View (Sales) and B10 In-App Coordinator Training (CS). Managers already rate Reporting 4.5, so the manager view solves a problem the research doesn't show._

**Did it underweight something the M3 cohort or funnel data strongly supports?**
_Fill in. Check whether B5 Step Progress Indicator and B9 Compliance Audit Trail Export are scored in line with the drop-off data and the guardrail._

## Lanes (draft, to validate against your AI scores)

| Lane | Features | Reason |
|---|---|---|
| **Now** (this sprint) | B1 One-Click Compliance Checklist, B3 Shift Handoff Wizard | The two largest time gaps on the primary metric |
| **Next** | B2 Smart Daily Report Auto-Fill, B6 Driver Alert Notifications, B9 Compliance Audit Trail Export | B2 depends on B1 data. B6 addresses a Critical bug. B9 protects the guardrail |
| **Later** | B4 Mobile-First Coordinator Dashboard, B5 Step Progress Indicator, B10 In-App Coordinator Training | Useful, but no direct link to the primary metric in the pilot window |
| **Cut** | B7 Contextual AI ETA Display, B8 Fleet Analytics Manager View | Low adoption (11% and 23%), and managers already rate reporting 4.5 |

## Step 4 · Generate

**My "Now" lane (this sprint):**
1. **B1 One-Click Compliance Checklist.** Biggest gap, direct test of the primary metric.
2. **B3 Shift Handoff Wizard.** Second-largest gap, and the handoff step is where the funnel drops to 31%.

**What I cut, and the "no" I am protecting the scope from:**
I cut B7 and B8. The "no" is: **no new AI features and no manager-facing dashboards** during this pilot. Both would add screens to a product that already has too many, and neither moves the coordinator's primary metric.

**Prototype / roadmap screenshot:** _Not yet created. The HTML roadmap comes from the Roadmap Builder, which I can't open from here._
