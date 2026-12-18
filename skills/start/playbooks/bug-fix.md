# Bug fix

Every line that ships traces to evidence from a run. A change that might help is a hypothesis, not a fix, and it does not ship. When evidence refutes a hypothesis, revert what it motivated. Ship the smallest change the evidence justifies.

1. **Reproduce.** Reproduce the bug yourself, on the surface where it shows, with the project's own tool for that surface. Ask the user to reproduce only after driving that tool as far as it goes, and say why it cannot reach the target. When the bug does not show, build the trigger, tighten the conditions, or instrument until it fires.
2. **Find the cause.** List the candidate causes and rule them out until one is left. Seed them with a trace of the code involved and, for a regression, with the commits that changed it. Each pass, test the split that rules out the most, with evidence from a run. When the program's state is unclear, add logging and read it as the code runs. Confirm the cause by a run before you plan the fix.
3. **Plan the fix.** Give the fix to a worker with a precise scope, and put this line in its brief: read `${CLAUDE_PLUGIN_ROOT}/skills/start/principles/fix-root-causes.md` and apply it.
4. **Verify.** The original repro passes, on the same surface. A result that is inconclusive, or from another surface, is not a pass: say so. Unit tests show how a branch behaves, not that the bug is gone.
5. **Commit.** Land the failing repro as its own commit, then the fix. When the bug has no cheap local test, because it would be costly, heavy on integration, or unclear, skip the test and say so.
6. **Open the pull request.** When the project lets agents open one, read `${CLAUDE_PLUGIN_ROOT}/skills/start/playbooks/opening-a-pr.md` and follow it.

**Reply.** Add to the report what was broken, the root cause and the fix, with the repro's output pasted failing, then passing.
