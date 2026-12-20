# Four-dimensional Yang–Mills: an attempted proof and its first open estimate

**Status: unsuccessful proof attempt, not a solution or prize submission.** This note records a reduction, calculations, counterexamples and the unproved step. They are not presented as new theorems of Yang–Mills or priority claims. A separate Lean file checks only the arithmetic implication specified alongside it. There is no formal theorem here asserting the Clay conclusion.

## Target and units

For each compact simple gauge group G, construct a nontrivial quantum Yang–Mills theory on four-dimensional Euclidean space (with quantum-field-theory axioms at least as strong as specified by Jaffe and Witten), and prove a positive gap above zero energy. Nonzero physical excitations matter: a vacuum-only space is not a solution. With a positive Hamiltonian H and K = (ker H)⊥, the spectral part is spec(H|K) ⊆ [m,∞) for some m>0; use Ω⊥ instead only when the vacuum spans ker H. The number m may depend on G and the scale convention, but not on the probe, volume or lattice spacing at fixed G. A bound in lattice steps must be converted to physical units using the spacing a.

The [Clay problem statement](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf) defines the target; see especially sections 3–4. A [November 25 independent committee statement](https://www.kitp.ucsb.edu/sites/default/files/4th-Statement-About-Quantum-YangMills-Theory_Nov-25.pdf) reports that a submitted existence construction passed stronger tests than its original theorem. An existence theorem is not a mass-gap theorem. To use that construction here would require matching its objects, gauge-group range, scaling trajectory, and dense observables to the estimate below; this work has not done that.

## Candidate: integrate only cubes with their entire boundary retained

Work first on a finite, reflection-positive Wilson lattice with product Haar reference measure; take infinite time or a ground-state limit before applying the usual ground-state transfer formula. Choose cubes with a fixed physical diameter, not a fixed number of lattice sites. Retain a shell of *all* the interface links (including a sufficiently thick collar), so no plaquette involves interior links in two different cubes. Write s for all retained links and i_j for the interior of cube j. Product Haar measure and the local action give the exact finite-dimensional identity
```
p(s,i) ∝ w₀(s) ∏ⱼ wⱼ(iⱼ, s at ∂j).
```
Thus conditional on s the i_j are independent, and the conditional distribution in each interior depends only on its own boundary. The shell marginal has density proportional to w₀(s)∏ⱼ Zⱼ(s at ∂j), with Zⱼ = ∫ wⱼ diⱼ. This is the ordinary Gibbs spatial Markov property, not a new discovery. It preserves gauge invariance of conditional means under the induced boundary action: the finite Haar integrals are invariant under changes of interior gauge variables. No gauge fixing is needed.

A bounded local, gauge-invariant observable F can intersect several cubes or be supported entirely on the shell. Include **every** interior it touches and all the adjacent shells in its enlarged support. If D bounds the enlargement distance in physical units (including the collar), then two original supports at distance R>2D touch disjoint interior sets and their enlarged supports are separated by ≥R−2D. Setting U=E[F|s] and V=E[G|s], conditional independence and total covariance give
```
Cov(F,G) = Cov_shell(U,V).
```
For complex fields use the conjugate covariance and, in the reconstruction formula, the reflected positive-time insertion. This argument neither compresses each face to one holonomy nor asserts that the induced weight has the original Wilson form.

**First open estimate on this route.** Show, for every member F of a verified Hilbert-dense family of renormalized gauge-invariant word/state representatives (including linear combinations and products), on the same scaling sequence as the continuum construction:
```
|Cov_shell(U_{θF,a}, U_{τ_t F,a})| ≤ C_F exp[−m (R(t)−2D)].
```
Here temporal reflection θ and translation τ_t define the diagonal Osterwalder–Schrader matrix element; R(t) is the physical separation, t up to a bounded support-dependent shift. The angle of the lattice partition may be fixed. C_F may depend on the probe and its compact spacetime support, but must remain bounded along cutoff removal and infinite volume and independent of t. Take volume large enough before each fixed t or bound the periodic wraparound separately. Allow a vanishing remainder for each fixed positive t if proved in the same order of limits. Uniform L² estimates for the relevant renormalized fields do **not** follow just from boundedness at each finite cutoff. Positive-time smearing may help with contact singularities, but one still has to prove the estimates for the probes used.

**What we tried to bound it.** At bare one-step temporal resolution and spatial side M=L/a lattice sites, the positive kernel can be put in the form K(U,V)=w(U)w(V)exp(β S(U,V)), with |S|≤3M³ using a normalized real character. For a faithful unitary representation the usual Wilson kinetic class function is positive-definite; the ground-state transform of the strictly positive compact integral kernel is a Markov kernel with invariant ground-state density. Writing h for its positive top eigenfunction, the transformed transition probability is proportional to exp(βS(U,V))w(V)h(V)dV. Uniformly in U it dominates ε ν(dV), where ν ∝ wh dV and ε=exp(−6βM³). The normalized transfer on nonconstant continuous eigenfunctions contracts oscillations by at most 1−ε; restriction to the gauge-invariant sector does not weaken this bound. This gives the positive *lower bound*
```
Δ_{a,L} ≥ −log(1−exp(−6β(L/a)^3))/a .
```
It goes to zero even with L fixed and physical as a→0 for fixed positive β or weak bare coupling β→∞. This is failure of the bound, **not evidence that the physical gap vanishes**. The same difficulty appears on a physical shell: each face carries order (D/a)^3 fine links. A global lower density bound loses exponentially in that count. Established finite-lattice positivity does not cure this loss.

A diagnostic counterexample shows why a sharper norm might help. For N independent ±1 binary channels with correlation ρ in (0,1), the nonconstant L² operator norm of the product channel equals ρ at every N (the eigenvalues on Walsh characters are ρ^k). Yet the laws from all-plus and all-minus are distinguishable by a majority test with error per law ≤exp(−Nρ²/2). Worst-case total variation approaches 1. A meaningful next target is an inequality on boundary influence observed by centered gauge-invariant local probes controlling propagation across a fixed physical slab; it cannot be replaced by an unaudited assumption of contraction. No such estimate at the critical scaling was derived.

## Why omitting the shell can give a false positive

For a simpler lossy block variable B the identity additionally contains E Cov(F,G|B). This can dominate. Add an independent observed iid sign process to an unobserved stationary symmetric two-state Markov chain with one-time-step correlation ρ_n=e^(−1/n). Keep only the observed signs as the coarse variables. Coarse variables at positive distance are independent, yet hidden-sign covariance is exp(−R/n). These reversible chains have positive transfer spectra. This is not Yang–Mills; it falsifies the generic inference from coarse independence to uniform decay of all observables.

A quantitative generic version: suppose F,G have L² norms ≤1, the conditional-covariance remainder is ≤K e^(−λR), and U,V are approximable by conditional projections U_t,V_t onto their own coarse t-neighborhoods within L² error A e^(−αt). If |Cov(U_t,V_t)|≤B exp[γt−κ(R−2t)], then total covariance and two Cauchy–Schwarz estimates give
```
|Cov(F,G)| ≤ K e^(−λR) + 2A e^(−αt) + B exp[γt−κ(R−2t)].
```
Taking t=κR/(α+2κ+γ), rounded down to the nearest fixed physical block length if necessary, gives a rate min(λ, ακ/(α+2κ+γ)); rounding changes constants by factors independent of R. Superexponential radius dependence does not permit this conclusion. The full-shell method eliminates the approximation and residual terms, not the shell mixing problem.

## Continuum implication, conditional on actual observables and reconstruction

For a genuine reconstructed Hilbert space, if a dense family ψ in K has, for a common m>0 and every sufficiently large t, 0≤Cψ(t)=⟨ψ,e^(−tH)ψ⟩≤Cψ e^(−mt), let μψ be its positive spectral measure. For each 0≤s<m,
```
e^(−st) μψ([0,s]) ≤ Cψ(t) ≤ Cψ e^(−mt).
```
Sending t→∞ gives μψ([0,s])=0. Density and continuity of each bounded spectral projection extend the result to all of K, then s↑m. Nontriviality and correct Yang–Mills identification are separate. A bound just for one field, a probe-dependent exponent, or a finite collection of times does not suffice. Example: on ℓ² set He_j=j⁻¹e_j. Every finite-support vector decays at a positive rate, yet their dense union has no common gap.

**Precise optical test of a failed claim from finite times.** Fix N+1 distinct energies E_i≥M>0 and positive atomic weights w_i. At t=kτ, k=0,…,N, the matrix V_ki=exp(−kτ E_i) is invertible (Vandermonde). Given a probability law ν uniform on (0,M/2) with moment vector b, alter the atomic weights to w_i−ε(V⁻¹b)_i and add ε ν. For sufficiently small ε>0 all weights remain positive. The two measures have *exactly the same* sampled autocorrelators and mass normalization; only the latter has spectral support down to zero. This is a counterexample to validating a gap from finite data alone, not a counterexample to a Yang–Mills gap.

## Source and scope checks

- Osterwalder & Seiler, [Gauge field theories on a lattice](https://doi.org/10.1016/0003-4916(78)90039-8): finite-lattice physical positivity; strong-coupling infinite-volume results, not by themselves a weak-coupling continuum gap.
- Lüscher, [Construction of a selfadjoint, strictly positive transfer matrix for Euclidean lattice gauge theories](https://doi.org/10.1007/BF01614090): transfer operator foundation.
- Bałaban, [Large field renormalization, II](https://doi.org/10.1007/BF01238433): ultraviolet stability program. Ultraviolet control of a partition function is not the uniform infrared correlation estimate above.
- [Bhattacharjee et al., One Cube Estimate Implies the Yang–Mills Mass Gap, v7](https://hexagonmath.org/pdf/2610.00341v7): its abstract and Sec. XI explicitly leave the estimate along the physical tuning open. That claimed implication uses an averaged single-cube condition. This note's exact boundary identity and failure of global minorization do not establish that condition or an easier replacement.
- This session did **not** prove the shell mixing estimate, identify the induced sector with every continuum gauge-invariant state, or produce a Lean proof of the Millennium theorem. No result was posted as such.

