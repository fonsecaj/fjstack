# Writing a skill

Follow `skills/start/playbooks/authoring-a-skill.md`. In this repository, these rules add to it:

- **Repeats.** What `skills/start/contract.md` says is not said again in a skill.
- **Cases.** Every skill has a case in `evals/`, named after it. The folder is local and not committed. Run it with `claude plugin eval . --case '<skill>-*' --no-publish`, on Haiku and Sonnet.
  - A principle is proven by a pair of cases, one that reads it through `append_system_prompt` and one that does not, on Haiku and Sonnet. A rule with no effect is cut.
  - A playbook reaches another file only through a line the lead acts on, or puts in a worker brief: a bare pointer is not read. Such a line stays when a case through `start` shows the file read and an effect.
  - On macOS, git fails inside `claude plugin eval` (anthropics/claude-code#108887): run the cases through `evals/eval.sh`, which takes the same arguments.
  - `evals/eval.sh` runs every worker on the case's model, whatever model the lead asks for. Compare scores only between runs taken through it.
  - A case whose run makes git worktrees puts the repository's git dir outside `.git`, with `git init --separate-git-dir="$PWD/../repo.git"`: the eval sandbox refuses writes under `.git/worktrees`.
- **Checks.** `claude plugin validate .` passes, and every file a skill points to exists. Skip skill-creator's packaging step and its validator: they reject `disable-model-invocation`, which stays on every skill that has it.
- **Review.** When a change alters the shape of a reply, show the user one reply in the conversation. No results viewer.
- **Source.** pstack may be paraphrased, never copied.
- **Approval.** Show each new skill or change to the user before it is committed. Once approved: one commit on `main`, pushed.

# Commits

Every commit follows Conventional Commits: `type(scope): subject`.

- **Type.** `feat`, `fix`, `docs`, `refactor`, `test`, `chore`, `ci` or `revert`.
- **Scope.** The skill or area the change touches: `start`, `graph`, `sharpen`, `tdd`, `architect`, `interrogate`, `why`, `how`, `teach`, `unslop-code`, `unslop-prose`, `no-prose`, `blast-radius`, `benchmark-checklist`, `reflect`, `typescript-best-practices`, `technical-writing`, `recall`, `reframe`, `wassup`, `worker`. Leave it out when the change spans several.
- **Subject.** Lower case first, imperative, no final period. The whole line is 72 characters at most.
- **Hook.** Run `git config core.hooksPath .githooks` once per clone: the hook refuses any other message.
