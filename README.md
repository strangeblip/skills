# Dev Work

Seven standalone [Agent Skills](https://agentskills.io/specification) for lightweight software development. `dev-work` is the entry point. Give it an idea, bug, ticket, diff, or correction and it selects the next useful phase. Each phase can also run on its own.

| Skill | Output |
|---|---|
| `dev-work` | Select a phase and hand off to it |
| `dev-discover` | Describe current behavior and material unknowns |
| `dev-shape` | Define one verifiable slice |
| `dev-plan` | Plan the slice using repository evidence |
| `dev-build` | Implement and verify the slice |
| `dev-review` | Review behavior and implementation quality |
| `dev-learn` | Turn reusable feedback into a proposed change |

## Install

From the root of the project where you want the skills, run:

```bash
bash /path/to/dev-work/install.sh both
```

Use `claude` or `codex` to install for one client. Use `--user` immediately after the client to make the skills available across projects. Pass skill names after the options to install a subset:

```bash
bash /path/to/dev-work/install.sh claude --user dev-build dev-review
```

The installer copies the selected folders, including references. It accepts identical existing folders and stops if a selected folder differs. Install the full set to give `dev-work` all six phase skills. You can also copy the folders from `skills/` yourself into `.claude/skills/` or `.agents/skills/`.

If you're hosting this on GitHub, a GitHub CLI version with `gh skill` can install directly from your repo:

```bash
gh skill install OWNER/dev-work --all --agent claude-code
gh skill install OWNER/dev-work dev-build --agent codex
```

Add `--scope user` for a user-wide install. See the [GitHub CLI manual](https://cli.github.com/manual/gh_skill_install).

## Use

- **Claude Code.** Invoke `/dev-work` or a phase such as `/dev-review`.
- **Codex.** Invoke `$dev-work` or a phase such as `$dev-review`.

Try giving `dev-work` a rough feature idea and asking it to identify the first slice. For coding and architecture preferences, start with the [engineering profile template](skills/dev-work/references/engineering-profile.md).

Keep the canonical copies under `skills/`. Installed copies live in each client's skill directory. Bring any changes you want to keep across clients back into this repository.
