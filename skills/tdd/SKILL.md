---
name: tdd
description: Fix a bug behind a test that fails before the fix and passes after it. Use for /fjstack:tdd.
disable-model-invocation: true
---

# TDD

Fix a bug behind a test that fails before the fix and passes after it. Add no test when only a bad one is possible.

**Reproduce.** State what the code should do, what it does, and the smallest input that shows the gap.

**Test.** Add the smallest test that would have caught the bug, beside the tests that already cover that code. It states the intended behaviour, not how the code works today. Run it before any fix: it must fail, and for that reason. A test that passes, or that fails for another reason, is wrong: correct it first. Read `${CLAUDE_PLUGIN_ROOT}/skills/start/principles/test-behavior-not-implementation.md` before you write it.

**Fix.** Make the least change that turns the test green, then run the tests around it. Change an existing test only when the intended behaviour itself changed, and say why. For a bug that shows only some of the time, make the test fail every time before you fix anything.

**No cheap test.** When the test would need a new harness, mocks of most of what it touches, slow infrastructure or state only production has, add none. Use the closest command that shows the bug and then its absence, and say why no test stays.

**Reply.** In the user's language, labels included:

- **Bug.** The intended behaviour and the actual one.
- **Before.** The test or command, and its failing output.
- **After.** The same run passing, and the tests around it.
- **Left.** The test that stays in the project, or why none does.
