#!/bin/sh
# Block commits that add denylisted words.
# Words come from the `leakWords` output of the flake in `git config leakcheck.flake`.
set -eu

if ! flake=$(git config leakcheck.flake); then
  echo "Set the denylist flake: git config leakcheck.flake <path>"
  exit 1
fi

# Evaluate against this repo's tree being committed.
words=$(nix eval --raw --override-input nix-config "$(git rev-parse --show-toplevel)" "$flake#leakWords" --apply 'builtins.concatStringsSep "\n"')

if [ -z "$words" ]; then
  echo "No denylisted words found in $flake."
  exit 1
fi

added=$(git diff --cached --unified=0 | grep '^+' | grep -v '^+++' || true)

# Match where a word starts, ignoring case.
IFS='
'
for word in $words; do
  if echo "$added" | grep -qiE "(^|[^[:alnum:]])$word"; then
    echo "Denylisted word added. Check: git diff --cached"
    exit 1
  fi
done
