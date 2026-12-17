---
name: start
description: Lead a task to a check that passes, with workers doing the reading and the changes. Use for /fjstack:start.
disable-model-invocation: true
---

# Start

Read `${CLAUDE_PLUGIN_ROOT}/skills/start/contract.md` first. It holds for the whole task.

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

**Challenge.** Size it by the kind of change, never by its length:

| The change | Challengers |
| --- | --- |
| Nothing the code returns, writes or displays changes: a version, a moved file, an internal rename | None |
| New logic, or a change in what the code returns, writes or displays | One |
| Sensitive (security, money, lost data), wide, or relied on by other parts | Two or three |

Each one is a fresh `fjstack:worker` given the goal, the diff, the predicate and this brief:

> Try to make this change fail against its goal. A finding counts only when something you ran shows it: give the command, what it printed, and what the goal calls for instead. Opinions on how the code is written stay out, and so do risks you could not trigger. Finding nothing is an acceptable answer. Ask who finds out first if this change is wrong. When that is anything other than the files it changes, such as a public API, a shared style or token, an exported type or a documented behaviour, or when you cannot tell, follow `${CLAUDE_PLUGIN_ROOT}/skills/blast-radius/SKILL.md`.

Two or three start in one message, each brief opening with its own angle (the goal, security, or regressions and speed), with at least one on the strong model and one on the middle one. Rerun each reported command yourself, give what reproduces to a fresh worker, drop the rest, and run the predicate again.

**Report.** In the user's language, labels included, with no question or offer after it:

- **Goal.** The sentence from Frame.
- **Predicate.** The command, with its output before and now, pasted.
- **Changed.** What is different for the user of this code.
- **Challenged.** Each challenger with what it ran and what survived, or the table row that gives none.
- **Decisions.** What waits on the user, then what you assumed, each with its cost to undo.
- **Not verified.** What the predicate does not cover.
