# Writing a skill

These rules hold for a new skill and for a change to an existing one. Follow the `skill-creator` skill for the process: test cases first, a run with and without the skill, then one change and one measure. Where it and these rules disagree, these rules win.

- **Concise.** A sentence stays only if an agent would act differently without it. Delete before adding. There is no length to reach or to stay under: a skill can be two lines.
- **Plain.** One idea per sentence, active voice, the plain word, one name per thing. No filler, no stacked hedges, no "not just X but Y", no dash used as a connector, and no sentence that would fit another project's docs as it stands.
- **Split.** What only some runs need goes in a file beside the skill, with a line in the skill saying when to read it.
- **Form.** One opening line says what the skill does and what it leaves alone. A skill with steps names them in bold, a short paragraph each, with the reply format last. No sub-headings.
- **Reasons.** Give one only where the rule would be misapplied without it.
- **Repeats.** What `skills/start/contract.md` says is not said again in a skill.
- **Cases.** Every skill has a case in `evals/`, named after it. The folder is local and not committed. Write a case's graders before the change, and run it with `claude plugin eval . --case '<skill>-*' --no-publish`.
  - A principle is proven by a pair of cases, one that reads it through `append_system_prompt` and one that does not, on Haiku and Sonnet. A rule with no effect is cut.
  - A playbook reaches another file only through a line the lead acts on, or puts in a worker brief: a bare pointer is not read. Such a line stays when a case through `start` shows the file read and an effect.
  - On macOS, git fails inside `claude plugin eval` (anthropics/claude-code#108887): run the cases through `evals/eval.sh`, which takes the same arguments.
  - A case whose run makes git worktrees puts the repository's git dir outside `.git`, with `git init --separate-git-dir="$PWD/../repo.git"`: the eval sandbox refuses writes under `.git/worktrees`.
- **Checks.** `claude plugin validate .` passes, and every file a skill points to exists. Skip skill-creator's packaging step and its validator: they reject `disable-model-invocation`, which stays on every skill that has it.
- **Review.** When a change alters the shape of a reply, show the user one reply in the conversation. No results viewer.
- **Source.** pstack may be paraphrased, never copied.
- **Approval.** Show each new skill or change to the user before it is committed. Once approved: one commit on `main`, pushed.

# Commits

Every commit follows Conventional Commits: `type(scope): subject`.

- **Type.** `feat`, `fix`, `docs`, `refactor`, `test`, `chore`, `ci` or `revert`.
- **Scope.** The skill or area the change touches: `start`, `graph`, `sharpen`, `tdd`, `architect`, `interrogate`, `why`, `unslop-code`, `blast-radius`, `benchmark-checklist`, `reflect`, `worker`. Leave it out when the change spans several.
- **Subject.** Lower case first, imperative, no final period. The whole line is 72 characters at most.
- **Hook.** Run `git config core.hooksPath .githooks` once per clone: the hook refuses any other message.
