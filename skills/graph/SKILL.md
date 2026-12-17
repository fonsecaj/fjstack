---
name: graph
description: Design a large run before it starts, as units with a check on each, the parts that run in parallel and the user's decisions gathered up front. Use for /fjstack:graph.
disable-model-invocation: true
---

# Graph

Design the run and hand it back. Change no file and start no unit: `/fjstack:start` runs the graph once the user says go.

**Size.** Read enough of the project to name the units, the files each one writes and the checks it already has. Send wide reading to agents.

**Units.** Split the work so that each unit finishes in a state a command can check. A unit with no such command is split or merged until it has one. For each unit, write:

| Column | Content |
| --- | --- |
| Unit | What it delivers, in a few words |
| After | The units it needs first |
| Owns | The files it writes |
| Predicate | The command that shows it is done |
| Challengers | None for a mechanical change, one for new logic, two or three for a sensitive or relied-on one |
| Decision | The user decision it waits on, if any |

**Order.** When no command proves the outcome yet, the first unit builds one. Next comes the unit most likely to prove the plan wrong. Two units run side by side only when they own disjoint files and neither waits on the other.

**Decisions.** List what only the user can decide: a product or taste choice that trying cannot decide, and every action that cannot be undone. Where trying can decide, add a race unit instead. Give them all in one batch, each with the option you would take, so that the run need not stop for the user later.

**Reply.** In the user's language, column names included:

- The graph, drawn as `${CLAUDE_PLUGIN_ROOT}/skills/graph/diagram.md` says.
- The table.
- The decisions.
- One line: nothing has started, and the run begins on the user's go.
