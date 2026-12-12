#!/bin/sh
# Runs when a Claude Code session starts (.claude/settings.json).
#
# Everywhere, it says where the repo stands, so a session never works from
# what another session or an old checkout believed: how far this checkout is
# behind origin/main, and the open pull requests (the work in progress).
#
# In a cloud session it then runs ../setup.sh so the box can build and test.
# The full output goes to target/setup.log, one line to the session.
cd "$(dirname "$0")/.."
if git fetch --quiet --prune origin 2>/dev/null; then
    echo "On $(git branch --show-current), $(git rev-list --count HEAD..origin/main) commits behind origin/main."
else
    echo "Could not reach origin: this checkout may be stale."
fi
if command -v gh >/dev/null 2>&1 && prs=$(gh pr list --state open --json number,title,headRefName --jq '.[] | "  #\(.number) \(.title) (\(.headRefName))"' 2>/dev/null); then
    echo "Open pull requests:${prs:+
}${prs:- none.}"
else
    echo "Open pull requests: unknown (no gh here); ask before assuming there are none."
fi
echo "PROJECT_BOARD.md says what is blocked, on whom, and what is next. Read it first."
[ "${CLAUDE_CODE_REMOTE:-}" = true ] || exit 0
mkdir -p target
if sh setup.sh > target/setup.log 2>&1; then
    echo "setup.sh ran clean (target/setup.log); cargo is in ~/.cargo/bin"
else
    echo "setup.sh FAILED — read target/setup.log before building"
fi
[ -n "${CLAUDE_ENV_FILE:-}" ] && echo 'export PATH="$HOME/.cargo/bin:$PATH"' >> "$CLAUDE_ENV_FILE"
exit 0
