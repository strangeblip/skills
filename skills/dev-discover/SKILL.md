---
name: dev-discover
description: Investigate a software feature idea, an unfamiliar code path, or a reported application bug before shaping or implementing it. Use for code-aware discovery, current behavior, or read-only diagnosis.
---

# Dev Discover

1. Restate the problem in one sentence. Trace the relevant entry point, behavior, tests, and nearby docs. Find a comparable feature or approved architectural reference when useful. Cite the few paths that support your conclusions.
2. For a bug, record expected and observed behavior, minimal reproduction and environment, when known. Distinguish reproduced behavior and evidence from a suspected cause. Use safe local checks when useful and permitted.
3. Identify the few unknowns that could change the next slice. Prefer evidence and explicit, reversible assumptions for smaller choices. Ask a focused question only if the answer changes the scope, behavior, or risk.

Keep discovery read-only for project files. Use this brief in chat:

- **Problem and impact**
- **Current behavior and evidence**
- **Decision or key unknown** (if any)
- **Next step**

Suggest `dev-shape` for unsettled scope, `dev-plan` for a technical unknown worth investigating, or `dev-build` for a small, understood fix with a clear check. Offer one next step. Apply user feedback here and suggest `dev-learn` if it reveals a reusable improvement.
