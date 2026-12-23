---
name: typescript-best-practices
description: Sixteen rules for the TypeScript you write, with a do and a don't for each. A hook adds them when an agent works on a .ts or .tsx file. Use for /fjstack:typescript-best-practices.
disable-model-invocation: true
---

# TypeScript best practices

Before you write TypeScript, read `${CLAUDE_PLUGIN_ROOT}/skills/start/principles/type-system-discipline.md` and apply it. When the code takes data from outside the program, read `${CLAUDE_PLUGIN_ROOT}/skills/start/principles/boundary-discipline.md` too. The project's own TypeScript rules win over the ones below. They hold for the code you add or change, even when the file beside it does otherwise: leave the rest of the code as it is.

| Rule | What to do |
| --- | --- |
| Tagged unions | Give each variant its own object type, told apart by one literal field with the same name everywhere. Never a bag of optional fields that allows impossible mixes. |
| Branded types | `string & { readonly __brand: "TeamId" }`, or the form the project already uses. A type guard that checks the value makes the brand, never a bare `as`. |
| Legal by construction | Choose a shape in which the wrong value cannot be written: `[T, ...T[]]` for a list that is never empty, a start and a duration for a period. |
| No stronger than needed | Keep `T[]` while every operation on it works on an empty list. Go to a stronger type when the loose one forces a `!`, a cast, a throw for a case said to be impossible, or a comment that promises it. |
| `unknown`, not `any` | What comes from outside is `unknown` until it is checked. |
| Schema before guard | Use the project's schema library and take the type from the schema. Write a guard by hand only when the project has none, and add no library for one guard. |
| No unchecked `as` | A cast comes after the check that proves it, or not at all. |
| Narrowing order | A switch on the tag, then `in`, then `typeof` or `instanceof`, then your own guard, and `as` last. |
| Honest guards | A guard named `isX` or `hasX` checks everything its type claims. |
| Exhaustive switches | End every `switch` on a union with a `default` that assigns the value to a `never`. A switch that returns nothing needs it most: without it, a new variant compiles and does nothing. |
| `satisfies`, not `as` | Check a constant with `satisfies`: it keeps its literal types. |
| Parse at the edge | Turn outside data into a named type where it enters. `Record<string, unknown>` goes no further, and the code inside trusts the type. |
| Derived types | Take a type from the schema or the function that owns it, with `Pick`, `Omit`, `ReturnType`, `Awaited` or `typeof`, before you declare another. |
| Named arguments | Take one object as soon as two arguments have the same type and could be swapped, such as `from` and `to`. Not in a loop where the allocation counts. |
| Real tests | Run what can run: a local `http` server instead of a fake `fetch`, a temporary folder instead of a fake file system. Fake only what cannot run where you work, such as a server in a sandbox that refuses to open a port: a test you never saw pass is not kept. |
| Structured logs | Log an event name and its fields with the project's logger, with the ids needed to trace it. No `console.log` in code that ships. |

When you are unsure how to write one of these, read its section in `${CLAUDE_PLUGIN_ROOT}/skills/typescript-best-practices/references/patterns.md`.
