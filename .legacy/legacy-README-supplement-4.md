# README supplement 4 — author review of F9 and historical proof plan

This is an append-only continuation of the retrospective review. Source line numbers refer to the authenticated `github-date-certificate/manuscript.tex`, not to another draft. Read this alongside `README-supplement-1.md`, `supplement-2-audit-notes.md` and `README-supplement-3.md`. The latter two review files must also accompany this supplement when assembling the next archive; they were not part of the v2 archive. No historical file or existing comparison is modified. These are AI-assisted review notes and subsequent author comments, not contemporaneous evidence or an independent attestation.

## 1. Review the complete source, including comments

The root README already instructs the reviewer to read the historical TeX as source rather than merely as a rendered PDF. This requirement is especially important: commented lines contain unfinished proofs, earlier versions, and the actual substantial proof of Theorem 1 (1040–1076). Do not discard a mathematically relevant argument merely because it is commented out. Conversely, do not assume every commented alternative is correct or that an announced future proof is completed. Distinguish active statements, commented arguments, and proof plans.

## 2. Important notice at line 1038: P4.6 and the unnecessary detour

The historical note titled `Important notice` explicitly announces the following intended order:

1. Prove P4.6 in the case dim L = 1.
2. Prove Theorems 1 and 2 for sequences of such subspaces.
3. Use that restricted result to prove P4.6 in full generality.
4. Obtain the full versions of Theorems 1 and 2.

This is a proposed staged proof, not a completed derivation of the full P4.6. The author's retrospective explanation is that the detour was motivated by his attempt to develop the mathematics without the axiom of choice and avoid invoking Brunn–Minkowski directly. The authenticated note establishes the intended order, but does not independently establish his private motivation. The obsolete one-dimensional argument also contains the issues documented in supplement 3.

For the priority claim in ordinary classical mathematics, this detour is unnecessary. Use classical Brunn–Minkowski directly to establish the required parallel-set inclusions in every dimension, as in comparison §6.1 (and the published section estimates). Then use the historical main proof of Theorem 1 with its separately documented repairs. There is no need to first prove the restricted Theorem 1, to complete Theorem 2, or to certify the correctness of the announced higher-dimensional derivation from those theorems. The reviewer should still check the direct classical inclusions and their use; the historical detour is not itself evidence that the inclusions have been proved in full generality.

## 3. F9.2: author's review completed

The author has reviewed and accepted the proposed local repair of the last sentence of F9 (933), concerning the inverse of FB. This supersedes the 'author review pending' status in the earlier audit notes and supplement 3. The repair is retrospective, not a claim that the intermediate argument was explicitly written in 2025.

Write phi for FB's isometric embedding of P_R^c(r) into P_{R+2r}(r). As characterized in FB (930), its image consists of the members containing the fixed open annulus U = B(R+2r) \\ B[R]. For positive r, U is r-fat: it is the union of the open r-balls with centers on the sphere of radius R+r. Define Q(A)=A union U. This maps the bounded r-fat class into the image, fixes each image point, and is nonexpansive by F7.3. For any dense sequence (A_i) in the bounded class and any image point Y, H(Q(A_i),Y) = H(Q(A_i),Q(Y)) <= H(A_i,Y). Thus (Q(A_i)) is dense in the image, and (phi^{-1}(Q(A_i))) is dense in P_R^c(r). This is the historical construction with a missing intermediate projection supplied; no countable selection of approximating image points is required. The separate FB proof corrections and other F9 repairs in supplements 1–3 remain in force.

## 4. Review ledger and scope

The author's acceptance of the F9.2 repair does not certify every other assertion in F9 or FB. Preserve all previous local corrections and distinguish proof checks performed by AI assistance from personal checks by the author. The ledger is a working guide; independent reviewers may correct it. No further author review of the three minor F9 slips is requested. No claim of exhaustive formal verification of the entire historical manuscript is made. The unresolved foundational and obsolete sections identified in supplement 3 remain outside the essential classical proof path.
