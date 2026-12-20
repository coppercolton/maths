# Finite-slab certificates: what Lean checks

These small independent modules use Lean 4.8.0 and the bundled `Lean` library only. They are arithmetic diagnostics, not a formal construction of Yang–Mills, a spacetime symmetry, an a priori estimate, or a continuum limit. Run from this directory:

```sh
bash verify-slab.sh /path/to/lean   # or: bash verify-slab.sh
```

The checked declarations' `#print axioms` output appears in `slab-verification.txt`. It lists only Lean's standard propositional extensionality, classical choice, and quotient soundness; no user axioms or admitted proofs. No build network access or dependency installer is required with that release installed.

## 1. Three times work only with an all-vector estimate

For a finite positive self-adjoint transfer with eigenvalue numerators p over a common positive denominator N, let Mₖ be the sum of nonnegative weights times pᵏ. At a target q=Q/N<1, the three-time inequality reads

    (N+Q) M₁ ≤ M₂ + QN M₀.

It is the integral of (1−λ)(q−λ)≥0, **as a quadratic form tested on every vector**, not a pointwise integrand hypothesis. `SlabStencil.all_probes_iff` establishes that the inequality for every finite nonnegative rational weighted probe supported in a finite list is equivalent to each allowed p being either N or at most Q. Sufficiency: add scalar inequalities. Necessity: a probe supported on a single violating eigenvalue fails it. The proof uses integer weights; any finite rational weights can be cleared by multiplying by a common denominator. Conversely, if eigenvalues pass, arbitrary nonnegative real weights also pass by the same finite summation (the real-field packaging is not formalized). An exact eigenvalue one, of *any multiplicity*, drops out. This statement says nothing about nontriviality or vacuum uniqueness.

## 2. A sharp off-diagonal budget

`DefectBlock.exact_certificate` proves for all signed integer coefficients a,c,d that

    a x² − 2cxy + d y² ≥ 0 for all integer x,y
    iff a ≥ 0, d ≥ 0, c² ≤ ad.

No nondegeneracy is assumed. At a>0, multiplying the form by a gives (ax−cy)²+(ad−c²)y². The ray (x,y)=(c,a) detects a negative determinant. At a=0, positivity forces c=0. This applies after clearing rational coefficients; real-vector nonnegativity then follows analytically by homogeneity and continuity. In a retained/discarded split with respective lower defect margins a,d and cross-form magnitude at most c‖x‖‖y‖, this gives a sufficient certificate. It is necessary for the scalar envelope, **not** for every operator given only coarse extremal bounds: the worst diagonal and off-diagonal directions may not align. If a or d is only zero, this certificate cannot afford any nonzero cross error.

## 3. A complete orthonormal basis can pass while the sum fails

Take two independent stationary fair signs s,t. A reversible binary noise channel with parameter r has transition probability (1+r u v)/2 from sign u to sign v; its centered eigenfunction is u with eigenvalue r. For integer n≥1, put D=2n+2, P=2n+1, and use channels with parameters P/D and 1/D. Their independent product is a finite, strictly positive stochastic matrix under the uniform law. The signs s,t and product st are orthonormal eigenvectors on its centered subspace; the third eigenvalue is P/D². Thus the transfer is positive as a quadratic form as well as having positive entries. This Markov interpretation follows by multiplying the two explicit kernels; it is not a theorem about a gauge regulator.

Use the whole centered orthonormal basis e=(s+t)/√2, f=(s−t)/√2, g=st. For probes e and f, the one-step Rayleigh quotient is exactly 1/2. Each also passes the stronger q=1/2 three-time test, and the third basis vector g passes because P/D²≤1/2. Yet (e+f)/√2=s has quotient P/D approaching 1 and fails the three-time test for every n>0. In units of 2D² its stencil defect is −2n. `MixtureWitness.lean` checks the polynomial and rational-threshold claims in denominator-cleared coordinates (e,f before normalization); the independent-sign construction and Hilbert identification above are the paper interpretation. This example shows precisely why checking only the listed diagonal entries does not give the required form order. A genuinely dense **linear space** of tests, with a bound that extends by continuity, is different from a basis checked one vector at a time.

## 4. A strict error margin gives a finite exclusion band

At q=1/2 the stencil polynomial is h(x)=(1−x)(1/2−x). `RobustBand.identity` verifies the integer form of 256h(x)=(16x−12)²−16. `RobustBand.exclusion` proves for every rational x=p/D in [11/16,13/16] that h(x)≤−15/256<−1/32, endpoints included. The same identity over the reals gives the identical interval bound directly. Thus a genuinely all-vector normalized bound h(T)≥−(1/32)I would exclude that band, by spectral calculus. In a general positive transfer this excludes a band, **not** eigenvalues closer to one. Any upgrade using relativistic spectral geometry needs a separate argument and a genuine covariant continuum theory. The lattice estimate itself has not been proved here.
