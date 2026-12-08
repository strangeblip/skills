---
name: dev-review
description: Review a software diff, branch, or PR against requested behavior and repository engineering standards. Use for an implementation quality review, acceptance check, or verification gap analysis.
---

# Dev Review

Read the diff, the task or acceptance examples, and the applicable engineering guidance. Inspect related callers and tests where needed. If intent is missing, review what you can and state which behavior you cannot confirm.

- **Behavior:** Check acceptance examples, preserved behavior, and relevant failure or boundary cases.
- **Engineering:** Check fit with the architecture, unnecessary complexity, compatibility, and whether the evidence exercises the real behavior.

Prioritize actionable findings by impact. For each, cite a location, explain the triggering case and consequence, and suggest a focused fix. Distinguish a confirmed finding from a question. Run a focused check when it clarifies a material issue. Keep review read-only unless fixes are requested.

**Review**

- **Findings** — severity · location · consequence · suggested change
- **Evidence and gaps** — checks inspected or run, and anything material left unverified
- **Verdict** — ready, needs changes, or blocked on evidence

If no material findings, say so plainly. Suggest `dev-build` for a fix or `dev-learn` when feedback exposes a broader lesson. Apply corrections to the review.
