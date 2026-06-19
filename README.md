# 8d-guru

A stateless, pure-markdown skill for guiding AI agents through structured 8D quality investigations.

## What is this?

`8d-guru` gives any AI agent a structured 8D coaching methodology. It contains no Python, no CLI, no database — just readable markdown files that an agent can follow to help a user complete a real 8D report.

## How to use

Mount this skill in your agent runtime (Claude Code, Codex, OpenClaw, etc.) and let the agent read `SKILL.md`.

The agent will:

1. Parse the user's raw complaint with `docs/INTAKE.md`.
2. Walk through D0 → D1 → D2 → D3 → D4 → D5 → D6 → D7 → D8.
3. Use `docs/methodology/d*.md` to understand each stage.
4. Use `docs/prompts/d*-q*.md` to guide the user through each question point.
5. Enforce `docs/gates.md` before advancing stages.
6. Produce role-ready draft deliverables via `docs/deliverables.md`.

## Why pure markdown?

Most skill marketplaces expect a `SKILL.md` manifest plus prompt and documentation files. The agent runtime already handles execution. This keeps the skill lightweight, auditable, and easy to fork.

## License

MIT
