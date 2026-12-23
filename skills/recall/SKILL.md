---
name: recall
description: Rebuild the user's recent context on a topic from past sessions and the shared record, as a short brief of where things stand. Use for /fjstack:recall.
disable-model-invocation: true
---

# Recall

Before work starts or resumes, rebuild what the user was doing on a topic and hand back a short brief: where things stand now, and what to do next. Change nothing. Read only what the topic needs, then stop.

Two records hold it. Past sessions hold what the user did and decided. The shared record holds what happened around the same code: source control, the issue tracker, discussions, documents, error tracking.

1. **Route.** One precise session to take over is not for this skill: say so, and give the user `/fjstack:start` with the path of that session. A summary of the work for other people is another task. When the user already gave the full state, with paths, branch and change, use it and skip to step 5.
2. **Scope.** Fix the window, seven days when the user names none, the topic, and the project, which is the current one. Say the scope back. Never shrink "everything" to "recent" without saying so. Sessions are kept 30 days by default: say it when the window reaches further back.
3. **Past sessions.** They are the `.jsonl` files of the current project's folder under `~/.claude/projects/`, named after its path with each character that is not a letter or a digit turned into `-`. The sessions of its agents are in folders beside them. Never read another project's. Order them by date of change (`ls -t`), search for the topic first, then read only the parts that match. Set a session aside only once a search of its whole text finds nothing on the topic. Skip this conversation, and sessions made by agents or tests. For one or two sessions, search yourself. For more, give a slice each to `fjstack:worker` agents started together, on the model for a lookup. Each returns, for each session with its id: the topic, the goal, the decisions, what is open, the corrections and dead ends, and the pull requests, tickets and branches.
4. **Shared record.** Whenever the topic names a feature, a file, an area or a bug, "my work on X" included. The repository comes first: search all its files for the topic, notes and reports from users included, then its history and branches. Then one worker for each source outside it that the session can reach, started with those of step 3. Ask each: what is the state now, what was tried and did not hold, what do users still report. A search that finds nothing is a finding. Name each source you could not reach. Skip this step only when no topic is named, as in "what did I do this week".
5. **Check.** Verify each pull request, branch and ticket found with `git` and `gh`: the state now wins over what a session says. When the answer rests on what an agent did, read its full session.
6. **Write.** Group by thread, on the topic alone. Something beside it stays out unless it blocks it. Read `${CLAUDE_PLUGIN_ROOT}/skills/unslop-prose/SKILL.md` and follow it on the brief.

**Reply.** In the user's language, one screen at most. When it runs over, cut detail before threads. Cite a session by its id, and the rest by its pull request, ticket or link. Take private details out of anything that will be public.

- **Where it stands.** At most five bullets.
- **Threads.** One line each, opened by one tag, with the commit in place of `#N` when there was no pull request: `[merged #N]`, `[open PR #N]`, `[in flight <branch>]`, `[verified, uncommitted]`, `[reverted #N]` or `[planned, not started]`.
- **Problems.** At most five that keep coming back, with what users report and each fix that was shipped then reverted.
- **Next move.** The one most useful action.
