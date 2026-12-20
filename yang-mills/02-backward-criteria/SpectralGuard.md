# A two-time Euclidean test; why a middle energy band matters
Research note, not a Yang–Mills mass-gap proof or a claim of originality.

## 1. Standalone relativistic statement
Let a Hilbert space carry a strongly continuous unitary representation of the proper orthochronous Poincaré group in 3+1 dimensions. The joint spectral support of translations lies in the closed forward cone; H generates time translations. Assume the sector contains nonzero-energy states, fix a physical time t>0, and put T=exp(−tH). Write m=inf(spec(H)∩(0,∞)); m=0 is allowed. Multiplicity at zero is not determined by these tests.

The positive-energy spectrum is an upward-filled ray (including its positive endpoint when one exists). To see this, an energy in the spectrum is in the closure of time coordinates of joint spectral points. For any bounded convergent sequence of energies, the cone bounds the associated three-momenta, so an accumulating joint point exists at the limiting energy. For any such (E,p) with E>0, choose a boost perpendicular to p. Its energy is E cosh(η), which covers every energy ≥E. Joint support is invariant under boosts by covariance. This works for both null and timelike momenta; no particle eigenvector or single-particle pole was assumed.

The spectral theorem now gives the exact norm profile
```
||T−T²|| = 1/4                         if m t ≤ log 2,
           exp(−tm)(1−exp(−tm))       if m t > log 2.
```
Indeed T has nonvacuum spectral values filling (0,exp(−tm)] if m>0 and (0,1) if m=0, with endpoint 0 in its spectrum by closure; at 1 any vacuum contribution vanishes. For x∈[0,1], x(1−x)=1/4−(x−1/2)², maximized at 1/2. Thus a mass gap exists **if and only if at some fixed physical t the above norm is strictly below 1/4**. If a calculation proves ||T−T²||≤1/4−δ with 0<δ<1/4, then
```
m ≥ −log(1/2−sqrt(δ))/t.
```
This is sharp (free massive scalar is one example of the relevant energy spectrum). Exact saturation at a single t is NOT evidence the theory is gapless: a massive theory with m t ≤ log 2 also saturates. Only the existential time test diagnoses the difference.

For an Osterwalder–Schrader total core {vᵢ}, let (Gⱼ)ᵢₗ=⟨vᵢ,Tʲvₗ⟩, j=0,1,2. The norm assumption is the matrix inequality G₁−G₂ ≤ (1/4−δ)G₀ on all finite complex linear combinations. The G₀ factor is essential. These are three physical separations (0,t,2t), not a test on merely three numbers or on a fixed word cutoff. A strict inequality for each probe with no common δ is not sufficient. No vacuum centering is necessary. The available comparator exposes an unselected phase mixture first; applying this to a particular sector also requires a justified phase-support transfer or a directly matched sector (see the comparator audit). In each cutoff-to-continuum comparison, retain the same word and physical smearing/timing while taking the advertised limits. The boost argument is for the continuum representation, not the Wilson lattice at finite cutoff.

## 2. More general robust spectral window
Set k_q(x)=(1−x)(q−x), 0≤q<1. Its Gram form is K=qG₀−(1+q)G₁+G₂. Exactly K≥0 puts the spectrum in [0,q]∪{1} in any positive-contraction model. Even if K≥−εG₀ only, with 0≤ε<(1−q)²/4, functional calculus excludes x in (r₋,r₊), where
```
r±=(1+q±sqrt((1−q)²−4ε))/2.
```
For r₋>0 the corresponding *open* energy interval is (−log r₊/t,−log r₋/t). In the continuum relativistic situation of §1 the absence of that band rules out all positive energies below its upper endpoint: a hypothetical lower joint spectral point could be boosted into the excluded interval. Endpoint equality is possible. The limiting case r₋=0 forces trivial positive spectrum and is excluded by nontriviality. No control of a near-zero state by tiny direct overlap is needed for the logical implication. What is needed is a true all-probe inequality in the right continuum theory.

In an *abstract* positive transfer system without full boost covariance the conclusion for K≥−εG₀ fails whenever ε>0. Positive transfer eigenvalues (n−1)/n can approach 1, while for q=1/2 the stencil violation has size (n−2)/(2n²)→0. Thus a finite-volume check with fixed absolute error cannot simply be asserted to give that finite-volume gap. A sufficient error criterion even without Lorentz symmetry is K≥−ε(G₀−G₁), yielding transfer gap bound q+ε when q+ε<1. GuardStress.lean verifies an explicit integer form of the scalar loss of absolute sensitivity. Here “absolute” always means relative to the zeroth Gram norm over *all* vectors, not an unqualified per-entry error bound.

## 3. Why sparse or raw-coordinate certificates fail
For any prechosen integer k≥1, on a direct sum of finite-dimensional spaces of sizes nⱼ≥2k let uⱼ be the normalized constant vector in block j. Put s=1/4, rⱼ↑1 with 1/2<rⱼ<1, and Tⱼ=sI+(rⱼ−s)uⱼuⱼ*. One may adjoin a separate vacuum vector. Nonvacuum transfer norm is 1, with positive energies tending to zero. For q=1/2, k_q(s)=3/16 and k_q(rⱼ)≥−1/16. On a vector z with support ≤k across the blocks, Cauchy–Schwarz gives |⟨uⱼ,zⱼ⟩|²≤(k/nⱼ)||zⱼ||²≤||zⱼ||²/2. Consequently every such test gives ⟨z,k_q(T)z⟩≥||z||²/16 despite no gap. This is a positive-transfer counterexample only, not a relativistic Yang–Mills model; its lesson concerns inferring full Gram positivity from sparse tests.

A sufficient all-probe certificate is weighted diagonal dominance of the target Hermitian inequality matrix B (e.g. B=(1/4−δ)G₀−G₁+G₂). If for positive weights wᵢ, Bᵢᵢ≥Σⱼ≠ᵢ|Bᵢⱼ|wⱼ/wᵢ, then every finite quadratic form is positive. Proof: bound each off-diagonal pair by |Bᵢⱼ|((wⱼ/wᵢ)|zᵢ|²+(wᵢ/wⱼ)|zⱼ|²). But this sufficient test cannot work on the full dictionary of all nearby time translates if there is any probe with strictly positive B diagonal. Three distinct sufficiently close translates have |Bᵢⱼ|>Bᵢᵢ/2 by strong continuity. The row of the smallest weight violates its row condition using just the other two terms. GuardStress.lean checks an illustrative exact rational triad; the continuity argument covers general real and complex forms. Decorrelated packets or block methods avoid this particular obstruction but require completeness and uniform control; neither is proved for Yang–Mills here.

## Status and provenance
The spectral calculus, Lorentz orbit geometry, matrix bounds, and semigroup difference are standard ingredients; this research pass does not establish historical novelty. Related primary literature: [Chalendar, Esterle and Partington on semigroup norm differences](https://arxiv.org/abs/1504.02383); [Glimm and Jaffe on energy–momentum spectra](https://researchconnect.suny.edu/en/publications/the-energy-momentum-spectrum-and-vacuum-expectation-values-in-qua/); [Yang–Mills comparator, explicitly excluding a mass-gap conclusion](https://github.com/yang-mills-group/OpenAI-YM-20261104). No strict uniform deficit in §1 was proved on the relevant Wilson continuum trajectory. This note gives a quantitative target, not an asserted solution.
