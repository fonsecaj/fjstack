---
name: architect
description: Sketch two shapes for a change, its types, signatures and module boundaries, and pick one before writing code. Use for /fjstack:architect.
disable-model-invocation: true
---

# Architect

Sketch two shapes for a change and pick one before writing any code.

**Trace.** Read every system the change touches: where each piece of state it involves lives, who reads it, who writes it, and the workarounds callers already carry.

**Sketch.** Before you change any file, send a message with two different shapes: the types, the function signatures, and the module boundaries of each. Read `${CLAUDE_PLUGIN_ROOT}/skills/start/principles/model-the-domain.md` and apply it to each shape. In a language whose compiler checks types, also read `${CLAUDE_PLUGIN_ROOT}/skills/start/principles/type-system-discipline.md` and apply it to each shape.

**Pick.** Keep the shape where each piece of state has one owner, each task has one way to be done, and callers need to know least. When a workaround repeats, redesign what it works around instead of patching once more, and remove the workarounds the redesign makes useless. When tracing cannot settle between valid shapes, race them as `${CLAUDE_PLUGIN_ROOT}/skills/start/shapes/fan-out.md` says under Race.

**Build.** Write the shape you picked. When it takes data from outside the program, such as a request, a file someone else made or the answer of another system, first read `${CLAUDE_PLUGIN_ROOT}/skills/start/principles/boundary-discipline.md` and apply it. When it writes state that a run stopped halfway would leave unfinished, such as a command, a job or a migration, first read `${CLAUDE_PLUGIN_ROOT}/skills/start/principles/make-operations-idempotent.md` and apply it.

**Reply.** In the user's language, labels included: both shapes with their signatures, the one picked and why in the terms of Pick, then what you built.
