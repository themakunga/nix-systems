#!/bin/sh
set -eu

cd "$1"

fail() {
    printf 'amgmt: %s\n' "$1" >&2
    exit 1
}

root=$(git rev-parse --show-toplevel)
[ "$root" = "$(pwd -P)" ] || fail 'Expected the root of the amgmt checkout.'

for operation in MERGE_HEAD CHERRY_PICK_HEAD REVERT_HEAD rebase-apply rebase-merge sequencer; do
    [ ! -e "$(git rev-parse --git-path "$operation")" ] || fail 'Finish the Git operation already in progress and retry.'
done

[ "$(git branch --show-current)" = main ] || fail 'Check out main and retry.'

git add -A
if ! git diff --cached --quiet; then
    git commit -m 'chore: save amgmt changes before activation'
fi

git -c merge.autoStash=false pull --ff --no-rebase --no-edit origin main

status=$(git status --porcelain)
[ -z "$status" ] || fail 'The checkout changed during synchronization. Review it and retry.'

if [ "$(git rev-parse HEAD)" != "$(git rev-parse FETCH_HEAD)" ]; then
    git push --no-follow-tags origin refs/heads/main:refs/heads/main
fi
