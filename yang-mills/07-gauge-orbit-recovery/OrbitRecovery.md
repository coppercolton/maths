# Conditional orbit recovery: what separate cut data miss

Finite conditional-information diagnostics, not Wilson constructions or a continuum Yang–Mills estimate. In the physical application the near/far sigma algebras must come from matched boundary orbit data on the same periodic regulator; ordinary probability norms do not replace the matched reflection Hilbert norm.

## 1. All pairwise laws match, but the combined cut can recover almost everything

Give (Z,L,R)∈{±1}³ weight a if Z=LR and b otherwise, with a,b>0, then normalize by 4(a+b). Every pairwise marginal is the independent fair pair, for **all** a,b. The conditional means given L alone or R alone are zero and both one-cut prediction errors are one. Yet

    E[Z | L,R]=(a−b)/(a+b) LR,
    E Var(Z | L,R)=4ab/(a+b)².

At a=b both cuts jointly give no information about Z. Giving a=4A+1,b=1 makes their residual loss strictly less than 1/A for every integer A≥1, while leaving all pairwise distributions exactly unchanged and assigning positive mass to every microstate. This exhibits information not present in any measured pair marginal. It does not impose conditional independence of L,R given Z. OrbitRecovery.lean checks exact normalized-numerator identities and quantitative full-support examples.

## 2. Even conditional independence and the entire cut-pair law do not orient recovery

For a fair full-orbit bit Z choose L and R independently conditional on Z, with signed response coefficients A/D and B/D, where |A|,|B|<D. The unnormalized mass is

    (D+A Z L)(D+B Z R),

with total 8D². The full joint law of the cuts depends only on AB/D²:

    P(L=x,R=y) = (1+(AB/D²)xy)/4.

But on the full-orbit probe f=Z the squared prediction norms are (A/D)² and (B/D)². Swap A and B. Cut conditional independence persists and the entire cut-pair law is unchanged, but the direction of relative prediction reverses. For n≥2 take D=n+1 and (A,B)=(n,1) or (1,n): both models have positive mass on every state, while the ratios of squared norms are n² versus 1/n². Matched replicas conditional on the full orbit Z have zero difference for f=Z in both models, because that is precisely the orbit-only channel. Thus seam-free resampling and conditional independence supply no estimate of the missed sector by themselves. CutDirection.lean checks the common marginals, posterior numerators, and full-support reversal family.

## 3. Exact comparison target and one sufficient repair

Write P_N and P_F for orthogonal conditional expectation onto the centered near and far cut subspaces, and U for the **allowed** probe space. An all-probe form inequality

    ‖P_N v‖²≤q ‖P_F v‖² for every v∈U

holds if and only if P_N|_U factors as L P_F|_U for a bounded operator L of norm at most √q on the closure of {P_F v:v∈U}. For the forward direction, define L(P_F v)=P_N v: first the inequality kills kernel directions, then it bounds the induced map and extends it by completion. The converse is immediate. This explains why a tiny per-probe norm or a cutoff-dependent almost-null denominator cannot be discarded without checking the quotient. If U is all centered L² and the near cut has any nonzero centered observable, strict q<1 is impossible: test that observable, whose near norm is full while the far norm can only decrease. A successful comparison must use transported, matched probes and their physical normalization, not every arbitrary function.

An operational sufficient route is to bound both

    ρ = ‖P_N restricted to centered far observables‖,
    ‖P_N(I−P_F)v‖ ≤ η‖P_F v‖   for all allowed v.

Then ‖P_N v‖≤(ρ+η)‖P_F v‖. Exact Markov garbling of the probe through far before near sets η=0. Conditional independence of the two cuts **given the full orbit** is a different, opposite ordering; section 2 has it but can fail the resampling error badly. In its bad orientation (A,B)=(n,1), ρ=n/(n+1)² while the ratio of prediction norms equals n. On the tested orbit probe the relative error is exactly n[1−1/(n+1)²]. The physical scale target requires a strictly favorable common ρ+η on the appropriate filtered probes, not unweighted cutoff marginal estimates. No such Wilson bounds are obtained here.

## Reproduce

Run `bash verify-orbit.sh /path/to/lean` with Lean 4.8.0. The files import only the bundled Lean library. The log lists standard axioms only and no admitted proofs. The abstract Hilbert factorization, Markov interpretation and Wilson matching are analytic, not theorem statements in these Lean modules.
