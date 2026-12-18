# Authoring a skill

Writing a skill, or changing one. The project's own rules for writing a skill win over this file.

1. **Write.** Use the `skill-creator` skill when the session has it, and these rules where the two disagree. Without it, write the file from the Claude Code skills documentation.
2. **Check.** For a plugin, run `claude plugin validate`: it checks the manifest and each skill's frontmatter. Check by hand that every file the skill points to exists, and that each link to another skill resolves.
3. **Test.** When the change alters what an agent does, prove it with cases. Skip them for a matter of taste, and say so.
4. **Open the pull request.** When the project lets agents open one, read `${CLAUDE_PLUGIN_ROOT}/skills/start/playbooks/opening-a-pr.md` and follow it.

**Writing.**

- A sentence stays only if an agent would act differently without it. Delete before adding. There is no length to reach: a skill can be two lines.
- Read `${CLAUDE_PLUGIN_ROOT}/skills/unslop-prose/SKILL.md` and follow it on the skill's text.
- One opening line says what the skill does and what it leaves alone. A skill with steps names them in bold, a short paragraph each, with the reply format last. No sub-headings.
- What only some runs need goes in a file beside the skill, with a line saying when to read it.
- Give a reason only where the rule would be misapplied without it.
- Point to another skill, a type, a README or a config by path, and do not restate it. When a rule can be a check, read `${CLAUDE_PLUGIN_ROOT}/skills/start/principles/encode-lessons-in-structure.md` and apply it.
- A workflow that keeps coming back and that no skill holds: propose a new skill.

**Cases.**

- Write the graders before the change. Run each case with and without the change, on cheap models.
- Size the cases to the change: a mechanical fix needs no new case.
- A prompt is what a user would type. It never asks which skills or files were used: a grader reads that from the trace.
- Set the score that keeps the change before the run.
- When a change could make the skill start on unrelated work, add a case that must not start it.
- A case already at the top or at the bottom without the change measures nothing.
- A gap inside the spread of the runs is inconclusive.
- Read each run's output yourself. Where you and the judge disagree, the rubric is unclear or the judge is biased.
- Judge a result on three questions: did every run do the task, does the gap hold across runs, does the scenario matter. End with one of keep, trim or reject.

**Reply.** Add to the report what the skill does, the decisions that shaped it, and what the checks and cases showed.
