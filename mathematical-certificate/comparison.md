# Retrospective mathematical comparison and reconstruction

**Supporting argument for the historical-priority claim, prepared with AI assistance in November 2026.** This is not a historical document, a neutral referee report, or a formal proof certificate. Its purpose is to make a skeptical independent review easier, including by identifying genuine mistakes. The reviewer should test the arguments below against the source files. The claim is substantive prior development, not verbatim identity of the proofs. This consolidated version supersedes the five incremental supplements; the unaltered earlier documents remain available through the root README. Sections 4–7 reconstruct the main argument, section 8 maps its dependencies, and section 11 records the detailed review and local corrections.

## 1. Sources and precise question

* **H**: `../manuscript-certificate/dated-manuscript/manuscript.tex`, the historical source authenticated by the GitHub-signed commit. All H line numbers below refer to this exact file (one-based). The last part of the proof exists in TeX comments; use `nl -ba manuscript.tex` or read the raw file. Do not use only its compiled PDF. The similarly named working files used in later editing are not the authenticated object.
* **P**: `published-paper.tex`, the author-supplied source of *Convergence of sequences of subspace symmetrizations up to rotations*, Lazar Korsić, dated 20 November 2026. Public record: https://zenodo.org/records/24390591; DOI: https://doi.org/10.5281/zenodo.24390591. Verify the public version independently; the Zenodo record was inaccessible to the preparer of this guide and again during v5 preparation. The author-supplied v1 PDF is now bundled as `Korsic_Convergence_of_Subspace_Symmetrizations_2026_v1.pdf`; independent confirmation of its Zenodo provenance is still required. See the mathematical README for retrieval and interactive assistance; neither the source nor PDF checksum is evidence of public provenance. P theorem and lemma numbers below follow the shared counter in the supplied source; TeX labels are given where useful.
* **U**: Jacopo Ulivelli, *Iterated Steiner symmetrization of convex bodies always converges in shape*, arXiv:2611.21167v1, 16 November 2026, https://arxiv.org/abs/2611.21167v1. Sections 2 and 3 are particularly relevant. The arXiv abstract record and a searchable full-text PDF mirror at https://borowiecki.dev/pdf/2611.21167 were accessible during preparation; the official PDF could not be retrieved, and the mirror's extracted footer had an inconsistent identifier. Check the official v1 against the section and result references below rather than treating the mirror as authoritative.
* **B**: G. Bianchi, A. Burchard, P. Gronchi and A. Volčič, *Convergence in shape of Steiner symmetrizations*, Indiana Univ. Math. J. 61 (2012), 1695–1710, https://arxiv.org/abs/1206.2041, DOI 10.1512/iumj.2012.61.5087. See Open Problem 6.2 and, for relevant parallel-body continuity, Lemma 3.1.

There are two distinct mathematical questions:

1. Does H explicitly formulate the same theorem as P and deliberately develop its proof, recording all essential mathematical arguments, with the remaining errors and unfinished details repairable by established mathematics and routine completion of the recorded strategy without a new essential research idea? This is not a claim of completeness or error-free correctness of the historical proof as written.
2. Insofar as P and U share methods, are those essential methods already documented in H? Distinguish common high-level ideas, concrete arguments, standard auxiliary facts and techniques specific to U. Do not require identical wording or proof order. Conversely, do not infer the historical presence of an argument just because it appears in P.

The date certificate authenticates H, not the contents of this guide. A later reconstruction, even if correct, does not establish that the author wrote down every step in 2025. In particular, the final ellipsis in H is real. The most defensible claim to test is that H contains the essential proof architecture and its main mathematical arguments, with a standard-theorem-level repair and elementary completions, not that H is a complete publishable manuscript without gaps.

## 2. What the historical manuscript actually claims

H, lines 735–765, defines centered section symmetrization P4, the subgroup Sigma_L of O(n) fixing L-perp pointwise, the complement-Hausdorff pseudometric H^c, and Theorem 1. The statement at line 759 is unusually specific: for every sequence of linear subspaces L_i, one sequence g_i in SO(n) works for **every** starting index j, with pointwise convergence of g_i S_{L_i} ... S_{L_j} in symmetric-difference measure N, in H^c, and, for bounded inputs, in ordinary Hausdorff distance H. The domain M is the finite-measure measurable sets. This is not merely a conjecture of existence for individual convex inputs. Nor is the correspondence merely retrospective: the commented proof headed for Theorem 1 (1040–1076) explicitly applies the earlier P-series constructions to its convergence problem, and the `Important notice` (1038) expressly lays out a proof plan for Theorems 1 and 2. Together with the stated target and the actual arguments, this is contemporaneous evidence of purposeful work toward this particular theorem. It is stronger than an accidental collection of applicable ideas, but does not certify any unwritten argument or private intention.

P Theorem 1 (`t:main`) and Corollary 2 (`c:compact`) make these quantifiers explicit, including independently chosen boundary selections at each step, a common measurable representative of the limits, and a compact Hausdorff representative for bounded inputs. P explicitly uses outer volume on exceptional fibers and permits a nonempty null fiber to be replaced by the empty set or its center. H defines outer measure at L1 (line 371), uses sectional measure in L10 (line 432), and allows arbitrary choices of symmetral in P4. Its conventions are less explicit about zero and infinite radii and repeat applications. The theorem in H and its proof do not use the regularity of the initial set beyond measurability and finite volume, except for the stated boundedness condition. Check the boundary-choice conventions as part of the repair; do not assume literal equality of arbitrary boundary representatives.

U Theorem 1.1 addresses convex bodies under Steiner symmetrization, with common proper rotations and the extra conclusion of square-summable successive increments. U's extensions include other convex symmetrizations and nonconvex compact sets under Minkowski symmetrization. Neither square-summability nor these Minkowski extensions are claimed in P. Conversely, the general measurable-set and complement-Hausdorff conclusions in H and P are not the main theorem of U. Here the relevant common result is convergence in shape under arbitrary Steiner directions with input-independent correcting rotations.

### Why H is much longer and harder to read

The author reports that the original project sought to avoid the axiom of choice (AC) and to develop the required mathematics from foundational definitions and numbered elementary statements, rather than simply cite standard results. This is consistent with the text itself: T10 uses a definable subsequence selector (line 163), L4 uses explicit choice functions (line 393), P3's proof at line 973 constructs uniquely specified predicates F1, F2, F3 and a deterministic diagonal sequence. H develops its own topology, group actions, measure theory, Haar averages, fat-set geometry and Fourier theory before reaching Theorem 1. P's concluding declaration of AI assistance explicitly records the replacement of some original choice-avoiding constructions by standard results.

The reader need not verify an entire alternative foundations textbook to assess the theorem in ordinary classical mathematics. The explicit staged plan at 1038 and the unfinished representative construction at 1072–1076 document intended mathematical tasks. The author's recollection is that avoiding AC and constructing auxiliary theory from foundations made ordinary completions substantially longer; this is consistent with the source but is not itself dated evidence. The short direct Brunn–Minkowski repair and representative construction in §§6.1 and 7 should be evaluated on their mathematics and consistency with that plan. A reviewer can conclude that a standard completion was plausible without asserting that the author had already worked out its exact later form. In particular, the reason for not finishing every detail on that date is not independently established. Replace a faulty or unnecessarily elaborate proof of a standard fact by the standard fact, *after* checking that it is true with the needed hypotheses. This is different from replacing a missing essential research insight. The present claim does not include a certified proof in ZF or a claim that every foundational assertion in H is true.

## 3. Map of the evidence

| Mathematical role | H: exact locations | P: locations |
|---|---|---|
| Target theorem, common rotations, all tails | P3, 701–707; Theorem 1, 759 | Theorem 1, Corollary 2 |
| Orbit pseudometric and nested orbit convex hulls | G2–G8, 273–335; T21, 239 ff.; P1, 684; proof 967 | Proposition 4 `p:p1` |
| Common alignment of group-averaged functions | P2/P3, 687–707; full constructive proof 973 | Proposition 5 `p:align` |
| Section-volume contraction and parallel inclusions | P4, 735–749; commented proof plan 992–1008 | Proposition 3 `p:section` |
| Radial rearrangement cost and separating observable | M1, 631; M4, 644–654; commented proof 1041–1045 | Lemma 6 `l:observable` |
| Convergence under averaging domination | 1057–1060, double-indexed f_{j,i} | Lemma 7 `l:alignmentobs` |
| Offset convergence via monotone volume and comparison | 1064–1068 | Lemma 8 `l:offsetobs` |
| Fat-set compactness and identification of limits | F4–F10, 567–606; F9 proof 933; Fourier argument and radius-zero limit 1072 | Lemmas 9–10 `l:fat`, `l:geolimits` |
| Extension to all finite-volume sets and common representative | 1072: two limit maps T1,T2 and proposed union over compact inputs; 1076: unfinished ellipsis | Lemma 11 `l:representative` and final proof of Theorem 1 |
| Proper rotations | SO(n) explicitly in H Theorem 1, but O(n) in analytical construction 1041 | Last paragraphs of proof of Theorem 1 |

The strongest evidence is the actual mathematical argument in H, not this table. Several entries are *commented out*, but they were present in the authenticated source and are therefore historical evidence of the written ideas. The differences in the last two rows deserve explicit scrutiny.

## 4. Compact-group alignment: the principal shared idea

### 4.1. The historical orbit-convergence theorem (P1)

H P1 states that if f_{i+1} lies in the closed convex hull of G f_i in C(K), then f_i converges modulo G. This is a genuine general convergence mechanism, not a statement about Steiner symmetrals alone. H G4 defines the orbit distance; G8 and T20 control the compact family of functions; line 967 contains a long proof using the invariant strictly convex energy obtained by Haar averaging tau(f), with tau(t)=sqrt(1+t^2) as an explicit example. The proof separates different orbits by a positive energy loss using T21, then rules out repeated excursions by monotonicity. This is the key mechanism also used in P Proposition 4, though P replaces the technical pointwise energy argument by a finite-sample Haar quadratic form.

**The original strict-convexity mechanism is valid under H's definition.**

The historical manuscript defines its strict order at line 200 by

    f < g  iff  f <= g and f != g.

The definition of strict convexity at line 203 uses this order. It does not require strict inequality at every point of K. This distinction matters for nontransitive group actions.

Let A denote full-group Haar averaging, as in H2, and let tau be the strictly convex, 1-Lipschitz scalar function in the proof of P1 (line 967), for example tau(t)=sqrt(1+t^2). The historical energy is the continuous function

    Phi(f)(x) = A(tau composed with f)(x)
              = integral_G tau(f(gx)) dmu(g),

where mu is normalized Haar measure (using ordinary classical Haar theory).

For distinct a,b in C(K) and positive alpha,beta with alpha+beta=1, the function

    D = alpha tau(a) + beta tau(b) - tau(alpha a + beta b)

is nonnegative and is positive at any point where a and b differ. Choose one such point x. By continuity, D(gx)>0 for g in an open neighborhood of the identity. Haar measure gives positive mass to every nonempty open subset of the compact Hausdorff group (or use the effective Hausdorff quotient). Thus A(D)(x)>0. Also A(D)>=0 everywhere. Therefore

    Phi(alpha a + beta b) < alpha Phi(a) + beta Phi(b)

in precisely the historical strict order. The difference may vanish on entire other orbits; that is immaterial. This also verifies the relevant strict-order property of H2 (line 503).

