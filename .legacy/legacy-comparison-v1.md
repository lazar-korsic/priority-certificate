# Retrospective mathematical comparison and reconstruction

**Supporting argument for the historical-priority claim, prepared with AI assistance in November 2026.** This is not a historical document, a neutral referee report, or a formal proof certificate. Its purpose is to make a skeptical independent review easier, including by identifying genuine mistakes. The reviewer should test the arguments below against the source files. The claim is substantive prior development, not verbatim identity of the proofs.

## 1. Sources and precise question

* **H**: `../github-date-certificate/manuscript.tex`, the historical source authenticated by the GitHub-signed commit. All H line numbers below refer to this exact file (one-based). The last part of the proof exists in TeX comments; use `nl -ba manuscript.tex` or read the raw file. Do not use only its compiled PDF. The similarly named working files used in later editing are not the authenticated object.
* **P**: `published-paper.tex`, the author-supplied source of *Convergence of sequences of subspace symmetrizations up to rotations*, Lazar Korsić, dated 20 November 2026. Public record: https://zenodo.org/records/24390591; DOI: https://doi.org/10.5281/zenodo.24390591. Verify the public version independently; the Zenodo record was inaccessible to the preparer of this guide. P theorem and lemma numbers below follow the shared counter in the supplied source; TeX labels are given where useful.
* **U**: Jacopo Ulivelli, *Iterated Steiner symmetrization of convex bodies always converges in shape*, arXiv:2611.21167v1, 16 November 2026, https://arxiv.org/abs/2611.21167v1. Sections 2 and 3 are particularly relevant. The arXiv abstract record and a searchable full-text PDF mirror at https://borowiecki.dev/pdf/2611.21167 were accessible during preparation; the official PDF could not be retrieved, and the mirror's extracted footer had an inconsistent identifier. Check the official v1 against the section and result references below rather than treating the mirror as authoritative.
* **B**: G. Bianchi, A. Burchard, P. Gronchi and A. Volčič, *Convergence in shape of Steiner symmetrizations*, Indiana Univ. Math. J. 61 (2012), 1695–1710, https://arxiv.org/abs/1206.2041, DOI 10.1512/iumj.2012.61.5087. See Open Problem 6.2 and, for relevant parallel-body continuity, Lemma 3.1.

There are two distinct mathematical questions:

1. Does H already record the substantive solution of the same theorem as P, with the remaining gaps repairable by established mathematics and routine completion of the recorded strategy?
2. Insofar as P and U share methods, are those essential methods already documented in H? Distinguish common high-level ideas, concrete arguments, standard auxiliary facts and techniques specific to U. Do not require identical wording or proof order. Conversely, do not infer the historical presence of an argument just because it appears in P.

The date certificate authenticates H, not the contents of this guide. A later reconstruction, even if correct, does not establish that the author wrote down every step in 2025. In particular, the final ellipsis in H is real. The most defensible claim to test is that H contains the essential proof architecture and its main mathematical arguments, with a standard-theorem-level repair and elementary completions, not that H is a complete publishable manuscript without gaps.

## 2. What the historical manuscript actually claims

H, lines 735–765, defines centered section symmetrization P4, the subgroup Sigma_L of O(n) fixing L-perp pointwise, the complement-Hausdorff pseudometric H^c, and Theorem 1. The statement at line 759 is unusually specific: for every sequence of linear subspaces L_i, one sequence g_i in SO(n) works for **every** starting index j, with pointwise convergence of g_i S_{L_i} ... S_{L_j} in symmetric-difference measure N, in H^c, and, for bounded inputs, in ordinary Hausdorff distance H. The domain M is the finite-measure measurable sets. This is not merely a conjecture of existence for individual convex inputs.

