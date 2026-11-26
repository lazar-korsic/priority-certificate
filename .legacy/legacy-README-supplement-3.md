# Supplement 3 — proof-audit ledger and further findings

Working supplement for the priority certificate, 26 November 2026. Source: `github-date-certificate/manuscript.tex` extracted from `priority-certificate-v2.tar.gz` (1081 lines), read against the original `comparison.md`, supplement 1, and the working `supplement-2-audit-notes.md`. The authenticated manuscript has not been edited. This audit was performed by an AI assistant for Lazar Korsić; it is not a statement that Lazar personally verified each proof, nor an independent referee report. The following is a review ledger, not a formal proof certificate. It records both positive checks and negative findings, so subsequent passes can focus on genuinely unresolved material. All line references refer to the historical manuscript. The previous notes remain in force except where explicitly clarified below.

## 1. New findings and qualifications

### H1 (492–494): false for arbitrary lambda, but unused

Let K={0,1}, with the discrete topology and the transitive group of order two interchanging the points. Set f(0)=0, f(1)=1 and lambda(x,y)=f(x)-f(y). Then lambda belongs to Delta(K) and f belongs to E_lambda. Applying the inequalities defining E_lambda in both directions forces h(x)-h(y)=f(x)-f(y) for every h in E_lambda. In particular every such h has oscillation 1. H1 would require oscillation at most (1-2q), for q>0. This is impossible. No proof of H1 is present in H. If lambda is nonnegative everywhere (as is the case for a symmetric common modulus), a constant midpoint of the range of f belongs to E_lambda and satisfies the stated conclusion, e.g. with q=1/4. This restricted assertion alone is not a construction of the Haar average.

H1 is not invoked in the historical proof of Theorem 1 or the P1–P3 proofs. H2 is stated but its foundational derivation is absent. Ordinary Haar probability on compact groups, averaged over the action, directly supplies H2 in the classical main path. No proof of H1 is needed. Do not infer that its false statement invalidates H2 or P1.

### P1 (967): clarify strictness; preserve more of the historical proof

A correction to the emphasis of comparison §4.1 and the previous audit notes: H explicitly defines `f<g` at line 200 to mean `f<=g` and `f != g`, not strict inequality at every point. Its definition of strict convexity at 203 uses exactly that order. Thus H2's strict-order assertion at 503 is valid even for a nontransitive compact-group action: if h=g-f is continuous, nonnegative and nonzero at x, then its Haar average is positive at x because the integrand is positive on a neighborhood of the identity, which has positive Haar measure. The average may vanish on other orbits, but this does not contradict H's definition. P1's function-valued strict-convexity assertion is therefore legitimate with the usual Haar theorem; it need not be replaced by a scalar energy. This is a genuine positive finding about the historical formulation.

The separate equicontinuity step still needs the local justification in supplement 2: Haar averaging of tau composed with f preserves the common symmetric G-invariant modulus, while T20.4 literally discusses scalar composition. The critical-pair argument, the compact orbit-convex-hull separation T21, and the summation contradiction work after the already documented T20.5 orientation/reference repairs. P1's references to G8.2 for Hausdorff continuity of orbit hulls should be to G8.3; the actual bound is stated at line 333. P1 should select cluster points in different orbits, as follows from nonconvergence in the orbit pseudometric and total boundedness/completeness. No additional error identified in this pass through the critical-pair argument.

### P3 (973): finite-family alignment and diagonal construction

