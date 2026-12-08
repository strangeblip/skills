# Engineering profile template

Use a few rules that influence real decisions. Keep team-wide rules and pointers in the repository's `AGENTS.md`. A root `CLAUDE.md` can import it with `@AGENTS.md`. Put longer, shared preferences in a linked repo document. For personal cross-repo preferences, keep a separate file and point both agents to it using their personal instruction files.

## Template

- **Implementation defaults** — When [situation], prefer [approach] because [reason]. Follow [reference path]. Make an exception when [condition].
- **Architecture** — Read [docs and exemplar paths]. Check [boundary / invariant] before proposing a new pattern. Ask before changing [public contract or ownership boundary].
- **Verification** — Run [commands]. For [behavior], use [type of evidence].
- **Review priorities** — Look for [specific issues] and flag [material trade-off].
- **Personal preferences** — [Confirmed preference or approved example with why it works.]

Starter example, to keep only if it reflects your preference: “For a new workflow, trace a nearby implementation and its tests first. Reuse its pattern when the responsibilities and constraints match. Explain material departures in the plan.”

When eliciting a profile, ask for one or two implementations the user finds representative and what they like about them. Use existing code and docs to draft candidate rules. Label inferred rules as provisional. Update the profile only when authorized.
