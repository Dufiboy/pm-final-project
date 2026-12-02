# Competitive Analysis & Journey Map (Module 2, answered)

> **Module 2 · Lab 2 · Deliverable 2.** Answered copy of `02-discovery/competitive-and-journey.md`. The original template is unchanged.
> **Builds on:** [Day 1 Problem Hook](./Day%201%20-%20Problem%20Hook%20and%20Value%20Proposition%20-%20Answered.md). **Feeds into:** [Day 2 Hypothesis & Metrics](./Day%202%20-%20Hypothesis%20and%20Metrics%20-%20Answered.md).
> Drafted from the RouteLogic research notes (UXR-01 to UXR-12) and the bug reports. Each claim cites its source. Revise the wording in your own words before submitting.

## Responses

**Role: who are you solving for?**
Fleet coordinator (dispatcher) at a mid-size third-party logistics operator. They assign routes, track driver status, and close out each shift. (UXR-02, UXR-09)

**Goal: what is this user ultimately trying to achieve?**
Get the day's routes out on time, keep drivers on the right route when plans change, and close the shift accurately.

**Friction: the main barrier stopping them**
Route changes don't reach the driver for 8 to 15 minutes, so drivers keep going the wrong way (BUG-2044). The dispatch board also lags, so a delivered stop can still show as "in progress" (BUG-2072). The compliance step takes 14.6 minutes against a 3-minute benchmark (M3 workflow data).

Quote: *"I reassign a route and the driver doesn't see it for ten, fifteen minutes… We keep a WhatsApp group as the real system."* (UXR-02)

**External tools the user is forced to use**
- A WhatsApp group with drivers, which is the real dispatch channel (UXR-02).
- Paper manifests, which drivers carry as a backup (UXR-12). This is the driver's side, but it changes what the coordinator can rely on.
- Other tools, such as spreadsheets, are not in the research yet. Check this with a coordinator before you claim it.

**The process: the manual steps they take**
1. Assign or reassign the route in the app.
2. Message the driver in WhatsApp to confirm the change, because the app update may not arrive for 8 to 15 minutes (UXR-02, BUG-2044).
3. Check where each driver is by asking in WhatsApp, because the board lags 20 to 60 minutes (UXR-09, BUG-2072).
4. Log compliance checks in the app, which takes about 15 minutes (M3 Snapshot 2).
5. Close the shift through the handoff and file the daily report, which run about 11 and 10 minutes against benchmarks of 4.5 and 3 (M3 Snapshot 2).

**Core frustration: where the process feels most broken**
The board says one thing and the driver does another, so the coordinator can't trust what they see and has to verify everything by message. (UXR-09: *"I can't trust the board."*)

**The evidence: a quote or behavior from the research**
- UXR-02: the WhatsApp group is "the real system."
- UXR-09: "A stop shows 'in progress' when it was delivered an hour ago."
- BUG-2044: reassignments take 8 to 15 minutes, with no push notification on route change.

**Journey map**
No visual journey map is linked yet. The stages below are the journey as a table.

| Stage | What the coordinator does | Where it breaks | Evidence |
|---|---|---|---|
| Plan the day | Loads the fleet view and assigns routes in the optimizer | Optimizer ignores closures and loading docks, so overrides happen daily (UXR-05) | BUG-2068 |
| Dispatch changes | Reassigns a route | Driver sees it 8 to 15 minutes later, with no push | UXR-02, BUG-2044 |
| Confirm with drivers | Messages drivers in WhatsApp | The app becomes a second, slower system | UXR-02 |
| Track status | Checks the board, then asks drivers when it looks wrong | Board lags 20 to 60 minutes | UXR-09, BUG-2072 |
| Close the shift | Logs compliance, completes the handoff, files the report | Compliance takes about 15 minutes against 3 | M3 Snapshot 2 |

**Competitors**
The research names one competitor: a leaner product that "just does routing well," which an enterprise account was evaluating (UXR-04). The notes don't name it. Before this section is complete, research at least two competitors and compare them on the coordinator's friction, not on feature lists.
