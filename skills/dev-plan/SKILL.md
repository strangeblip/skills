---
name: dev-plan
description: Plan the implementation of an agreed software slice or compare architectural approaches with repository evidence. Use for technical design, integration points, risks, implementation ordering, or a bounded investigation.
---

# Dev Plan

1. Read the relevant repo instructions, architecture docs, tests, and comparable implementation. Trace the intended integration point and check where an existing pattern fits or breaks down. Prefer an approved example over a pattern inferred from one file. Flag material conflicts between docs and code.
2. Recommend the smallest sound change. Compare alternatives only when the choice affects an interface, ownership, compatibility, or rollout. Name what could invalidate the recommendation and the cheapest useful check. For uncertain work, propose a bounded investigation with a question and a stopping condition.
3. Order the work around a verifiable outcome. Include prerequisites or sensitive sequencing only where they matter. Route unresolved product choices to `dev-shape`.

**Plan**

- **Approach and evidence** — recommendation, reference paths, and rationale
- **Implementation** — integration points and ordered steps
- **Checks** — acceptance and relevant baseline checks
- **Decision or risk** — include only if material

For an obvious plan, a few lines suffice. Provide the plan without editing project code unless the user also asked for implementation. Suggest `dev-build` when the plan is ready. Apply corrections and suggest `dev-learn` when a durable pattern or decision should be captured.
