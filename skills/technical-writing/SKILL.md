---
name: technical-writing
description: One standard for docs, RFCs, readmes, pull request descriptions and commit messages. Use for /fjstack:technical-writing.
disable-model-invocation: true
---

# Technical writing

Write or review a document so that a tired engineer understands it on the first read. A project's own writing rules win over these. The text shown inside a product is not documentation: it follows the product's own guidelines.

Read `${CLAUDE_PLUGIN_ROOT}/skills/unslop-prose/SKILL.md` and follow it on every document you touch.

**First.**

- Cut each word that does no work, and take the short everyday word.
- Write the real name of a symbol, a file, a flag or a command, not a description of it.
- Invent no jargon. Use the words a developer would say aloud, and explain a named pattern the first time it appears.
- When a rule makes a sentence worse, fix the sentence another way or leave it.

**One mode for each document.** Pick it before you write. When a document needs two, split it and link the parts.

| Mode | For | How to write it |
| --- | --- | --- |
| Tutorial | Learning by doing | Say what the reader will build. Each step gives a result they can see, and you say what they should see. An explanation gets one clause and a link. |
| How-to | Reaching a goal | Name it after the task. Assume a competent reader. Give actions only, with branches where the cases differ. |
| Reference | Looking up a fact | Describe, and nothing else. Complete, dry and certain. Follow the structure of the thing described. |
| Explanation | Understanding why | One bounded topic, with its decisions, history, constraints and alternatives. The only mode where an opinion belongs. |

**Rhythm.** Mix short and long sentences. Split the one that carries two ideas, keep the long one that carries one. Be specific: "a column rename fails the build", not "schema changes can cause issues".

**To the reader.**

- Speak to the reader as "you", in the present tense. Say who does what, and use the passive only when the actor is unknown or does not matter.
- Write an instruction as a command, with its condition before it and the common case first.
- In a procedure, never "please", "simply", "easy" or "quickly". No buzzword and no figure of speech anywhere.
- Do not announce what comes next. Do not start two sentences in a row the same way.
- A link says where it goes. A heading says the point, in sentence case, with one top heading for a page and no level skipped.
- Number the steps of a sequence, and use bullets for the rest. A full sentence introduces a list, and its items have the same form.
- Code goes in code font, and the name of a button or a menu in bold. Keep the serial comma. Drop "etc.".

**One statement at a time.**

- One instruction in a sentence, and one idea in any other sentence. Split an instruction over about 20 words, and any other sentence over about 25.
- A warning comes before the step it protects.
- Keep "the" and "a". Give each word one meaning, and each action one verb.
- A procedure is neither narrated nor passive. Avoid the "-ing" form where you can.

**One reading only.**

- Put "only" and "not" beside the word they change. Break up a long string of nouns.
- Each "it", "they" and "this" points at one obvious thing, never at a whole clause.
- Keep the verbs and the small words that show structure, such as "that". Repeat an article in a series when leaving it out could mislead, and show which parts an "and" or an "or" joins.
- Use periods, not semicolons or dashes. No slash between two words, no "(s)". What stands in parentheses is a complete unit.
- One name for each thing, everywhere. No idiom, no metaphor, no Latin abbreviation.

**Facts.** Write no fact and no reason that you did not read in the source, the code or the user's words, and drop none that the reader needs. Keep the language the document is written in. Write paths that exist. Make each count or file tree true at the commit that lands it, and give the command that produces it again.

**Pull requests and commit messages.** Every rule holds except the modes. A pull request body is read in under a minute: link the logs, the lists of SHAs and the tables of numbers instead of pasting them.

**Reply.** The document, or for a review the sentences to change with their new wording. Then its mode, and any fact you could not check.
