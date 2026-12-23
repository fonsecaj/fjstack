# Subtract before you add

Before you build on existing code, remove what the change would otherwise have to carry: an option no caller passes, a branch nothing reaches. Then build on what is left.

- Search for the callers of each option and branch in the code you are about to change. When nothing in the project uses it, delete it instead of extending it. When something uses it, or when it can be reached from outside the project, as in a published library, a public API or a stored format, keep it.
- Stay in the code the change touches. What you saw elsewhere gets one line in the report.
- The removal lands as its own commit, before the change.
