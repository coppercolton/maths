# Weak-coupling Wilson red team: exact obstructions and what remains

**Scope.** These are calculations in the actual SU(2) Wilson regulator or explicitly identified auxiliary models. None proves masslessness or a mass gap for four-dimensional continuum Yang–Mills.

## 1. A local gauge-potential Hessian cannot acquire the sought uniform mass

Let a differentiable translation-invariant gauge-invariant action have a translation-invariant flat critical configuration whose Hessian has an absolutely summable kernel. Write M(k) for its continuous Fourier symbol, with momenta k and Lie-algebra-valued link components. Gauge invariance says that the gradient stays zero on the whole gauge orbit of a critical point. Differentiating along that orbit gives
```
M(k) (d(k)⊗X) = 0,   d_j(k)=exp(i k_j)−1
```
for every Lie algebra element X (the sign or complex conjugation can vary with link convention). Divide by s for k=s u and send s to zero. Then M(0)(u⊗X)=0 for every u,X, so M(0)=0. Its transverse restriction likewise cannot have a uniform positive lower bound at arbitrarily small nonzero momentum. If M is twice continuously differentiable and positive semidefinite, every scalar form has a minimum at zero and first derivatives vanish; M(k)=O(|k|²). In particular, a finite-range, positive flat-background Hessian cannot produce a nonlocal transverse projector mass term. This is consistent with a true gap in gauge-invariant composite states, which is not a claim about the gauge-potential quadratic form. A physical soft-sector argument must control normalized gauge-invariant probes or their transfer forms, not ask for a local link mass forbidden by this Ward identity.

For the original Wilson Hessian at all links I, the explicit transverse wave A₁(x)=X cos(2πx₂/L), other components zero, is orthogonal to gradients and toron constants. Its Hessian Rayleigh quotient is 4sin²(π/L). Removing any fixed finite number of transverse modes still leaves others whose Rayleigh quotients are O(L^−2): use more independent Fourier modes at wave numbers O(1/L) than the rank removed. Restoring spacing a turns this into order (La)^−2, which cannot be a uniform bound as physical volume grows. This does not rule out integrating a growing low-frequency sector, but tells exactly what that sector must do.

## 2. Two Wilson sign checks, not formal objections alone

Use normalized v(U)=1−Re tr(U)/2, X=iσ with σ a Pauli matrix, and a torus of side L≥4 even.

**Negative horizontal curvature.** Put U₁(x)=(-I)^{x₂}, all other links I. All plaquettes in the (1,2) orientation are −I; others I. Because the plaquettes are central, the trace of every first-order variation is zero, so this is stationary. Vary U₁(x) by exp[s(-1)^{x₂}X]; the tangent is horizontal in the product metric, since covariant divergence reduces to ordinary divergence at a central configuration and A₁ is independent of x₁. All affected plaquettes become −exp(±2sX), and all unaffected orientations are unchanged. Thus E''(0)=−4L⁴, with tangent squared norm L⁴ in the chosen normalization. Uniform Ricci-plus-β-Hessian positivity on the full Wilson product fails at large β even in a horizontal direction. The point may lie in a singular gauge quotient stratum; the calculation is on the bona fide product manifold and should not be misrepresented as a quotient differentiability claim at that stratum.

**Negative one-link effective Hessian.** Conditional on six staples with four cancelling in pairs and two equal to I and −exp(θX), integrate the target link U. Distinct staple paths around an interior link have disjoint off-target edges on this torus, so those exterior configurations are realizable. SU(2) quaternion invariance gives
```
Z_eff(θ)=Z₀(2β|sin(θ/2)|),    Z₀(t)=∫exp(t Re tr(U)/2)dU.
```
Haar on the unit 3-sphere gives coordinate variance 1/4, hence Z₀(t)=1+t²/8+O(t⁴). Therefore (−log Z_eff)''(0)=−β²/4. This differentiates the *induced* log partition factor; no conclusion is asserted about other exterior plaquette terms or typical fields. In general, the exact differentiation formula for any integrated action is
```
S_eff'' = E[S''] − Var(S').
```
The example realizes the entire negative contribution from the conditional variance, with E[S'']=0 at cancellation. Positivity of original Boltzmann factors does not imply positivity of the induced Hessian.

## 3. Ordinary pointwise one-link mixing already fails on near-flat exteriors

With every exterior link equal to I, the target-link density is proportional to exp(6β Re tr(U)/2). Change any one of the 18 distinct off-target staple edges to exp(X/√β); only one staple changes, giving sum 5I+exp(±X/√β) (up to orientation). All plaquettes fully prescribed by the exterior still have v≤1/(2β). In log coordinates y=√β log U, Gaussian Laplace expansion gives the two limits N(0,I/6) and N(±X/6,I/6). One can justify the convergence by dividing the integral into a fixed identity neighborhood and its exponentially negligible complement; in the neighborhood the quadratic bound and Haar Jacobian give Gaussian domination. The hyperplane halfway between the means gives an asymptotic total-variation lower bound 2Φ(1/(2√6))−1≈0.162 for *each* neighbor influence. Since each column influence is a supremum over allowed single-coordinate changes, the row sum is at least 18 times this lower bound in the limit, exceeding one. This is actual failure of ordinary single-link Dobrushin contraction for near-flat **exteriors of the unconditioned Wilson measure**. A globally conditioned good-plaquette event changes each target-link conditional law and is not analyzed here. Block and averaged comparisons remain open.

