# Agent Coordination Toolkit

The skill is still called `bootwitch-agents`.

A reusable coordination skill for parallel coding agents working in the same repository.

Bootwitch AGENTS turns a multi-agent repair or implementation into an evidence-producing workflow. It gives each agent bounded ownership, keeps cross-agent communication in an append-only ledger, and reserves architecture reconciliation for one integration lead.

The method grew out of **Bootwitch Doctor**, a five-agent repository repair experiment. The useful part was not simply running several agents at once. It was making their dependencies, handoffs, and proof visible enough to integrate safely.

## What It Provides

- current, backward, and target architecture traces;
- bounded assignment templates;
- project-specific agent notes;
- evidence-backed handoffs;
- append-only shared notes for cross-agent messages;
- a documentation ledger for every project touched by a session;
- evidence-based README, architecture-diagram, and technical-note updates;
- mutable status reports maintained by an integration lead;
- scripts for creating sessions and safely appending shared notes.

## Install As A Claude Code Plugin

```text
/plugin marketplace add naomijnguyen/agent-coordination-toolkit
/plugin install 5-agents-1-repo@5-agents-1-repo
```

The plugin is called `5-agents-1-repo`. It used to have its own repository, `agent-coordination-plugin`.

To install it as a plain skill instead, use one of the two sections below.

## Install For Codex

Clone the repository into your Codex skills directory:

```bash
git clone https://github.com/naomijnguyen/agent-coordination-toolkit.git \
  ~/.codex/skills/bootwitch-agents
```

Restart Codex after installation. Invoke it with `$bootwitch-agents` or ask Codex to coordinate a multi-agent repository session.

## Install For Claude Code

```bash
git clone https://github.com/naomijnguyen/agent-coordination-toolkit.git \
  ~/.claude/skills/bootwitch-agents
```

Restart Claude Code after installation and invoke the skill with `/bootwitch-agents`.

## Start A Session

```bash
~/.codex/skills/bootwitch-agents/scripts/start_session.sh \
  storage-repair \
  architect storage boundary runtime verification
```

The generated directory contains shared architecture, documentation, and status files plus separate assignment, notes, and handoff documents for each agent. The session overview agent keeps project documentation synchronized; the architecture/integration lead reviews and performs authorized versioning, commits, and pushes.

## Append A Cross-Agent Note

Prepare an entry using `templates/shared-note-entry.md`, then append it through the lock-protected helper:

```bash
scripts/append_shared_note.sh \
  sessions/2026-09-16-storage-repair/handoffs/shared_notes.md \
  /tmp/agent-note.md
```

Existing entries are never rewritten. Corrections are new entries that reference the entry they supersede.

## Repository Layout

```text
.
├── SKILL.md
├── OVERVIEW.md
├── ARCHITECTURE.md
├── agents/openai.yaml
├── handoffs/shared_notes.md
├── scripts/
├── sessions/
├── templates/
├── .claude-plugin/marketplace.json
└── plugins/5-agents-1-repo/    copy made by scripts/sync_plugin.sh
```

See [OVERVIEW.md](OVERVIEW.md) for the working method and [ARCHITECTURE.md](ARCHITECTURE.md) for the coordination flow and file-authority model.

## Versions

<!-- versions:start -->
| Version | Date | What's different |
|---|---|---|
| `v0.4.0` | 2027-01-01 | Includes the Claude Code plugin, which had its own repo before. |
| `v0.3.0` | 2026-09-16 | Renames the skill to `bootwitch-agents`, so older installs must be replaced. |
| `v0.2.0` | 2026-09-16 | Adds a documentation role and a record of every project touched. |
| `v0.1.1` | 2026-09-16 | Install steps that work on any computer. |
| `v0.1.0` | 2026-09-16 | First release: templates for assignments and handoffs, and shared notes with a lock. |
<!-- versions:end -->

## Related projects

| Project | Same | Different | Choose it when |
|---|---|---|---|
| [agent-coordination-plugin](https://github.com/naomijnguyen/agent-coordination-plugin) | The same skill, packaged for Claude Code | An earlier separate copy, now included here | You already installed it and haven't moved yet |

## Design Principles

1. Map before editing.
2. Fix connections, not only components.
3. Give every agent bounded ownership.
4. Preserve cross-agent history through append-only notes.
5. Require success, failure, and runtime evidence.
6. Reconcile accepted state through one integration lead.
7. Update touched-project documentation from accepted evidence.
8. Keep shared-checkout Git operations serial and owned by the integration lead.

## Tech stack and AI collaboration

Bootwitch AGENTS is a portable Markdown skill with Bash session tooling, YAML agent metadata, filesystem-based coordination records, and install paths for Codex and Claude Code.

Since 2025, I’ve been making software in active collaboration with AI coding systems across providers, and I want to do more of it. I created Bootwitch AGENTS with Claude Opus 5 from Anthropic and Codex running GPT-5.6 Sol from OpenAI. The coordination method itself grew out of working with both.



