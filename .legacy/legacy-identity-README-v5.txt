Purpose: authenticate a later self-identification by the same GitHub
account recorded in the historical certificate, linking the account to
Lazar Korsić, the named Zenodo paper and this priority certificate.

STATUS: The signed commit, tree and statement have not yet been supplied.
identity-statement-template.txt is only a proposed statement, not signed
evidence. Do not interpret it as a verified statement. Continue with the
public attribution routes in ../github-date-certificate/README.txt when
the signed objects are missing.

Preparation by the account owner (not an instruction for the reviewer
to impersonate the owner):
1. Review the proposed statement; use it only if you can attest to it.
   Save it as identity.txt and create a GitHub-signed commit containing
   this file at the root of a repository. A new private repository with
   only this statement avoids exposing unrelated tree filenames/hashes.
   Use GitHub's web interface and confirm the resulting commit actually
   has a GitHub signing signature, not just an ordinary unsigned commit.
2. In a local clone of that repository, using the new commit hash:
     commit=YOUR_NEW_SIGNED_COMMIT_HASH
     git verify-commit "$commit"
   After importing GitHub's official keys if needed, confirm a valid
   GitHub signature and the expected author account. From the clone run
   the following, targeting a fresh extraction directory:
     out=$(mktemp -d)
     git cat-file commit "$commit" > "$out/commit.raw"
     git cat-file tree "$commit^{tree}" > "$out/tree.raw"
     git cat-file blob "$commit:identity.txt" > "$out/identity.txt"
     printf 'Extracted files: %s\n' "$out"
   Supply these three exact files, not the private repository or keys.
   The tree may disclose other filenames and hashes; use a clean repo.
3. Place the extracted three files in this directory without changing
   their bytes. Keep the template as distinct, unsigned documentation.

Verification by a reviewer: inspect and run bash verify.sh in this
subdirectory. It uses Git, GnuPG, curl, GNU date and standard shell tools.
It authenticates the commit and tree, checks the exact identity.txt blob,
extracts the signed author email and signature date, checks the expected
numeric account ID, and prints the authenticated statement only after
these checks succeed. Inspect the signing fingerprint and compare it
with the independently retrieved GitHub keys. Compare the reported ID to
the independently verified historical certificate, not just to an
expected literal. Inspect the actual statement for the named person,
publication DOI and historical commit/blob references; the script does
not evaluate the statement's truth or legal meaning. The new signature
date must be reported as its own date, not March 2025.

GitHub public signing keys: https://github.com/web-flow.gpg
If shell internet access fails, use the independent-key retrieval
workaround in ../github-date-certificate/README.txt. Do not bypass GPG
or replace the signed statement with its template. Request specific human
assistance when access is blocked. If any necessary evidence remains
missing, include the provisional verdict and specific request in the
opening assessment. Do not claim to have executed the check if you have
only received someone else's output.

A successful verification establishes that the recorded account in the
signed commit made an authenticated self-identification at the later
signature time, subject to trust in GitHub's signing process and the
hashes. This does not independently prove legal identity, continuous
historical account control, mathematical authorship or the truth of
claims made by the account. Public corroboration remains valuable.
