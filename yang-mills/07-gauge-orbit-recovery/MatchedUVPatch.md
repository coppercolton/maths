# A strict matched UV momentum test, and why it is not a gap

**Seventh Yang–Mills pass.** The public comparator gives a real Hilbert-norm-relative momentum contraction on each *fixed finite* chosen span of actual Ward-stress probes, with a quantitative bound for a single probe. This is not the all-word strict contraction required for a mass gap.

## 1. Probe and operator

Fix one actual comparator hierarchy and its phase characters. In a dimensionless momentum variable k choose an open bounded patch V separated from zero, a nonzero smooth compactly supported multiplier g with nonzero region in V, and a smooth real pair e₁(k),e₂(k) of orthonormal transverse directions on a neighborhood of supp g. Define coefficient functions f_{ij}(k)=g(k)e₁^i(k)e₂^j(k); extend by zero outside the patch. The inverse spatial Fourier transforms are Schwartz. Choose any finite distinct positive imaginary preparation times u₁,…,u_n and a positive dimensionless lag h.

For r>0, form v_{r,j} by smearing the actual spatial Ward-stress components r⁴T^E_{ij} at Euclidean points (r u_j, r x) with the inverse transforms of f_{ij}(k). This is an OS prepared vector in each Wightman phase. The Fourier multiplier is understood as a function of k=rP, so its *physical* momentum window is r⁻¹V and physical advancement is rh. The spatial tensor components are OS-even under time reflection. The public Wick convention gives a common minus sign between those Euclidean components and their corresponding Minkowski components; the adjoint sign therefore cancels in these Gram forms. No scale-dependent choice of a different stress tensor is allowed or needed. The multiplier vanishes at zero, so constant vacuum terms are absent.

At fixed r let G_r be the Gram matrix of the v_{r,j}, K_r the matrix with exp(−rhH) inserted, and B_r the matrix with exp(−rh|P|) inserted. Here B_r is the kinematic cone benchmark, not assumed to be a Lorentzian field. Computing B_r just replaces f_{ij}(k) by exp(−h|k|/2) f_{ij}(k) in both spatial smears; these remain smooth and Schwartz since the patch misses zero. This tests a genuine improvement over H≥|P|, not an artifact of a wavepacket lying strictly above the infimum of the patch's radii.

## 2. Matching the stress Gram to the Maxwell limit

For instance K_{r,ij} is a finite tensor-component sum of spatial double integrals of reflected stress two-point functions with Euclidean insertion times −r u_i and r(u_j+h). Rescaling all coordinates before applying the comparator gives fixed compact separated sets after truncating the two Schwartz integrals. The actual public MaxwellLimit.mixed bound marks the stress components, fixes their factors r⁴, and is uniform over phase characters at all sufficiently small radii on those compact sets. Its estimate applies equally to G_r and to B_r with the modified multipliers.

Tails of each double integral are uniformly small: at each lag split the heat translation equally between the two OS vectors, translate one relative in space, and apply Cauchy–Schwarz. The same-point reflected diagonal norms are bounded uniformly for small r and all characters by the compact-separated Maxwell limit (the temporal separations are strictly positive). The remaining tail is bounded by products of Schwartz L¹ tails and full L¹ norms. Consequently all three matrices converge in finite-dimensional operator norm to their free Maxwell counterparts, uniformly over characters. If one wants the underlying Wilson link version at a fixed chosen r, first use the already matched microscopic stress tokens and the ordered mesh-then-volume compact-separated convergence, with the same OS tail bound and actual periodized double spatial smears. Only after that fixed-r limit is the shrinking-radius assertion used; a joint limit where r depends on the mesh is not asserted.

## 3. Free strict margin and the inherited positive estimate

For transverse shear T_{e₁e₂} the centered free Maxwell field creates a two-photon vector from vacuum. At fixed timelike (E,k) the spectral density is a positive constant times (E²−|k|²)². One way to see this: boost to the rest frame along k, which leaves both transverse indices unchanged. The massless two-particle invariant phase-space measure has degree zero in the timelike invariant mass M, whereas the stress matrix element is quadratic in momenta, so its squared magnitude scales as M⁴. The constant is positive: two opposite z-directed photons with x/y crossed polarizations have a nonzero transverse off-diagonal Maxwell stress matrix element. Wick/Fock construction gives no light-cone atom: collinear same-direction two-photon momenta have product phase-space measure zero. The adjoint color-index sum multiplies a positive constant and does not affect the estimate.

For one preparation time u and mnemonic t=2u, the dimensionless time integral of the density is exactly
```
∫_{|k|}^∞ e^(−tE) (E²−|k|²)² dE
 = e^(−t|k|) [8|k|²/t³ + 24|k|/t⁴ + 24/t⁵].
```
After factoring out the extra e^(−h|k|) in B, the free lag numerator is at most (2u/(2u+h))³ times the free cone denominator, independently of g. Therefore choosing, for example, ε=½[1−(2u/(2u+h))³]>0, the actual comparator phases obey at sufficiently small r
```
K_r ≤ (1−ε) B_r ≤ (1−ε) e^(−h k_*) G_r,
where k_* = inf{|k|: g(k)≠0}.
```
This is strictly stronger than the kinematic patch contraction on that actual matched vector.

For a fixed finite family of distinct u_j the time factors are e^(−u_jE), independent on any nonempty energy interval (real analytic exponentials with distinct exponents). The free cone Gram is positive definite. The quadratic form of B_free−K_free has the strictly positive multiplier e^(−h|k|)−e^(−hE) on the two-photon support, so it too is positive definite. Compactness in this finite-dimensional normalized form gives a common strictly positive margin (depending on the chosen finite family); uniform entry convergence transfers half that margin to every phase. There is no claim of a numerical lower estimate on how small r must be from the published qualitatively eventual convergence.

## 4. Where the mass-gap inference stops

Already at the free limit, the time factors with u in an open interval have dense span in the cyclic energy space (uniqueness of the Laplace transform). Amplifying an arbitrarily thin neighborhood E−|k|≈0 is possible in the completed spectral test; equivalently one can use the dependence on k, or for time factors alone localize at the infimum of E over the patch, where E−|k|≤E−k_* is small. Thus the best strict cone margin over increasing dense time families tends to zero despite every fixed finite span having a strict margin. A proof of the gap needs one fixed common factor on an entire total class, including finite shift combinations at that common factor, not a factor or UV radius attached to each finite list. Neither the matched UV result nor positive finite matrix conditioning supplies that missing uniformity.

**Primary sources:** [marked-stress short-distance laws](https://raw.githubusercontent.com/yang-mills-group/OpenAI-YM-20261104/main/lean/YangMills/ShortDistance.lean), [continued stress/JW adjoint conventions and phases](https://raw.githubusercontent.com/yang-mills-group/OpenAI-YM-20261104/main/lean/YangMills/VacuumReconstruction.lean), [continuum Wilson contract](https://raw.githubusercontent.com/yang-mills-group/OpenAI-YM-20261104/main/lean/YangMills/Existence.lean), [Osborn–Petkou, free vector stress correlators](https://arxiv.org/abs/hep-th/9307010). The finite-span conclusion is an analytic consequence of these inputs and the calculations above; it is not a Lean verification of the spectral gap.
