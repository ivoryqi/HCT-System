#!/usr/bin/env sh
# Push this working copy to the repo on GitHub.
#
# The token never lives in this file or in the shell history: the vault
# copies it into the sandbox as a private file, and git reads it through a
# throwaway askpass helper that is deleted on exit.
#
# Override HCT_TOKEN_FILE or HCT_REPO to push somewhere else.
set -eu

token_file=${HCT_TOKEN_FILE:-/home/sandbox/.vault/github-token-hct-df972c/password}
repo=${HCT_REPO:-https://github.com/ivoryqi/HCT-System.git}

if [ ! -r "$token_file" ]; then
  echo "no readable token file at $token_file" >&2
  echo "ask for the token to be copied into the sandbox again" >&2
  exit 1
fi

askpass=$(mktemp)
trap 'rm -f "$askpass"' EXIT
{
  echo '#!/bin/sh'
  echo 'case "$1" in'
  echo '  Username*|username*) echo "x-access-token" ;;'
  printf '  *) cat %s ;;\n' "$token_file"
  echo 'esac'
} > "$askpass"
chmod 700 "$askpass"

# the local branch is master; the repo's default branch is main
GIT_ASKPASS="$askpass" GIT_TERMINAL_PROMPT=0 \
  git push "$repo" refs/heads/master:refs/heads/main
