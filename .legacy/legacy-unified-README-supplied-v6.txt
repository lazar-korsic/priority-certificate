This certificate establishes that manuscript.tex existed on the
reported date, assuming GitHub's signing authority is trusted.

The files commit.raw and tree.raw contain the original Git commit
and tree objects. The script verify.sh verifies GitHub's digital
signature, extracts the authenticated GitHub account name, account
ID and signature creation date, and checks the manuscript's integrity.

To verify, run "bash verify.sh" from this directory. The script
requires Git, GnuPG, curl and access to GitHub's public signing keys
at https://github.com/web-flow.gpg.

Access to the original GitHub repository is not required.

The certificate authenticates the commit's recorded account identity,
not the account owner's real-world identity or mathematical authorship.
