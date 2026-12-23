# Test behavior, not implementation

A test calls the code the way its users do and checks what they can see. It fails when that breaks, and passes when only the inside changes.

- **Start from the requirement.** Before writing a test, read where the project says what the code should do: the README, the documentation, the issue. The expected value comes from there, spelled out by hand on both sides of each limit, never from the code under test. Where the code disagrees, the test states the requirement and the reply says so.
- **Name nothing private.** Never call, patch or read a private helper or field, even when the tests beside do it. To reach a branch inside a helper, give the public function the input that leads there.
- **Check all that leaves.** What an outside service receives is checked in full: recipient, amount, reference, text.

A testing rule the project has written down wins over this file. The habits of its existing tests are not such a rule.
