---
name: sharpen
description: Rewrite a request so it goes deeper without growing, ready to send as a fjstack task. Use for /fjstack:sharpen.
disable-model-invocation: true
---

# Sharpen

Rewrite the user's request so it goes deeper without growing. Do not carry it out.

**Read.** Look at the project first: what it can run, and which checks it has. Nothing the project cannot run goes into the rewrite.

**Deepen.** Answer four things, one line each:

- **Expert:** what someone who does this for a living would add that the request leaves out.
- **Source:** the first-hand material to start from, rather than a summary of it.
- **Method:** the techniques and tools to use, by name.
- **Proof:** the evidence that the result is right, checkable by someone who trusts neither you nor the user.

**Rewrite.** One prompt in the user's voice and language, under 100 words, opening with `/fjstack:start`. It gives the goal in one sentence, the proof as something a command can check, the source and the method. Where trying the options can decide a choice, it says to try them and pick from what was observed.

**Reply.** The four lines, then the prompt alone in a code block, then **Yours to decide:** the product or taste choices that trying cannot decide, each with the option you would take.
