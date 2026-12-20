# Weak isotropic Wilson defect bounds and a massless holdout

**Private research note. Not a continuum mass-gap proof.** This pass works with the actual periodic isotropic weak-coupling Wilson measure, not the previous anisotropic time-decimation regulator. It independently reproduces a determinant-budget/chessboard mechanism in prior work, spells out a physical bad-crossing bound, and stress-tests the attempted inference to a gap with free Maxwell theory.

## 1. Target-side estimate

Take a periodic four-dimensional lattice with even side L≥4, M=L⁴ sites, and normalized Haar on links. Fix a nontrivial compact connected Lie group G of dimension d with faithful unitary representation ρ. Use Wilson weight exp(−β E), with v(g)=1−Re tr ρ(g)/dim ρ, E=Σ_p v(U_p), and β≥1. A closed unit 4-cube is bad if any of its 24 plaquette faces has v≥K/β. For every set S of distinct cubes,

    Pr_β(all cubes of S are bad) ≤ min(1, C β^(2d/M) exp(−K/8))^|S|.    (1)

C depends only on G and ρ. This is averaged under the periodic Wilson law; no arbitrary boundary conditioning is involved. For L=L_phys/a with L_phys bounded below and β=O(log(1/a)), log β/M→0 uniformly. In any such family where log β/M is bounded, choosing a sufficiently large fixed K makes the bracket less than any positive q. This threshold is of order 1/β in v and roughly 1/√β in group distance.

### Determinant budget

Fix a bi-invariant metric and put r(g)=dist(1,g). The function v(g)=‖ρ(g)−I‖²_HS/(2 dim ρ) has a positive Hessian at the identity and unique zero by faithfulness, so v≍r² by compactness. In particular I(β)=∫exp(−βv)≍β^(−d/2). Enlarge the constants if needed for β/2∈[1/2,1].

Rooted maximal-tree gauge removes M−1 integrations from the action exactly, leaving B=3M+1 independent Haar variables. A triangular coordinate transformation leaves four seam links free, using B−4 distinct actual plaquettes as the other coordinates:

1. Fix all non-wrapping coordinate-1 links to I and complete the maximal tree in the base face x₁=0. At each height j≥1, the (1,i) plaquette just below replaces the transverse link (including transverse wrapping links), given the link at j−1. This can be solved upwards from the base face.
2. Write W(x) for the coordinate-1 seam link from L−1 to 0 at transverse vertex x. For each edge x→y of a transverse base spanning tree, the seam plaquette is of the form W(x) U_i(0,x) W(y)^−1 U_i(L−1,x)^−1, adjusted for the choice of edge orientation. This replaces every W except the root W by one seam plaquette, solving outward from the root. These plaquettes are distinct from the non-wrapping ones in step 1.
3. Recurse in the base torus. In dimension one only a wrap link remains, so the full construction leaves four unused coordinates.

Each replacement is left/right multiplication and possibly inversion of one Haar variable conditional on earlier variables. Hence the transformation preserves product Haar and no Jacobian estimate is needed. The remaining coordinates are not asserted to be free under the interacting law. Since v≥0, dropping all energy except the selected plaquettes gives Z(β/2)≤I(β/2)^(B−4). For a lower bound on Z(β), restrict the original gauge-fixed links to r(g)≤c/√β. All 6M plaquette distances are at most 4c/√β and the weight is at least exp(−C′M). The measure of these link restrictions is at least c′^B β^(−dB/2). Dividing yields

    Z(β/2)/Z(β) ≤ C_0^M β^(2d).                                      (2)

### Site reflection and the averaging step

A site reflection fixes two opposite integer-coordinate planes. The half tori share the tangential links on those planes. Condition on these links: no plaquette touches both strict halves, so the product Haar measure and Wilson density split into two reflection-related factors times a function of the shared links. Apply Cauchy–Schwarz to the half integrations. Real characters are invariant under inversion and cyclic permutation, so orientations do not affect the flagged cube event. Axial gauge was only for (2), not for this argument.

Here is an elementary chessboard proof even with shared boundary links. Give flagged cubes weight 1_bad+ε and unflagged cubes weight 1. For a bit pattern P, let D(P) be its product expectation divided by the all-flagged product expectation to power #(flags)/M. Site reflection gives D(P)²≤D(P₊)D(P₋) for the patterns obtained by reflecting the two respective halves, since the flag counts add. Choose a maximizing pattern. Its reflected children are also maximizers. Starting from any cube, grow its monochrome rectangle: reflect the half containing the rectangle across one side plane to double the width in the chosen axis while that width is <L/2; once the width is ≥L/2, reflect an entire monochrome half to fill the axis. Repeat along all four axes. This reaches a constant pattern, which has D=1. Hence all patterns have D≤1. Let ε decrease to zero.

If all M cubes are bad there are at least M/4 distinct bad plaquettes, since each plaquette belongs to at most four such cubes. Thus E≥MK/(4β), so the probability is at most exp(−MK/8) Z(β/2)/Z(β). The chessboard inequality and (2) prove (1).

A joint exponential-moment version follows from exactly the same chessboard argument using positive cube weight exp[(β/8)Σ_{p⊂cube} v(U_p)] rather than the bad indicator. In the all-flagged product each plaquette has exactly four occurrences on these tori, so its expectation is exactly Z(β/2)/Z(β). Hence for any distinct cubes S,

    E exp[(β/8) Σ_{cube∈S} Σ_{p⊂cube} v(U_p)] ≤ (C_0 β^(2d/M))^|S|.

Markov's inequality gives (1) again and this also controls scaled curvature moments inside each cube. It is still a local moment bound, not a correlation bound.

