# Opening a pull request

The last step of every playbook that changes code. The project's own rules for branches, commits and pull requests win over this file.

1. **Branch.** Work on a task branch off the base branch, with nothing unrelated in it. Shape its history into small commits that can each land on their own.
2. **Clean.** Give the branch to a worker, and put this line in its brief: read `${CLAUDE_PLUGIN_ROOT}/skills/unslop-code/SKILL.md`, follow it on the branch diff, and commit what it changes.
3. **Title.** `type(scope): subject`, naming a real symbol when one carries the change.
4. **Body.** A briefing read in a minute, 40 lines at most, with these `##` headings in this order, empty ones dropped: `Why`, `What changed`, `Scope`, `Tradeoffs`, `Blast Radius`, `Verification`. `Tradeoffs` holds only the alternatives a reviewer would ask about. Evidence logs, run histories and long tables go in a file or a pull request comment, linked from the body.
5. **Open.** Push the branch and open the pull request ready for review, with `gh pr create` and no `--draft`. A follow-up goes on a branch stacked on the one it builds on. Opening it starts no watch.
