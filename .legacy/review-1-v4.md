# **Independent verification of priority certificate v4**

**Certificate:** `priority-certificate-v4.tar.gz`\
**Author:** Lazar Korsić\
**Subject:** *Convergence of sequences of subspace symmetrizations up to rotations*

## **1. Cryptographic verification and historical date**

**Verdict: Established**

I successfully verified the historical manuscript against the GitHub-signed Git commit, using public signing keys obtained independently from [GitHub's official signing-key endpoint](https://github.com/web-flow.gpg?utm_source=chatgpt.com).&#x20;

[image](https://www.google.com/s2/favicons?domain=https://github.com\&sz=32)

GitHub



The verification establishes the following:

| Property                 | Verified result |
| ------------------------ | --------------- |
| OpenPGP signature        | Valid           |
| Signature date           | 2 March 2025    |
| Signature time           | 11:09:51 UTC    |
| Recorded author account  | `donaastor`     |
| Recorded account ID      | `45340801`      |
| Manuscript hash          | Exact match     |
| Verification exit status | 0               |

### **Verified cryptographic identifiers**

**Commit**

```
6be1ce28e7e6f004019e8465b372599c7f953acf
```

**Tree**

```
6a4d4e4b4e8dce48b3377bd460b61164bd048c41
```

**Manuscript blob**

```
9044214c60fa0edf1c7216ec2f3c161c813f2372
```

**GitHub signing-key fingerprint**

```
968479A1AFF927E37D1A566BB5690EEEBB952194
```

All four independently computed or verified identifiers match the certificate's claims.

### **Reproduction and execution**

I inspected `verify.sh` before executing it. The original execution encountered a DNS restriction in the shell environment. I resolved this by retrieving GitHub's public keys through independent web access and replacing only the key-retrieval command in a temporary copy of the script.

The resulting execution produced:

```
Account name:     donaastor
Account ID:       45340801
Submission date:  Mar 02 2025
Verification passed.
```

I also independently reconstructed the Git objects and executed `git verify-commit --raw`, obtaining both `GOODSIG` and `VALIDSIG` from GnuPG.

The authenticated tree contains `obesity.tex`, whose Git blob hash exactly matches the supplied `manuscript.tex`.

**Conclusion:** Under the ordinary trust assumptions of GitHub's signing infrastructure and Git's object hashing, the exact historical manuscript—including its LaTeX comments—is authenticated as content signed on 2 March 2025.

This is substantially stronger evidence than an editable Git commit date or a filesystem timestamp. It is not, however, a timestamp independent of GitHub itself, nor does it establish when the author first privately developed the mathematics.

## **2. Attribution to Lazar Korsić**

**Verdict: Not yet independently established**

I independently accessed the following public GitHub resources:

| Evidence                                                                                        | Finding                                                     |
| ----------------------------------------------------------------------------------------------- | ----------------------------------------------------------- |
| [donaastor profile](https://github.com/donaastor?utm_source=chatgpt.com)                        | Account exists.                                             |
| [Lazar Korsić organization](https://github.com/lazar-korsic?utm_source=chatgpt.com)             | Real-name research organization exists.                     |
| [Research repository](https://github.com/lazar-korsic/research?utm_source=chatgpt.com)          | Public mathematical research repository exists.             |
| [Repository activity](https://github.com/lazar-korsic/research/activity?utm_source=chatgpt.com) | Page accessible, but activity records were not retrievable. |
| [GitHub user API](https://api.github.com/users/donaastor?utm_source=chatgpt.com)                | Retrieval blocked.                                          |

The public organization identifies itself as Lazar Korsić's mathematical research organization, but its membership is not publicly displayed. I could not independently retrieve the contribution records that would establish the connection between the two accounts.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://github.com\&sz=32)

GitHub+3



This is an evidentiary limitation, **not a contradiction of the author's attribution claim**.

A public commit by `donaastor` in the research organization, an accessible activity record, or a fresh signed public statement linking the account to the author would strengthen this part of the certificate.

Even that would establish public attribution rather than necessarily proving legal identity or continuous personal control of the account since March 2025.

## **3. Mathematical substance and independence**

**Verdict: Supported with qualifications**

The authenticated manuscript contains substantially more than a statement of the desired theorem or a preliminary research proposal. It contains the central mathematical constructions, an extensive proof strategy, and actual arguments implementing that strategy.

For the following comparison, I use:

- **H:** Authenticated historical `manuscript.tex`, dated 2 March 2025.
- **P:** Supplied `published-paper.tex`, dated 20 November 2026.
- **U:** Ulivelli's independently retrieved arXiv preprint, dated 16 November 2026.

I successfully retrieved U's official full-text PDF and confirmed its version and publication date.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://arxiv.org\&sz=32)

arXiv+1



I could not retrieve P's public Zenodo record through its record URL, DOI or API. Consequently, my comparison with P concerns the supplied source, whose correspondence to the public publication remains independently unverified.

### **3.1. Historical presence of the main theorem**

H, line 759, explicitly states the convergence theorem with the following quantifiers and conclusions:

- Arbitrary sequences of linear subspaces.
- A common sequence of proper rotations.
- Independence of those rotations from the starting set and starting index.
- Convergence in symmetric-difference measure.
- Convergence in complement-Hausdorff distance.
- Ordinary Hausdorff convergence for bounded inputs.

These are the principal conclusions of P's Theorem 1.

The mathematical overlap is therefore precise and substantial, rather than merely thematic.

### **3.2. Historical presence of the essential proof**

I located the following constructions directly in the authenticated source.

| Mathematical construction                   | Historical source         | Finding                                              |
| ------------------------------------------- | ------------------------- | ---------------------------------------------------- |
| Compact-group orbit convergence             | P1, lines 684 and 967     | Explicit argument                                    |
| Simultaneous alignment of multiple inputs   | P3, lines 701–707 and 973 | Explicit argument                                    |
| Universal alignment across starting indices | Line 973                  | Explicit diagonal construction                       |
| Separating integral observable              | Line 1041                 | Explicit construction                                |
| Domination by Haar averaging                | Line 1045                 | Explicit argument                                    |
| Convergence of dominated trajectories       | Line 1060                 | Explicit argument requiring corrections              |
| Parallel-set convergence                    | Line 1068                 | Explicit argument conditional on geometric estimates |
| Fourier identification of limits            | Line 1072                 | Explicit argument requiring corrections              |
| Compact-input measure convergence           | Line 1072                 | Explicit argument                                    |
| General measurable representative           | Lines 1072–1076           | Announced but unfinished                             |

The evidence is particularly strong for the following four mathematical components.

**A. Compact-group orbit convergence**

H's P1 establishes the general mechanism

\\[ f\_{i+1}\in\overline{\operatorname{conv}(Gf_i)} \\]

leading to convergence modulo the compact group \\(G\\).

The argument at line 967 uses an invariant strictly convex energy, constructed using Haar averaging, to rule out persistent separation between successive orbits.

This is a substantive mathematical idea. Its classical validity can be independently justified by compactness of the closed convex hull of the initial orbit and an invariant strictly convex functional separating points within that compact family.

The later quadratic-energy formulation simplifies the argument but does not replace its central mechanism.

**B. Simultaneous alignment**

H's line 973 contains a detailed construction that progresses from individual trajectories to finite families and then to a countable dense family of functions and starting indices.

The strategy is:

**Convergence modulo a compact group**

Historical P1

**Simultaneous finite-family alignment**

Diagonal group action on a product space

**Countable diagonal construction**

Dense functions and all starting indices

**Common sequence of aligning transformations**

Historical P3

There is a genuine defect in the generality of H's nonlinear mixer formulation: independently acting on different fibers does not necessarily preserve membership in a common orbit convex hull.

However, the application uses linear Haar averages, for which the same averaging measure acts on every coordinate. The required restricted result is valid, and the historical finite-family and diagonal strategy remains applicable.

**C. The nonconvex-set observable**

One of the strongest pieces of historical evidence is the explicit definition at line 1041:

\\[ f_X(v,h)=\int_X(\langle v,x\rangle-h)^+\\,dx. \\]

H then establishes its rotational equivariance and the key domination inequality

\\[ f\_{S_LX}\leq P\_{\Sigma_L}f_X, \\]

where \\(P\_{\Sigma_L}\\) denotes subgroup averaging.

The inequality follows from the minimization of radial nondecreasing costs by centered balls of prescribed volume, together with Fubini's theorem and group invariance.

This observable and its connection to section symmetrization are already present in H. They are not merely retrospective suggestions supplied in the 2026 comparison.

**D. Convergence beyond convex bodies**

Lines 1060–1072 record the successive steps needed to recover geometric convergence:

1. Compare actual observable trajectories with averaged trajectories.
2. Establish convergence using common group alignment.
3. Extend convergence to positive and negative parallel sets.
4. Recover geometric limits using Fourier uniqueness and compactness.
5. Pass to radius zero and establish measure convergence for compact inputs.

In particular, the double-indexed comparison in line 1060 is mathematically substantive. Its principal estimate can be justified independently.

Writing \\(a_i\\) for the actual observable and \\(P_i\\) for the averaging operators, define

\\[ a\_{j,i}=P_j\cdots P\_{i+1}a_i. \\]

Positivity gives

\\[ 0\leq a_j\leq a\_{j,i}. \\]

For an invariant full-support probability measure, the integral of their difference equals the decrease in the corresponding observable integral between times \\(i\\) and \\(j\\). Those integrals form a bounded monotone sequence.

Uniform equicontinuity and compactness consequently force the comparison error to become uniformly small. This validates the essential historical convergence strategy after correcting its sign errors.

## **4. Genuine gaps and their significance**

The historical manuscript is not a complete, error-free proof. The following deficiencies materially affect how its priority claim should be expressed.

| Deficiency                                      | Assessment                                                                                       |
| ----------------------------------------------- | ------------------------------------------------------------------------------------------------ |
| Overgeneralized nonlinear mixer assertion       | False in general; restriction to Haar averages repairs the application.                          |
| Higher-dimensional P4 parallel-set inequalities | Historical derivation incomplete; classical Brunn–Minkowski supplies the required result.        |
| Sign errors at line 1060                        | Correctable without changing the proof mechanism.                                                |
| F9 compactness argument                         | Contains errors; classical compactness of fixed-radius parallel sets supplies the needed result. |
| Fourier identity at line 1072                   | Incorrect as written; standard Fourier uniqueness or distributional differentiation repairs it.  |
| Common measurable limit representative          | Genuine unfinished proof step.                                                                   |
| Passage from \\(O(n)\\) to \\(SO(n)\\)          | Required correction not explicitly completed historically.                                       |

### **4.1. The Brunn–Minkowski repair**

H already identifies the parallel-set inequalities required by the proof:

\\[ (S_LX)+r\subseteq S_L(X+r) \\]

and

\\[ S_L(X-r)\subseteq(S_LX)-r. \\]

Its attempted higher-dimensional derivation is unfinished.

Nevertheless, the missing argument can be obtained directly from the classical Brunn–Minkowski inequality. For a \\(d\\)-dimensional section \\(E\\) of volume \\(\omega_d\rho^d\\),

\\[ |E+B_s|^{1/d} \geq |E|^{1/d}+|B_s|^{1/d}, \\]

so

\\[ |E+B_s|\geq\omega_d(\rho+s)^d. \\]

Applying this estimate fiberwise provides precisely the radius comparison needed for the historical parallel-set inequalities.

**Assessment:** This is a legitimate standard-theorem repair of an explicitly identified historical dependency. It does not require Ulivelli's convergence machinery.

### **4.2. The unfinished final compatibility argument**

H ends its principal proof with an announced construction followed by an ellipsis at line 1076.

This is a genuine omission. The historical source cannot be credited with having explicitly proved P's Lemma 11.

The completion is nevertheless elementary. If \\(Z\\) is the measure-limit representative, \\(O\\) the open interior representative and \\(C\\) the compact closure representative, the convergence estimates imply

\\[ |O\setminus Z|=0,\qquad |Z\setminus C|=0,\qquad O\subseteq C. \\]

Adding and removing suitable countable dense subsets then produces a measurable set \\(T\\) satisfying

\\[ N(T,Z)=0,\qquad \operatorname{int}T=O,\qquad \overline T=C. \\]

I checked the construction in P's Lemma 11. It supplies the necessary compatibility without introducing another convergence theorem.

**Assessment:** A genuine missing step, but a routine completion of the documented mathematical strategy rather than a missing central research idea.

### **4.3. Proper rotations**

H states its theorem using \\(SO(n)\\), while its analytical construction initially uses \\(O(n)\\).

The distinction can be resolved using reflection symmetry of the symmetral. When an aligning orthogonal transformation has determinant \\(-1\\), composition with a reflection preserving the symmetral's relevant geometric and measure representatives changes the determinant to \\(+1\\) without affecting the convergence.

This correction is elementary and follows from the existing sectional symmetry.

### **4.4. Unnecessary historical assertions**

The historical manuscript also contains broader auxiliary assertions and unfinished foundational work.

These include the unrestricted mixer theory, the separate historical Lemma 1 concerning boundary measure, and the proposed route through Theorem 2.

The reconstructed proof of Theorem 1 does not require their unrestricted validity. I therefore distinguish them from defects in the necessary proof dependencies.

I have not certified the manuscript's broader attempt to develop the mathematics without the axiom of choice.

## **5. Comparison with Ulivelli's actual preprint**

**Verdict: Substantial shared methods demonstrably predate Ulivelli's publication**

I verified the official arXiv version of Ulivelli's *Iterated Steiner symmetrization of convex bodies always converges in shape*, submitted on 16 November 2026.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://arxiv.org\&sz=32)

arXiv



I examined the arguments in Sections 2 and 3, including Lemma 2.3, Theorem 3.2, Lemma 3.4 and Proposition 3.5.

| Method                               | Korsić, March 2025              | Ulivelli, November 2026    |
| ------------------------------------ | ------------------------------- | -------------------------- |
| Compact-group orbit distance         | P1 and G-series                 | Section 2                  |
| Invariant energy decrease            | Strictly convex Haar energy     | Quadratic \\(L^2\\) energy |
| Observable dominated by averaging    | Integral call transform         | Support function           |
| Simultaneous finite-family alignment | Diagonal group action           | Lemma 3.4                  |
| Input-independent alignment          | Countable diagonal construction | Proposition 3.5            |
| Square-summable rotation increments  | Not established                 | Theorem 3.2                |

Ulivelli's proof uses support functions and a quantitative squared-distance estimate. His simultaneous alignment argument additionally uses stabilizers and the descending-chain property of compact Lie groups.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://arxiv.org\&sz=32)

arXiv+2



The historical Korsić manuscript instead uses an integral observable capable of distinguishing nonconvex measurable sets, together with parallel-set geometry and Fourier uniqueness.

### **Scope of the two results**

**Korsić's historical theorem**

2 March 2025

Common aligning rotations

General finite-measure inputs

Arbitrary subspace dimensions

Three convergence pseudometrics

No square-summability conclusion

Historical proof requires repairs and completion.

**Ulivelli's main theorem**

16 November 2026

Common aligning rotations

Convex bodies

Steiner symmetrization

Hausdorff convergence

Square-summable rotation increments

Includes additional results and extensions.

The papers are neither mathematically identical nor unrelated.

The central shared ideas—compact-group alignment, invariant energy decrease, domination by group averaging and simultaneous alignment—are all demonstrably present in the authenticated historical source.

I did not identify an essential research idea imported from Ulivelli's preprint that is necessary to complete Korsić's historical proof along its existing route.

This does not diminish Ulivelli's distinct quantitative contributions.

## **6. Chronological evidence**

1. **2 March 2025, 11:09:51 UTC**

   GitHub signs the historical Korsić manuscript, containing the main theorem and its substantial proof development.

   Cryptographically verified
2. **16 November 2026**

   Ulivelli submits arXiv:2611.21167v1.

   Independently verified
3. **20 November 2026**

   Date of the supplied later Korsić paper.

   Bundled source inspected; public record unverified
4. **26 November 2026**

   Independent verification of certificate v4.

## **7. Summary of verdicts**

| Certificate claim                                    | Verdict                       |
| ---------------------------------------------------- | ----------------------------- |
| Authenticity of the historical manuscript            | Established                   |
| GitHub signature date of 2 March 2025                | Established                   |
| Recorded GitHub account and ID                       | Established                   |
| Public attribution of the account to Lazar Korsić    | Not established independently |
| Historical presence of the main theorem              | Established                   |
| Historical presence of essential proof methods       | Established                   |
| Completeness of the original proof as written        | Contradicted                  |
| Repairability using classical mathematics            | Supported with qualifications |
| Substantive independence from Ulivelli's publication | Supported with qualifications |
| Supplied later source matches the Zenodo publication | Not established independently |

## **8. Remaining verification requirements**

Two external evidentiary limitations could be addressed by supplying:

- A screenshot or accessible public commit record showing `donaastor`'s association with the `lazar-korsic` research organization.
- The actual PDF downloaded from Zenodo record `24390591`.

My mathematical review was a substantive examination of the main proof path, not an exhaustive line-by-line audit of every historical auxiliary proof. I adopted ordinary classical mathematics, including established compactness, integration and Fourier results, rather than requiring validation of the manuscript's choice-free foundations. The retrospective comparison was used as a review aid, not as independent historical evidence.

## **Final assessment**

**The certificate provides strong, credible evidence of substantive mathematical prior development.** The historical manuscript, its recorded account and its signature date of 2 March 2025 are cryptographically verified. Public attribution of that account to Lazar Korsić remains independently unresolved. The authenticated manuscript explicitly contains the main convergence theorem and its essential proof architecture, including the principal methods subsequently shared with Ulivelli's November 2026 publication. Although the historical proof contains genuine gaps and errors, its central argument appears recoverable through classical results and elementary completions, without requiring a new essential insight from Ulivelli. Subject to the unresolved identity attribution, Zenodo verification and limitations of a non-formal mathematical review, I consider the certificate's central claim of substantial prior development and independence from the later publication well supported.
