# PRD & Prototype Sprint (Module 4 · Lab 2, answered)

> **Module 4 · Lab 2.** Answered copy of `04-roadmap/prd-and-prototype.md`. The original template is unchanged.
> **Builds on:** [Day 3 Roadmap](./Day%203%20-%20Roadmap%20-%20Answered.md) (the Now feature) and [Day 3 Simplified PRD](./Day%203%20-%20Simplified%20PRD%20-%20Answered.md) (the PRD itself).
> Drafted from our roadmap and PRD work. Revise the wording in your own words before submitting.

## Responses

**The "Now" feature I'm scoping (name and one-line core description)**
Shift Handoff Wizard (B3): a guided flow that lets a fleet coordinator close the shift in the app, with the required compliance fields, instead of in WhatsApp.

**My finalized Must-Haves (after overriding the AI)**
- A guided handoff flow.
- A handoff summary built from the day's assignments.
- Required compliance fields, with submission blocked until they're complete.

The AI baseline scores are not in this copy yet. When you add them, check whether any Must-Have changed after the override. The roadmap notes list the overrides still to be decided.

**What I demoted from Must → Should/Won't, and why**
Compared with my first roadmap draft:
- **Step Progress Indicator (B5):** from a Later item to Should, "if it's nearly free." It doesn't move the handoff metric on its own.
- **Compliance Audit Trail Export (B9):** from Next to Could, because the audit export serves legal and sales needs more than handoff speed.
- **Driver Alert Notifications (B6):** from Next to Won't. It notifies drivers rather than coordinators, and push infrastructure would use pilot time. This is the one to challenge: BUG-2044 is a Critical bug, so the cut needs a stated reason.
- **Contextual AI ETA display (B7) and Fleet Analytics Manager View (B8):** to Won't. Adoption is 11% for AI ETAs, and managers already rate reporting 4.5.

**One thing my PRD makes explicit that a vague brief would have missed**
The compliance fields stay unchanged, and submission is blocked until they're complete. A vague "make handoff faster" brief would let the team remove steps. Writing the guardrail into the requirements makes the speed goal and the audit requirement pull in the same direction, rather than against each other.

**Where the prototype revealed a gap in my PRD logic**
_Open. No prototype has been built yet. Record the gap when the prototype exists._

**My shareable prototype URL**
_Open. Add the link once the prototype is built._
