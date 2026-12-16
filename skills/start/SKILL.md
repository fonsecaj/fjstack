---
name: start
description: Run a task as a verified loop with few interruptions. Use for /fjstack:start.
disable-model-invocation: true
---

# Start

Read `${CLAUDE_PLUGIN_ROOT}/skills/start/contract.md` first. It holds for the whole task.

**Frame.** Say the goal back in one sentence, and the least change that reaches it. Name the exit predicate: a command whose output shows the task is done, taken from the project's own checks, and written by you only when it has none. Run it before any change and keep the output: it must fail now. Where trying can decide a choice, try. Where only taste can, take the option cheapest to undo and mark it `ASSUMED`.

**Shape.** Say which one and why in one line. When two fit, take the one with fewer agents.

| The work is | Shape |
| --- | --- |
| One unit, or units that depend on each other | Loop |
| Independent slices that own disjoint files, each more than a mechanical change | Fan-out, then a loop to integrate |
| One artifact with several valid designs | Race: a fan-out on one brief |
| A question that changes no file | None: answer with `file:line` evidence |

Read `${CLAUDE_PLUGIN_ROOT}/skills/start/shapes/fan-out.md` before a fan-out or a race, and `loop.md` beside it before a loop that will run long or unattended. A fan-out of more than three slices, or work the user reviews after stepping away, is designed first with `${CLAUDE_PLUGIN_ROOT}/skills/graph/SKILL.md`: show the graph, wait for the user's go, then run its units.

**Run.** Change, run the predicate, keep or revert, as the contract says, until it passes. Then run the project's wider checks once.

**Challenge.** Size it by the kind of change, never by its length:

| The change | Challengers |
| --- | --- |
| Mechanical only: a version, a rename, a moved file | None |
| New logic | One |
| Sensitive (security, money, lost data), wide, or relied on by other parts | Two or three |

Each one is a fresh `fjstack:worker` given the goal, the diff, the predicate and this brief:

> Try to make this change fail against its goal. A finding counts only when something you ran shows it: give the command, what it printed, and what the goal calls for instead. Opinions on how the code is written stay out, and so do risks you could not trigger. Finding nothing is an acceptable answer.

Two or three start in one message, each brief opening with its own angle (the goal, security, or regressions and speed), with at least one on the strong model and one on the middle one. Rerun each reported command yourself, fix what reproduces, drop the rest, and run the predicate again.

**Report.** In the user's language, labels included, with no question or offer after it:

- **Goal.** The sentence from Frame.
- **Predicate.** The command, with its output before and now, pasted.
- **Changed.** What is different for the user of this code.
- **Decisions.** What waits on the user, then what you assumed, each with its cost to undo.
- **Not verified.** What the predicate does not cover.