For not necessarily near-flat backgrounds the obstruction is simpler: fix the other five staples to three +I and two −I, and flip one staple by changing one exterior edge. This compares a sharply concentrated target law with Haar as β→∞, giving TV→1. Claims that the generic pointwise estimate is merely too pessimistic must specify why such exteriors are bypassed in a new estimate.

## 4. Stress and flow do not imply the required form

A vacuum-centered, positive self-adjoint local energy observable affiliated with a proper local algebra must be zero if the vacuum is separating. Its positive spectral projections annihilate the vacuum because its mean is zero; by separation they vanish. Thus classical nonnegative energy density, or positivity of the total quantum Hamiltonian, cannot justify a nonzero positive vacuum-centered local stress operator. Smeared quantum energy inequalities instead permit a negative state-independent bound; [Fewster–Eveson](https://arxiv.org/abs/gr-qc/9805024) prove such bounds even for the four-dimensional massless scalar. This is not an infrared spectral lower bound.

Reflection positivity applies to the actual positive-time supports before reconstruction. As an exact holdout, full Euclidean heat flow on linear Gaussian Maxwell curvature F₁₂ multiplies its two-point Fourier kernel by e^(−2s|p|²). After a nontrivial Schwartz spatial smear whose Fourier support includes p₁²+p₂²>0, the time covariance C_s(t) is smooth and even with C_s''(0)<0 by its positive Fourier multiplier. The nominal positive-time difference between the flowed fields at ε and 2ε has reflected norm C_s(2ε)+C_s(4ε)−2C_s(3ε)=ε²C_s''(0)+o(ε²)<0. This falsifies unrestricted reflection-positivity preservation under full time-smearing, not spatial-only smearing or estimates established on actual unflowed positive-time observables.

## 5. Projected transfer and literature

If the positive contraction transfer is T=[S B; B* R], then A=T−T² has diagonal blocks S−S²−BB*, R−R²−B*B and off-diagonal B−SB−BR. Negative corrections to each diagonal do not supply the cross estimate. A Schur certificate for cI−A must bound the off-diagonal form relative to both diagonal *deficits* including null directions, on physical Hilbert/OS normalization. Bounds merely on the size of each sector's positive A-form do not provide this: OS Cauchy–Schwarz uses sizes rather than margins. An exact algebra holdout takes T with eigenvalues 1/2 and 1/4 and splits into the symmetric and antisymmetric combinations of its two eigenvectors. A has diagonal 7/32 on both one-dimensional compressions, yet full norm is 1/4. This is a counterexample to a block inference, not a lattice construction.

Positivity of the magnetic part H=K+V≥K also does not compare vacuum-subtracted gaps: K=diag(0,1) and V=diag(1−ε,0) give gap ε despite that operator order. The local magnetic/electric perturbation ratio in Kogut–Susskind units scales as g^−4 and diverges in the weak bare-coupling limit.

- [Shen–Zhu–Zhu](https://arxiv.org/abs/2204.12737): volume-uniform functional inequalities and correlation decay for a strong-coupling range. Their Langevin generator's time is not physical transfer time; their correlation-decay argument is needed to connect it.
- [Fröhlich–Simon–Spencer](https://math.caltech.edu/SimonPapers/65.pdf): reflection-positive Gaussian domination provides an infrared p^−2-type majorant in the stated ferromagnets. Such a majorant is saturated by a massless Gaussian and does not imply a positive gap; it is not a theorem for the required Wilson neutral sector.
- [Borgs–Seiler](https://doi.org/10.1007/BF01208780) apply gauge infrared bounds to center symmetry/deconfinement at nonzero temperature; not a zero-temperature passive neutral mass estimate.
- [Lüscher](https://doi.org/10.1016/0550-3213(83)90436-4): small-volume periodic torus spectrum, not an infinite physical volume lower bound. [Balaban](https://doi.org/10.1007/BF01238433): four-dimensional ultraviolet stability, not control of the needed weak-coupling physical transfer complement.

**First missing estimate.** The weak tuned Wilson measure still needs a uniform, physical-time normalized form estimate of the kind P(T−T²)P and Q(T−T²)Q bounded strictly below 1/4 with cross term bounded by the true margins, or another neutral-sector estimate in place of this. The separate structural checks here explain why a positive bare kinetic form, a local magnetic link Hessian, typical small curvature, reflection positivity, and abstract Schur algebra do not furnish it.

## 6. Periodic trace violates a contraction localizer before visible wrap

Take T=diag(1,1/2) in energy basis and the energy flip F. This is the positive stochastic transfer [[3/4,1/4],[1/4,3/4]] in spin basis, where F is multiplication by the spin sign. In the finite periodic trace, C_M(n)=[(1/2)^n+(1/2)^(M−n)]/[1+(1/2)^M] for 0≤n≤M. These are moments of a measure with transfer support {1/2,2}, not [0,1]. Indeed for M≥3,
```
C_M(0)−5 C_M(1)+8 C_M(2)−4 C_M(3) = −9/(2^M+1)<0,
```
where the coefficient polynomial is (1−x)(2x−1)², nonnegative on [0,1]. The negative finite-period error occurs even for the first four lags arbitrarily far from the eventual wrap, whether or not these lags look monotone. The one-sided insertion in the companion holdout can be realized as (4/3)(TF−(1/2)FT)=|ground⟩⟨excited| by combining the two endpoint spin insertions. This is a positive nearest-neighbor spin-chain counterexample to an inference about thermal transfer forms, not a Wilson-model estimate.
