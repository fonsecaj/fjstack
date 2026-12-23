# Refactoring

The structure changes. What the code returns, writes and displays does not: a label, a message, a file format or an export keeps its text, even when it holds a name the change replaces. A bug found on the way goes in the report, not in the diff.

1. **Name the gain.** Read the code and list what a reader would no longer have to follow: a layer that only forwards, a value stored twice, a branch repeated in several places, an option nobody uses. Naming a constant or moving lines around is not a gain. When the list is empty, change nothing: say the code is already clear and why, and go to the report.
2. **Pin.** Record what the code does now, through each way in and on both sides of each threshold. When the project has tests, the pin is a test, committed alone before any structure moves.
3. **Reshape.** Give the list to a worker, with the pin as its predicate, and put this line in its brief: read `${CLAUDE_PLUGIN_ROOT}/skills/start/principles/subtract-before-you-add.md` and `${CLAUDE_PLUGIN_ROOT}/skills/start/principles/minimize-reader-load.md`, apply them to every file in scope, and commit the removals alone, then the new structure, with the pin green at each commit.
4. **Verify.** Rerun the pin yourself, and compare what the code printed and wrote before with what it does now. Read the diff against the list: a part that takes nothing off it is reverted.
5. **Open the pull request.** When the project lets agents open one, read `${CLAUDE_PLUGIN_ROOT}/skills/start/playbooks/opening-a-pr.md` and follow it.

**Reply.** Add to the report what a reader no longer has to follow, the pin, and each bug found and left.