P Theorem 1 (`t:main`) and Corollary 2 (`c:compact`) make these quantifiers explicit, including independently chosen boundary selections at each step, a common measurable representative of the limits, and a compact Hausdorff representative for bounded inputs. P explicitly uses outer volume on exceptional fibers and permits a nonempty null fiber to be replaced by the empty set or its center. H defines outer measure at L1 (line 371), uses sectional measure in L10 (line 432), and allows arbitrary choices of symmetral in P4. Its conventions are less explicit about zero and infinite radii and repeat applications. The theorem in H and its proof do not use the regularity of the initial set beyond measurability and finite volume, except for the stated boundedness condition. Check the boundary-choice conventions as part of the repair; do not assume literal equality of arbitrary boundary representatives.

U Theorem 1.1 addresses convex bodies under Steiner symmetrization, with common proper rotations and the extra conclusion of square-summable successive increments. U's extensions include other convex symmetrizations and nonconvex compact sets under Minkowski symmetrization. Neither square-summability nor these Minkowski extensions are claimed in P. Conversely, the general measurable-set and complement-Hausdorff conclusions in H and P are not the main theorem of U. Here the relevant common result is convergence in shape under arbitrary Steiner directions with input-independent correcting rotations.

### Why H is much longer and harder to read

The author reports that the original project sought to avoid the axiom of choice (AC) and to develop the required mathematics from foundational definitions and numbered elementary statements, rather than simply cite standard results. This is consistent with the text itself: T10 uses a definable subsequence selector (line 163), L4 uses explicit choice functions (line 393), P3's proof at line 973 constructs uniquely specified predicates F1, F2, F3 and a deterministic diagonal sequence. H develops its own topology, group actions, measure theory, Haar averages, fat-set geometry and Fourier theory before reaching Theorem 1. P's concluding declaration of AI assistance explicitly records the replacement of some original choice-avoiding constructions by standard results.

The reader need not verify an entire alternative foundations textbook to assess the theorem in ordinary classical mathematics. Replace a faulty or unnecessarily elaborate proof of a standard fact by the standard fact, *after* checking that it is true with the needed hypotheses. This is different from replacing a missing essential research insight. The present claim does not include a certified proof in ZF or a claim that every foundational assertion in H is true.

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

