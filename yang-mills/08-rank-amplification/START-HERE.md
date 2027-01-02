# Pass 8 — Rank amplification and gauge-neutral replica obstruction

**Research note (January 2, 2027). No Yang–Mills mass-gap proof, no claimed novelty priority.** This pass applies the [Langlands-derived mathematical proof methods skill](../../skills/mathematical-proof-methods/SKILL.md) to a genuinely different analytic setting. In particular, the *no_quarter* positivity-amplification strategy and high-rank parameter-window mechanism motivate looking for a shrinking penalty while keeping a fixed signal. The results below isolate why the simplest proposed transfer fails at every replica count, and state what a nontrivial replacement would have to prove.

## 1. The actual endpoint

Use the existing [momentum-window criterion](../03-layered-proof-search/MomentumCriterion.md): in a reconstructed positive-energy Lorentz-covariant vacuum phase, for a nonzero spatial momentum patch with radial infimum r, choose fixed physical h>0 and threshold E*>r. On a dense matched physical core of vectors u in the patch define

`D(u)=exp(-h E*) ||u||² - <u,exp(-hH)u>.`

A strict uniform nonnegative defect D on that core would exclude the offending energy band and imply a positive mass gap via the earlier conditional argument. Neither existence of the appropriate continuum limit nor D≥0 is proved by this note. The same neutral-mode difficulty remains for the crossed variance criteria of [pass 7](../07-gauge-orbit-recovery/START-HERE.md).

## 2. Exact theorem: shared-boundary stacking preserves the neutral component

For any probability measure µ, let B be a sub-sigma-algebra describing the common boundary. Let f∈L²(µ) be globally centered, possibly complex-valued. Construct m replicas F_i of f, each with marginal µ, conditionally independent and identically distributed given B. In the finite Wilson regulator this construction is defined via regular conditional distributions on the gauge-orbit space of a complete spatial separator. For gauge-invariant functions, the conditional means are gauge invariant. This is a resampling construction, not the physical transfer matrix.

Set

`b=E[f|B], C_B=E|b|², A_B=E|f-b|², v=A_B+C_B.`

By writing F_i=b+e_i and using conditional independence and E[e_i|B]=0, obtain

- E[conj(F_i) F_i] = A_B+C_B.
- E[conj(F_i) F_j] = C_B for i≠j.
- Thus the replica Gram matrix equals A_B I_m + C_B J_m, with J_m the all-ones matrix.

For arbitrary complex weights w_i,

`E|sum_i w_i F_i|² = A_B sum_i |w_i|² + C_B |sum_i w_i|².`

If sum_i w_i=1, Cauchy–Schwarz implies sum_i |w_i|²≥1/m. Therefore the optimal normalized linear combination is the uniform average, with

`V_m(B)=E|mean_i F_i|² = C_B + A_B/m = (1-1/m)C_B + v/m.`

Increasing m removes independent conditional noise only. The shared gauge-neutral boundary component C_B is unchanged. If f is measurable on the separator itself, A_B=0 and V_m(B)=v at **every** rank.

