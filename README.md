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

Install all seven skills for the full `dev-work` workflow.

### GitHub CLI

Requires `gh` 2.90 or later.

```bash
gh skill install strangeblip/skills --all --agent claude-code --scope user
gh skill install strangeblip/skills --all --agent codex --scope user
```

Omit `--scope user` to install into the current project. Append `@VERSION` to a skill name or pass `--pin <tag|sha>` to pin a version. Run `gh skill update` to pick up changes. See the [GitHub CLI manual](https://cli.github.com/manual/gh_skill_install).

### isx

To provision the skills in an [isx](https://isx.run/) agent instance, list the repository in your template and rebuild it with `isx build`:

```yaml
skills:
  list: [strangeblip/skills]
```

To pin a release, set `ref` and `commit` on the `skills` block. See the [isx agent docs](https://isx.run/docs/agents).

### Manual

Copy the folders from `skills/` into `~/.claude/skills/` or `.claude/skills/` for Claude Code, or `~/.agents/skills/` or `.agents/skills/` for Codex.

## Use

- **Claude Code.** Invoke `/dev-work` or a phase such as `/dev-review`.
- **Codex.** Invoke `$dev-work` or a phase such as `$dev-review`.

For coding and architecture preferences, see the [engineering profile template](skills/dev-work/references/engineering-profile.md).
