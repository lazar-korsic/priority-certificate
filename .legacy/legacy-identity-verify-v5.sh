#!/bin/bash
set -eo pipefail

# Report failures, including missing evidence, and clean up temporary data.
tmp=''
trap 'status=$?; if [ -n "$tmp" ]; then rm -rf -- "$tmp" || :; fi
if [ "$status" -eq 0 ]; then
    printf "\033[32m Verification passed.\033[0m\n"
else
    printf "\033[31m Verification failed.\033[0m\n"
fi' EXIT

for file in commit.raw tree.raw identity.txt; do
    if [ ! -f "$file" ]; then
        printf ' Missing signed identity evidence: %s\n' "$file" >&2
        exit 1
    fi
done

tmp=$(mktemp -d)
export GNUPGHOME="$tmp/gnupg"
mkdir -m 700 "$GNUPGHOME"
curl -fsSL https://github.com/web-flow.gpg | gpg --import >/dev/null 2>&1

export GIT_DIR="$tmp/git"
git init --bare -q --object-format=sha1
commit=$(git hash-object -w -t commit commit.raw)
tree=$(git hash-object -w -t tree tree.raw)
signature=$(git verify-commit --raw "$commit" 2>&1)

# Check the exact signed tree and its identity statement blob.
signed_tree=$(git rev-parse "$commit^{tree}")
test "$signed_tree" = "$tree"
expected=$(git rev-parse "$commit:identity.txt")
actual=$(git hash-object --no-filters identity.txt)
test "$expected" = "$actual"

# Read only the signed author header, not commit-message text.
author_email=$(git cat-file commit "$commit" | sed -n '/^$/q; s/^author .*<\([^>]*\)>.*/\1/p')
[[ "$author_email" =~ ^([0-9]+)\+([A-Za-z0-9-]+)@users\.noreply\.github\.com$ ]]
account_id=${BASH_REMATCH[1]}
account_name=${BASH_REMATCH[2]}
test "$account_id" = 45340801

timestamp=$(printf '%s\n' "$signature" | awk '$1 == "[GNUPG:]" && $2 == "VALIDSIG" {print $5}')
[[ "$timestamp" =~ ^[0-9]+$ ]]
commit_date=$(LC_ALL=C date -u -d "@$timestamp" '+%b %d %Y')
fingerprint=$(printf '%s\n' "$signature" | awk '$1 == "[GNUPG:]" && $2 == "VALIDSIG" {print $3}')

printf ' Account name:     %s\n' "$account_name"
printf ' Account ID:       %s\n' "$account_id"
printf ' Signature date:   %s\n' "$commit_date"
printf ' Signing key:      %s\n' "$fingerprint"
printf '\nAuthenticated statement:\n'
cat identity.txt
