# Foundational thinking

Choose the shape of the data before writing the logic: the right shape makes the code that follows short, and a wrong one is paid for by every caller.

- **Count first.** Before writing a loop that asks the data a question, multiply how many times it asks by how many records each answer goes through. The README, the callers and the loop itself give the numbers.
- **Under a few million steps, keep the structure as it is.** An index there is one more thing to maintain, for nothing.
- **Above, change the structure that holds the records** so that it answers the question directly, behind the methods callers already use. Do not write the slow loop and mention it in the reply.