This last statement applies directly to the nonzero-momentum gauge-invariant plaquette Fourier mode identified in [pass 7's single-separator audit](../07-gauge-orbit-recovery/SingleSeparatorAudit.md). It survives shared-orbit redraw, and now we know the survival is exact for arbitrarily many replicas, including optimally weighted linear combinations. No statement about the physical long-time transfer follows.

## 3. Two-cut amplification cannot repair the sign

For a different separator C, construct another m-copy conditional i.i.d. family with the same single-copy f marginal. The same variance v appears. Hence

`V_m(B)-V_m(C)=(1-1/m)(C_B-C_C).`

For every m≥2, the sign is identical to the original conditional-mean variance difference. The m→∞ limit simply exposes that same difference, with no gain in sign. This addresses independent stacking of each cut; it is **not** an identity for pass 7's true joint crossed-cut measure, which may include nontrivial correlations or different marginal normalizations. Those hypotheses must be checked before applying it.

Also, conditioning on both complete cuts yields B∨C. Conditional expectation is orthogonal projection onto the corresponding L² subspace, so

`C_(B∨C) ≥ max(C_B,C_C).`

Adding more shared information cannot reduce this residual. A more elaborate common separator is not automatically a more effective mixing mechanism.

## 4. Why a negative cross term created by centering is insufficient

Define G_i=F_i−mean_j F_j. Its Gram matrix is

`A_B (I_m − J_m/m).`

The diagonal is A_B(1−1/m), and each off-diagonal is −A_B/m. For A_B>0 the normalized off-diagonal correlation is exactly −1/(m−1). The negative cross terms saturate the elementary positivity constraint along the all-ones direction (the sum of G_i is zero). They cannot create a fixed negative off-diagonal margin as m grows.

In particular, if a proposed amplification method reveals a negative entry by subtracting its own replica average, check whether the diagonal penalty and the number of entries cancel exactly. For this entire shared-boundary family, they do.

## 5. A conditional amplification certificate for a genuinely different construction

The anonymous arithmetic source's [no_quarter theorem](https://github.com/constantterm/gln/blob/2e2c0bfdd88e/AutomorphicForms/GeneralLinear/NumberFields/AutomorphicForms/GaussianField/InfinitePlace.lean#L14-L117) avoids this pattern using auxiliary systems whose hypothesized bad exponent forces a growing forbidden contribution while uniform positivity protects a separate sum. This suggested the following conditional criterion (elementary Gram inequality, not claimed new in abstract operator theory).

For each m≥2 and each matched physical-core vector u, suppose one can construct gauge-invariant positive-time operators/words whose reflected correlation matrix K_m(u) is positive semidefinite, with

`sum_i K_ii ≤ m a_m ||u||²,`

`sum_{i≠j} Re K_ij ≤ m(m-1)( D(u) + ε_m ||u||² ).`

Here a_m≥0, ε_m≥0, independent of u and, at the stage of transfer, uniform in the relevant cutoffs and phases. Positivity of the all-ones test gives

`0 ≤ sum_{ij} Re K_ij ≤ m a_m ||u||² + m(m-1)( D(u)+ε_m||u||²),`

so

`D(u) ≥ -(a_m/(m-1)+ε_m)||u||².`

If a_m=o(m) and ε_m→0, in the ordered physical limits this proves D≥0 on the core. The key is a sublinear **per-copy diagonal budget** and a collectively negative signature of an offending low-energy state. A finite m with a_m small relative to a separately available positive margin also gives an error-tolerant threshold.

**The open step is the actual Wilson family construction and normalized off-diagonal bound relating it to D.** Reflection positivity alone yields the PSD premise and nothing about the desired off-diagonal estimate. The second inequality is not assumed to hold merely because it would imply the desired bound; it must be derived from Wilson dynamics. The shared-orbit calculation excludes one natural family of attempts. A meaningful next candidate must couple physically different cuts or use interaction-dependent probes that change the neutral residual, while remaining in the correct Hilbert space and preserving the ordered limits. Purely adding copies, or changing gauge labels, does not qualify.

## 6. Exact computational control

The included [replica_gram_check.js](replica_gram_check.js) exhaustively enumerates small independent Rademacher variables, representing F_i=cB+aR_i. All arithmetic is exact BigInt; no floating-point tolerance or simulation fits. We checked m=2..10 for four choices of shared/residual amplitude (36 cases), plus nine two-separator differences. All passed.

For a concrete control let f=B+2C with independent centered signs B,C. Its total variance is 5. Conditional on B, V_m=1+4/m; conditional on C, V_m=4+1/m. Their difference is −3(1−1/m), never changing sign. If f=B, the variance stays 1 at every replica count. Centered contrasts always have off-diagonal −A_B/m; this is a structural cancellation, not a decay estimate.

Run `node replica_gram_check.js`. The test verifies finite identities, not continuum Yang–Mills, and the exact formula in §§2–4 already proves them generally.

## Conclusion

The source-inspired higher-rank strategy has a necessary discriminator: it must reduce the cost of the **same physical obstruction**, not an independent conditional noise term. For a shared-boundary Wilson replica family, that discriminator fails at arbitrary rank; even the simplest comparison of two independent cut families has invariant sign. The positive-amplification certificate is explicit and conditional, and the actual neutral off-diagonal bound remains open. This is a useful exclusion and a more specific construction target, not a claim the gap is closer in magnitude.

Background: [Osterwalder–Seiler, gauge field theories on a lattice (1978)](https://doi.org/10.1016/0003-4916(78)90039-8); [Langlands reading guides](https://www.math.uwaterloo.ca/~mrubinst/langlands_gln/). Scope: no assertion of novelty or submission.
