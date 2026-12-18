---
name: unslop-code
description: Clean AI slop out of the code a branch adds, keeping what it does. Use for /fjstack:unslop-code.
disable-model-invocation: true
---

# Unslop code

Clean AI slop out of the code a branch adds, without changing what it does. Code the branch does not touch stays as it is.

**Scope.** What the user names. Otherwise, the branch diff from its merge base with the base branch, through the working tree.

**Clean.** Run the project's tests first. In the lines the scope adds, remove:

- comments that say what the next line does, or that break the file's style. A comment that gives what the code cannot, such as a reason, a format or a constraint, stays.
- guards, try/except and fallbacks on a path whose input the code itself produces. A check on input from outside, such as a user, a file or the network, stays.
- casts and type escapes that only silence the type checker.
- nesting that an early return or a joined condition flattens.
- names and forms the file and its neighbours do not use.

Change no behavior, unless you fix a clear bug and name it. Run the tests again: they pass as before.

**Reply.** In the user's language: one to three sentences on what you removed, and the bug you fixed, if any.
