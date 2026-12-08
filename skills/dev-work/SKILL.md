---
name: dev-work
description: Start or resume a lightweight software development workflow from a feature idea, bug report, ticket, implementation plan, diff, or correction. Use when asked to pick the next phase or guide work from an unclear starting point.
---

# Dev Work

Use the supplied idea, bug, ticket, plan, diff, or feedback and any relevant context already in the conversation. Follow an explicitly requested phase. Otherwise route by the next useful outcome.

| Starting point | Phase |
| --- | --- |
| Rough idea, unknown behavior, or unconfirmed bug | `dev-discover` |
| Clear problem with open scope or acceptance decisions | `dev-shape` |
| Agreed slice with an open technical decision | `dev-plan` |
| Bounded request to implement, including an obvious fix | `dev-build` |
| Diff or PR with a request for review | `dev-review` |
| Feedback worth evaluating for reuse | `dev-learn` |

Use that skill by name if available. If absent, carry out the requested phase using the outcome in the table and return a compact handoff. If only a starting point is supplied, complete one phase and suggest the next. If asked to carry work through, combine phases as needed within that authorization. Use a short chat brief by default. Keep durable notes only when requested, required by the repo, or useful for an authorized handoff.

Ask only about choices that materially affect the outcome, scope or risk. Group the few questions that block progress. Use an existing convention or state a reversible assumption for the rest. Apply user corrections to the current work and suggest `dev-learn` only if a durable change would help.

If asked to match the user's engineering style, use [the engineering profile template](references/engineering-profile.md). Use confirmed preferences and reference examples when available. Derive provisional conventions from the repo and distinguish them from personal preferences.

**Handoff:** Current outcome · open decision, if any · next skill and what to pass it.