Rechecked F1, F2, F3 in order. F1's canonical Cauchy subsequence and first approximating group element work given T10 and P1. F2 requires exactly the common-measure lifting already established in comparison §4.2; arbitrary nonlinear lifting is false. For F3, the finite family of trajectories is advanced to the largest starting index rho_m, each limit lambda(k,m) is in the same compact orbit for fixed k, and T10 gives the nested subsequences. The frozen-prefix diagonal construction and the increasing gamma_n cutoffs then yield a common aligner for the countable dense inputs and every tail; contractivity extends this to arbitrary inputs. Define the subsequence of indices for lambda(n+1,x) only where x>=n+1; the tail used in the text has this property when indexed from 1. Specify indexing consistently when switching to c indexed from 0, and include gamma_n>rho_{c_n} in the definition rather than merely noting it. These are bookkeeping details. The compact-factor lifting convergence follows by equicontinuity for Haar averages, as explained previously. Aside from these qualifications and the previously identified nonlinear generalization, this AI-assisted pass found no further mathematical error in the historical P3 construction for the actual Haar operators.

### P4 (998–1008): additional details in the old one-dimensional proof

The old proof plan is not a finished proof. At 1000 the strict comparison obtained by scaling sectional volumes fails where the volumes vanish or are infinite (the exceptional set of infinite sections may be null but cannot be ignored for literal set claims). The classical completed-Fubini repair already in comparison §6.1 suffices for preservation of volume and contraction. At 1006 the interval [a,b] does not necessarily contain all of X: its length is |X intersect [a,b]|+2(r-epsilon), not |X|+2(r-epsilon). The intended lower bound can be preserved by adding the measure of X outside that interval, which is also in X+r. Choose c in a nonempty X; each half-interval has accumulated complement measure less than r and hence lies in X+r. For the erosion argument the two cumulative-volume levels should be r-epsilon and |X|-r+epsilon, not r-epsilon and r+epsilon. Bound the measure of (X-r) by the measure of X between the corresponding quantile points, not necessarily by the length of that interval. If |X|=2r the conclusion is zero measure, not necessarily emptiness. These are repairs to the obsolete one-dimensional derivation, which need not be used at all: Brunn–Minkowski gives the needed fiber inequalities in all dimensions. The higher-dimensional plan at 1007–1008 remains explicitly incomplete. No claim that the old plan proves P4 is made.

### F9/FB (930, 933): status of the requested author review

The inverse-on-ambient-sequence issue remains flagged for Lazar's personal review. Supplement 2 gives the choice-free projection Q(A)=A union U onto the image, where U is the fixed open annulus. This proof can be checked without attributing the repair to the historical author. Rechecked the annulus: open r-balls centered on the sphere of radius R+r cover U; hence union with U preserves r-fatness. The map fixes every image point and is nonexpansive under the symmetric Hausdorff pseudometric by F7.3. Therefore it sends an ambient dense sequence to a dense sequence in the image. The remaining FB closed-image and isometry corrections are as recorded in supplement 2. Minor additional boundary wording at 930: replace 'in B(R)' with 'in B[R]' in the well-definedness argument, since points on the sphere of radius R are also covered by retained r-balls. The final citation to F10 should be F9.1 (bounded case). No new essential fat-set compactness technique is necessary.

### Additional auxiliary statement qualifications

