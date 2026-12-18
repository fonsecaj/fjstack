---
name: no-prose
description: Audit the text written for agents in a repository, replace each rule a check can enforce by that check, and delete what restates the code. Use for /fjstack:no-prose.
disable-model-invocation: true
---

# No prose

Audit the text written for agents, turn each rule a check can enforce into that check, and delete what the code already says. The scope is the repository root, or the files and folders the user names.

**List.** Find every file written for agents in scope: `CLAUDE.md`, `AGENTS.md`, `.claude/rules/**`, `.claude/skills/**`, and architecture or spec docs. Note each file's size in bytes. Sort each claim, not each file, into one of three kinds: it restates the code, a type or a script; a check could enforce it; it needs judgement.

**Enforce.** Read `${CLAUDE_PLUGIN_ROOT}/skills/start/principles/encode-lessons-in-structure.md` and apply it, before you delete anything.

1. Delete each claim that restates the code, a type, a script, or a rule a linter or compiler already enforces.
2. Turn each claim a check could enforce into a type, a test, or a lint rule whose message names the fix. Run each new check on a real violation and see it fail, then delete the text it replaces. Never leave the text beside the check.
3. Keep an operational, security or policy rule until code that enforces it exists and passes. Never delete one on the strength of a sketch for code you did not read or change.
4. Cut the files loaded on every session, such as `CLAUDE.md` and `AGENTS.md`, to what no check can catch. A judgement that only some tasks need goes in a skill or a rule scoped to a path, never in those files.

**Reply.** The sizes in bytes before and after, each check added and the violation it caught, what was deleted, and what survives with why no check can hold it. When nothing survives, or a single short file keeps only rules no check can hold, say so in a few lines.
