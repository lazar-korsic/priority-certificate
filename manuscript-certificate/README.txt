This directory contains two GitHub-signed certificates, one for the
historical manuscript and one for a later real-name declaration. Access
to either original private repository is not required.

Run "bash verify.sh" from this directory on Linux with Git, GnuPG, curl,
awk, sed, cut and GNU date. Inspect the script before running it. It
imports GitHub's public signing keys from https://github.com/web-flow.gpg
into a temporary keyring and independently reconstructs each commit and
tree in temporary bare Git repositories. It verifies both signatures,
prints the recorded author account and UTC signature date, and checks
each supplied file against its authenticated tree entry. Both child
checks run even if one fails; joined success requires both to succeed.
Compare the two reported account IDs yourself: the script does not make
that comparison or evaluate the declaration's meaning. Check both dates,
individual results and the joined exit status, not just the final text.

Historical evidence: dated-manuscript/{commit.raw,tree.raw,manuscript.tex}
The signed tree entry is obesity.tex; manuscript.tex is the supplied copy.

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
The script creates temporary Git and GPG directories and deliberately
does not clean them up. No automatic account-ID comparison is performed.

Expected Git object IDs (for reproducibility, not independent evidence):
  commit: 6be1ce28e7e6f004019e8465b372599c7f953acf
  tree:   6a4d4e4b4e8dce48b3377bd460b61164bd048c41
  blob:   9044214c60fa0edf1c7216ec2f3c161c813f2372 (obesity.tex)
Expected signing fingerprint:
  968479A1AFF927E37D1A566BB5690EEEBB952194
Expected signature time: 2025-03-02 11:09:51 UTC (1740913791).

Later identity evidence: real-name-identity/{commit.raw,tree.raw,declaration.txt}
Read the exact declaration.txt after verifying its hash and signature.
It identifies the account holder as Lazar Korsić, the person whose
certificate is being reviewed, and the publisher of the named paper at
https://zenodo.org/records/24390591. Check that its recorded account ID
matches the historical account ID; report the later signature date as
its own date. The declaration is self-identification, not independently
verified legal identity, proof of continuous control since 2025, or
proof of the truth of its statements. It does not backdate the statement.

Expected identity object IDs (for reproducibility, not independent evidence):
  commit: 2059e2c55a4f75585121c87a18d563b5d6a91723
  tree:   4aa69d050c630eed8708c670f9f12bb67c960714
  blob:   44ddc69195bfd0dadf998873632fee52631fead0 (declaration.txt)
Expected recorded account: donaastor (45340801).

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
and repository links if it is unavailable.

Alternative public retrieval routes (try in a browser or network-enabled
shell; the particular records could not be independently retrieved during
preparation of v5):
  https://api.github.com/repos/lazar-korsic/research/activity?actor=donaastor
  https://github.com/lazar-korsic/research/commits
  https://api.github.com/repos/lazar-korsic/research/commits
  https://github.com/orgs/lazar-korsic/people
  https://api.github.com/orgs/lazar-korsic/public_members/donaastor
The public activity API supports an actor filter; inspect actor.login,
actor.id, timestamps, refs and activity types. Official documentation:
  https://docs.github.com/en/rest/repos/repos#list-repository-activities
  https://docs.github.com/en/rest/orgs/members#check-public-organization-membership-for-a-user
For public membership, HTTP 204 indicates public membership, while HTTP
404 does not establish it (and access or resource errors must be excluded).
Membership alone does not prove an administrator role. The author reports
three visible activity records in a logged-out browser; this is not an
independent finding. If possible, obtain permanent public commit URLs
from the activity or commit records and verify the GitHub-linked account
and signature rather than only the self-declared Git author field. No
particular public commit hash is supplied or asserted here. Public
membership may optionally be made visible by the author.

The supplied second signed statement corroborates current self-identification
when both signatures and blob hashes verify and the account IDs agree.
Public evidence remains supplementary corroboration, not a prerequisite
for authenticating the declaration. A visible contribution
alone does not prove an owner/admin role. If necessary request a fresh
public challenge from the account or stronger independent evidence.
If the account pages cannot be retrieved, ask the human to inspect the
relevant page and report what it shows or supply a screenshot, public
commit URL, or returned API JSON before finalizing if possible. If
continuing without it, include the provisional attribution verdict and
specific assistance request in the opening assessment. Distinguish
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

Do not edit the signed object files, manuscript.tex or declaration.txt,
or normalize their line endings. Only the exact authenticated historical
manuscript bytes are evidence of the mathematical work in 2025.

See ../README.md for the independent review questions and reporting format.
