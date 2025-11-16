#!/usr/bin/env bash

set -e

# Read all commands before checkout
{
    git checkout -B fork origin/fork
    git push origin refs/remotes/upstream/master:refs/heads/main
    git rebase --no-rebase-merges upstream/master
    git push origin +refs/heads/fork:refs/heads/fork
}
