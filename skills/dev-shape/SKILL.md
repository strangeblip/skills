---
name: dev-shape
description: Scope a feature or bug fix and split larger work into small vertical slices. Use for acceptance examples, scope boundaries, prioritizing the first slice, or deciding what can wait.
---

# Dev Shape

Use the user's goal, applicable engineering guidance, and the closest relevant code or docs. If the current behavior is uncertain, inspect it briefly or suggest `dev-discover`.

1. Choose the smallest independently verifiable outcome. Split by workflow, user group, rule, or supported variant. Keep essential correctness in the first relevant slice. Use a bounded investigation if an unknown prevents a coherent first slice.
2. Describe the first slice in enough detail to build and check. Use a concrete happy path and any boundary example that changes behavior. Name later slices in a line each when useful. Leave their details until needed.
3. Ask only about choices that materially change behavior, scope, or risk. State reversible assumptions. Use repo conventions for routine decisions.

**Slice brief**

- **Outcome** — who gets what and why
- **Scope** — this slice and any meaningful exclusions
- **Acceptance** — observable examples or a minimal bug repro with the expected result
- **Engineering constraints** — change-specific boundaries, compatibility, or reference implementation
- **Verification** — a runnable check or a clear demo
- **Open decision** — only if it blocks progress

Keep the brief in chat or update the requested ticket. Suggest `dev-plan` for a material technical choice or `dev-build` for a clear, authorized change. Apply corrections to the brief and suggest `dev-learn` when the lesson generalizes.
