---
name: dev-learn
description: Evaluate user corrections or repeated engineering friction and decide whether to update the current task, repo guidance, an architectural reference, an automated check, or a workflow skill. Use for retrospectives and explicit requests to remember a coding preference.
---

# Dev Learn

Start with the exact correction and its context. Apply it to the current work if that work is in scope. Decide whether future tasks should behave differently.

| Cause | Best home |
| --- | --- |
| One-off product decision | Ticket or slice brief |
| Recurring preference or repo convention | Engineering profile or repo instructions |
| Architectural trade-off or approved pattern | Architecture doc, decision record, or reference example |
| Recurring mechanically checkable failure | Test, linter, or CI check |
| Bad or missing phase behavior | The relevant workflow skill |

Verify the proposed wording against existing guidance and avoid duplicates. Treat a single ambiguous correction as local. A clear standing preference can be durable immediately. Prefer one small change with a concrete trigger and example.

**Learning receipt**

- **Correction**
- **Disposition** — local or reusable, with a reason
- **Proposed change** — destination and exact edit, if warranted

Apply the durable edit only when the user authorized that class of change. Otherwise propose it. Report what was applied or proposed. Resume the active phase if work remains. Suggest the next phase only when useful.