Consequently, the original function-valued strict-convexity argument is not defective merely because the action is nontransitive. T21.2's separation argument needs a nonzero nonnegative function, not pointwise strictness everywhere. T20.5 is subsequently used for the positive-cone summation argument; it plays a different role.

The historical proof of P1 can therefore retain its own energy, critical-pair construction and summation contradiction. Keep the previously recorded local repairs: select cluster points in distinct orbits when assuming nonconvergence modulo G; justify the common modulus of the Haar-averaged functions directly; correct the T20.5 inequality orientation and T21 reference; and use G8.3 for continuity of the closed orbit convex hull. See the detailed proof corrections and ledger in section 11 for those details. This finding does not assert that the original written proof is error-free or that all choice-free foundations have been established.

The separate equicontinuity step still needs the local justification in section 11: Haar averaging of tau composed with f preserves the common symmetric G-invariant modulus, while T20.4 literally discusses scalar composition. The critical-pair argument, the compact orbit-convex-hull separation T21, and the summation contradiction work after the already documented T20.5 orientation/reference repairs. P1's references to G8.2 for Hausdorff continuity of orbit hulls should be to G8.3; the actual bound is stated at line 333. P1 should select cluster points in different orbits, as follows from nonconvergence in the orbit pseudometric and total boundedness/completeness. No additional error was identified in that AI-assisted pass through the critical-pair argument.

**Alternative scalar proof on the geometric spaces.**

