# Shift Handoff Wizard, Simplified PRD (RouteLogic)

> **Builds on:** [Day 3 Roadmap](./Day%203%20-%20Roadmap%20-%20Answered.md) (B3 is the Now feature) and [Day 2 Hypothesis & Metrics](./Day%202%20-%20Hypothesis%20and%20Metrics%20-%20Answered.md) (the success metric and guardrail).

**Author:** Me · **Status:** Draft · **Target:** High-Fidelity Prototype · **Persona:** Fleet coordinator (dispatcher)

## 1. The Big Picture
- **Vision:** To eliminate off-platform shift handoffs by letting coordinators close the shift in the app in minutes.
- **Press release:** _(not filled in)_
- **Success metric:** Shift-handoff completion, 31% → 45% in 6 weeks.
- **Guardrail:** Compliance check completeness must not drop.

## 2. The Details
### User stories
- As a fleet coordinator, I want to close my shift in one guided flow, so that I stop sending the handoff in WhatsApp.
- As a fleet coordinator, I want my day's routes and compliance status on one screen, so that I know what to hand off.
- As a fleet coordinator, I want to confirm a handoff summary in one tap, so that the next shift has the same information.
### Screens to build
- Entry point: today's routes, their status, and a "Start handoff" button.
- Feature core: the handoff checklist, with open stops and the required compliance fields.
- Confirmation: the completed summary and a record of who handed off and when.
### Functional requirements
- The system must pre-fill route counts and open stops from the day's assignments.
- The system must block submission until every required compliance field is complete.
- The system must save handoff progress if the coordinator leaves mid-flow, and resume it on return.
- The system must record the coordinator's ID and the handoff time.
- The system must keep the existing compliance field definitions unchanged.
### Smart behaviors (Situation → Outcome)
- If a route has an open stop → flag it before submission.
- If a compliance field is empty → keep Submit disabled and name the field.
- If the coordinator leaves mid-flow → save progress and resume on return.
### Technical constraints
- No new external API calls.
- Reuse the existing compliance checklist; don't change its fields.
- No new database tables for the prototype.

## 3. The Logistics
### Features out
- Driver alert notifications (B6)
- Fleet manager analytics view (B8)
- Contextual AI ETA display (B7)
- Smart daily report auto-fill (B2)
- Mobile-first dashboard redesign (B4)
### Edge cases & safety guard
- Empty required field → block Submit and name the missing field.
- No signal mid-handoff → save progress on the device and sync on reconnect (the offline problem in BUG-2050).
- Safety: never fill compliance values automatically, and never submit without the coordinator's confirmation.
### Decision log
- Chose a guided handoff over a dashboard redesign, because the time loss is in the compliance step, not the layout.
- Kept compliance fields manual rather than AI pre-filled, because AI-generated compliance records add guardrail risk.
### Evals
- Accuracy: the handoff summary matches the day's assignments in at least 95% of test shifts.
- Time-on-task: the handoff completes in 4.5 minutes or less, the builder's benchmark, during the pilot.
- Safety: zero handoffs submitted with a missing required compliance field.

## MoSCoW scope
- **Must:** A guided handoff flow, a handoff summary built from the day's assignments, and required compliance fields.
- **Should:** A progress indicator (B5), if it's nearly free.
- **Could:** Export of the handoff summary (B9).
- **Won't (now):** Driver alerts (B6), the manager dashboard (B8), and AI ETAs (B7).

---
**Builder hook:** Build a working prototype based on this PRD. Use the User Story as the core flow, Functional Requirements as build constraints, and prioritize speed and clarity over visual complexity.
