#!/bin/bash

# If any command fails, report failure. Otherwise, report success.
 set -eo pipefail
 trap 'if [ $? -eq 0 ]; then
     printf "\033[32m Verification passed.\033[0m\n"
 else
     printf "\033[31m Verification failed.\033[0m\n"
 fi' EXIT

# Create a temporary GPG keyring and import GitHub's public signing keys
 export GNUPGHOME="$(mktemp -d)"
 curl -fsSL https://github.com/web-flow.gpg | gpg --import >/dev/null 2>&1

# Initialize a temporary Git repository and reconstruct the original Git objects
 export GIT_DIR="$(mktemp -d)"
 git init --bare -q --object-format=sha1 2>/dev/null
 commit=$(git hash-object -w -t commit commit.raw)
 git hash-object -w -t tree tree.raw >/dev/null

# Verify the authenticity of the signed commit
 signature=$(git verify-commit --raw "$commit" 2>&1)

# Extract the authenticated account information and submission date
 author_email=$(git cat-file commit "$commit" | sed -n 's/^author .*<\([^>]*\)>.*/\1/p')
 account_name=$(printf '%s\n' "$author_email" | cut -d+ -f2 | cut -d@ -f1)
 account_id=$(printf '%s\n' "$author_email" | cut -d+ -f1)

 timestamp=$(printf '%s\n' "$signature" | awk '$1 == "[GNUPG:]" && $2 == "VALIDSIG" {print $5}')
 commit_date=$(LC_ALL=C date -u -d "@$timestamp" '+%b %d %Y')

 printf ' Account name:     %s\n' "$account_name"
 printf ' Account ID:       %s\n' "$account_id"
 printf ' Submission date:  %s\n' "$commit_date"

# Compare the authenticated manuscript hash with the supplied manuscript
 expected=$(git rev-parse "$commit:obesity.tex")
 actual=$(git hash-object --no-filters manuscript.tex)
 test "$expected" = "$actual"
