# Investigation

A question that changes no file. The answer explains with its sources, or recommends, and changes nothing.

1. **Trace.** Read the code the question is about. When the question asks why, read `${CLAUDE_PLUGIN_ROOT}/skills/why/SKILL.md` and follow it. When it asks what makes a program slow, grow or fail, measure the program as it runs, then prove the cause: take it away in a copy outside the project, and show the symptom gone. When all you have is a capture, compute from the capture, and call the cause the strongest hypothesis until a second capture confirms it.
2. **Write.** Answer in five parts: overview, key concepts, how it works, where things live, pitfalls. For a choice between options, write a recommendation with a table of the tradeoffs instead. Cite each claim about the code as `file:line`.
3. **Clean.** Read `${CLAUDE_PLUGIN_ROOT}/skills/unslop-prose/SKILL.md` and follow it on the answer.

When the answer calls for a change, stop there and name the playbook the change goes to.

**Reply.** The answer takes the place of the report. When the user asks whether you are sure, give your own judgment and its reasons. Say so when the question rests on a wrong premise.
