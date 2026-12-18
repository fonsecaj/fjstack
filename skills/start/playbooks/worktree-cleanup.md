# Worktree cleanup

Free disk space by removing the worktrees no longer in use, without losing work. Nothing reviews a deletion here: these steps are the review.

1. **Audit.** Record `df -h /`, then run `${CLAUDE_PLUGIN_ROOT}/skills/start/scripts/worktree-audit.sh [-b <base-ref>] [repo-path]` in the background: the transcript scan is slow. Pass `-b origin/<branch>` when pull requests target a branch other than the remote's default. The script reads the paths from `git worktree list`: never type one by hand, since a worktree Claude Code made sits under `.claude/worktrees/` and others may sit anywhere.
2. **Cross-check.** A bucket is advice, not permission. The sessions still in use come from the user: ask for them when the conversation does not say, and hold every worktree they touch, whatever its bucket.
3. **Verify use.** For each `verify-recent-chat` row, or any row you doubt, give the session transcripts under `~/.claude/projects/` to agents that report whether the session is still going and which worktrees it touches. A session in use also starts agents in worktrees of their own, which are in use too.
4. **Pause on loss.** `wip:N` is N tracked files with uncommitted edits: show the diff and wait for a decision, since that work is gone once removed. `scratch:N` is untracked files only: safe to drop, but name them. Remove without asking only what is clean or scratch, merged or with its pull request closed, and not in use. Everything else waits for the user.
5. **Prune.** For each confirmed path, `git worktree remove --force <path>`. When the folder survives on ignored files, `rm -rf` it, then `git worktree prune`. Unlock a locked worktree first with `git worktree unlock`. Keep every branch: the commits stay reachable. Then run `df -h /` again and list the worktrees.
6. **Other space.** When the user wants more: `xcrun simctl --set testing delete all`, `xcrun simctl delete unavailable`, old simulator runtimes through `xcrun simctl runtime list` then `runtime delete <id>`, Xcode's `DerivedData` and `iOS DeviceSupport`, and the package caches of pnpm, uv, brew or yarn. Clear only what the user has not asked to keep.

**Reply.** `df -h /` before and after with the space reclaimed, the worktrees removed, and one line for each worktree held: the session that uses it, or its uncommitted work.
