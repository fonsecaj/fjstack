# Fix root causes

Fix the fault where it starts, not where it shows. It starts at the first place the code did what it should not, or failed to handle a state it should.

- Reproduce first. Ask why until the answer is a wrong decision in the code. When that stalls, log the real state and read it.
- Ask whether the state behind the symptom is legitimate. If it is, handle it where the code broke. If it should never exist, a check there hides the bug: find what produced it. Guards, retries, swallowed errors, clamped values and dropped state are the usual hiding places.
- Find every place with the same fault. Fix those in the files the task owns, and name the others in one line.
- When the deciding fact took a deep dig, propose the cheap check, always on, that would have shown it at first look.
