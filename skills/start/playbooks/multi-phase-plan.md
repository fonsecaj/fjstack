# Multi-phase plan

A change delivered in several pull requests, planned now and built later, often by other sessions. The plan is a file with boxes to tick: whoever builds it follows it box by box, and the user audits it from the evidence. You write the plan and build none of it. A run of this session alone is designed with `${CLAUDE_PLUGIN_ROOT}/skills/graph/SKILL.md` instead.

1. **Is a plan needed?** One or two files with an obvious approach need none: say so and stop.
2. **Settle the open questions.** What a run can decide, decide by a run, with `${CLAUDE_PLUGIN_ROOT}/skills/start/playbooks/prototype.md` when it takes variants. Ask the user only for a product or taste choice that no run settles.
3. **Write the file.** Put it where the project keeps its plans, or in `docs/plans/`, and leave it uncommitted. A session that reads nothing else must be able to build from it, so it holds the decisions and the constraints found. It opens with what changes, the pull requests in landing order, and their graph: which are independent and start from the main branch, which wait for which, and the files each may touch. Then one section for each pull request, which is one change with its own evidence, with a box for each of these:
   - what it depends on
   - the files it edits
   - the one change it makes
   - the result someone can see
   - its three verifications, from step 4
4. **Verify by three kinds of evidence.** Tests alone are not enough. A pull request is done when its three boxes are ticked:
   - **Unit.** The tests, by their command.
   - **Live.** A concrete scenario on the real product, with what must be seen for it to pass.
   - **Perf.** The metric, the command that measures it, the number on the main branch, which you measure now and write in the plan, and the number that fails. When nothing in the pull request can change a speed, the box says `n/a` and why.

   A pull request that changes an interaction also has a box for the user's review before it merges.
5. **Hand it back.** Stop there. Building starts when the user says go, one section at a time, each through its own playbook.

**Reply.** In place of the report: the path of the plan, the pull requests with their dependencies and the ones that wait for the user's review, the choices that are the user's, and what stays unproven.
