#!/usr/bin/env bash
# Usage: worktree-audit.sh [-b <base-ref>] [repo-path]
# Lists every worktree but the main one, largest first, with a suggested bucket.
# Reads only: it never removes anything.
set -u

base=""
while [ $# -gt 0 ]; do
	case "$1" in
	-b|--base) [ $# -ge 2 ] || { echo "error: $1 needs a ref" >&2; exit 2; }; base="$2"; shift 2 ;;
	-h|--help) sed -n '2,4p' "$0" | sed 's/^# //'; exit 0 ;;
	-*) echo "error: unknown option $1" >&2; exit 2 ;;
	*) break ;;
	esac
done

repo="${1:-$(git rev-parse --show-toplevel 2>/dev/null)}"
[ -n "$repo" ] && cd "$repo" 2>/dev/null && git rev-parse --git-dir >/dev/null 2>&1 \
	|| { echo "error: not a git repository: ${repo:-.}" >&2; exit 1; }

main_wt=$(git worktree list --porcelain | awk '/^worktree /{print substr($0, 10); exit}')

if [ -z "$base" ]; then
	for ref in "$(git symbolic-ref --short refs/remotes/origin/HEAD 2>/dev/null)" origin/main origin/master main master; do
		[ -n "$ref" ] && git rev-parse --verify --quiet "$ref^{commit}" >/dev/null && { base="$ref"; break; }
	done
	[ -n "$base" ] || { echo "error: no base ref found; pass -b <ref>" >&2; exit 1; }
	echo "warn: no -b given; MERGED is checked against $base" >&2
fi
case "$base" in
origin/*) git fetch origin "+refs/heads/${base#origin/}:refs/remotes/$base" --quiet 2>/dev/null \
	|| echo "warn: could not fetch $base; MERGED may be stale" >&2 ;;
esac
git rev-parse --verify --quiet "$base^{commit}" >/dev/null || { echo "error: base ref not found: $base" >&2; exit 1; }

if stat -c %Y / >/dev/null 2>&1; then mtime() { stat -c %Y "$1"; }; day() { date -d "@$1" +%F; }
else mtime() { stat -f %m "$1"; }; day() { date -r "$1" +%F; }; fi

prs=$(gh pr list --state all --limit 1000 --json number,state,headRefName 2>/dev/null \
	| jq -c '[.[] | {n: .number, s: (.state | ascii_downcase), h: .headRefName}]' 2>/dev/null)
[ -n "$prs" ] || prs="[]"

projects="$HOME/.claude/projects"
slug() { printf '%s' "$1" | sed 's/[^A-Za-z0-9]/-/g'; }
now=$(date +%s)

last_chat() {
	local wt="$1" newest=0 f t
	for f in "$projects/$(slug "$wt")"/*.jsonl; do
		[ -f "$f" ] || continue
		t=$(mtime "$f"); [ "$t" -gt "$newest" ] && newest=$t
	done
	while IFS= read -r f; do
		t=$(mtime "$f"); [ "$t" -gt "$newest" ] && newest=$t
	done < <(grep -rlF -e "$wt/" -e "$wt\"" "$projects/$(slug "$main_wt")" 2>/dev/null)
	echo "$newest"
}

echo "# base: $base"
printf 'SIZE\tAGE\tMERGED\tDIRTY\tREMOTE\tPR\tLAST_CHAT\tBUCKET\tWORKTREE\n'
git worktree list --porcelain | awk '/^worktree /{print substr($0, 10)}' | while IFS= read -r wt; do
	[ "$wt" = "$main_wt" ] && continue
	size=$(du -sh "$wt" 2>/dev/null | cut -f1)
	head=$(git -C "$wt" rev-parse HEAD 2>/dev/null)
	ts=$(git -C "$wt" log -1 --format=%ct 2>/dev/null || echo 0)
	age=$([ "${ts:-0}" -gt 0 ] && echo "$(( (now - ts) / 86400 ))d" || echo "?")
	git merge-base --is-ancestor "$head" "$base" 2>/dev/null && merged=YES || merged=no

	st=$(git -C "$wt" status --porcelain 2>/dev/null)
	tracked=$(printf '%s\n' "$st" | grep -c '^[^?]')
	untracked=$(printf '%s\n' "$st" | grep -c '^??')
	if [ -z "$st" ]; then dirty=clean
	elif [ "$tracked" -gt 0 ]; then dirty="wip:$tracked"
	else dirty="scratch:$untracked"; fi

	branch=$(git -C "$wt" symbolic-ref --quiet --short HEAD 2>/dev/null)
	if [ -z "$branch" ]; then remote=detached
	elif git -C "$wt" rev-parse --verify --quiet "refs/remotes/origin/$branch" >/dev/null; then
		ahead=$(git -C "$wt" rev-list --count "origin/$branch..HEAD" 2>/dev/null)
		[ "$ahead" = 0 ] && remote=pushed || remote="ahead:$ahead"
	else remote=no-remote; fi

	pr=$([ -n "$branch" ] && printf '%s' "$prs" | jq -r --arg b "$branch" 'first(.[] | select(.h == $b) | "#\(.n)/\(.s)") // empty')
	pr=${pr:--}

	chat_ts=$(last_chat "$wt")
	[ "$chat_ts" -gt 0 ] && chat=$(day "$chat_ts") || chat=-
	recent=$([ "$chat_ts" -gt 0 ] && [ $(( (now - chat_ts) / 86400 )) -le 4 ] && echo yes || echo no)

	case "$dirty" in
	wip:*) bucket=hold-wip ;;
	*) case "$pr" in
		*/open|*/draft) bucket=hold-open-pr ;;
		*) if [ "$recent" = yes ]; then bucket=verify-recent-chat
		   elif [ "$merged" = YES ] || [ "$pr" != - ]; then bucket=safe
		   else bucket=review; fi ;;
	   esac ;;
	esac
	printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$size" "$age" "$merged" "$dirty" "$remote" "$pr" "$chat" "$bucket" "$wt"
done | sort -t$'\t' -k1,1 -rh
