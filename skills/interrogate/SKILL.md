---
name: interrogate
description: Send adversaries to break a change or a design, and keep only the findings a run proves. Use for /fjstack:interrogate.
disable-model-invocation: true
---

# Interrogate

Send adversaries to break a change or a design, and report only the findings a run proves. Apply no fix.

**Frame.** The scope is what the user names. Otherwise it is the branch diff from its merge base with the base branch, through the working tree. State the intent in one or two sentences, from the user's message, the commits and the pull request description. Ask the user when the intent is unclear.

**Fan out.** Start the number of adversaries the caller gives, or two or three, as `fjstack:worker` agents in one message. Put at least one on the strong model and one on the middle one, each brief opening with its own angle: the intent, security, or regressions and speed. Give each its own git worktree at the current commit with the scope's uncommitted changes applied, even when it runs alone. Do not use the agent's `isolation: worktree`: it starts from the default branch without those changes. Give each the scope, the intent, its worktree path and this brief, word for word:

> Break this change. Prove each finding by a run against the real code: a failing test, a repro script, or command output that shows the wrong behaviour. For a design or a plan, run a prototype or probe the current tree. Keep repros in your worktree. Report each finding with a title, the exact command, the output it printed, and the output the intent requires. Leave out what you did not run: style, naming, structure, and risks that need a future change to matter. When the first to notice a wrong change is not its own files, such as a public API, a shared style or token, an exported type or a documented behaviour, or when you cannot tell, follow `${CLAUDE_PLUGIN_ROOT}/skills/blast-radius/SKILL.md`. No finding is a valid result.

An adversary that returns nothing is noted, and the run goes on.

**Verify.** Rerun each finding's command. Keep it when the output shows the failure and the failure breaks the intent. Drop the rest. Merge findings that share a root cause. Then remove the worktrees.

**Reply.** In the user's language, labels included:

- **Intent.** The statement from Frame.
- **Findings.** For each kept finding: the command, its output, how it breaks the intent, and the adversaries that found it. Otherwise, "no verified findings".
- **Dropped.** For each adversary: how many of its findings were dropped, and why.
