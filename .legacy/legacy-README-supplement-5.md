# README supplement 5 — historical P1 strict convexity and its implications

This append-only supplement records the finding discussed in supplement 3, §1, and the subsequent comparison with Propositions 4 and 5 of the published paper. It clarifies the assessment in `mathematical-certificate/comparison.md`, §§4.1–4.2 and the defect table. Line numbers refer to the authenticated historical `github-date-certificate/manuscript.tex`. These are retrospective AI-assisted review notes, not additional historical evidence. The earlier scalar-energy reconstruction remains a valid alternative; no historical or published source is changed.

## 1. The original function-valued strict convexity is valid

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

The historical proof of P1 can therefore retain its own energy, critical-pair construction and summation contradiction. Keep the previously recorded local repairs: select cluster points in distinct orbits when assuming nonconvergence modulo G; justify the common modulus of the Haar-averaged functions directly; correct the T20.5 inequality orientation and T21 reference; and use G8.3 for continuity of the closed orbit convex hull. See the audit notes for supplement 2 and supplement 3 for those details. This finding does not assert that the original written proof is error-free or that all choice-free foundations have been established.

The scalar Bregman-energy argument in comparison §4.1 is an alternative classical reconstruction, not a necessary replacement for a false strict-convexity assertion. The defect table's reference to strict pointwise convexity under nontransitive actions should be read subject to this clarification. The manuscript's own definition already resolves that particular concern.

## 2. Consequences for P2 and P3

The correct interpretation also supports P2's third claim (line 970), about iterating a strict mixer. Its use of T21 and the inequality Phi(mu h)<Phi(h) is legitimate under the historical definition of strict mixer. This part is not required for the main geometric application.

It does not repair the separate nonlinear fiber-lifting assertion. For a two-point space K with the group interchanging the points, consider

    mu(a,b) = (max(a,b), min(a,b)).

This is a continuous 1-Lipschitz mixer in the supremum norm, and each output is a member of the input orbit. Take two fibers f1=(1,0), f2=(0,1). Independently mixing them gives ((1,0),(1,0)). But the closed convex hull of the simultaneous diagonal orbit consists exactly of

    ((t,1-t),(1-t,t)),  0 <= t <= 1.

The independently mixed pair does not belong to it. Hence even nonexpansiveness does not rescue the arbitrary nonlinear lifting assertion. The counterexample invalidates the lifting step in P2/P3, not necessarily the general simultaneous-alignment conclusion by itself.

This false generalization is unnecessary for Theorem 1. The actual operators are Haar averages, using the same probability measure on every fiber; averaging a diagonal orbit then gives an element of its closed convex hull. The historical P3 (line 973) retains its finite-family and countable diagonal construction under this restriction. Its extra compact-factor extension can be justified using a finite net in the compact family of fibers and contractivity, as in comparison §4.2. The previously documented bookkeeping corrections remain applicable.

## 3. Implications for the published paper

The published Propositions 4 and 5 need no change on account of this finding. Proposition 4 is a cleaner classical proof of orbit-convex convergence. It uses a finite set of evaluation points for each separation scale and a Haar-invariant quadratic form Q. For h in the closed convex hull of Gf, the quadratic variance identity gives

    Q(f) - Q(h) >= min_{g in G} Q(gf-h).

The finite evaluation construction gives a uniform positive lower bound on the right whenever f,h are in the compact orbit-convex family and their orbit distance is at least the prescribed positive scale. Monotonicity and convergence of the scalar energies imply the orbit-Cauchy property directly. This avoids the more elaborate T20–T21 machinery, the two-cluster-point contradiction, critical pairs and summation of function-valued gaps in historical P1.

Published Proposition 5 is likewise simpler: it uses one common unrotated diagonal subsequence, alignment of finite tuples by Proposition 4, and increasing finite-prefix thresholds. It states the common-measure hypothesis explicitly and avoids the false arbitrary nonlinear lifting. The central simultaneous-alignment architecture was already present in P3, even though the published implementation is more concise.

## 4. Assessment for the priority certificate

The positive finding changes the retrospective assessment of the historical argument, not the recommended exposition in the published paper. The historical P1 function-valued strict-convexity mechanism is valid in this respect as originally formulated; the quadratic method is a simplification, rather than a necessary replacement for an invalid strict-convexity method. The independent nonlinear lifting defect remains, with the same restricted repair. This strengthens the evidence of prior compact-group convergence machinery without asserting that the historical manuscript had no errors. Independent reviewers should verify the argument and the remaining local repairs themselves.
