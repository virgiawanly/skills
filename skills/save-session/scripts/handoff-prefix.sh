#!/bin/sh
# Print <OS temp dir>/handoff-<project>- , the path prefix of this project's handoffs. Read-only.
# Linked worktrees resolve to the main checkout, so all worktrees share one prefix.
root=$(git rev-parse --show-toplevel 2>/dev/null) || root=$(pwd -P)
common=$(git rev-parse --path-format=absolute --git-common-dir 2>/dev/null) || common=
case "$common" in
  */.git) root=${common%/.git} ;;
esac
# getconf (macOS) stays the same even when a session overrides or lacks TMPDIR.
tmp=$(getconf DARWIN_USER_TEMP_DIR 2>/dev/null) || tmp=${TMPDIR:-/tmp}
printf '%s/handoff-%s-\n' "${tmp%/}" "$(basename "$root" | tr ' ' '-')"
