This directory authenticates a historical LaTeX manuscript through a
GitHub-signed commit. The original repository need not be accessible.

Run "bash verify.sh" in this directory on Linux with Git, GnuPG, curl,
awk, sed, cut and GNU date. Inspect the script before running it.
It downloads GitHub's public keys from https://github.com/web-flow.gpg,
reconstructs the commit and tree, verifies the signature, extracts the
recorded account and signature date in UTC, and compares the manuscript
blob hash with the authenticated tree entry.

Claim to check (not output to assume):
  Account name:     donaastor
  Account ID:       45340801
  Submission date:  Mar 02 2025
  Verification passed.

Check the exit status as well as the output. Independently inspect the
signed author header and the signing key fingerprint. The date printed
by this script is the OpenPGP signature creation date, not merely the
Git author or committer date. The script reports rather than hardcodes
these values; the reviewer must compare them with the claim.

If shell internet access is unavailable, obtain the official key data
through independently accessible web access, transfer the unmodified
key data to the shell, and substitute only its retrieval command in a
working copy of the script. Do not skip signature verification. If the
key cannot be obtained from a trusted source, ask the human user for
assistance and independently establish its provenance or fingerprint.
A key provided by an interested party is not independently trusted.
If you cannot execute the script, ask the human to run the inspected
script and provide its output; do not report this as your own execution.
If the necessary evidence remains inaccessible, report the limitation.
The script creates temporary Git and GPG directories and does not clean
them up. Its original contents are preserved.

Expected Git object IDs (for reproducibility, not independent evidence):
  commit: 6be1ce28e7e6f004019e8465b372599c7f953acf
  tree:   6a4d4e4b4e8dce48b3377bd460b61164bd048c41
  blob:   9044214c60fa0edf1c7216ec2f3c161c813f2372 (obesity.tex)
Expected signing fingerprint:
  968479A1AFF927E37D1A566BB5690EEEBB952194
Expected signature time: 2025-03-02 11:09:51 UTC (1740913791).

Account attribution (separate from cryptographic verification):
  https://github.com/donaastor
  https://api.github.com/users/donaastor
  https://github.com/lazar-korsic
  https://github.com/lazar-korsic/research
  https://github.com/lazar-korsic/research/activity

The author reports that donaastor administers the organization under
his real name. Check the profile, numeric account ID, organization's
public repositories/activity and any visible connection between them.
The activity URL is a starting point; follow the actual organization
and repository links if it is unavailable. A visible contribution
alone does not prove an owner/admin role. If necessary request a fresh
public challenge from the account or stronger independent evidence.
If the account pages cannot be retrieved, ask the human to inspect the
relevant page and report what it shows or supply a screenshot. Distinguish
human-supplied observations from your own verification. Inaccessibility
alone does not contradict the account claim. Do not require disclosure
of the private repository or private data.

The signature binds the commit's recorded author header to its contents.
Under trust in GitHub's web-upload signing process, this is evidence of
an upload associated with the recorded account; it does not independently
prove that a particular natural person controlled it at that time. A
public real-name association supports attribution but is not a legal
identity certificate. The date is a signed assertion by GitHub, not an
independent timestamping authority's attestation.

Do not edit manuscript.tex, commit.raw or tree.raw, or normalize their
line endings. Only these exact authenticated bytes are historical.

See ../README.md for the independent review questions and reporting format.