- T1 and the compactness definition (100,111): `U in X` should be `U subset X`, and 'covers K' should read 'covers A'. Standard intended definitions.
- T13 (810): choose the uniform-continuity radius with strict output inequality (or use r/2), to justify the open r-ball cover; the argument is otherwise correct.
- T16 (822): open U is a subset of R, not an element of R; norm/isometry is only relevant if the function spaces are equipped with a suitable sup norm. The quotient continuity argument itself is correct.
- G1 (856): closedness of the projection is T6, not T7. G3–G6 references to the orbit-distance formula and offset identities should be checked by content rather than numbering. G5.3 additionally asserts literal uniqueness of the limit in a pseudometric space, where uniqueness only holds modulo distance zero. The G5.3 repair in supplement 2 remains sufficient.
- F3 (903): replace the stray +r by +b in the positive-offset composition, and `B(x;r) in X+r` by containment. The reverse equality for Euclidean negative-radius continuity follows by taking complements of the positive-radius equality. F5–F8 use the compactness of Euclidean closed balls, not arbitrary pseudometric spaces. The fat-set part of H concerns Euclidean sets, as its definitions at 525–529 indicate. Treat infinite Hausdorff distance in F7.5 as a separate case, with an infimum of the empty set equal to infinity.
- L4.2 as well as L4.1 requires a nonempty input if a sequence indexed by positive integers is meant. F9's ball is nonempty in the relevant R>=r case. L14's integral has norm 0 rather than 1 on a null domain. L10's sectional-volume function may take +infinity. These statements have no supplied proofs and none of their stronger literal formulations is required.
- M2 (950): associativity's fixed-x absolute-integrability assertion is only true for almost every x. The full three-variable absolute integral is bounded by the product of the three L1 norms, by Tonelli; Fubini then gives the claimed equality in L1. In the Young inequality calculation the intermediate expression should be the convolution |f|*|g|, not the pointwise product. Dummy variable y should be x in the first Fubini conclusion. Classical convolution on equivalence classes suffices; the main proof only uses Fourier uniqueness and not this self-contained convolution derivation.
- M4.5 (956): symmetry is understood a.e. in L1, as follows from injectivity on equivalence classes. On literal measurable representatives the converse can fail by changing a function on a singleton. Unneeded for the main theorem, though relevant to the separate radial-limit question.

## 2. Proof coverage ledger

Meaning of statuses: **Clean** = the AI-assisted review found no mathematical error in the indicated written argument under its ordinary intended conventions; **Local** = known corrections are documented, and the reviewed argument had no additional error found in the specified pass; **Restricted** = only a relevant special case was checked or the broader statement is false; **Absent** = statement has no written proof, or proof consists of an unsupported assertion; **Incomplete** = known gap or unfinished proof; **Deferred** = not yet checked to the stated standard. 'No error found' is not a proof of infallibility. This is a checklist of the performed examination, not a claim that the author personally made these checks. It is safe for planning subsequent reviews, but independent reviewers may revisit any entry and report errors.

