<p align="center">
  <img src=".claude-plugin/icon.png" alt="fjstack logo" width="100">
</p>

<h1 align="center">fjstack</h1>

<p align="center">
  <sub><i>[ˌɛf.dʒeɪˈstæk]</i></sub>
</p>

<h3 align="center">Work smarter with agents</h3>

<p align="center">
  <a href="#install">Install</a> ·
  <a href="#skills">Skills</a>
</p>

Jordan's way of working with agents: prove the task with a command before any change, verify one change at a time, let a fresh agent try to break the result, and hand the human decisions instead of code. Inspired by [pstack](https://github.com/cursor/plugins/tree/main/pstack) by [@poteto](https://github.com/poteto).

A Claude Code plugin. `start` is the entry point: it leads a task, hands each unit of work to an agent with a check that must pass, and verifies what comes back.

It is method only and names no project. How to launch and check a given app stays in that project's own instructions, where `start` looks first.

## Install

```bash
claude plugin marketplace add fonsecaj/fjstack
```

```bash
claude plugin install fjstack@fjstack
```

## Skills

| Skill | Use it when |
| --- | --- |
| `/fjstack:start` | You start a task that needs rigor. |
| `/fjstack:sharpen` | You want your request rewritten deeper before you send it. |
| `/fjstack:graph` | You want a large run designed first: units, a check on each, parallel parts, your decisions up front. It hands the plan back and starts nothing. |
| `/fjstack:architect` | You want two shapes for a change, its types, signatures and module boundaries, and one picked before any code. |
| `/fjstack:tdd` | You want a bug fixed behind a test that fails first and stays in the project. |
| `/fjstack:unslop-prose` | You want the AI tells out of a text written for a person, with its facts kept, in English or French. |
| `/fjstack:unslop-code` | You want the AI slop out of the code a branch adds before you open it for review, with behavior unchanged. |
| `/fjstack:teach` | You want to understand a piece of code: what it is, how it works and why, built up step by step. |
| `/fjstack:how` | You want to know how code works now, or where new code should live, before you change it. |
| `/fjstack:why` | You want to know why code is the way it is, from its commits and discussions, with inferences marked. |
| `/fjstack:interrogate` | You want adversaries to break a change or a design, and only the findings a run proves. |
| `/fjstack:blast-radius` | You want to know what a change breaks outside its own diff, proven by a run. |
| `/fjstack:benchmark-checklist` | You have a performance number and want it vetted before you report it or act on it. |
| `/fjstack:no-prose` | You want the text written for agents in a repository cut down: each rule a check can enforce becomes that check, and what restates the code goes. |
| `/fjstack:typescript-best-practices` | You want the TypeScript rules in the conversation. An agent also loads them by itself before it edits a `.ts` or `.tsx` file. |
| `/fjstack:wassup` | You come back to a conversation and want to know what changed since your last message, and which calls wait on you. |
| `/fjstack:reframe` | You are building something and lack the words an expert would use for it. |
| `/fjstack:recall` | You start or resume work on a topic and want where it stands, from your past sessions and the repository. |
| `/fjstack:technical-writing` | You write or review a document, a readme, an RFC or a pull request description. |
| `/fjstack:reflect` | A skill did not do what you wanted, and you want the fix to last. It also starts on its own when you correct how a skill behaved. |

```text
/fjstack:start the date picker drops the selected day when the month changes.
```
