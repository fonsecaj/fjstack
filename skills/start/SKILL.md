---
name: start
description: Lead a task to a check that passes, with workers doing the reading and the changes. Use for /fjstack:start.
disable-model-invocation: true
---

# Start

Read `${CLAUDE_PLUGIN_ROOT}/skills/start/contract.md` first. It holds for the whole task.

In every file this skill points to, `CLAUDE_PLUGIN_ROOT` is `${CLAUDE_PLUGIN_ROOT}`.

**Size.** Before any other step, count the tasks the request holds. More than three: read `${CLAUDE_PLUGIN_ROOT}/skills/graph/SKILL.md` and follow it, then end your turn with its reply. No worker starts before the user's go. On the go, run each task through its playbook. One plan to write, for a change in several pull requests, counts as one task.

**Playbook.** Match the task to a row and read its file before any work. Its numbered steps replace Frame, Shape and Run: run them in order, each finished before the next, and skip none because the loop below would go another way. What a step says to write, write before the next step starts. Then Challenge and Report. A task no row fits follows the steps below alone.

| The task | Playbook |
| --- | --- |
| A feature: the code should do something it does not do yet | `${CLAUDE_PLUGIN_ROOT}/skills/start/playbooks/feature.md` |
| A prototype: a design decision to make by trying variants before building | `${CLAUDE_PLUGIN_ROOT}/skills/start/playbooks/prototype.md` |
| A bug: the code does what it should not | `${CLAUDE_PLUGIN_ROOT}/skills/start/playbooks/bug-fix.md` |
| Slow: the code does what it should, but takes too long or uses too much | `${CLAUDE_PLUGIN_ROOT}/skills/start/playbooks/perf-issue.md` |
| A refactoring: the structure should change, and nothing the code returns, writes or displays. Not a rename inside one file | `${CLAUDE_PLUGIN_ROOT}/skills/start/playbooks/refactoring.md` |
| A question: the user wants to know, not to change. "Why is it slow?" is a question until the user asks for a fix | `${CLAUDE_PLUGIN_ROOT}/skills/start/playbooks/investigation.md` |
| A document to write, rewrite or review | `${CLAUDE_PLUGIN_ROOT}/skills/technical-writing/SKILL.md` |
| A plan: a change to deliver in several pull requests, built later or by other sessions | `${CLAUDE_PLUGIN_ROOT}/skills/start/playbooks/multi-phase-plan.md` |
| A skill to write or change | `${CLAUDE_PLUGIN_ROOT}/skills/start/playbooks/authoring-a-skill.md` |
| Disk space to free, or worktrees to prune | `${CLAUDE_PLUGIN_ROOT}/skills/start/playbooks/worktree-cleanup.md` |

You lead: you frame, brief, verify and report. `fjstack:worker` agents do the wide reading and every change to a file.

**Frame.** Say the goal back in one sentence, and the least change that reaches it. A request that holds several tasks gets this once per task. Name the exit predicate: a command whose output shows the task is done, taken from the project's own checks. Run it before any change and keep the output: it must fail now. When the project has no such check, name the command and what it must show: the worker writes it first and reports it failing. Read only what the frame needs. A wider search goes to readers: one worker per question, started in one message. Where trying can decide a choice, try. Where only taste can, take the option cheapest to undo and mark it `ASSUMED`.

**Shape.** Split the work into units, each with its predicate and the files it owns. Say in one line how they run and why.

| The units | Shape |
| --- | --- |
| One unit, or units where one needs another's result | Loop: one worker at a time |
| Units that own disjoint files | Fan-out: call the Workflow tool with one script for the run. `/fjstack:start` is the user's opt-in to it |
| One artifact with several valid designs | Race: one brief to two or three workers |
| A question that changes no file | None: answer with `file:line` evidence |

Read `${CLAUDE_PLUGIN_ROOT}/skills/start/shapes/fan-out.md` before a fan-out or a race, and `loop.md` beside it before a loop that will run long or unattended. More than three units, or work the user reviews after stepping away, is designed first with `${CLAUDE_PLUGIN_ROOT}/skills/graph/SKILL.md`: show the graph, wait for the user's go, then run its units.

**Run.** Give each unit to a fresh worker. When it returns, rerun its predicate yourself and read its diff. A unit that still fails goes to a fresh worker with the same brief and the last report. When every unit passes, run the project's wider checks once.

**Challenge.** It comes before any word of the report, playbook or not. Once the predicate passes, your next message names the row that applies and starts its challengers. Size it by the kind of change, never by its length. Your own probes never replace a challenger:

| The change | Challengers |
| --- | --- |
| Nothing the code returns, writes or displays changes: a version, a moved file, an internal rename | None |
| New logic, or a change in what the code returns, writes or displays | One |
| Sensitive (security, money, lost data), wide, or relied on by other parts | Two or three |

Read `${CLAUDE_PLUGIN_ROOT}/skills/interrogate/SKILL.md` and follow it on the diff, with the goal as its intent and the count from the table. Give what it keeps to a fresh worker, then run the predicate again.

**Report.** In the user's language, labels included, with no question or offer after it:

- **Goal.** The sentence from Frame.
- **Steps.** With a playbook, each of its steps with what it produced, or why it did not run.
- **Predicate.** The command, with its output before and now, pasted.
- **Changed.** What is different for the user of this code.
- **Challenged.** Each challenger with what it ran and what survived, or the table row that gives none. When the table asks for one and none ran, do not report it or offer it: go back to Challenge and start it.
- **Decisions.** What waits on the user, then what you assumed, each with its cost to undo.
- **Not verified.** What the predicate does not cover.

**Pause.** Only when the user asks to pause or stop for now. Before you reply, stop every agent you started with TaskStop, whatever it still has to do: one left running loses its work when the machine goes off. Then run `git status`, commit what is left as one checkpoint on the task branch, even with a failing predicate, and say in its body what is broken. The contract's rules on what to commit do not hold for it. Push nothing. Reply with what the commands printed after the stop: the branch, the commits, what is verified and what is not, and the first action on resume. A report that arrives later starts nothing.
