---
name: how
description: Explain how code works now, walk through it before a change, or say where new code should live. Use for /fjstack:how.
disable-model-invocation: true
---

# How

Explain how code works now: its flow, its parts, and where new code belongs, such as which package owns it and which layer. Change no file. Why the code is the way it is goes to `why`.

When the question can be read more than one way, state the reading you take, then explore. The user can redirect.

**Explain.** Start one `Explore` agent with the user's question and this brief, word for word:

> Write an explanation of this code for a senior engineer who does not know this area. Explore the code and write what they need to leave with a solid mental model, and to start working in this area with confidence. Edit no file.

**Present.** Run `git status`: if the agent changed a file, restore it and say so. Show the agent's explanation, in the user's language. Edit it lightly for clarity or for what the conversation adds, and do not rewrite it.
