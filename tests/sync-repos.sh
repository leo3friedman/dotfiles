#!/bin/sh
# Tests sync-repos in a temporary home. Run: sh tests/sync-repos.sh
script=$(realpath "$(dirname "$0")/../dot_local/bin/executable_sync-repos")
HOME=$(mktemp -d) && export HOME && cd "$HOME" || exit 1
trap 'rm -rf "$HOME"' EXIT
git config --global user.name test
git config --global user.email test@example.com
git config --global init.defaultBranch main
failed=0

check() { # <what> <command...>
  what=$1; shift
  if "$@"; then echo "ok   $what"; else echo "FAIL $what"; failed=1; fi
}
push() { # <repo> <file> <text>: a change merged on GitHub
  git clone -q ".remotes/$1" .work && echo "$3" >".work/$2"
  git -C .work add -A && git -C .work commit -qm "$3" && git -C .work push -q
  rm -rf .work
}
repo() { # <name> [dir]: a remote, and a checkout that is one commit behind
  git init -q --bare ".remotes/$1" && git clone -q ".remotes/$1" .work 2>/dev/null
  echo old >.work/file && git -C .work add -A && git -C .work commit -qm old && git -C .work push -q
  rm -rf .work && git clone -q ".remotes/$1" "${2:-$1}"
  push "$1" file new
}
has() { [ "$(cat "$1")" = "$2" ]; }
reports() { grep -q "$1" .local/state/sync-repos; }
silent() { ! reports "$1"; }

repo clean
repo dirty; echo mine >dirty/file
repo topic; git -C topic switch -qc topic
repo diverged; git -C diverged commit -q --allow-empty -m local
repo offline; rm -rf .remotes/offline
repo unborn; rm -rf unborn; git init -q unborn; git -C unborn remote add origin "$HOME/.remotes/unborn"
git -C unborn remote set-head origin main 2>/dev/null; git -C unborn fetch -q; git -C unborn remote set-head origin main
git init -q local-only
repo tree; mkdir tree.worktrees; git -C tree worktree add -q ../tree.worktrees/task
repo dotfiles .local/share/chezmoi
push dotfiles dot_edited one; push dotfiles dot_plain one
sh "$script" >/dev/null 2>&1

check "pulls a clean checkout" has clean/file new
check "keeps uncommitted changes" has dirty/file mine
check "reports uncommitted changes" reports "dirty: .*uncommitted"
check "leaves another branch alone" has topic/file old
check "reports another branch" reports "topic: .*branch"
check "keeps local commits" has diverged/file old
check "reports local commits" reports "diverged: "
check "reports a failed fetch" reports "offline: "
check "fills an empty checkout" has unborn/file new
check "leaves worktrees alone" has tree.worktrees/task/file old
check "ignores repos without a remote" silent local-only
check "says nothing about good repos" silent clean
check "applies dotfiles" has .plain one

echo mine >.edited
push dotfiles dot_edited two; push dotfiles dot_plain two
push dotfiles run_onchange_x.sh "touch $HOME/script-ran"
sh "$script" >/dev/null 2>&1
check "keeps a live edit" has .edited mine
check "reports a live edit" reports "edited"
check "applies the other dotfiles" has .plain two
check "doesn't run scripts" [ ! -e script-ran ]
check "reports waiting scripts" reports "x.sh"
exit $failed
