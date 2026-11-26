#!/bin/bash

# Set the verification title
 if [[ -v 1 ]]; then title="$1"; else title="Joined"; fi

# If any command fails, report failure. Otherwise, report success.
 set -eo pipefail
 trap 'if [ $? -eq 0 ]; then
     printf "\033[32m %s verification passed.\033[0m\n" "$title"
 else
     printf "\033[31m %s verification failed.\033[0m\n" "$title"
 fi' EXIT

# If no arguments were provided, prepare the GPG keyring and verify both certificates.
 if (( $# == 0 )); then
     # Create a temporary GPG keyring and import GitHub's public signing keys.
      GNUPGHOME="$(mktemp -d)"
      export GNUPGHOME
      curl -fsSL https://github.com/web-flow.gpg | gpg --import >/dev/null 2>&1

     # Execute two verificatons, exported environment values are passed.
      status=0
      bash "$0" "Manuscript" dated-manuscript obesity.tex manuscript.tex || status=1
      bash "$0" "Identity" real-name-identity declaration.txt || status=1
     exit "$status"
 fi

# The arguments were provided, the GPG keyring is ready.

# Enter the certificate's directory.
 cd "$2"

# Initialize a temporary Git repository and reconstruct the original Git objects.
 GIT_DIR="$(mktemp -d)"
 export GIT_DIR
 git init --bare -q --object-format=sha1 2>/dev/null
 commit=$(git hash-object -w -t commit commit.raw)
 git hash-object -w -t tree tree.raw >/dev/null

# Verify the authenticity of the signed commit.
 signature=$(git verify-commit --raw "$commit" 2>&1)

# Extract the authenticated account information and submission date.
 author_email=$(git cat-file commit "$commit" | sed -n 's/^author .*<\([^>]*\)>.*/\1/p')
 account_name=$(printf '%s\n' "$author_email" | cut -d+ -f2 | cut -d@ -f1)
 account_id=$(printf '%s\n' "$author_email" | cut -d+ -f1)

 timestamp=$(printf '%s\n' "$signature" | awk '$1 == "[GNUPG:]" && $2 == "VALIDSIG" {print $5}')
 commit_date=$(LC_ALL=C date -u -d "@$timestamp" '+%b %d %Y')

 printf ' Account name:     %s\n' "$account_name"
 printf ' Account ID:       %s\n' "$account_id"
 printf ' Submission date:  %s\n' "$commit_date"

# Compare the authenticated file hash with the supplied file.
 repository_file="$3"
 if [[ -v 4 ]]; then supplied_file="$4"; else supplied_file="$3"; fi
 expected=$(git rev-parse "$commit:$repository_file")
 actual=$(git hash-object --no-filters "$supplied_file")
 test "$expected" = "$actual"
