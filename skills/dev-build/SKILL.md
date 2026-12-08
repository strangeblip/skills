---
name: dev-build
description: Implement and verify one bounded software feature slice or bug fix. Use when the user asks for an implementation, has an agreed brief, or gives a clear small coding request.
---

# Dev Build

1. Use the user's request or agreed brief, applicable repo instructions, and any confirmed engineering profile. Read the closest approved code and tests. Match the intent of their patterns where they fit. Make routine implementation choices within scope.
2. Make the smallest coherent change through the normal entry point. Keep existing callers and adjacent behavior in mind. Pause for a decision if the work needs a material scope change, a new architectural commitment, or a difficult-to-reverse action. Suggest `dev-shape` for an unsettled product choice or `dev-plan` for an unsettled technical choice.
3. Verify the acceptance examples and run the relevant checks. For a bug, demonstrate before and after with a targeted regression check when practical. Keep existing checks meaningful. Record failures, blocked checks, and any gaps accurately.

**Build handoff**

- **Delivered** — behavior and key paths
- **Evidence** — checks run and outcomes
- **Open** — any gap or decision that matters

Suggest `dev-review` when another review would help. Apply feedback to this change. Suggest `dev-learn` for a reusable correction or repeated source of friction.