| Statement / proof lines | Status and review outcome |
|---|---|
| T1, 780 | Clean after definition typo: union of open neighborhoods proves converse. |
| T2, 783 | Local: chosen graph need not coincide with relation or be bijective on rectangle; bi-totality suffices. Aside from this, no other mathematical error found. |
| T3–T5, 785–789 | Clean conditional on T2 and indicated ambient topology; T5 uses closed subset of compact, not arbitrary closed subset. |
| T6, 792 | Clean: compact fiber admits finite rectangle cover, intersection of first factors excludes projected closed set. |
| T7, 795 | Clean: finite-cover family and finite choice construct product subcover. |
| T8, 798 | Clean: downward directedness yields finite intersection property. |
| T9, 801 | Clean: uniform equivalence preserves Cauchy sequences and topology. |
| T10, 804 | Clean: least-index recursive selection of overlapping infinite index balls, summable distances. Finite net in each subspace exists by total boundedness. |
| T11, 807 | Local: scope supremum, subsequence, smaller covering radius; documented in supplement 2. No other error found in the three implications when completeness is interpreted modulo pseudometric zero. |
| T12, 819 | Local: handle empty bad-pair set; otherwise compactness gives positive minimum distance. |
| T13, 810 | Local: strict radius qualification above; otherwise no error found. |
| T14, 813 | Clean: closed bounded Euclidean sets and closed bricks; uses corrected T11. |
| T15, 816 | Clean for nonempty compact domain. Empty-domain extremum convention needed (throughout T15/T17); no impact on actual sphere/group applications. |
| T16, 822 | Local wording above; quotient factorization proof checked. |
| T17, 825 | Local: finite-net radius and typed evaluation neighborhood from supplement 2. The Banach and extrema claims are asserted as trivial; standard direct verification uses uniform limits and sup norm. The remaining scalar composition argument has no error found. |
| T18, 828 | Clean: quotient by diagonal, evaluation-zero closed kernel. |
| T19, 831 | Clean for nonempty compact R; continuous maximum via slicing. Empty R not used. |
| T20, 834–839 | Local: bounded family, three summands, orientation in positive-cone argument as previously recorded. Fourth claim uses subadditive modulus of uniform continuity, with A+B=0 handled trivially. After these changes no other error found in the finite-cover, pointwise-to-uniform, modulus or cone arguments. |
| T21, 842–853 | Local: cite T20.5; empty/separation-vacuous case when epsilon>=diam R; compactness of gap family. Checked weight bounds: |I|>=1/m, |K|>=1-rho, and |I|/(|I|+|K|) lies in [1/m,rho]. The weighted convex decomposition and uniform separation then follow. No additional error found in this argument. |
| G1–G2, 856–863 | Local reference G1; homeomorphism followed by projection, restriction of action both valid. |
| G3–G4, 866–869 | Clean: orbit-distance triangle inequality and pullback pseudometric; compactness separates disjoint metric orbits. |
| G5, 872 | Local in claim 3 (infimum vs limit), pseudometric uniqueness qualification. Claim 1, both directions of claim 2 and claim 4 checked; no additional error found apart from reference/notation slips. |
| G6, 875 | Clean: union of orbits totally bounded, extract Cauchy subsequence in original metric, then use orbit-Cauchy property. |
| G7, 878 | Clean: orbit slicing plus isometric triangle estimate. |
| G8, 891 | Local: final approximation equality should be inequality (supplement 2); nested invariant convex hull and convex-hull Hausdorff estimate checked. |
| G9, 894 | Clean: singleton convex hull and closed singleton. |
| L1–L14, 371–478 | Absent: no written proofs in proof section. Classical statements and defects catalogued in supplement 1 and §1 above. Not a verification of foundational derivations. L2–L4's full choice-free construction, L5–L7's foundational consequences and L1's full outer-measure claims remain deferred as foundations, not needed for ordinary classical proof. |
| H1, 492 | Absent / Restricted: explicit counterexample above; no dependency on H1. |
| H2, 497–513 | Absent: standard action averaging supplies the stated properties on nonempty compact spaces. No historical Haar construction to certify. |
| F1–F2, 897–900 | Clean: distance definition, union/intersection, closure/interior invariance, with standard empty-set convention. |
| F3, 903 | Local typos and Euclidean negative-limit equality clarification above. Remaining monotonicity, composition and isometry assertions checked. |
| F4, 906 | Clean: equivalence of ball union, offset representation and erosion-dilation identity. |
| F5, 909–912 | Local: compact-ball intersections explicitly; Euclidean scope. No other error found. |
| F6, 915 | Local: justify r-fatness closure step by F5, apply compact intersection to bounded intersections; no other error found in the resulting center construction. |
| F7, 918 | Local: extended distance cases, citation numbers and zero radius. Remaining triangle, closure and union inequalities checked. |
| F8, 921 | Local: closed containment or positive slack at epsilon_i, compact-ball intersections. The decreasing union-tail center construction works after these corrections. |
| FA, 927 | Local: replace T+R with T+r and use |x|<=R-T in the triangle inequality. Then r|x|+T(R+r)<=r(R-T)+T(R+r)=(T+r)R. Apply the result to every contributing ball. |
| FB, 930 | Local: previous isometry and closed-image repair, boundary wording above. Does not require its long offset algebra. |
| F9, 933 | Local / author review pending: finite-net substitution, volume exponent, K_c, reverse estimate and completeness typo; inverse sequence issue repaired provisionally by Q. All three claims reviewed in their Euclidean ordinary-mathematics form, not all choice-free background derivations. |
| F10, 935 | Clean with domain parameters: F7.6 and positive offsets preserve r-fatness and the stated bounds. The proof is terse, but the missing details are direct. F7.6 is the more precise reference for continuity. |
| M1, 947 | Local: sign of constant and superlevel conventions; layer-cake radial rearrangement checked for needed finite-volume bounded-fiber case. |
| M2, 950 | Local: a.e. associativity, convolution symbol and dummy variable above. Classical statement valid in L1. |
| M3, 953 | Restricted: false signed-kernel assertion; nonnegative approximate identity case suffices and the corrected standard proof works. |
| M4, 956 | Local: norm attainment, Gaussian formula, complex separation, dummy variables, a.e. symmetry. Standard Fourier injectivity may be cited; no new main-path issue found. |
| P1, 967 | Local: see §1; original strict-convexity interpretation is valid. The actual argument is recoverable with prior local fixes. |
| P2, 970 | Restricted: composition, Haar contraction and strict-mixer iteration argument checked given P1 and H2; arbitrary nonlinear fiber-lifting claim false, its continuity proof alone does not establish orbit-convexity. Strict-mixer iteration is off-path. |
| P3, 973 | Restricted: as §1 above; checked F1/F2/F3 for Haar averaging and contractivity. |
| P4, 992–1008 | Incomplete: commented proof plans, extra errors at 1000/1006, higher-dimensional completion absent. Direct classical repairs in original comparison. |
| P4, 1022–1038 | Deferred as obsolete alternate sketches; main-path P4 obtained directly. The old contraction inequality is written in the wrong direction at 1035; the correct direction is the one stated at 738. |
| Historical Lemma 1, 762 | False in stated generality; counterexample in comparison §8. No written proof found. Off-path. |
| Historical Theorem 2, 765 | Absent / Deferred: no completed proof; not used for reconstructed Theorem 1. |
| Commented Auxiliary 1, 768 | Absent / Deferred: obsolete statement, no completed proof; off-path. |
| Theorem 1, 1041–1045 | Local: aligner reference, call-transform modulus, rotation dummy variable and a.e. symmetry. Sectional radial domination verified using M1 and ordinary integration; no further error found in this pass. |
| Theorem 1, 1049–1055 | Obsolete paragraph explicitly marked unnecessary; fiberwise Haar convergence already addressed by P3. |
| Theorem 1, 1060 | Local: reverse signs of the nonnegative differences, use T20.5 with uniform symmetric modulus and subsequent common-operator averaging of the differences. Rechecked the nested comparisons and final triangle inequality after correction. |
| Theorem 1, 1064–1068 | Local: strict tail bound and positive radius -r, corrected P4 inclusions, endpoint volumes may vanish. The volume-difference and Cauchy-triangle estimates are otherwise valid, conditional on P4 and ordinary Fubini. |
| Theorem 1, 1072 | Local / Incomplete: Fourier formula, fat-class parameters, representative uniqueness and radius-zero limits, compact-input measure convergence. The displayed 2r triangle argument and compact-input 3epsilon argument work with corrected fixed-radius limits and volume continuity. End of this paragraph announces but does not finish the compatible-representative construction; Lemma 11 and proper-rotation corrections remain genuine omissions already explained. |
| Theorem 1, 1076 | Incomplete: ellipsis, not a proof. |

## 3. Next review priorities and limits

The active written topology/group/fat-set/miscellaneous and core alignment proof blocks now have individual ledger entries. No new substantial gap on the actual reconstructed main path was found in this pass; the unused false H1 is new. The corrected strict-order reading strengthens the case that the historical P1 argument itself is viable. The P4 historical one-dimensional notes have additional errors, but the existing classical Brunn–Minkowski repair bypasses them. The fourth F9 issue remains for the author's review. The foundational L/H statements without proofs, obsolete alternatives and the off-path Theorem 2 cannot be marked as verified proofs. The final compatibility gap and SO(n) adjustment cannot be treated as historically completed. Do not describe this ledger as exhaustive formal verification or as an author's personal attestation. A further pass, if desired, should audit the unproved classical statements in their exact foundational setting, the obsolete P4 variants, and the retrospective completion separately, rather than repeat the positively checked arguments by default.