### What can actually be discarded

Cubes at sup-norm distance one have a graph of degree at most 80. If q<1/80, a bad path of k distinct cubes anchored at a given starting cube costs at most q(80q)^(k−1). Across fixed physical separation τ>0 from a compact region, the probability is O(a^−4) exp(−cτ/a), uniformly in the total volume, provided one uses the shortest periodic separation or controls the wraparound. The a^−4 factor counts candidate starts in the fixed support, not in the entire volume. For cutoff insertions with L⁴ norms at most exp(o(1/a)), Hölder then bounds the contribution of a bad crossing by

    |E[conj(F_a) G_a 1_{bad crossing}]|
      ≤ ‖F_a‖₄ ‖G_a‖₄ Pr(bad crossing)^(1/2) → 0.

This conditional observation needs moment bounds for the actual chosen word family. More importantly, excluding the existence of a connected bad path gives no factorization or conditional-covariance bound on the complement. The good region can itself transmit long wavelength modes.

## 2. Independent falsifier: massless noncompact Maxwell with rare defects

On a finite periodic lattice take centered Gaussian curvature F=dA with weight exp(−β ‖dA‖²/2), using A perpendicular to ker d to remove gauge and harmonic variables. The covariance of X=√β F is the orthogonal projection onto im d. Every k-coordinate covariance matrix is bounded above by the identity. Gaussian exponential moments at s=1/4 give

    Pr(X_p²/2≥K for each of k distinct plaquettes)
      ≤ exp(−kK/2) E exp(Σ_p X_p²/4)
      ≤ (√2 exp(−K/2))^k.                                           (3)

For flagged cubes choose one of 24 witness plaquettes per cube. At least k/4 of the witnesses are distinct, so for sufficiently large K the union bound gives [24(√2 exp(−K/2))^(1/4)]^k. This bracket can be arbitrarily small. The Gaussian passes the same no-spanning-defects test with the same 1/β threshold for the unnormalized action at any weak bare sequence.

Nevertheless it is massless. Let C(n) denote the infinite-volume two-point sequence of normalized magnetic curvature X₁₂ separated by n time steps along coordinate 0. Its Fourier multiplier is (hat p₁²+hat p₂²)/(Σ_{i=0}³ hat p_i²), with hat p_i=2 sin(p_i/2). Integrating the time momentum using the nth Fourier coefficient of (2 cosh E−2 cos p₀)^−1 yields

    C(n) = ∫_{[-π,π]³} (hat p₁²+hat p₂²) exp(−nE(p))/(2 sinh E(p)) dp/(2π)³,
    cosh E(p) = 1 + (Σ_{i=1}³ hat p_i²)/2.

Near zero E(p)∼|p|; globally on the integration cube E(p)≥c|p| and the prefactor is at most C|p|. Rescale p=u/n and apply dominated convergence: n⁴ C(n) tends to ∫(u₁²+u₂²)e^(−|u|)/(2|u|) du/(2π)³=1/π². A bounded gauge-invariant observable cos(η X₁₂), η≠0, also detects the gapless propagation, since its connected covariance is exp(−η²C(0))[cosh(η² C(n))−1]∼c_η n⁻⁸ for c_η>0.

This power is not an artifact of a gauge potential or unsmeared lattice field. Renormalize the curvature as a^−2 X₁₂. At fixed nonzero time t the two-point tends to 1/(π²t⁴). More formally the continuum magnetic curvature, smeared at positive time with compactly supported smooth u(s) and smooth compact spatial h(x) with nonzero integrals, has a positive diagonal Osterwalder–Schrader correlation

    ∫_{R³} e^(−t|p|) (p₁²+p₂²)/(2|p|)
           |ĥ(p)|² |∫₀^∞ u(s)e^(−s|p|) ds|² dp/(2π)³.

It has nonzero spectral weight below every strictly positive energy. This falsifies inference from rare connected defects to a gap. It is **not a counterexample to compact simple nonabelian Yang–Mills**, and does not assert a boundary-conditioned Gaussian bound after imposing the absence of every defect.

## 3. Prior art and the missing estimate

- [Fröhlich, Israel, Lieb and Simon, *Phase Transitions and Reflection Positivity I*, §4](https://www.math.caltech.edu/SimonPapers/93.pdf) and [Brydges, Fröhlich and Seiler, *On the Construction of Quantized Gauge Fields I*](https://doi.org/10.1016/0003-4916(79)90098-8) cover the standard chessboard mechanism and gauge-theory setting.
- The contemporary [Yang–Mills existence construction overview](https://mgubi.org/yang-mills-informalization/summary.html), §III.11–12, uses the same 3M−3 plaquette integrations for its determinant budget, and addresses substantially more about observables and ultraviolet estimates. This calculation reproduces the budget mechanism; it neither claims novelty nor verifies the existence construction. Compare [Chatterjee's free-energy calculation](https://arxiv.org/abs/1602.01222) for a sharper asymptotic in its own regime.
- [Bhattacharjee et al., *One Cube Estimate Implies the Yang–Mills Mass Gap*, v7](https://hexagonmath.org/pdf/2610.00341v7), Secs. X, XI and XIII, separately study averaged cube contraction, chessboard rarity (Theorems 383, 465 and 467), and the remaining challenge of good-layer coupling. Their actual one-cube estimate along the full tuning is not obtained or refuted by (1).

A continuation needs a physical propagation bound on the complement of spanning bad paths, in a centered gauge-invariant norm linked to the renormalized word sector and selected vacuum. The determinant cost and absence of bad percolation cannot replace it. The Maxwell holdout has both and still fails the spectral conclusion.
