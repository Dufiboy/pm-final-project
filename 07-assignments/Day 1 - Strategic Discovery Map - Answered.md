# Strategic Discovery Map (Module 1, answered)

> **Module 1 · Lab 1.** Answered copy of `01-product-thinking/strategic-map.md`. The original template is unchanged.
> **Builds on:** the three prompt runs below. **Feeds into:** [Day 1 Problem Hook](./Day%201%20-%20Problem%20Hook%20and%20Value%20Proposition%20-%20Answered.md), which uses this map's risks.
> The three runs were done by separate AI agents in this session, each with no shared context. The brief asks for your own AI tool, so rerun them there if your instructor requires it. The reflections below are drafts: rewrite them in your own words.

## The three runs

**Prompt 1 · shallow** ("Create a mindmap for a water tracking app.")
Seven branches: Logging, Goals, Reminders, Insights, Integrations, Motivation, Settings and privacy. Each branch is a flat list of features with no priorities, no users, and no trade-offs. The output was published as a private artifact on claude.ai (see the note at the end).

**Prompt 2 · structured** (product manager, features, user needs, potential problems)
Three sections: about 35 features in eight groups (logging, goals, progress, reminders, personalization, integrations, motivation, data), eight user needs, and nine potential problems. The problems section is the most useful part: it names medical-condition risk, notification fatigue, and privacy.

**Prompt 3 · strategic** (senior PM, five branches, flag tensions)
Five branches as requested: core jobs-to-be-done (J1 to J5), friction points, features ranked by effort and impact, monetization paths with trade-offs, and retention risks with mitigations. It also flags seven tensions (A to G) and suggests discovery-sprint checks.

## Responses

**1. A feature from Prompt 1 I could not give a strategic answer for**

**Drink types with hydration factors** (Logging branch). The map gives no customer need and no business goal for it. It adds scoring logic (coffee and sparkling count differently) that the map never justifies, and it does nothing for the core problem of forgetting to drink. If an engineer asked why it's in the 12-week roadmap, I have no answer.

**2. A feature from Prompt 2 that looks correct but has no strategic weight**

**Badges and milestones** (1.7 Motivation and engagement). Nothing in the map says a user asked for it, or that it changes revenue or retention. Prompt 3 flags streaks and badges as a trust risk (guilt versus engagement), so the feature is one the map cannot defend on its own.

**3. Compare Prompt 3 to the Prompt 1 baseline. What changed, and did the AI get smarter, or did the PM knowledge force it to be useful?**

*Draft:* Prompt 3 is clearly more useful, but the AI did not get smarter. The prompt did. Prompt 1 produced a flat list of seven categories with no priorities, no users, and no trade-offs. Prompt 3 asked for a framework (jobs, friction, effort versus impact, monetization, retention, tensions), and that framework came from the PM's knowledge. The model filled in the structure.

The evidence is in the outputs. Prompt 3 ranks features, names who the product is for, and flags real trade-offs. Prompt 1 does none of these. Prompt 3 also says its own output is brainstorm, not validated against research, which is the right caveat.

The most useful part of Prompt 3 is the tensions list. Items such as "free core versus paywall" and "gamification versus trust" each need a decision. The model can name them, but only the PM can decide them.

**4. Key takeaway: how does this prove the PM's role is to think while the AI's role is to execute?**

*Draft:* The AI produced three maps in minutes, and the quality depended on how much thinking went into the prompt. The PM chose the framework, the user, and the questions to ask. The PM then judged which output was defensible and which feature had no strategic reason to exist. The AI executed the expansion. The thinking happened before the first output was generated.

## Notes

- **Screenshots:** the brief asks for screenshots of the Prompt 1 and Prompt 3 maps. I have not taken them, because the output is text. Take them yourself from the rendered outputs.
- **Private artifact:** one agent published the Prompt 1 map to claude.ai as a private artifact. It is only visible to you until you share it. I haven't deleted it, since you didn't ask me to.