A short classical repair/verification on the spaces needed for the geometric theorem is as follows. Take K to be the unit sphere, or finitely many copies of the sphere, with G=O(n) and an invariant full-support probability nu (surface probability on each sphere, positive mass on each copy). The orbit Gf_0 is compact in sup norm. Its closed convex hull E is compact: a finite epsilon-net for the orbit yields an epsilon-approximation of its convex hull by a compact finite-dimensional polytope. It is G-invariant and contains every iterate. Use the very same strictly convex tau specified in H, and set J(f)=integral tau(f) dnu. This is G-invariant and continuous. The Bregman expression

    B(u,v) = integral [tau(u)-tau(v)-tau'(v)(u-v)] dnu

is positive for distinct continuous functions u,v by strict convexity and full support. By compactness, its minimum over pairs u,v in E at sup distance at least epsilon is a positive number c_epsilon, unless no such pairs exist. For h a convex combination of orbit points g_s f, the weighted sum of B(g_s f,h) equals J(f)-J(h), since the linear terms cancel. Thus if d^G(f,h) >= epsilon, this energy drop is at least c_epsilon; the result extends to closed convex combinations (or use epsilon/2 for approximants). Since f_j belongs to the closed convex hull of G f_i for j>=i, J(f_i) decreases and its late drops tend to zero. The orbit distance between late terms therefore tends to zero. Compactness supplies the orbit limit.

This is an ordinary strict-convexity argument based on precisely H's stated energy, nested orbit hulls and compactness. It works for the actual spaces of interest without invoking any result of U. The more general P Proposition 4 uses finitely many evaluation points averaged over G to handle compact K for which a full-support measure on K may not exist. H's literal strict pointwise inequality for Haar averaging on *every* orbit need not be strict at each point when the action is not transitive. The cone interpretation (nonnegative and nonzero at some point), or the scalar argument above, avoids this issue; it is not necessary to assert the correctness of every detail of T21. For the full abstract proposition, check P's finite-evaluation argument separately.

### 4.2. The historical simultaneous-alignment theorem (P3)

This is particularly important evidence of prior work. H does not simply align each sequence with rotations depending on its initial function. P3 states the common alignment for every starting index and every function; its proof is already written at line 973, before the commented geometric proof. It contains the following explicit constructions:

1. F1: extract an unrotated limit f_c of a single averaged trajectory, then choose the first member of a fixed dense sequence in G whose action approximates the orbit distance to f_c within 1/n. P1 supplies convergence of the orbit distance to zero.
2. F2: encode a finite family of functions as one function on K times a finite discrete set, and apply F1 on this space, with the **diagonal** action of G. One group element must align all the coordinates simultaneously.
3. F3: enumerate pairs of dense input functions and starting indices; for each finite prefix move all starting times forward to a common time rho_m. The finite-family aligners yield a collection of limit functions lambda(k,m). For fixed k these lie in a single compact orbit. The construction of nested subsequences s^n and diagonal c_i makes the limit functions compatible as m increases. The thresholds gamma_n and blockwise use of g^{c_n} yield one sequence g_t aligning every enumerated pair. Nonexpansiveness then extends convergence to every initial function. These are not steps guessed from the later paper: the predicates, enumeration, limits and blockwise construction appear in H itself.

There is a genuine scope error to address. H's P2 includes arbitrary continuous nonlinear mixers with pointwise membership in an orbit convex hull and asserts that lifting such mixers to additional fibers still gives an orbit-convex mixer. The assertion need not hold: the mixing weights can depend on the fiber. On a two-point space with the group exchanging the points, let a mixer send a function f to `(1-t(f))f + t(f)sf`, with t a continuous scalar depending on f. Choose two nonconstant fibers with distinct sums for which t is 0 and 1 respectively. The lifted output would have to use one common convex coefficient for both fibers, which is impossible. The action in this example is continuous and isometric, so the 'solid' hypothesis does not remove the problem. This counterexample addresses general continuous mixers, not the narrower statement for Haar averages.

The repair is to restrict the construction to the linear averages that H actually uses in its Theorem 1 proof (line 1041): P_i f = integral g f d lambda_i(g), with a common probability measure lambda_i on the group; specifically lambda_i is Haar probability on Sigma_{L_i}. Acting on a finite family then produces the integral of the diagonal orbit with the same lambda_i in every coordinate, so the needed convex-hull property holds immediately. P3's finite-family and countable diagonal construction works for these operators. On an additional compact factor F, e.g. the threshold interval, the fiber map y -> f_y in C(K) is continuous in the uniform norm and has compact image. A finite epsilon-net of that image, together with nonexpansiveness, turns convergence on each fiber into uniform convergence on K times F. There is no need to prove the invalid assertion for all nonlinear mixers. H explicitly uses Haar averaging and fiber lifting for its intended application.

P Proposition 5 gives a shorter diagonal construction with the same key quantifiers: select a common unrotated subsequence for all enumerated pairs, use P1 on finite diagonal tuples, choose increasing finite-prefix thresholds, and extend by density and compactness of the family of fibers. The proof differs in details, but H's F1/F2/F3 already contain the decisive architecture. In particular, alignment simultaneously for all inputs is not a new idea introduced by the later publication.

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

For an r-fat open set A, write A=C+r with C=A-r closed. If A is contained in B[R], C is contained in B[R-r]; the hyperspace of nonempty compact subsets of a fixed compact ball is compact in H (Blaschke selection or elementary finite nets). The empty set is isolated and can be treated separately. The map C -> C+r is Hausdorff-nonexpansive. For co-bounded A with A^c contained in B[R], C contains the exterior of B[R+r]; truncate inside B[R+2r] and reattach the identical exterior after taking a subsequential compact limit. Thus the compactness is global in H, not merely local.

For a closed nonempty C, each positive distance level `{x:dist(x,C)=r}`, r>0, has measure zero. The distance function is Lipschitz and has gradient of length one almost everywhere off C where differentiable (move toward a nearest point); on a positive-measure level set its gradient would vanish at almost every density/differentiability point. This contradiction proves the assertion. Accordingly, under convergence of center sets in H, the indicators of C_i+r converge almost everywhere by uniform convergence of the distance functions; dominated convergence on the common bounded region of difference gives N convergence. If two possible r-fat limit neighborhoods have the same closure, they differ at most on their null boundaries. This establishes the fixed-extent H-to-N conclusion using compactness. The reverse direction is even more elementary: a point in one r-fat set at distance at least epsilon from the other belongs to a radius-r ball in the first; that ball contains a smaller ball of radius bounded below by a positive quantity depending on r and epsilon, disjoint from the second. Hence a uniform positive lower bound on N whenever H>=epsilon. No bound on extent is required in this direction.

This is the replacement of F9 by classical compactness and positive-offset continuity as in P Lemma 9. Related continuity facts appear already in B Lemma 3.1 (consult the original for its exact hypotheses). It is not legitimate to claim that the malformed F9 calculation itself is correct. It is legitimate to replace an incorrect proof of a true auxiliary standard fact by the fact with proof.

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

The full theorem therefore has a reconstruction along H's own route in ordinary classical mathematics. The relevant repairs include more than Lemma 11 alone: the restriction to linear averages, correction of signs and Fourier formula, standard compactness replacement for F9, direct Brunn–Minkowski proof of the geometric inclusion, and the proper-rotation step. Lemma 11 closes the specifically unfinished final passage. The distinction matters: describing the old text as a finished flawless proof with only one missing line would be misleading, while the presence of these technical defects does not by itself erase the documented substantive proof architecture.

## 8. False or irrelevant assertions: dependency audit

The original project was broader than the convergence-in-shape theorem. A reviewer may encounter false auxiliary statements that look serious if one attempts to validate every sentence as a premise. The right test is whether the result is actually needed, and, if needed, whether its correct restricted form is available without a new essential idea.

| Historical issue | Disposition for the reconstructed theorem |
|---|---|
| General nonlinear mixer fiber lifting (P2/P3) | False in general; replace by the true common-measure lifting for Haar averages, the specific operators in the historical proof. See section 4.2. |
| Strict pointwise convexity under a nontransitive action; proof details of T20/T21/G8/P1 | The needed strict-convexity separation on compact families is true; section 4.1 proves it in the actual spaces. P's Proposition 4 has a general finite-evaluation argument. No blanket endorsement of all auxiliary topology is needed. |
| F9 proof errors and obsolete F11 reference | Replace by standard fixed-radius compactness and measure continuity, and the already stated 2r triangle bound (section 6.4). |
| M3 approximate identity statement, line 642, has no positivity or absolute-norm control on the kernel near the origin | Do not depend on this general formulation; standard Fourier injectivity on L1 suffices (M4.1). A signed kernel may have arbitrarily large cancellation, so the stated conditions alone are inadequate. |
| P4's broader higher-dimensional route depends on unfinished work | Use Brunn–Minkowski on each fiber instead, as described in section 6.1. |
| Historical Lemma 1 (line 762), asserting null boundary after a finite spanning family of subspaces for every finite-measure X | False for general unbounded finite-measure sets. Not used by the repaired proof of Theorem 1. Counterexample below. |
| Theorem 2 (line 765), Auxiliary 1 and the proposed derivation of P4 via them | Not needed once P4's section inequalities are proved directly. No verdict on the full independent validity of these additional statements is claimed. |
| Final ellipsis at 1076 | Real incompleteness, addressed by the compact approximation and representative construction in section 7. |
| Choice-free foundations | Not claimed in P's ordinary classical theorem; replace auxiliary derivations with classical standard facts. A separate foundation-level audit would be needed to certify the original AC-free ambitions. |

### Counterexample to the unrestricted historical Lemma 1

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

## 9. Anticipated reviewer objections and appropriate conclusions

**"The 2025 text is unfinished and therefore shows no proof."** Its theorem is explicitly formulated, and lines 967, 973, 1041–1045, 1060, 1068 and 1072 contain extensive arguments for the essential abstract and geometric stages, not just headings or hopes. The final unfinished step should be assessed on its own. The reconstruction in sections 4–7 is an argument that the gap and other defects are standard-mathematics repairs, not an assertion that an incomplete manuscript automatically counts as a proof.

**"The historical proof uses a false lemma."** Check the actual dependency. The unrestricted nonlinear fiber-lifting claim is false, but Haar lifting is true and is exactly the application recorded in H. The geometric estimates are recovered without using the false boundary lemma. F9 is a true fixed-radius result with a flawed proof, and its valid replacement is given. If any other essential dependency remains unresolved, report it; the guide is not exhaustive certification of the old foundations.

**"Ulivelli's finite-family common-rotation argument is the novel idea later adopted by Korsić."** H 973 provides direct counterevidence to that particular claim: its F2 encodes a finite family with the diagonal group action, and its F3 proceeds to a single sequence for all dense functions and all starting times. The proof is in the authenticated 2025 bytes. The specific stabilizer-based method of U is different and is not used in P. Both works use convex energy/averaging control, but H records its own strict-convexity and nonconvex call-transform version. This is stronger evidence than merely the coincidence of theorem statements.

**"The reflection trick or quadratic energy in P is word-for-word or exactly the same as U."** The available sources justify a finer distinction. The SO(n) target and the needed symmetry are explicit in H, while an actual determinant-correction paragraph is not. The quadratic argument in P is a standard alternative to the strict-convexity method in H. These facts support independent availability of the essential ideas; they cannot establish the exact private origin of every expository choice made in 2026. The additional quantitative ingredients in U are not used by P.

**"The proofs differ, so the historical priority claim fails."** The mathematical claim is that H already contains the substantive solution of the same result, not that P is a byte-exact copy or identical formal derivation. A classical completion following H's strategy suffices to demonstrate its mathematical substance; a new essential lemma or invention would need to be reported separately. It is entirely appropriate for P to simplify or replace faulty auxiliary arguments.

**"The certificate proves first discovery worldwide or absence of all copying."** No. It authenticates a specific prior written document through GitHub. If the mathematical assessment succeeds, it establishes strong evidence that the essential solution and the shared methods were documented before U's public preprint. It cannot date U's private research, exclude any other earlier discovery, prove a subjective state of knowledge, or certify a universal negative about intellectual influence. Neither should it be read as an allegation about U's independence. P acknowledges U and declares AI assistance openly.

**"The newer paper must be accepted as correct merely because a date is authenticated."** No. Cryptographic validation is not mathematical validation. Review both proofs, identify any defect that cannot be repaired by the stated methods, and report it. The original draft was expressly experimental and the retrospective guide is itself subject to review.

## 10. Suggested form of mathematical verdict

The independent reviewer should reach a verdict rather than repeat a prescribed one. Include at least:

- Which statement(s) of P match the theorem explicitly stated in H, including qualifications on boundary histories, representatives and proper rotations.
- Whether the original compact-group alignment, call-transform domination, offset comparison and geometric-limit stages contain enough detail to support the reconstructed proof. Cite H lines for each conclusion.
- Which repairs are necessary, whether they use standard facts or genuinely new insights, and whether the last unfinished step can be completed by compact approximation and the elementary representative lemma. In particular distinguish the intent evidenced at 1072 from an actual historical proof of Lemma 11.
- Which common methods in P and U are documented in H, and which later methods are not historically documented or not used in P. Consider the specific result references in section 4.3.
- Whether the public Zenodo PDF was actually retrieved and matched to P, whether the official U paper was retrieved, and any remaining uncertainty.

A reasoned favorable finding would support the claim that the core proof and the shared research methods were recorded by the authenticated date, with classical completion needed, rather than that every sentence of the final paper already existed. A qualified, negative or inconclusive finding is equally permissible if justified by the evidence.
