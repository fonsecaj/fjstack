---
name: reflect
description: Turn a correction into a lasting fix of the skill that caused it. Use when the user corrects how a skill behaved, says a skill did not do what they wanted, asks that a mistake never happen again, or says reflect, and for /fjstack:reflect.
---

# Reflect

Turn a correction into a lasting fix of the skill that caused it. Edit no file until the user approves.

**Collect.** If the user named one correction, treat that one. Otherwise read the conversation as data and look for what they corrected, what they said twice, a skill's rule the output broke, and a skill that stayed silent when it was needed.

**Filter.** A finding stays only when it outlives this task, makes the next agent act differently, and has an existing skill to live in. Read that skill first. Never create a skill here.

**Fix.** Prefer a check that fails when the mistake returns: a sentence can be skipped without anything breaking. Otherwise change the description if the skill did not start, or make the smallest change to its text. Write it by the rules of the skill's home: the `CLAUDE.md` at the root of its plugin or project, when there is one. For a fjstack skill that is `${CLAUDE_PLUGIN_ROOT}/CLAUDE.md`. A rule the skill already states and the output broke needs a check, not more words.

**Propose.** For each finding: the skill and its file, the user's words quoted, the line as it stands, the line as it would be, and a request to replay as proof. Ask for approval, one finding per question, both lines shown in the question. With no question tool, end with the proposals and wait.

**Apply** only what was approved, where the skill is published from. A plugin skill changes in the plugin's git checkout: pull, one commit on the default branch, push. Never its installed copy. With no checkout, use a clone of the repository its `plugin.json` names, or give the change as text. A project skill follows the project's rules. A personal skill is edited in place. A change is unverified until its proof is replayed: say so.

**Reply.** What waits on the user, then Proposed, Dropped with a reason each, and Checks to build.
