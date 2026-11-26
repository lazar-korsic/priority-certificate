# Revision notes after independent review 1 (v4)

These are proposed changes, not modifications to v4. Source: verification_report_1.md (26 November 2026), checked against the actual v4 root and subdirectory READMEs.

## Outcome and scope

The reviewer established the signed historical manuscript, date, account identifiers, presence of the main theorem and essential proof methods. Its conclusions on repairability and independence from Ulivelli's publication were supportive with qualifications. It reported no new essential mathematical gap: its list in section 4 repeats known defects/omissions. The reviewer did not complete a formal or exhaustive proof audit. Identity attribution and comparison with the public Zenodo PDF remained unverified due to retrieval limitations.

The extra summary row 'Completeness of the original proof as written — Contradicted' evaluates a proposition v4 does not claim. Preserve all known gaps and allow negative findings, but explicitly distinguish the actual historical claim from a claim of a fully written, gap-free proof. Suggested question: Does the authenticated historical manuscript contain the essential arguments needed for the main theorem, with the remaining errors or missing details repairable using classical results and routine arguments without new essential research ideas? Ask reviewers to assess both the presence of those ideas and sufficiency of the repairs, identifying any substantive missing idea or unresolved repair. Treat literal completeness as a disclosed limitation, not a separate asserted claim. Do not ban negative verdicts or unfavorable colors. The claim must not be weakened to mere presence of a theorem statement or proof outline.

The historical proof plan and foundational motivation can support the plausibility of the author's recollection/intention. Distinguish dated evidence of a plan (including Important notice line 1038 and unfinished final construction) from retrospective testimony. Do not assert that the exact later Lemma 11 argument was historically known or that intentions can be cryptographically certified. Review whether the proposed elementary completion really follows from the documented argument.

## GitHub identity and access

Review 1 lines 80–106: profile, organization, repository accessible; activity records not retrieved; user API blocked. User reports three visible activity records in a logged-out browser. Our own web retrieval of activity, commit history, repository, people page and API endpoints failed (cache miss, unexpected status, or tool access restriction); shell curl failed DNS for github.com and api.github.com. No contradiction of user's report; precise underlying cause of activity page extraction failure not established.

Official GitHub REST docs confirm the list repository activities endpoint accepts an actor filter and works without authentication for public resources:
https://docs.github.com/en/rest/repos/repos#list-repository-activities
Try:
https://api.github.com/repos/lazar-korsic/research/activity?actor=donaastor
Example command (in a network-enabled terminal):
  curl -fsSL 'https://api.github.com/repos/lazar-korsic/research/activity?actor=donaastor'
Inspect returned actor.login and actor.id, ref, activity_type, timestamp. No live result verified here. Activity records may be time-limited, so do not rely exclusively on them.

Other routes: repository commit history https://github.com/lazar-korsic/research/commits ; API https://api.github.com/repos/lazar-korsic/research/commits ; direct immutable commit URLs (obtain hashes from user or activity page, inspect GitHub-linked account and signature rather than only self-declared Git author field). Consider a public web-created GitHub-signed identity statement in organization repository, linked by exact commit URL. It supports current attribution, not historic control or legal identity by itself.

Strong simple option: make organization membership public, if acceptable to user, and link https://github.com/orgs/lazar-korsic/people and https://api.github.com/orgs/lazar-korsic/public_members/donaastor (204 if public member; 404 otherwise, assuming reachable correct endpoint). Official docs: https://docs.github.com/en/rest/orgs/members#check-public-organization-membership-for-a-user . Public membership does not prove owner/admin role; avoid requiring such a role when public association is enough. Optional public profile name/link. None proves continuous control since 2025.

v4 already tells AI to request human assistance, but reviewer only listed needed evidence after concluding. Strengthen process: explicitly request assistance with specific missing resources before issuing a terminal verdict when interactive review is possible. If not possible, produce clearly provisional verdict for affected checks and precise next steps. A screenshot/user-provided JSON is corroboration, not independently retrieved evidence. Do not ask user to share credentials or private repository. Do not treat accessibility failures as substantive contradictions.

## Zenodo

Reviewer failed record URL, DOI and API; retrieved official Ulivelli PDF, so no change needed to arXiv fallback. Consider bundling byte-exact public Zenodo PDF (download from record 24390591), record filename and SHA-256 and include exact direct download URL, optionally record metadata/checksum from Zenodo API. Hash in bundle alone does not authenticate public provenance; independent reviewer should compare to official download or independently retrieved record metadata when accessible. When blocked, request user download and attach official PDF; qualify provenance. Continue evaluating historical theorem and methods against bundled source/PDF, without confusing publication match with historical mathematical substance.

## Next revision checklist

- Root README: explicit actual claim and non-claim; scope verdict table to three review questions and their substantive subclaims; keep concise final assessment and all qualifications.
- GitHub README: additional public identity endpoints, durable commit links when supplied, explicit interactive fallback.
- Mathematical README: optionally bundle public PDF, provenance and interactive fallback; assess standard repairs and historical proof plan without asserting undocumented intentions.
- Comparison: retain mathematical findings; no new mathematical defect from review 1 to add. Preserve existing corrections/legacy documents. Do not present review 1 as formally verifying the proof or establishing attribution.
- Keep original independent report unedited if publishing it, including its unfavorable row and unresolved limitations.
