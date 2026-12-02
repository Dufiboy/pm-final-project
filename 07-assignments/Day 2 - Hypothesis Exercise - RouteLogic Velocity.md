# Product Hypothesis Exercise: RouteLogic Velocity

**Scenario B · B2B logistics.** Initiative: RouteLogic Velocity, reclaiming operational simplicity for daily users.

> **Drafting note:** The qualitative answers below are drafts built from the research notes (UXR-01 to UXR-12) and bug reports, with the source cited each time. Revise them in your own words before submitting. The reflections are the exercise.

**Builds on:** [Day 1 Problem Hook](./Day%201%20-%20Problem%20Hook%20and%20Value%20Proposition%20-%20Answered.md) for the persona and moment of misery. **Feeds into:** [Day 2 Hypothesis & Metrics](./Day%202%20-%20Hypothesis%20and%20Metrics%20-%20Answered.md).

**Order of work:** Pre-work → Snapshot 1 → Snapshot 2 → Snapshot 3 → Hypothesis. Each snapshot's reflection comes before the next snapshot.

---

## Choosing the persona

**Persona: Fleet coordinator (dispatcher).** The coordinator is the person who assigns routes, tracks status, and files the shift reports, so their workflow is the one the three snapshots measure. The research supports this persona most directly: UXR-02 (fleet dispatcher reassigns routes, then uses WhatsApp as "the real system") and UXR-09 (night-shift dispatcher who can't trust the board). The drivers' pain is real, but the coordinator's workflow is where the snapshots show the leak.

---

## Pre-work · Hypothesis check (qualitative, before the data)

| Field | Draft answer | Source |
|---|---|---|
| **Role** | Fleet coordinator / dispatcher at a mid-size third-party logistics (3PL) operator | UXR-02, UXR-09 |
| **Goal** | Get the day's routes assigned and the shift closed out accurately, and know that drivers are working the right route | UXR-02, UXR-09 |
| **Friction / moment of misery** | Route reassignments take 10–15 minutes to reach the driver, so drivers drive the wrong way. Dispatch status lags, so the board can't be trusted | UXR-02, UXR-09, BUG-2044, BUG-2072 |
| **Current workaround** | A WhatsApp group with drivers, used as "the real system"; the app is used alongside it | UXR-02 |
| **Problem Hook** | If we don't fix dispatch reliability and the daily workflow, enterprise renewals are at risk, because the frontline experience is dragging down adoption even though the admin reporting is valued | UXR-10, Product Health Summary |
| **Value Proposition** | For fleet coordinators, RouteLogic Velocity will make the daily dispatch workflow fast and trustworthy, so the team stops running a parallel WhatsApp system | Mindmap §1 and §5 |

**Qualitative expectation to test:** the coordinator's pain sits in the dispatch and reporting workflow, and the reason for the workaround is that the daily workflow is slow and feels untrustworthy.

---

## Snapshot 1 of 3 · Feature adoption by role

**Key numbers:** Drivers and Coordinators use Live Dispatch Board (88% / 91%), Route Optimizer (72% / 85%), and Compliance Checklist (64% / 77%). Shift Scheduling is used by 42% of coordinators. AI Predictive ETAs is used by 11% of drivers and 23% of coordinators.

**Reflection: does the adoption data confirm the friction?**

- **Confirms:** Coordinators sit on a small set of features and use them heavily. That matches the "does everything, but I use 5%" complaint in UXR-04, and it supports the idea that the daily work happens in a few screens.
- **Contradicts or adds nuance:** The adoption data does not show coordinators avoiding Compliance. 77% of them use it, so the problem is not low use. The problem is that it is slow and heavy to use (see Snapshot 2).
- **Scheduling (42% for coordinators):** This is a real adoption gap, but it is not the moment of misery in my research. No UXR note mentions scheduling, so I would treat it as a question for further research, not as the persona's pain.
- **AI Predictive ETAs (23% coordinators):** Low adoption of a headline feature supports the "unused surface" problem, but it does not tie to a specific workaround.

**Pivot check:** The data does not show my persona avoiding the core tools. It shows them using the tools heavily but slowly. The focus should move from "adoption" to "time per action."

---

## Snapshot 2 of 3 · Coordinator daily dispatch workflow completion

**Key numbers:** Funnel: Open RouteLogic 100% → Load Fleet View 94% → Assign Routes via Optimizer 71% → Log Compliance Checks 48% → Complete Shift Handoff 31% → File Daily Report 18%.

Time vs benchmark: Assign Routes 8.2 min vs 4.0 (+4.2). Log Compliance Checks 14.6 min vs 3.0 (+11.6). Shift Handoff 11.3 vs 4.5 (+6.8). File Daily Report 9.7 vs 3.0 (+6.7). Summed over benchmark, these gaps come to about 30 minutes a day, which lines up with the 31 minutes of daily lost time in Snapshot 3.

**Reflection: does the workflow match the manual workaround?**

- **Confirms:** The biggest drop is between Assign Routes (71%) and Log Compliance (48%), and Compliance Checks take 14.6 minutes against a 3-minute benchmark. The coordinator is spending the most time in exactly the step that the WhatsApp workaround bypasses. This fits UXR-02 (the coordinator uses WhatsApp to get the job done) and BUG-2055 (taps and screens that drive off-platform workarounds).
- **Divergence:** My research did not mention compliance logging. The qualitative pain was about reassignment speed and status accuracy (UXR-02, UXR-09). The data points to a different bottleneck: the admin-heavy step after dispatch. This is a real finding and it changes the problem I am solving.
- **Number check:** The "69% abandon after Route Assignment" figure in the brief does not match the step-to-step funnel. From Assign Routes to Log Compliance, the drop is 71% → 48% (23 points, about 32% of those who assigned routes). The 69% figure matches the overall loss before Shift Handoff (100% → 31%). I would cite the correct figure for each claim.

**Pivot check:** The primary bottleneck is not where my research said the pain was. My initial hunch was about dispatch speed. The data says the bigger leak is compliance logging after the route is assigned. I am pivoting the focus to the compliance step, with dispatch speed as a secondary issue.

---

## Snapshot 3 of 3 · Account health and CSAT by segment

**Key numbers:** Coordinator NPS went from +18 two years ago to −12 now (a 30-point collapse). Manual workaround time went from about 9 minutes a day to 31. Four of five accounts cite complexity as the churn reason. CSAT for coordinators: Core Dispatch 4.1, Compliance 2.2, Scheduling 2.6, Reporting 1.3, AI 2.4. Managers rate Reporting 4.5.

**Reflection: which cell maps most directly to the persona's friction?**

- **The Coordinator × Compliance cell (2.2) is the most direct match.** It is the lowest rating for coordinators outside Reporting, and it sits in the same step where the workflow loses 23 points. Core Dispatch (4.1) is strong, which means the coordinator likes the core dispatch view and dislikes the admin work attached to it.
- **Why this justifies urgency:** NPS fell from +18 to −12, and 4 of 5 accounts cite complexity as the reason for churn. Those two facts tie the coordinator's compliance friction to the renewal risk in the Problem Hook.
- **Nuance:** The manager cell (Compliance 3.9) shows the people who buy the product are satisfied with compliance. The frontline is not. That split is the same tension as in the mindmap's "breadth vs. focus" debate.

**Pivot check:** The persona is not satisfied in any core cell, so no pivot away from the persona is needed. The red cells for the coordinator (Compliance and Reporting) confirm this is the right target.

---

## Step 3 · Craft the hypothesis

| Field | Draft answer |
|---|---|
| **Qualitative evidence (M2)** | "I reassign a route and the driver doesn't see it for ten, fifteen minutes… We keep a WhatsApp group as the real system." (UXR-02). Status is untrustworthy: "I can't trust the board" (UXR-09). |
| **Quantitative evidence (M3)** | Coordinators spend 14.6 min on Compliance Checks vs a 3-min benchmark. Only 31% reach Shift Handoff. Coordinator CSAT for Compliance is 2.2. NPS fell from +18 to −12. |
| **Persona** | Fleet coordinator. Goal: assign routes and close the shift accurately. Confirmed friction: the post-assignment compliance and handoff steps are slow, and the team relies on WhatsApp. |
| **Problem you are solving** | The compliance logging step after route assignment takes almost five times the benchmark, so coordinators skip it or move the work off-platform. |
| **Strategic outcome** | Coordinators finish the shift in the app instead of in WhatsApp. This protects the core dispatch usage that is already strong (4.1) and reduces churn risk tied to complexity. |
| **Primary success metric (initiative signal)** | Compliance step time falls from 14.6 min to 6 min or less, and shift handoff completion rises from 31% to 45% or more, measured over a 6-week pilot. *(Targets are proposals to validate.)* |
| **Guardrail metric (product signal)** | Compliance check completeness must not drop below the current rate. Proof and audit records are a contractual requirement for some customers (mindmap debate: compliance proof vs. speed). |
| **Decision window** | Six-week pilot with a defined set of coordinators. Scale if both success targets are met and the guardrail holds. Pivot if time drops but completeness falls. Kill if neither target moves after three weeks. |

**Your hypothesis statement (draft):**

> Based on coordinator interviews (UXR-02, UXR-09) and the Snapshot 2 workflow data showing Compliance Checks at 14.6 minutes against a 3-minute benchmark, I believe that streamlining compliance logging inside the dispatch flow for fleet coordinators will result in more shifts closed in the app, as measured by a rise in shift-handoff completion from 31% to 45%. I will protect compliance check completeness and will make a go/no-go decision after six weeks of pilot data.

---

## Data notes for the reviewer

These are discrepancies or gaps I found in the snapshot data. They affect the reflections above.

- **Snapshot 1:** The brief says "Everything else is below 25%." That is not true for Shift Scheduling (42% for coordinators).
- **Snapshot 2:** The "69% abandon after Route Assignment" figure does not match the step-to-step funnel (71% → 48%). The 69% figure matches the overall drop before Shift Handoff.
- **Snapshot 3:** The NPS value is printed as ", 12" with the sign missing. I read it as −12, because a 30-point drop from +18 gives −12. The sentence also reads "to to 12."
- **Snapshot 3:** The "Velocity pilot: route-assign speed +34%" line has no sample size, timeframe, or control group, so I did not use it as evidence.
