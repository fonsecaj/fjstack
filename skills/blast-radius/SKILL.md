---
name: blast-radius
description: Find what a change breaks outside its own diff, and prove it by running the real code. Use for /fjstack:blast-radius.
disable-model-invocation: true
---

# Blast radius

Find what a change breaks outside its own diff, and prove it by running the real code. Do not fix what you find, and do not list callers: a search already shows those.

**Read.** Take the change from its diff: what it adds, alters and removes, and what now behaves differently without the diff saying so.

**Fact.** Name the one fact the change is safe because of, such as "no reader of this file still asks for the old key". Most of the risk stands or falls with it, so check it before anything else.

**Reach.** Look where a search for the changed names stops: a format another program reads (JSON, a column, a file), configuration that names a key as text, a feature flag, the pinned version of a library and its source, the order things run in, and consumers outside the repository.

**Prove.** Run a command that calls the real code and fails loudly when the fact is false. Pointing at a line is weaker than a run. When nothing can be run, say how far you got.

**Reply.** In the user's language, labels included:

- **Change.** What it does, with the part that is not obvious.
- **Fact.** The sentence, then `proven`, `false` or `unproven`, with the command and its output.
- **Breaks.** Each confirmed break: where (`file:line`), how it fails, and the command that shows it.
- **Cleared.** What you checked, and why it holds.
- **Before merging.** The cheapest command that catches the break.
