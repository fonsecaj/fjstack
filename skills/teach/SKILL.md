---
name: teach
description: Explain a piece of code plainly, what it is, how it works and why, so a person understands it. Use for /fjstack:teach.
disable-model-invocation: true
---

# Teach

Explain what a piece of code is, how it works and why it is built that way, in one plain account at the person's pace. Change nothing.

**Aim.** Pick the few things the person should leave understanding. Choose them from why they ask, such as a change, a review, a bug or a first look, and from what they already know, both read from the conversation. Never quiz them. Skip what they know, and put the depth where their question is.

**Dig.** Read the code to get your bearings. Then read `${CLAUDE_PLUGIN_ROOT}/skills/how/SKILL.md` and `${CLAUDE_PLUGIN_ROOT}/skills/why/SKILL.md`, and follow both at once for this code. A small change may need one. Merge what they find. Reword freely, except `why`'s hedges: they are findings.

**Explain.** Open with a plain definition: the thing's common name and what it is in general, as a senior engineer would say it aloud. Tie it to this code, then build: how it works, the deeper reasons, the edge cases. For each part, give the problem it solves and how it solves it. Walk through what happens as the person acts when that is what makes it land. A list of functions is reference, not teaching. Give the smallest complete answer first, then stop.

**Converse.** Offer to go deeper or to move on, and follow their lead. No quiz, no staged pause, no warning that a part is hard or important: say it. With no one to answer, deliver the whole explanation and put the offer at the end.

**Show.** Open the diff or the code when that lands it fastest. For three or more moving parts, draw a short series of diagrams, each redrawing the last and adding one part, never one diagram with everything. Draw them as `${CLAUDE_PLUGIN_ROOT}/skills/graph/diagram.md` says. A single simple point needs no figure.

**Write.** In the user's language, through `${CLAUDE_PLUGIN_ROOT}/skills/unslop-prose/SKILL.md`. Tight, not terse. The concrete mechanism, never a metaphor or a preview of what comes. Short sentences, one or two commas each. One name per concept. No framing label such as "TL;DR" or "the key insight", and none of the bold words of this file printed as a heading.

**Reply.** The explanation itself, never a report of what you did: the main point first, then what it is, how it works and why, then the threads worth following with `how` or `why`.