An alternative short classical verification on the spaces needed for the geometric theorem is as follows. Take K to be the unit sphere, or finitely many copies of the sphere, with G=O(n) and an invariant full-support probability nu (surface probability on each sphere, positive mass on each copy). The orbit Gf_0 is compact in sup norm. Its closed convex hull E is compact: a finite epsilon-net for the orbit yields an epsilon-approximation of its convex hull by a compact finite-dimensional polytope. It is G-invariant and contains every iterate. Use the very same strictly convex tau specified in H, and set J(f)=integral tau(f) dnu. This is G-invariant and continuous. The Bregman expression

    B(u,v) = integral [tau(u)-tau(v)-tau'(v)(u-v)] dnu

is positive for distinct continuous functions u,v by strict convexity and full support. By compactness, its minimum over pairs u,v in E at sup distance at least epsilon is a positive number c_epsilon, unless no such pairs exist. For h a convex combination of orbit points g_s f, the weighted sum of B(g_s f,h) equals J(f)-J(h), since the linear terms cancel. Thus if d^G(f,h) >= epsilon, this energy drop is at least c_epsilon; the result extends to closed convex combinations (or use epsilon/2 for approximants). Since f_j belongs to the closed convex hull of G f_i for j>=i, J(f_i) decreases and its late drops tend to zero. The orbit distance between late terms therefore tends to zero. Compactness supplies the orbit limit.

This is an ordinary strict-convexity argument based on precisely H's stated energy, nested orbit hulls and compactness. It works for the actual spaces of interest without invoking any result of U. The more general P Proposition 4 uses finitely many evaluation points averaged over G to handle compact K for which a full-support measure on K may not exist. For the full abstract proposition, check P's finite-evaluation argument separately. This scalar construction is an alternative, not a necessary replacement of H's function-valued energy: the historical definition of strict order already resolves the nontransitive-action issue, as shown above.

### 4.2. The historical simultaneous-alignment theorem (P3)

This is particularly important evidence of prior work. H does not simply align each sequence with rotations depending on its initial function. P3 states the common alignment for every starting index and every function; its proof is already written at line 973, before the commented geometric proof. It contains the following explicit constructions:

1. F1: extract an unrotated limit f_c of a single averaged trajectory, then choose the first member of a fixed dense sequence in G whose action approximates the orbit distance to f_c within 1/n. P1 supplies convergence of the orbit distance to zero.
2. F2: encode a finite family of functions as one function on K times a finite discrete set, and apply F1 on this space, with the **diagonal** action of G. One group element must align all the coordinates simultaneously.
3. F3: enumerate pairs of dense input functions and starting indices; for each finite prefix move all starting times forward to a common time rho_m. The finite-family aligners yield a collection of limit functions lambda(k,m). For fixed k these lie in a single compact orbit. The construction of nested subsequences s^n and diagonal c_i makes the limit functions compatible as m increases. The thresholds gamma_n and blockwise use of g^{c_n} yield one sequence g_t aligning every enumerated pair. Nonexpansiveness then extends convergence to every initial function. These are not steps guessed from the later paper: the predicates, enumeration, limits and blockwise construction appear in H itself.

The corrected strictness interpretation also supports P2's third claim (970): its strict-mixer iteration argument invokes T21 and Phi(mu h)<Phi(h), legitimate under H's definition. This claim is not needed for the geometric theorem.

The corrected strict-order interpretation does not repair the separate nonlinear fiber-lifting assertion. For a two-point space K with the group interchanging the points, consider

    mu(a,b) = (max(a,b), min(a,b)).

This is a continuous 1-Lipschitz mixer in the supremum norm, and each output is a member of the input orbit. Take two fibers f1=(1,0), f2=(0,1). Independently mixing them gives ((1,0),(1,0)). But the closed convex hull of the simultaneous diagonal orbit consists exactly of

    ((t,1-t),(1-t,t)),  0 <= t <= 1.

The independently mixed pair does not belong to it. Hence even nonexpansiveness does not rescue the arbitrary nonlinear lifting assertion. The counterexample invalidates the lifting step in P2/P3, not necessarily the general simultaneous-alignment conclusion by itself.

The repair is to restrict the construction to the linear averages that H actually uses in its Theorem 1 proof (line 1041): P_i f = integral g f d lambda_i(g), with a common probability measure lambda_i on the group; specifically lambda_i is Haar probability on Sigma_{L_i}. Acting on a finite family then produces the integral of the diagonal orbit with the same lambda_i in every coordinate, so the needed convex-hull property holds immediately. P3's finite-family and countable diagonal construction works for these operators. On an additional compact factor F, e.g. the threshold interval, the fiber map y -> f_y in C(K) is continuous in the uniform norm and has compact image. A finite epsilon-net of that image, together with nonexpansiveness, turns convergence on each fiber into uniform convergence on K times F. There is no need to prove the invalid assertion for all nonlinear mixers. H explicitly uses Haar averaging and fiber lifting for its intended application.

P Proposition 5 gives a shorter diagonal construction with the same key quantifiers: select a common unrotated subsequence for all enumerated pairs, use P1 on finite diagonal tuples, choose increasing finite-prefix thresholds, and extend by density and compactness of the family of fibers. The proof differs in details, but H's F1/F2/F3 already contain the decisive architecture. In particular, alignment simultaneously for all inputs is not a new idea introduced by the later publication.

Rechecked F1, F2, F3 in order. F1's canonical Cauchy subsequence and first approximating group element work given T10 and P1. F2 requires exactly the common-measure lifting already established in §4.2; arbitrary nonlinear lifting is false. For F3, the finite family of trajectories is advanced to the largest starting index rho_m, each limit lambda(k,m) is in the same compact orbit for fixed k, and T10 gives the nested subsequences. The frozen-prefix diagonal construction and the increasing gamma_n cutoffs then yield a common aligner for the countable dense inputs and every tail; contractivity extends this to arbitrary inputs. Define the subsequence of indices for lambda(n+1,x) only where x>=n+1; the tail used in the text has this property when indexed from 1. Specify indexing consistently when switching to c indexed from 0, and include gamma_n>rho_{c_n} in the definition rather than merely noting it. These are bookkeeping details. The compact-factor lifting convergence follows by equicontinuity for Haar averages, as explained above. Aside from these qualifications and the previously identified nonlinear generalization, this AI-assisted pass found no further mathematical error in the historical P3 construction for the actual Haar operators.

The published Propositions 4 and 5 need no change on account of this finding. Proposition 4 is a cleaner classical proof of orbit-convex convergence. It uses a finite set of evaluation points for each separation scale and a Haar-invariant quadratic form Q. For h in the closed convex hull of Gf, the quadratic variance identity gives

    Q(f) - Q(h) >= min_{g in G} Q(gf-h).

The finite evaluation construction gives a uniform positive lower bound on the right whenever f,h are in the compact orbit-convex family and their orbit distance is at least the prescribed positive scale. Monotonicity and convergence of the scalar energies imply the orbit-Cauchy property directly. This avoids the more elaborate T20–T21 machinery, the two-cluster-point contradiction, critical pairs and summation of function-valued gaps in historical P1.

Published Proposition 5 is likewise simpler: it uses one common unrotated diagonal subsequence, alignment of finite tuples by Proposition 4, and increasing finite-prefix thresholds. It states the common-measure hypothesis explicitly and avoids the false arbitrary nonlinear lifting. The central simultaneous-alignment architecture was already present in P3, even though the published implementation is more concise.

### 4.3. Direct comparison with Ulivelli

The following comparison is based on the accessible text of U, with result references for verification against the official paper. It is a mathematical comparison, not a claim about who first conceived a particular technique in private.

| U | Evidence of the corresponding idea in H | Difference to preserve |
|---|---|---|
| Section 2, Lemma 2.3: convergence modulo compact rotations via averaging and loss of a convex energy | G4, T21, P1 and proof 967; also averaging domination and its defects in 1045, 1060 | H's strict-convexity argument is on orbit hulls in C(K); U obtains a quantitative L2 bound for shifted support functions. P Proposition 4 uses an invariant quadratic form, a standard variant of H's energy method. |
| Section 3.2, Lemma 3.4: finite tuples evolved by the same averaging operators and aligned by a common group element | P3, proof 973, F2, explicitly encoding a finite family in a product space with diagonal action | H works first with Haar-averaged functions; U acts on tuples of convex bodies via support functions. |
| Proposition 3.5: universal rotations for every initial body | P3, proof 973, F3 (dense inputs, all starting indices, diagonal/blockwise alignment) and Theorem 1, 759 | U uses a minimal stabilizer from the descending-chain property of compact Lie groups. H and P use countable diagonal constructions instead. The stabilizer method is not needed in P, and is not claimed to occur in H. |
| Section 2 averaging bound: symmetrization observable bounded above by a group average | H 1041–1045, explicitly f_{S_L X} <= Haar average of f_X, and 1060, propagation by positivity | U's observable is the support function, shifted by a constant; H's is the integral of a positive-part linear function over the set. H's transform is the same one used in P, and can distinguish nonconvex sets in measure. |
| Proper rotations obtained using the last symmetrization's reflection invariance (Lemma 2.3 and tuple argument) | H P4 and Sigma_L definition, 735–755; target SO(n), 759; O(n) alignment at 1041 | The explicit final determinant correction is not located in H. It is an elementary deduction from the recorded symmetral symmetry and the stated SO(n) target, not the source of the alignment theorem. See section 7. |

U's square-summability proof (Lemma 3.1 and Theorem 3.2) also uses spherical harmonics, finite-dimensional reduction by stabilizers, tubular neighborhoods and small rotation lifts. These methods are **not** claimed in H, and do not occur in P's argument. They belong to an additional conclusion outside the priority claim. H's more general function alignment makes them unnecessary when no quantitative constraint on successive rotations is imposed.

In particular, the closest overlap is the combination of compact-group orbit convergence, simultaneous finite-family alignment and group-average control of a nonnegative observable. All three are explicitly present in H. It would be inaccurate to say that the proofs of U and H/P are identical, or that their only difference is notation. The finite-prefix diagonal construction in H already solves the universal alignment problem by a different method than U's stabilizer argument. The exact squared-norm formulas of U are not transcribed from H; the essential strict-convexity mechanism is documented there. The remaining elementary reflection correction is an overlap that should be classified as a standard deduction rather than a verbatim historical proof step.

## 5. The nonconvex analytic proof is also already recorded

H goes beyond abstract alignment. The commented Theorem 1 proof starts at line 1041 by taking the averages over Sigma_L and defining, for a bounded set X,

    f_X(v,h) = integral_X max(<v,x>-h,0) dx.

It proves continuity/Lipschitz control and rotation equivariance. At line 1045 it averages the convex integrand over Sigma_L, obtains an invariant radial nondecreasing cost on each section, and applies the rearrangement inequality M1 to prove f_{S_L X} <= P_L f_X. This is the specific nonconvex encoding and comparison used in P Lemma 6. The historical calculation has dummy-variable errors, and should express invariance modulo measure zero rather than literal equality for arbitrary selected sphere points. The argument is valid: on almost every fiber the centered ball minimizes the radial nondecreasing cost among all sets of its volume. Fubini and invariance of the ball identify the averaged integral and the original integral on the symmetral. The proof for exceptional fibers only needs completed Fubini; their ambient cylinder is null.

H line 1060 constructs f_{j,i} by starting with the actual observable at time i and evolving it from then on by Haar averages. It already contains the entire two-index strategy: pointwise order of these trajectories as i increases, convergence after common alignment for fixed i, decreasing limits, equicontinuity, and a comparison between the actual and averaged trajectory to obtain convergence of the actual observables. This is not a mere plan to use some unidentified transform.

A sign error in the historical paragraph must be corrected: if j>=i>=k, then f_{j,i} <= f_{j,k}, so the nonnegative difference is f_{j,k}-f_{j,i}, not its negative; the same applies to the corresponding limits. The historical statement that the limit difference belongs to the orbit convex hull of the difference at time i is justified by applying the same subsequent averaging operator to both and taking the aligned limit. An elementary way to complete the estimate (also demonstrating why H's T20.5 strategy works) is to integrate the nonnegative differences against an invariant full-support probability on the sphere times the threshold interval. If a_i=f_{X_i}, a_{j,i}=P_j...P_{i+1}a_i, and M_i=integral a_i, then

    0 <= a_j <= a_{j,i},
    integral(a_{j,i}-a_j) = M_i-M_j.

The M_i decrease to a finite limit. Nonnegative, uniformly bounded and equicontinuous defects with integrals tending uniformly to zero must tend uniformly to zero: otherwise compactness gives a nonzero nonnegative continuous limit with zero integral, contradicting full support. Consequently the actual observable is uniformly close to a convergent aligned averaged trajectory for a sufficiently late fixed i. A three-term triangle inequality proves uniform convergence. P Lemma 7 uses this cleaner form. The sign and energy bookkeeping are local repairs of H's actual argument, not a new selection of an observable or a new convergence mechanism.

## 6. Parallel sets and the transition from observables to geometry

### 6.1. P4: the needed parallel inclusions are standard, but their old proof is incomplete

H P4 (line 749) asserts `(S_L X)+r ⊆ S_L(X+r)` and `S_L(X-r) ⊆ (S_L X)-r`. Its notes at 1002–1008 explicitly reduce the problem to fiberwise enlargement/erosion, sketch a one-dimensional proof, and propose deriving the higher-dimensional case via another convergence theorem. The latter route is not complete: the notes still require a condition (***) and refer to older results. Do not claim that H proves the full P4 in all dimensions without this repair.

The historical note titled `Important notice` explicitly announces the following intended order:

1. Prove P4.6 in the case dim L = 1.
2. Prove Theorems 1 and 2 for sequences of such subspaces.
3. Use that restricted result to prove P4.6 in full generality.
4. Obtain the full versions of Theorems 1 and 2.

This is a proposed staged proof, not a completed derivation of the full P4.6. The author's retrospective explanation is that the detour was motivated by his attempt to develop the mathematics without the axiom of choice and avoid invoking Brunn–Minkowski directly. The authenticated note establishes the intended order, but does not independently establish his private motivation. The obsolete one-dimensional argument also contains the issues documented in section 11.

For the priority claim in ordinary classical mathematics, this detour is unnecessary. Use classical Brunn–Minkowski directly to establish the required parallel-set inclusions in every dimension, as proved below (and in the published section estimates). Then use the historical main proof of Theorem 1 with its separately documented repairs. There is no need to first prove the restricted Theorem 1, to complete Theorem 2, or to certify the correctness of the announced higher-dimensional derivation from those theorems. The reviewer should still check the direct classical inclusions and their use; the historical detour is not itself evidence that the inclusions have been proved in full generality.

The direct repair is the classical Brunn–Minkowski inequality, available long before either paper. For a nonempty d-dimensional fiber E with outer volume omega_d rho^d, its open s-enlargement has volume at least omega_d (rho+s)^d. This follows for measurable E by Brunn–Minkowski; for arbitrary E apply the measurable inequality to E+B(delta) and B(s-delta), 0<delta<s, then let delta decrease to zero. It also handles a nonempty zero-volume fiber, and infinite volume is immediate.

If p belongs to `(S_L X)+r`, choose q in the symmetral at distance less than r. Decompose p-q=u+v with u in L and v perpendicular to L. The section of X+r over p contains the s-enlargement of the original section over q, with s=sqrt(r^2-|v|^2)>|u|. Its centered symmetral therefore contains p, since p's radial coordinate is strictly below rho+s. This proves the expansion inclusion. For erosion, start with p in S_L(X-r) and any displacement u+v of norm less than r. The section of X over p+v contains the s-enlargement of the section of X-r over p, by the definition of erosion. The same radius comparison puts p+u+v in S_L X. Therefore p belongs to `(S_L X)-r`.

This establishes exactly the geometric inequalities that H needs and states. In dimension zero symmetrization is the identity. Positive offsets of arbitrary unbounded finite-volume sets may have infinite volume; use the expansion only for bounded inputs (or when it is well-defined) and the erosion for general inputs, as H already plans at 1064–1068. The proof is independent of U. It is more than a typographical correction but is an application of a classical theorem to the very fiberwise inequality already isolated in H. No new alignment insight is needed.

Volume preservation and one-sided measure contraction follow from completed Fubini: almost everywhere the fiber outputs agree in measure with centered balls, whose one-sided difference is the positive part of the difference in fiber volumes. This is bounded above by the original one-sided difference. Exceptional fibers and selected boundary spheres are ambient null. H states these estimates in P4 (lines 735–749), with earlier proof plans at 998–1001. This provides the safe a.e. inclusion propagation used below, instead of assuming literal monotonicity of all boundary selections.

### 6.2. Convergence of offset observables

H line 1068 sets X^r_{j,i}=S_{L_j}...S_{L_{i+1}}(X_i+r), where signed r denotes expansion or erosion. It compares that actual symmetrization tail of the offset at time i with the offset of the actual iterate at time j. Using P4 and volume preservation, the positive-offset volumes decrease and negative-offset volumes increase. The symmetric difference between the two compared sets is bounded by (indeed equals, under a.e. nesting) the absolute difference of the offset volumes at i and j. The call integrand is bounded by 2R in a common containing ball; hence the sup difference of the transforms is at most 2R times that volume difference. For fixed i, common alignment already gives convergence for the actual tail starting at X_i+r. Let i be large so the monotone volumes barely change, then take j,k large: this is exactly H's written triangle-inequality argument and P Lemma 8.

H also notes the uniform bound for erosions of unbounded finite-volume inputs. To make it precise, choose R0 with |X\B[R0]|<omega_n r^n. One-sided contraction against the centered ball implies the same bound for every X_i. If X_i-r contained a point outside B[R0+r], a whole radius-r ball would lie in X_i\B[R0], a contradiction. Thus every erosion is bounded uniformly. This is the historical argument at 1068 (and earlier proof plan at 1007); P gives the explicit strict estimate. No unbounded expansion is required.

### 6.3. Recovering sets from their observables

H line 1072 explicitly invokes Fourier transforms, M4.3 and F9.2 to extract unique fixed-offset geometric limits. The displayed Fourier identity has sign/exponential errors, so use the elementary correct identity, or the distributional formulation in P Lemma 6. For each v, the second distributional derivative in h of f_X(v,h) is the projection of the measure 1_X dx onto the line v. For bounded X and h ranging over the containing interval, this determines the full projected measure (the endpoints have no mass since hyperplanes are Lebesgue null). Its Fourier transform is the restriction of the ambient Fourier transform to the line through v. Thus equality of all call observables implies equality of Fourier transforms, hence equality almost everywhere of the indicators. This is standard Fourier uniqueness, already identified in H M4 and 1072, equivalently Cramér–Wold. The uniform transform estimate `||f_X-f_Y||∞ <= 2R N(X,Y)` also follows immediately from the bounded integrand. H explicitly relies on this sort of uniqueness on a compact family; the correction does not introduce a new way of distinguishing sets.

For example, with the convention exp(-i a h), a>0, the corrected integration-by-parts identity for the one-dimensional projection of 1_X dx, supported on [-R,R], is

    Fhat(a v) = exp(i a R)|X|
                - i a exp(i a R) f_X(v,-R)
                - a^2 integral_{-R}^{R} exp(-i a h) f_X(v,h) dh.

One may avoid the formula entirely via distributional derivatives. The sign and variable errors in H should not be excused as correct formulas; they are repairable by a standard calculation that H explicitly intended to make.

### 6.4. Compactness of fixed-radius neighborhoods (F9)

H F9 (lines 598–604; proof 933) states compactness and uniform equivalence of H and N on bounded and co-bounded fixed-radius fat-set classes. Its proof contains actual errors: an incorrect definition/subsequent use of K_c, an incorrect dilation factor for n-dimensional volume (linear rather than nth-power), and an inference of total boundedness from separability alone. The result needed here is nevertheless standard and true on the fixed-extent classes, without requiring those incorrect arguments.

See H F9 (598–604; proof 933), F7.6 (592), F8 (594), T11 (169–176) and L4.2 (395). The historical proof contains the false inference: “Total boundedness follows immediatelly from separability”. Separability alone does not imply total boundedness. The classical compactness argument below remains a valid alternative for the intended fixed-radius application. However, a much more local repair preserves H's actual construction.

#### Finite-net substitution

Fix r>0 and R>=r. H defines P_R(r) as r-fat sets contained in the open ball B(R), and writes X=(X-r)+r. Its closed center set X-r is contained in the compact closed ball B[R-r]. In the existing proof, C is countable dense in that ball. For a nonempty X and epsilon>0, H sets

    D = {c in C : d(c,X-r)<epsilon}.

It shows X-r is contained in D+epsilon, then uses compactness of X-r to take a finite A subset D such that X-r is contained in A+epsilon. By construction A is contained in (X-r)+epsilon; hence H(X-r,A)<=epsilon. F7.6 gives H(X,A+r)<=epsilon. H concludes that the family of finite subsets of C, dilated by r, is countable dense in P_R(r).

Now simply take C to be a **finite epsilon-net of B[R-r]** instead of a countable dense set, choosing the net with open epsilon-balls (or a strictly smaller radius). The rest of the construction is unchanged: X-r is covered by D+epsilon, D is already finite, and one may take A=D. Every center of A belongs to B[R-r], so A+r is in P_R(r). Therefore

    {A+r : A subset C}

is a finite epsilon-net of P_R(r), including the empty set for its isolated component. For nonempty X one takes A nonempty. Where H is an extended pseudometric, treat the empty component separately; ordinary compactness and total boundedness apply to the nonempty bounded component. If R<r there is only the empty case. The same argument with strict radii gives open nets of any requested size.

Thus the **same approximation construction** establishes separability or total boundedness according to the choice of C. It requires no new approximation idea or new geometric result. Replace the false sentence in H with a reference to this finite-net version of the immediately preceding argument. Completeness together with total boundedness gives compactness in ordinary classical mathematics. For the co-bounded class one can use FB's closed isometric image if independently checked, or the alternative classical co-bounded argument below.

#### Foundational motivation and author recollection

In November 2026 the author recalled attempting to use a countable dense set C built from successively finer finite nets, or equivalently finite truncations of C forming nets. He recalls wanting to avoid repeating the argument and to avoid using countable choice when deducing separability from total boundedness. His explanation is that the two versions of the same construction became compressed into the incorrect final sentence. This recollection is retrospective, **not authenticated historical evidence** of his mental state or of a written proof not present in H.

The mathematical basis is independent of the recollection. A totally bounded space admits a finite epsilon-net for every epsilon, but in a choice-free setting selecting a sequence of such nets may require an additional choice principle. A countable dense sequence already supplied permits taking sufficiently long finite initial segments when the underlying ball is totally bounded. In the Euclidean ball an explicit enumeration can also be constructed without such an arbitrary sequence of choices. In ordinary mathematics, a single proof for finite nets gives total boundedness, and countable dense approximations are standard. The historical document explicitly attempts to develop topology using definable selectors (T10) and L4 choice functions; L4.2 is stated although its proof is not supplied. For F9 only a closed Euclidean ball is needed, not a general choice function.

This explanation gives a historically faithful local repair, not a defense of the literal invalid implication or a certification of H in ZF. The priority claim can be assessed in ordinary mathematics.

#### Local corrections to F9 and FA

The preceding repair concerns F9's second claim. Do not mistake it for a correction of every sentence in F9. The first claim has the following local repairs (H 933):

- Define `K_c=B(c;r/2) intersect (X-r)` without the extra `+r`. The next equalities in H require this undilated center set. Then X is the union of the sets K_c+r.
- For Y_c=K_c-c+r, the needed dilation inclusion is `Y_c+epsilon subset (1+2epsilon/r) Y_c`. It follows directly ball by ball: for a center z with |z|<r/2, and lambda=1+2epsilon/r, one has `(lambda-1)|z|+r+epsilon <= lambda*r`. Thus B(z;r+epsilon) is contained in B(lambda*z;lambda*r). This is precisely the restricted geometric inclusion intended by FA (proof 927); FA's displayed calculation has mismatched parameters and should not be presumed correct. More generally a ball with center |z|<=R-T and radius R satisfies `B(z;R)+a subset (1+a/T)B(z;R)` for T>0, by the same estimate. This corrects its proof, without adding a geometric method.
- In the volume calculation, scaling by lambda multiplies n-dimensional volume by lambda^n, not lambda. The difference bound for one directed difference becomes `|C| |B(3r/2)| ((1+2epsilon/r)^n-1)` (here |C| is cardinality). The symmetric-difference bound is twice this quantity, tending to zero. On a bounded epsilon interval it is also O(epsilon). The claimed linear coefficient in H is not correct for general n; the required uniform continuity survives.
- In the reverse estimate H chooses a point m at distance epsilon/2 from c toward the center d of a witnessing r-ball in Y. If |c-d|<epsilon/2, use m=d instead. For epsilon<r the resulting ball of radius epsilon/2 remains inside both B(c;epsilon) and B(d;r). This supplies the small omitted case in the drawn-ball argument.
- In the completeness/closedness paragraph, the exterior witness should be `sx`, not `x`, in the assertion that it does not belong to B(sR). For nonempty X outside the class, openness allows |sx|>=sR>R, and this gives the stated positive distance from the bounded class. The r-fat completeness F8 is a separate auxiliary dependency.
- The last sentence of F9 applies FB's inverse to an arbitrary dense sequence in the ambient class, although the inverse exists only on its image. The author's review is complete; he accepted the explicit nonexpansive projection repair below. The ordinary separable-metric-subspace argument is also an alternative in classical mathematics.

These corrections preserve H's method of approximating center sets and estimating uniform continuity. They do not establish that all of F8, FB, FA or the broader fat-set theory has been exhaustively verified; the alternative classical proof below avoids that burden. The required consequence is compactness and equivalence of the relevant geometric and measure pseudometrics on fixed-extent fixed-positive-radius classes, not every stronger auxiliary assertion about them.

#### Repair of the FB inverse-sequence argument and FB itself

Write phi for FB's isometric embedding of P_R^c(r) into P_{R+2r}(r). As characterized in FB (930), its image consists of the members containing the fixed open annulus U = B(R+2r) \\ B[R]. For positive r, U is r-fat: it is the union of the open r-balls with centers on the sphere of radius R+r. Define Q(A)=A union U. This maps the bounded r-fat class into the image, fixes each image point, and is nonexpansive by F7.3. For any dense sequence (A_i) in the bounded class and any image point Y, H(Q(A_i),Y) = H(Q(A_i),Q(Y)) <= H(A_i,Y). Thus (Q(A_i)) is dense in the image, and (phi^{-1}(Q(A_i))) is dense in P_R^c(r). This is the historical construction with a missing intermediate projection supplied; no countable selection of approximating image points is required. The author accepted this repair in November 2026; it is retrospective rather than an authenticated historical intermediate step.

The proof derives H(Y,X)=H(cl Y,X)>=H({d},X) from d in cl Y, invoking F7.1/F7.3. This is invalid for symmetric Hausdorff distance: e.g. X=Y=[0,1], d=0. But it has already established the stronger-than-needed concrete fact B(d;u) intersect X = empty for u>0. Since d in cl Y, H(Y,X)>=dist(d,X)>=u. Replace the displayed inference with this directed-distance estimate. The preceding geometric assertion follows from c=(R+r)x/|x|, d=c+r x/|x|: for z in B[R+r], (z-c) dot x/|x|<=0, whence |z-d|^2>=|z-c|^2+r^2. It is not a consequence of F3.4 alone. The symmetric Hausdorff inequality is false, but the intended closed-image argument survives using exactly the same witness. The H-isometry itself can also be seen directly from the common annulus: for points inside the truncation ball, distance to the removed exterior is at least distance to the common annulus, so distances to X and its truncation agree there; outside the ball both original sets coincide. The original computation with negative radii of balls can thus be avoided.

Minor additional boundary wording at 930: replace “in B(R)” with “in B[R]” in the well-definedness argument, since sphere points are covered by retained r-balls. The final citation to F10 should be F9.1 (bounded case).

#### Alternative classical compactness and continuity proof

For an r-fat open set A, write A=C+r with C=A-r closed. If A is contained in B[R], C is contained in B[R-r]; the hyperspace of nonempty compact subsets of a fixed compact ball is compact in H (Blaschke selection or elementary finite nets). The empty set is isolated and can be treated separately. The map C -> C+r is Hausdorff-nonexpansive. For co-bounded A with A^c contained in B[R], C contains the exterior of B[R+r]; truncate inside B[R+2r] and reattach the identical exterior after taking a subsequential compact limit. Thus the compactness is global in H, not merely local.

For a closed nonempty C, each positive distance level `{x:dist(x,C)=r}`, r>0, has measure zero. The distance function is Lipschitz and has gradient of length one almost everywhere off C where differentiable (move toward a nearest point); on a positive-measure level set its gradient would vanish at almost every density/differentiability point. This contradiction proves the assertion. Accordingly, under convergence of center sets in H, the indicators of C_i+r converge almost everywhere by uniform convergence of the distance functions; dominated convergence on the common bounded region of difference gives N convergence. If two possible r-fat limit neighborhoods have the same closure, they differ at most on their null boundaries. This establishes the fixed-extent H-to-N conclusion using compactness. The reverse direction is even more elementary: a point in one r-fat set at distance at least epsilon from the other belongs to a radius-r ball in the first; that ball contains a smaller ball of radius bounded below by a positive quantity depending on r and epsilon, disjoint from the second. Hence a uniform positive lower bound on N whenever H>=epsilon. No bound on extent is required in this direction.

This is an independent alternative proof of the required F9 consequences by classical compactness and positive-offset continuity, as in P Lemma 9. Related continuity facts appear already in B Lemma 3.1 (consult the original for its exact hypotheses). It is not legitimate to claim that the malformed F9 calculation itself is correct. It is legitimate to replace an incorrect proof of a true auxiliary standard fact by the fact with proof.

For each fixed r>0, the aligned positive offsets and the complements of the aligned erosions lie in these compact classes. Any two subsequential limits have the same call transform (for negative offsets apply the transform to the bounded eroded sets); transform uniqueness gives N distance zero; the fat-set estimate then gives zero geometric pseudodistance. Thus the whole fixed-offset trajectory converges in both appropriate pseudometrics. This verifies the compactness/uniqueness strategy written in H 1072. The original text speaks of a uniquely defined offset representative; in fact two open r-fat sets can share a closure and agree a.e. without being literally equal. No literal uniqueness is required.

H then uses F6 and consistency across radii; it refers to F11 although F10 is the surviving parallel-map assertion. These labels and representative issues can be avoided completely by the inequality

    H(A,B) <= 2r + H(A+r,B+r),

which follows from H(A,A+r)<=r (with empty cases handled separately). Crucially, H itself explicitly writes the corresponding triangle inequality at line 1072 and describes sending r to zero before choosing a late index. Thus using the inequality directly to show the trajectory is Cauchy is a simplification of its existing argument, not a new geometric idea. Bounded closed-set Hausdorff completeness yields C for bounded X. Apply the same argument to complements to obtain the closed complement of an open O, using global Hausdorff completeness also for unbounded closed sets. This last completeness follows directly from uniform convergence of distance functions and compactness of bounded sequences of nearest points in Euclidean space.

For compact initial X, use |X_i+r|-|X_i| <= |X+r|-|X| and volume preservation, then fixed-radius convergence in N and the triangle inequality, sending r down to zero. This gives N convergence to C. H line 1072 contains exactly the three-term estimate, as well as the open-input analogue. P Lemma 10 uses the compact-input case; the open-input case is not needed for the main theorem. This proves the intermediate geometric limits recorded by H as T1 (bounded inputs, compact output, N convergence for compact inputs) and T2 (arbitrary finite-volume inputs, open output, H^c convergence).

## 7. Completing the historical proof: the missing common representative

This is the final gap acknowledged by the author. At the end of line 1072 H explicitly says it has constructed T1 and T2, and announces that it will use the map `X -> union_{F compact subset X} T1(F)` for the remainder of the proof. Line 1076 contains `\ldots`. That is genuine evidence of the intended compact-approximation strategy, but not a written proof of the announced formula. In particular, the union need not itself have precisely the closure and interior required by the theorem. Do not silently identify it with the final representative in P.

Here is the required classical completion, starting from the exact intermediate conclusions stated in H and justified in sections 4–6. Fix a starting index and write A_i(X)=g_i S_{L_i}...S_{L_j}X, initially with g_i in O(n).

**(a) Measure convergence for all finite-volume inputs.** Given epsilon>0, inner regularity gives a compact F subset X with N(X,F)<epsilon. P4's nonexpansiveness gives N(A_i(X),A_i(F))<=N(X,F). The compact trajectory converges in N by H 1072. Hence limsup_{i,k->infinity} N(A_i(X),A_k(X))<=2epsilon. As epsilon was arbitrary, the trajectory is Cauchy in the finite-measure Lebesgue measure algebra, which is complete. Let Z be a measurable representative of its limit. This is the ordinary classical formulation of the compact-approximation step H announces. Completeness can be proved by extracting a subsequence with summable symmetric differences and applying the Borel–Cantelli estimate; it is not a research-level input.

**(b) The geometric sandwich.** The H^c limit T2(X)=O is open. For bounded X the H limit T1(X)=C is compact. For every r>0, sufficiently late A_i(X) contains O-r, and in the bounded case is contained in C+r. Since A_i(X) converges in N to Z, taking r down to zero gives

    |O\Z|=0;
    if X is bounded: O subset C and |Z\C|=0.

These are compatibility conditions between the measure limit and the two geometric limits. They follow from the definitions of H and H^c, not from any additional symmetry property.

**(c) Choose one set realizing all the limits.** This is P Lemma 11 (`l:representative`). It is a general elementary fact about measurable representatives in Euclidean space, independent of the research problem. In the unbounded case let D be a countable dense subset of the closed set O^c and put T=(Z union O)\D. It differs from Z only by a null set, contains O, and has no interior point outside O because every open neighborhood of such a point meets D. Thus int T=O. In the bounded case let E be countable and dense in the relative space int(C)\O, P0 countable and dense in int(C) while avoiding E, and D countable and dense in the boundary of C. These exist by second countability (and removing a countable set leaves points in every nonempty Euclidean open ball). Set

    T = ((Z intersect C) union O union P0 union D)\E.

All changes from Z are null by (b) and countability. The set T is contained in C and dense in C, since P0 and D remain in T; its closure is C. It contains O, and any open ball in C not entirely in O meets E, so int T=O. This proves the desired simultaneous N, H, H^c convergence. Empty C or empty O cause no difficulty. For compact X the earlier N convergence to C itself also proves the additional statement in P Corollary 2.

The lemma is elementary, and the construction uses standard countable-density and regularity facts. No specific earlier publication of the lemma in exactly this wording has been identified; it is better to provide the proof than to call it an established named theorem without a citation. H's explicit last paragraph gives substantial evidence that completing the compact-approximation argument was intended. It does **not** prove that this exact representative lemma, or the same countable modifications, were independently formulated in 2025. The reviewer should classify the step as a routine completion rather than an explicitly historical proof, if satisfied by the argument above.

**(d) Proper rotations.** H states SO(n) in Theorem 1 but begins the analytic construction with O(n) (1041). A final correction is required. For infinitely many positive-dimensional L_i, let k(i) be the last positive-dimensional index at or before i. Choose a reflection s_i with normal in L_{k(i)}. Each fixed tail, for all sufficiently large i, ends in a symmetral with radial sections in that subspace, followed only by identity operations. The symmetral and its reflected image agree in measure and have the same closure and interior. The last assertion is worth checking with arbitrary boundary choices: the open radial cores plus retained zero-radius centers are invariant and dense in the whole symmetral; likewise the exterior radial cores and omitted zero-radius centers give the invariant closure of its complement. In a positive-radius section every selected sphere point is in the closure of the open core and every unselected sphere point is in the closure of the exterior core. Thus the pseudometric equalities follow. If det(g_i)=-1, replace g_i by g_i s_i; otherwise leave it unchanged. This correction works for every input and, eventually, every fixed starting index. If only finitely many positive-dimensional symmetrizations occur, every trajectory is eventually constant and identity rotations suffice. This is the orientation repair in P's final proof. U also uses a reflection repair. The historical source records the necessary symmetry and SO(n) goal, but the explicit determinant adjustment is not found there. It follows from elementary group theory and the already specified sectional geometry, without requiring U's quantitative results.

The full theorem therefore has a reconstruction along H's own route in ordinary classical mathematics. The relevant repairs include more than Lemma 11 alone: the restriction to linear averages, correction of signs and Fourier formula, the local F9 repairs (or the alternative classical compactness proof), direct Brunn–Minkowski proof of the geometric inclusion, and the proper-rotation step. Lemma 11 closes the specifically unfinished final passage. The distinction matters: describing the old text as a finished flawless proof with only one missing line would be misleading, while the presence of these technical defects does not by itself erase the documented substantive proof architecture.

## 8. False or irrelevant assertions: dependency audit

The original project was broader than the convergence-in-shape theorem. A reviewer may encounter false auxiliary statements that look serious if one attempts to validate every sentence as a premise. The right test is whether the result is actually needed, and, if needed, whether its correct restricted form is available without a new essential idea.

| Historical issue | Disposition for the reconstructed theorem |
|---|---|
| General nonlinear mixer fiber lifting (P2/P3) | False in general; replace by the true common-measure lifting for Haar averages, the specific operators in the historical proof. See section 4.2. |
| Strict convexity under a nontransitive action; proof details of T20/T21/G8/P1 | H’s definition of strict inequality already resolves the strictness concern. Retain the historical function-valued energy with local repairs; section 4.1 also gives a scalar alternative. P’s Proposition 4 is simpler. |
| F9 proof errors and obsolete F11 reference | Prefer the historical finite-net substitution and local corrections, including the author-accepted FB projection. A standard compactness proof remains available; use the 2r triangle bound (section 6.4). |
| M3 approximate identity statement, line 642, has no positivity or absolute-norm control on the kernel near the origin | Do not depend on this general formulation; standard Fourier injectivity on L1 suffices (M4.1). A signed kernel may have arbitrarily large cancellation, so the stated conditions alone are inadequate. |
| P4's broader higher-dimensional route depends on unfinished work | Use Brunn–Minkowski on each fiber instead, as described in section 6.1. |
| Historical Lemma 1 (line 762), asserting null boundary after a finite spanning family of subspaces for every finite-measure X | False for general unbounded finite-measure sets. Not used by the repaired proof of Theorem 1. Counterexample below. |
| Theorem 2 (line 765), Auxiliary 1 and the proposed derivation of P4 via them | Not needed once P4's section inequalities are proved directly. No verdict on the full independent validity of these additional statements is claimed. |
| Final ellipsis at 1076 | Real incompleteness, addressed by the compact approximation and representative construction in section 7. |
| Choice-free foundations | Not claimed in P's ordinary classical theorem; replace auxiliary derivations with classical standard facts. A separate foundation-level audit would be needed to certify the original AC-free ambitions. |

### 8.1. Counterexample to the unrestricted historical Lemma 1

This example, developed in the November 2026 reconstruction discussions, illustrates why Lemma 1 should be omitted rather than quietly presumed valid. It is not historical evidence and is not necessary to establish Theorem 1.

In R^3 enumerate the rationals q_k in (0,1). Choose epsilon_k>0 with sum epsilon_k<1/16 and pairwise disjoint closed intervals I_k of length 1/epsilon_k escaping locally finitely to infinity in the z-direction. Let

    X = union_k ([-epsilon_k,epsilon_k]
                 x [q_k-epsilon_k,q_k+epsilon_k] x I_k).

This is a closed unbounded set of volume 4 sum epsilon_k<infinity. First symmetrize along L1=span(e1), leaving the sectional interval measures unchanged; then symmetrize along L2={(x,y,z):x+y=0}. These subspaces span R^3. With the closed-interval first symmetral X is unchanged, and any admissible boundary variations have no effect on the second sectional areas: intersection of a selected first-section endpoint with a plane x+y=t lies in a finite or countable union of lines within that plane and is area zero. The section area in x+y=t is

    A(t) = sqrt(2) sum_k max(2-|t-q_k|/epsilon_k,0).

It is at least 2 sqrt(2) at every q_k, so the second symmetral contains a centered disk of a fixed positive radius rho at a dense set of transverse parameters. On the set K=(0,1)\union_k(q_k-2epsilon_k,q_k+2epsilon_k), which has positive length, A(t)=0. Hence at those parameters every point of the fixed annulus rho/4<|u|<rho/2 in the L2 coordinates is outside the symmetral yet in its closure, since nearby q_k fibers contain the entire annulus. The boundary therefore has positive three-dimensional measure. The result does not depend on the endpoint selections.

There is no need to settle a bounded-input variant of Lemma 1 for the principal convergence theorem. The repaired dependency chain is:

    classical section estimates (Fubini, Brunn–Minkowski)
    + historical P1/P3 (restricted to group averages)
      -> historical call-transform comparison and double-indexed convergence
      -> historical parallel-offset comparison
      -> fixed-radius compactness + transform uniqueness
      -> historical radius-zero geometric limits and compact-input N limit
      -> compact approximation and elementary representative completion
      -> proper rotations.

None of these steps depends on historical Lemma 1, Theorem 2, or Auxiliary 1. Notice in particular that deleting a false assertion is justified by this explicit dependency reconstruction, not merely because the assertion does not appear in the later paper.

### 8.2. Integration foundations and unused H1

H's Lebesgue and Haar integration material (L1–L14 and H1–H2, approximately lines 365–514) is a foundational development intended to supply the machinery in a setting avoiding AC. The author reports this purpose; the text's choice-function terminology and self-contained definitions are consistent with it. Many classical statements are written down without their full proofs. For historical priority of Theorem 1 in ordinary classical mathematics it is unnecessary to rebuild integration theory, or certify this foundational program. Use the standard Lebesgue measure and integral, regularity, almost-everywhere Fubini/Tonelli, the usual L1 measure algebra and normalized Haar probability on compact groups. This does not authorize replacing an essential research argument by a later result solving the problem itself. In particular, the orbit-energy and simultaneous-alignment constructions P1/P3 and their use in the geometry must still be examined.

The following are specific defects or qualifications found in the integration material. The statements' *correct restricted consequences*, rather than the literal entire formulations, are what enter the reconstructed proof. This is not an exhaustive audit of the foundational section.

| H statement | Defect or qualification | Disposition on the main path |
|---|---|---|
| L1 (371 ff.) | Outer measure is called measure for arbitrary sets. Positivity of open sets requires nonempty sets. | Standard outer measure and Lebesgue measure on measurable sets suffice. Only ordinary measure properties and the correct scaling for invertible affine maps are needed. No blanket endorsement of all outer-measure assertions. |
| L2 (386) | General disjoint packing statement is not needed by the reconstructed path. | Omit; use Brunn–Minkowski directly in P4. No claim of falsity is made. |
| L3–L4 (390–400) | L4.1 cannot select a point from the empty set; L4.2 likewise needs a nonempty domain for an ordinary infinite sequence in it. | No arbitrary global choice function is necessary; Euclidean separability, finite nets and ordinary regularity suffice. |
| L5–L7 (402–414) | The ordinary measure theory used is classical; the historical foundational derivations need not be certified. | Use standard measurability, regularity, countable additivity/subadditivity. |
| L8 (416) | No relation at all is imposed between A_i and B_i. As stated it would imply additivity even for repeated identical sets. | Not a premise of the reconstructed argument. Use ordinary additivity on disjoint measurable sets or subadditivity as appropriate. |
| L9 (418–426) | Symmetric-difference distance is a pseudometric; continuity and invariance are used only in standard settings. | Needed classical facts; use the usual measure algebra and orthogonal invariance. |
| L10 (432–434) | Section measurability holds almost everywhere, not necessarily at every point. The author defines section size through outer measure in L1; that can be used even on exceptional fibers. The range may also contain infinity. | Standard Fubini/Tonelli and outer-measure conventions repair the needed statement. Exceptional sections must still be handled in geometric inclusions, as in P, rather than simply discarded for Hausdorff claims. |
| L11 (436–446) | The usual theory of measurable functions suffices. | No need for its foundational construction as a separate theorem. |
| L12 (448–454) | The displayed L1 norm is a seminorm on actual functions; it becomes a norm on a.e. equivalence classes. | Standard L1 convention. When pointwise geometry matters retain actual sets separately, as H and P do. |
| L13 (456–462) | On actual bounded functions the pointwise supremum norm is legitimate. The norm of multiplication on L1 is the essential supremum, not necessarily that pointwise supremum. | The inequality by the pointwise supremum is sufficient where needed; the stronger equality is unnecessary. |
| L14 (464–478) | Affine substitution has reciprocal determinant: the integral over A^{-1}X of f(Ax) is `\|det A\|^{-1}` times the integral over X. Inner integrals in Fubini are defined a.e. and may require an arbitrary value on the exceptional set. Norm one on L1 presupposes a nonzero space. | Use classical change of variables and Fubini. Orthogonal invariance is unchanged by the reciprocal correction. The needed integrations do not require universal pointwise existence of sections. |
| H1–H2 (492–514) | The historical route to Haar averaging via orbit convex hulls is not required to construct Haar measure from scratch; its strongest assertions need not be assumed. | Use normalized Haar probability and the usual invariance, linearity, contractivity, common-measure lifting and orbitwise strict energy separation in the actual compact-group application. |

No new essential research idea is supplied by the above standard integration-theory corrections. This does not claim that the original integration section is entirely true, or that its AC-free program succeeds.

Let K={0,1}, with the discrete topology and the transitive group of order two interchanging the points. Set f(0)=0, f(1)=1 and lambda(x,y)=f(x)-f(y). Then lambda belongs to Delta(K) and f belongs to E_lambda. Applying the inequalities defining E_lambda in both directions forces h(x)-h(y)=f(x)-f(y) for every h in E_lambda. In particular every such h has oscillation 1. H1 would require oscillation at most (1-2q), for q>0. This is impossible. No proof of H1 is present in H. If lambda is nonnegative everywhere (as is the case for a symmetric common modulus), a constant midpoint of the range of f belongs to E_lambda and satisfies the stated conclusion, e.g. with q=1/4. This restricted assertion alone is not a construction of the Haar average.

H1 is not invoked in the historical proof of Theorem 1 or the P1–P3 proofs. H2 is stated but its foundational derivation is absent. Ordinary Haar probability on compact groups, averaged over the action, directly supplies H2 in the classical main path. No proof of H1 is needed. Do not infer that its false statement invalidates H2 or P1.

### 8.3. Provisional dependency map

**This table is a helping guide only, not an authoritative classification, not historical evidence, and not an additional claim that the author asks the reviewer to certify.** It maps the reconstructed main path of Theorem 1, not every literal dependency of H's original proofs. A claim may be unnecessary in its full stated generality but have a useful restricted consequence. If a reviewer finds a misclassification, an omitted dependency, or a flaw in an entry, record the correction, reassess its effect on the actual main path, and continue the review. Do not reject the whole certificate merely because this retrospective table is mistaken. Conversely, a classification as “not needed” is not permission to ignore an actual essential dependency. Independently trace the arguments.

Key: **Core** = recorded research argument to examine; **Classical** = ordinary established result usable without certifying H's derivation; **Restricted** = only specified consequences required; **Off-path** = not needed for the indicated reconstruction; **Repair** = genuine local defect or omission requiring correction. Multiple categories can apply. The table covers blocks and materially relevant propositions, not every individual assertion or proof sentence. A complete formal dependency audit has not been performed.

| H block/claim | Provisional classification and use |
|---|---|
| T1–T8 (100–133) | Classical/Off-path. Ordinary compactness, continuous images, products and closed subsets suffice; the particular relational machinery T2 is not necessary. |
| T9–T15 (157–192) | Classical/Restricted. Equivalence of metrics, compactness, finite nets, completeness and Euclidean compactness are useful; the choice-free selector T10 and all foundational details are not required. T11 is applicable after total boundedness is established, not a justification of the false implication in F9. |
| T16–T21 (205 ff.) | Classical/Restricted. Continuous-function spaces, compact orbit convex hulls and convex energy separation are used in P1. H’s function-valued strict convexity is valid in its own order; use the local repairs in §4.1 or the scalar alternative. |
| G1–G8 (259–335) | Classical/Restricted. Compact isometric group actions, orbit distance, invariant compact convex hull and equicontinuity are relevant to P1/P3. Use correct restricted group facts; do not require all general topology or orbit-identification assertions. |
| L1–L14 (371–478) | Classical/Restricted/Off-path as appropriate. See §8.2 for individual classification and known errors. L8 is not needed; standard integration and measure facts are enough. |
| H1–H2 (492–514) | Classical/Restricted/Off-path. H1 is false in its stated generality and unused; standard Haar averaging supplies H2. See §8.2. |
| F1–F4 (537–573) | Classical/Restricted. Positive offsets, erosion by complement, semigroup properties for same-sign offsets, monotonicity, orthogonal covariance, r-fat representation and their basic geometric consequences. Verify the specific Euclidean forms; no general pseudometric theory is required. |
| F5–F6 (575–579) | Off-path in the simplified radius-zero limit step. H uses consistency of offsets; its own 2r triangle estimate at 1072 suffices directly for Cauchy convergence. No need to validate their full generality. |
| F7 (582–592) | Classical/Restricted. Hausdorff pseudodistance, closure identification, offset nonexpansiveness, orthogonal invariance and the 2r estimate are relevant. Handle empty sets separately. |
| F8 (594) | Classical. Fixed-radius completeness is used in H's local F9 proof; the independent compactness proof in §6.4 can bypass the historical derivation. |
| FA and FB (supporting F9, proof block preceding 933) | Restricted/Repair. FA's needed dilation inequality has a direct elementary repair in §6.4. FB is useful for transferring fixed-radius estimates to co-bounded sets, but the standard proof in §6.4 avoids requiring the whole literal FA/FB derivations. |
| F9 (598–604; proof 933) | Classical/Repair, essential auxiliary role. Fixed-extent positive-offset compactness and uniform H/N equivalence are needed. Prefer the local finite-net and calculation repairs in §6.4, with the independent classical proof as a fallback. |
| F10 (606), obsolete F11 citation at 1072 | Restricted/Repair/Off-path. Positive-offset continuity is standard; the obsolete label and detailed representative consistency step can be bypassed by H's own triangle estimate. |
| M1 (631) | Classical/Restricted; radial rearrangement inequality used for call-transform domination. The particular integral weight and equal-volume fibers matter. |
| M2–M3 (633–642) | Classical/Off-path. Convolution theory is not needed as a self-contained development; M3's signed-kernel approximate-identity assertion is false without extra control (§8). Standard Fourier uniqueness suffices. |
| M4 (644–654) | Classical/Restricted. Fourier injectivity and compactness plus pointwise transform convergence are the needed parts. The historical call-transform identity at 1072 needs its sign/exponential factors corrected; the separating-observable method itself is recorded. The distributional proof in §6.3 is an alternative. |
| P1 (684; proof 967) | Core/Restricted. Compact-group orbit convergence and strictly convex energy argument. Examine the corrected energy separation on the actual spaces and the original function-valued formulation, not just the statement. |
| P2 (687–699) | Restricted/Off-path. Haar averages are contractive orbit-convex linear operators. The strict-mixer iteration theorem is not used in the main convergence proof. The arbitrary nonlinear fiber-lifting assertion is false and **unnecessary in its generality**: common probability-measure averaging is all that is needed. |
| P3 (701–707; proof 973) | Core/Restricted. Finite-family diagonal action, countable dense inputs and all tails, universal aligners. Restrict the lifting to the actual Haar-average operators, using a common averaging measure across fibers. The unrestricted nonlinear-mixer theorem is not needed or claimed repaired in full. |
| P4 (735–749; proof plan 992–1008) | Essential geometric dependency/Restricted/Repair. Section-volume contraction and parallel inclusions are used. Their correct forms follow from Fubini and Brunn–Minkowski on fibers; H records the intended inclusions but does not finish the higher-dimensional proof. No need to speculate whether the author knew a specific theorem. |
| Historical Lemma 1, Theorem 2 (762, 765), Auxiliary 1 | Off-path. Historical Lemma 1 is false in the unrestricted finite-measure form; its counterexample is in §8. The main proof does not use it, Theorem 2, or Auxiliary 1 once P4 is obtained directly. No verdict on the full validity of the latter two. |
| Commented proof 1041–1060 | Core. Call transform, domination by subgroup Haar averages, common correcting rotations, double-indexed convergence. Check the sign correction and the actual recorded inequalities. |
| Commented proof 1064–1072 | Core with classical dependencies/Repair. Offset inequalities, volume monotonicity, compactness/uniqueness, passage to radius zero, compact-input measure convergence and geometric limit maps. H contains the substantive strategy; verify the fixed-radius repairs and Fourier identity. The open-input analogue is unnecessary for the reconstructed main path. |
| End of 1072 and ellipsis 1076; P Lemma 11 | Core strategy recorded, final completion missing. Compact approximation is explicitly announced in H; the precise compatible measurable representative construction is not written down. Section 7 gives an elementary repair; no claim that its precise lemma was recorded historically or that a prior citation in exactly that wording was found. |
| O(n) versus SO(n), H Theorem 1 and 1041 | Repair. A genuine but elementary omission: H's alignment is orthogonal while the theorem requires proper rotations. The sectional reflection invariance already implicit in the geometry allows the determinant correction (§7(d)), with the boundary-choice and tail qualifications checked there. U also uses a reflection correction; the exact correction is not documented historically and should not be credited as explicitly written in H. It is a routine consequence of the recorded symmetry, not a new alignment method. |

For the underlying main-path dependency chain, see §8. For overlap with U, see §§4–5, particularly the historical P1 and P3 arguments. The objective is to assess whether the research content is historically present, not to certify the entire manuscript as a flawless textbook or to replace scrutiny of the recorded core by a checklist.

## 9. Anticipated reviewer objections and appropriate conclusions

**"The 2025 text is unfinished and therefore shows no proof."** Its theorem is explicitly formulated, and lines 967, 973, 1041–1045, 1060, 1068 and 1072 contain extensive arguments for the essential abstract and geometric stages, not just headings or hopes. The final unfinished step should be assessed on its own. The reconstruction in sections 4–7 is an argument that the gap and other defects are standard-mathematics repairs, not an assertion that an incomplete manuscript automatically counts as a proof.

**"The historical proof uses a false lemma."** Check the actual dependency. The unrestricted nonlinear fiber-lifting claim is false, but Haar lifting is true and is exactly the application recorded in H. The geometric estimates are recovered without using the false boundary lemma. F9 is a true fixed-radius result with a flawed proof; the local repairs and an alternative classical proof are given. If any other essential dependency remains unresolved, report it; the guide is not exhaustive certification of the old foundations.

**"Ulivelli's finite-family common-rotation argument is the novel idea later adopted by Korsić."** H 973 provides direct counterevidence to that particular claim: its F2 encodes a finite family with the diagonal group action, and its F3 proceeds to a single sequence for all dense functions and all starting times. The proof is in the authenticated 2025 bytes. The specific stabilizer-based method of U is different and is not used in P. Both works use convex energy/averaging control, but H records its own strict-convexity and nonconvex call-transform version. This is stronger evidence than merely the coincidence of theorem statements.

**"The reflection trick or quadratic energy in P is word-for-word or exactly the same as U."** The available sources justify a finer distinction. The SO(n) target and the needed symmetry are explicit in H, while an actual determinant-correction paragraph is not. The quadratic argument in P is a standard alternative to the strict-convexity method in H. These facts support independent availability of the essential ideas; they cannot establish the exact private origin of every expository choice made in 2026. The additional quantitative ingredients in U are not used by P.

**"The proofs differ, so the historical priority claim fails."** The mathematical claim is that H already contains the substantive solution of the same result, not that P is a byte-exact copy or identical formal derivation. A classical completion following H's strategy suffices to demonstrate its mathematical substance; a new essential lemma or invention would need to be reported separately. It is entirely appropriate for P to simplify or replace faulty auxiliary arguments.

**"The certificate proves first discovery worldwide or absence of all copying."** No. It authenticates a specific prior written document through GitHub. If the mathematical assessment succeeds, it establishes strong evidence that the essential solution and the shared methods were documented before U's public preprint. It cannot date U's private research, exclude any other earlier discovery, prove a subjective state of knowledge, or certify a universal negative about intellectual influence. Neither should it be read as an allegation about U's independence. P acknowledges U and declares AI assistance openly.

**"The newer paper must be accepted as correct merely because a date is authenticated."** No. Cryptographic validation is not mathematical validation. Review both proofs, identify any defect that cannot be repaired by the stated methods, and report it. The original draft was expressly experimental and the retrospective guide is itself subject to review.

## 10. Suggested form of mathematical verdict

The independent reviewer should reach a verdict rather than repeat a prescribed one. Put the short overall assessment first, as required by the root README; use detailed supporting evidence as needed. Assess the actual claim of deliberate substantive proof development and standard repairability, not an asserted complete proof as written. The latter is expressly disclaimed, although genuine omissions remain relevant to deciding whether all essential insights were present. Include at least:

- Which statement(s) of P match the theorem explicitly stated in H, including qualifications on boundary histories, representatives and proper rotations.
- Whether the original compact-group alignment, call-transform domination, offset comparison and geometric-limit stages contain enough detail to support the reconstructed proof. Cite H lines for each conclusion.
- Which repairs are necessary, whether they use standard facts or genuinely new insights, and whether the last unfinished step can be completed by compact approximation and the elementary representative lemma. In particular distinguish the intent evidenced at 1072 from an actual historical proof of Lemma 11.
- Which common methods in P and U are documented in H, and which later methods are not historically documented or not used in P. Consider the specific result references in section 4.3.
- Whether the public Zenodo PDF was actually retrieved and matched to P, whether the official U paper was retrieved, and any remaining uncertainty.

A reasoned favorable finding would support the claim that the core proof and the shared research methods were recorded by the authenticated date, with classical completion needed, rather than that every sentence of the final paper already existed. A qualified, negative or inconclusive finding is equally permissible if justified by the evidence.


## 11. Detailed proof-review record

This ledger consolidates the successive AI-assisted passes of November 2026. It is a working audit of the authenticated source (1081 lines), not a personal attestation by the author, an independent referee report, or a formal verification. It preserves both positive checks and identified errors. The reviewer may correct any entry and continue with the actual mathematical dependencies; the ledger is not an additional claim to certify. The author separately reviewed F9 and accepted the projection repair in §6.4. The original notes and earlier statuses are preserved in the legacy files linked from the root README.

### 11.1. G5.3 (872): infimum over the entire Cauchy sequence

The proof uses f(x)=inf_n d(x,x_n) on the limit orbit O and says a minimizer with f(x)=0 is a limit point of the Cauchy sequence. This is false: it may be just an early term (example O={0,1} under reflection x->1-x, x_1=1, x_n=0 thereafter). Replace f by lim_n d(x,x_n); the limit exists uniformly on O since |d(x,x_n)-d(x,x_m)|<=d(x_n,x_m). Its minimum is lim_n d(O,x_n)=0. This is a genuine proof error but G5.3 is not needed: P1 uses G6 (875), the other completeness direction, whose argument uses a totally bounded union of orbits and a Cauchy subsequence. G5.1/2 are the parts actually invoked in P1/P3. No new group-alignment idea is needed.

### 11.2. Additional local corrections

- T11 (808): the scope should be a supremum, not necessarily a greatest radius for which a single cover member contains the ball; use radius strictly below inf scope (e.g. half) in the final finite subcover. Extract a convergent subsequence explicitly when inf scope is zero. Standard compactness proof.
- T17.2 (825): if each covering ball of radius gamma contains a point of the dense sequence, this only implies a 2 gamma-net. Use covering balls of radius gamma/2 or directly choose a finite prefix that is a gamma-net. Choose all h_i for i<=n. The min-of-cones construction otherwise gives density. T17.3's displayed forward-direction neighborhood has wrong types/variables; use a sup-norm ball around f_x times a neighborhood on which f_x varies by <epsilon/2.
- T20.2 (834): choose representatives in E_lambda intersect B[L] (the bounded family under consideration), not merely E_lambda. T20.3 (838/839) sums three epsilon/3 terms, not two. T20.5 (839): R_x must be defined using lambda(y,x), or a symmetric majorant, because f_j(m_j)-f_j(x_i)<=lambda(m_j,x_i). The displayed use of -lambda(x_i,m_j) is not justified; replace by the correct upper bound. This is a local orientation correction to the actual finite-cover positive-cone argument used in T21, P1 and the double-indexed proof. T21 (853) invokes T20.4 for the uniform lower bound; the intended reference is T20.5.
- P1 (967): the phrase assuming nonconvergence should explicitly mean nonconvergence modulo G, so the two cluster points are chosen in different orbits. Strictness under nontransitive actions is already correct in H’s order (section 4.1). In the actual argument phi is function-valued (Haar average of tau composed with f), not a scalar composition as in T20.4; equicontinuity follows directly: for Lambda=max(vee(G f_0)(x,y),vee(G f_0)(y,x)), Lambda is G-invariant, and |phi(f_i)(x)-phi(f_i)(y)|<=Lambda(x,y) by tau's Lip:1 property and Haar averaging. Hence differences have common symmetric modulus 2Lambda. This supplies the specific cited step without changing P1's energy. The original two-cluster-point/critical-pair/positive-cone contradiction can be preserved on the relevant sphere or finite-copy spaces. No new defect in P3's F1/F2/F3 diagonal construction was identified beyond the already documented common-measure/nonlinear lifting restriction.
- G8 (891): replace the final equality ||x-y||=d(O,G)+epsilon by <= (or strict <), as chosen. Convex-hull approximation argument unchanged.
- F5/F6 (909–915): the closure inclusion F(a) subset cl(F(a)-a+a) follows by F5: F(a)=F(a-s)+s is s-fat for all 0<s<a. Apply T8 to the compact-ball intersections, not the possibly unbounded center sets themselves. Both points can be stated explicitly. F6 not needed in the simpler radius-zero Cauchy argument already in §6.4. F7/F8 (918/921): handle empty sets/extended Hausdorff infinite component separately; where H<=epsilon_i only implies closed offset containment, use arbitrary positive slack and let it tend to zero. F8 uses T8 on closed intersections within compact balls. F7.6 uses translation invariance F7.4 and union inequality F7.3 (references shifted).
- M1 (947): in the last line, shifting w by w(0) requires adding, not subtracting, w(0)|Y| and w(0)|X|; the equal volumes cancel either way. For nondecreasing radial costs the superlevel set can be empty, all space or either boundary convention; spheres are null. Needed case continuous bounded cost on bounded sections. M3 false signed-kernel generality already documented; Gaussian use is nonnegative, where proof works with correct absolute values. M4.1 (956) |hat f(0)| need not equal ||f||_1 for signed/complex f; norm one is attained on any nonzero nonnegative f. M4.2 dummy variable in pairing and Gaussian phase/normalization typos; classical Fourier uniqueness available. M4.3 orders complex Fourier values a,b as if real. Use disjoint complex disks of radius |a-b|/3 around distinct values, or real projection along b-a; same contradiction, no new idea. M4.4 missing argument xi on both sides. These are auxiliary Fourier facts, not the research mechanism.
- Theorem 1 (1041): aligners are from P3, not P2; on Euclidean product metric Lip constant for E_{v,h} is at most sqrt(R^2+1), not R, or simply R+1; adjust subsequent Lipschitz constants consistently. 1045 invariance calculation should retain E_{v,h} after the change of variables, not E_{gv,h}; §5 notes the dummy-variable mistakes. Invariance of symmetral needed only a.e.
- Theorem 1 (1060): j>=i1>=i2 implies f_{j,i1}<=f_{j,i2}, so differences in positive-cone estimate must be reversed (already §5). The local T20.5 argument works directly with corrected signs and uniform moduli. 1068: strict tail-volume bound |X\B(R-r)|<|B(-r)| for r<0 and use P4 one-sided contraction against an invariant ball; already §6.2. The monotone volume sequence can include zero or its upper bound. 1072: correct Fourier formula (see §6.3), use F10 rather than obsolete F11; negative offset r<0 must use positive radius -r in co-bounded complement fat class. Fixed-radius limits need only be unique modulo H,N; already §6.4. Treat eventual empty trajectory separately (P does). The final compatibility gap and proper-rotation omission already explicitly covered.
- Minor foundational/unused wording: T2 (780s) the bi-total relation can have additional edges; need not be bijective on the restricted rectangle. T5 needs ambient compactness; T12 empty bad-pair set can be handled separately. L1 positivity requires nonempty open set (already in §8.2). L8 unrelated families, M3 signed kernels, etc. already catalogued. Do not assert exhaustive ZF foundations audit.

### 11.3. Further auxiliary statement qualifications

- T1 and the compactness definition (100,111): `U in X` should be `U subset X`, and 'covers K' should read 'covers A'. Standard intended definitions.
- T13 (810): choose the uniform-continuity radius with strict output inequality (or use r/2), to justify the open r-ball cover; the argument is otherwise correct.
- T16 (822): open U is a subset of R, not an element of R; norm/isometry is only relevant if the function spaces are equipped with a suitable sup norm. The quotient continuity argument itself is correct.
- G1 (856): closedness of the projection is T6, not T7. G3–G6 references to the orbit-distance formula and offset identities should be checked by content rather than numbering. G5.3 additionally asserts literal uniqueness of the limit in a pseudometric space, where uniqueness only holds modulo distance zero. The G5.3 repair in §11.1–11.2 remains sufficient.
- F3 (903): replace the stray +r by +b in the positive-offset composition, and `B(x;r) in X+r` by containment. The reverse equality for Euclidean negative-radius continuity follows by taking complements of the positive-radius equality. F5–F8 use the compactness of Euclidean closed balls, not arbitrary pseudometric spaces. The fat-set part of H concerns Euclidean sets, as its definitions at 525–529 indicate. Treat infinite Hausdorff distance in F7.5 as a separate case, with an infimum of the empty set equal to infinity.
- L4.2 as well as L4.1 requires a nonempty input if a sequence indexed by positive integers is meant. F9's ball is nonempty in the relevant R>=r case. L14's integral has norm 0 rather than 1 on a null domain. L10's sectional-volume function may take +infinity. These statements have no supplied proofs and none of their stronger literal formulations is required.
- M2 (950): associativity's fixed-x absolute-integrability assertion is only true for almost every x. The full three-variable absolute integral is bounded by the product of the three L1 norms, by Tonelli; Fubini then gives the claimed equality in L1. In the Young inequality calculation the intermediate expression should be the convolution |f|*|g|, not the pointwise product. Dummy variable y should be x in the first Fubini conclusion. Classical convolution on equivalence classes suffices; the main proof only uses Fourier uniqueness and not this self-contained convolution derivation.
- M4.5 (956): symmetry is understood a.e. in L1, as follows from injectivity on equivalence classes. On literal measurable representatives the converse can fail by changing a function on a singleton. Unneeded for the main theorem, though relevant to the separate radial-limit question.

### 11.4. Obsolete one-dimensional P4 argument (998–1008)

The old proof plan is not a finished proof. At 1000 the strict comparison obtained by scaling sectional volumes fails where the volumes vanish or are infinite (the exceptional set of infinite sections may be null but cannot be ignored for literal set claims). The classical completed-Fubini repair already in §6.1 suffices for preservation of volume and contraction. At 1006 the interval [a,b] does not necessarily contain all of X: its length is |X intersect [a,b]|+2(r-epsilon), not |X|+2(r-epsilon). The intended lower bound can be preserved by adding the measure of X outside that interval, which is also in X+r. Choose c in a nonempty X; each half-interval has accumulated complement measure less than r and hence lies in X+r. For the erosion argument the two cumulative-volume levels should be r-epsilon and |X|-r+epsilon, not r-epsilon and r+epsilon. Bound the measure of (X-r) by the measure of X between the corresponding quantile points, not necessarily by the length of that interval. If |X|=2r the conclusion is zero measure, not necessarily emptiness. These are repairs to the obsolete one-dimensional derivation, which need not be used at all: Brunn–Minkowski gives the needed fiber inequalities in all dimensions. The higher-dimensional plan at 1007–1008 remains explicitly incomplete. No claim that the old plan proves P4 is made.

### 11.5. Proof coverage ledger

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
| T11, 807 | Local: scope supremum, subsequence, smaller covering radius; documented in §11.1–11.2. No other error found in the three implications when completeness is interpreted modulo pseudometric zero. |
| T12, 819 | Local: handle empty bad-pair set; otherwise compactness gives positive minimum distance. |
| T13, 810 | Local: strict radius qualification above; otherwise no error found. |
| T14, 813 | Clean: closed bounded Euclidean sets and closed bricks; uses corrected T11. |
| T15, 816 | Clean for nonempty compact domain. Empty-domain extremum convention needed (throughout T15/T17); no impact on actual sphere/group applications. |
| T16, 822 | Local wording above; quotient factorization proof checked. |
| T17, 825 | Local: finite-net radius and typed evaluation neighborhood from §11.1–11.2. The Banach and extrema claims are asserted as trivial; standard direct verification uses uniform limits and sup norm. The remaining scalar composition argument has no error found. |
| T18, 828 | Clean: quotient by diagonal, evaluation-zero closed kernel. |
| T19, 831 | Clean for nonempty compact R; continuous maximum via slicing. Empty R not used. |
| T20, 834–839 | Local: bounded family, three summands, orientation in positive-cone argument as previously recorded. Fourth claim uses subadditive modulus of uniform continuity, with A+B=0 handled trivially. After these changes no other error found in the finite-cover, pointwise-to-uniform, modulus or cone arguments. |
| T21, 842–853 | Local: cite T20.5; empty/separation-vacuous case when epsilon>=diam R; compactness of gap family. Checked weight bounds: \|I\|>=1/m, \|K\|>=1-rho, and \|I\|/(\|I\|+\|K\|) lies in [1/m,rho]. The weighted convex decomposition and uniform separation then follow. No additional error found in this argument. |
| G1–G2, 856–863 | Local reference G1; homeomorphism followed by projection, restriction of action both valid. |
| G3–G4, 866–869 | Clean: orbit-distance triangle inequality and pullback pseudometric; compactness separates disjoint metric orbits. |
| G5, 872 | Local in claim 3 (infimum vs limit), pseudometric uniqueness qualification. Claim 1, both directions of claim 2 and claim 4 checked; no additional error found apart from reference/notation slips. |
| G6, 875 | Clean: union of orbits totally bounded, extract Cauchy subsequence in original metric, then use orbit-Cauchy property. |
| G7, 878 | Clean: orbit slicing plus isometric triangle estimate. |
| G8, 891 | Local: final approximation equality should be inequality (§11.1–11.2); nested invariant convex hull and convex-hull Hausdorff estimate checked. |
| G9, 894 | Clean: singleton convex hull and closed singleton. |
| L1–L14, 371–478 | Absent: no written proofs in proof section. Classical statements and defects catalogued in §8.2. Not a verification of foundational derivations. L2–L4's full choice-free construction, L5–L7's foundational consequences and L1's full outer-measure claims remain deferred as foundations, not needed for ordinary classical proof. |
| H1, 492 | Absent / Restricted: explicit counterexample in §8.2; no dependency on H1. |
| H2, 497–513 | Absent: standard action averaging supplies the stated properties on nonempty compact spaces. No historical Haar construction to certify. |
| F1–F2, 897–900 | Clean: distance definition, union/intersection, closure/interior invariance, with standard empty-set convention. |
| F3, 903 | Local typos and Euclidean negative-limit equality clarification above. Remaining monotonicity, composition and isometry assertions checked. |
| F4, 906 | Clean: equivalence of ball union, offset representation and erosion-dilation identity. |
| F5, 909–912 | Local: compact-ball intersections explicitly; Euclidean scope. No other error found. |
| F6, 915 | Local: justify r-fatness closure step by F5, apply compact intersection to bounded intersections; no other error found in the resulting center construction. |
| F7, 918 | Local: extended distance cases, citation numbers and zero radius. Remaining triangle, closure and union inequalities checked. |
| F8, 921 | Local: closed containment or positive slack at epsilon_i, compact-ball intersections. The decreasing union-tail center construction works after these corrections. |
| FA, 927 | Local: replace T+R with T+r and use \|x\|<=R-T in the triangle inequality. Then r\|x\|+T(R+r)<=r(R-T)+T(R+r)=(T+r)R. Apply the result to every contributing ball. |
| FB, 930 | Local: previous isometry and closed-image repair, boundary wording above. Does not require its long offset algebra. |
| F9, 933 | Local / author review completed: finite-net substitution, volume exponent, K_c, reverse estimate and completeness typo; inverse sequence issue repaired by the author-accepted Q projection in §6.4. All three claims reviewed in their Euclidean ordinary-mathematics form, not all choice-free background derivations. |
| F10, 935 | Clean with domain parameters: F7.6 and positive offsets preserve r-fatness and the stated bounds. The proof is terse, but the missing details are direct. F7.6 is the more precise reference for continuity. |
| M1, 947 | Local: sign of constant and superlevel conventions; layer-cake radial rearrangement checked for needed finite-volume bounded-fiber case. |
| M2, 950 | Local: a.e. associativity, convolution symbol and dummy variable above. Classical statement valid in L1. |
| M3, 953 | Restricted: false signed-kernel assertion; nonnegative approximate identity case suffices and the corrected standard proof works. |
| M4, 956 | Local: norm attainment, Gaussian formula, complex separation, dummy variables, a.e. symmetry. Standard Fourier injectivity may be cited; no new main-path issue found. |
| P1, 967 | Local: see §4.1; original strict-convexity interpretation is valid. The actual argument is recoverable with prior local fixes. |
| P2, 970 | Restricted: composition, Haar contraction and strict-mixer iteration argument checked given P1 and H2; arbitrary nonlinear fiber-lifting claim false, its continuity proof alone does not establish orbit-convexity. Strict-mixer iteration is off-path. |
| P3, 973 | Restricted: as §4.2; checked F1/F2/F3 for Haar averaging and contractivity. |
| P4, 992–1008 | Incomplete: commented proof plans, extra errors at 1000/1006, higher-dimensional completion absent. Direct classical repairs in §6.1. |
| P4, 1022–1038 | Deferred as obsolete alternate sketches; main-path P4 obtained directly. The old contraction inequality is written in the wrong direction at 1035; the correct direction is the one stated at 738. |
| Historical Lemma 1, 762 | False in stated generality; counterexample in §8. No written proof found. Off-path. |
| Historical Theorem 2, 765 | Absent / Deferred: no completed proof; not used for reconstructed Theorem 1. |
| Commented Auxiliary 1, 768 | Absent / Deferred: obsolete statement, no completed proof; off-path. |
| Theorem 1, 1041–1045 | Local: aligner reference, call-transform modulus, rotation dummy variable and a.e. symmetry. Sectional radial domination verified using M1 and ordinary integration; no further error found in this pass. |
| Theorem 1, 1049–1055 | Obsolete paragraph explicitly marked unnecessary; fiberwise Haar convergence already addressed by P3. |
| Theorem 1, 1060 | Local: reverse signs of the nonnegative differences, use T20.5 with uniform symmetric modulus and subsequent common-operator averaging of the differences. Rechecked the nested comparisons and final triangle inequality after correction. |
| Theorem 1, 1064–1068 | Local: strict tail bound and positive radius -r, corrected P4 inclusions, endpoint volumes may vanish. The volume-difference and Cauchy-triangle estimates are otherwise valid, conditional on P4 and ordinary Fubini. |
| Theorem 1, 1072 | Local / Incomplete: Fourier formula, fat-class parameters, representative uniqueness and radius-zero limits, compact-input measure convergence. The displayed 2r triangle argument and compact-input 3epsilon argument work with corrected fixed-radius limits and volume continuity. End of this paragraph announces but does not finish the compatible-representative construction; Lemma 11 and proper-rotation corrections remain genuine omissions already explained. |
| Theorem 1, 1076 | Incomplete: ellipsis, not a proof. |

### 11.6. Scope and remaining review

The active topology, group, fat-set, miscellaneous and core alignment proof blocks have individual ledger entries. The reviewed passes found no new substantial gap in the reconstructed main path, conditional on the documented repairs. This is not a claim of exhaustive verification. In particular, the foundational L1–L7 derivations (and unproved L/H assertions), obsolete P4 alternatives at 1022–1038, unproved Theorem 2 and commented Auxiliary 1 have not been certified; they are not necessary for the ordinary classical reconstruction. Some auxiliary assertions are false as stated, as catalogued above. The historical final compatibility gap and SO(n) adjustment remain genuine omissions, not historically completed arguments. The accepted F9 repair supersedes the earlier pending-review status; the strict-order clarification supersedes the earlier concern about P1 under nontransitive actions. The published Propositions 4 and 5 need no change on that account. A reviewer should still examine the reconstructed main proof, the standard repairs and any genuinely unresolved dependencies, not merely count ledger entries.
