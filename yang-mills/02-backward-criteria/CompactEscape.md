# A compact-error extension and a relativistic holdout
**Status:** abstract implications on the stated Hilbert space; no Yang–Mills dynamical estimate is asserted.

### Escape at zero energy
Let H≥0 be selfadjoint and T=exp(−τH), τ>0. If there is no mass gap, each spectral window (0,1/n) admits a unit vector v_n. For fixed w, |⟨w,v_n⟩| ≤ ‖1_(0,1/n)(H)w‖ → 0: the windows shrink to the empty set by exclusion of zero. Thus v_n converges weakly to zero, its transfer expectation approaches 1, and every compact J satisfies ‖Jv_n‖→0. Looking at finitely many fixed measurements cannot rule out such an escape. An independently proved coercivity bound ‖v‖² ≤ c⟨v,(I−T)v⟩+⟨v,Jv⟩ on (ker H)⊥, with c finite and J compact, would suffice. No such bound has been obtained on the physical continuum sector.

### A stronger test in an exactly relativistic phase
Assume a nontrivial positive-energy unitary representation of the proper orthochronous Poincaré group with joint energy–momentum spectral support in the closed forward cone. Covariance makes that support boost invariant; energy projection of the joint support is closed on bounded positive-energy intervals since |p⃗|≤p⁰. Starting at a nonzero spectral momentum one may boost to arbitrarily high energy along a continuous path, choosing the boost direction to increase energy from the start. If m is the infimum of positive energies, every E>m occurs. The statement is about total energy over *all* momenta, not a rest-frame subspace.

Put F=T−T², so the scalar profile is x(1−x)=¼−(x−½)². For every E>m there are disjoint positive-width intervals approaching E from above, all with nonzero energy spectral projections. Choose a unit vector in each. They are orthonormal, converge weakly to zero, and their F expectations tend to exp(−τE)(1−exp(−τE)). Endpoints follow by continuity. Thus ‖F‖_ess=‖F‖ on a nontrivial such phase: positive accessible energies supply the essential spectrum at the supremum, and the exact vacuum contributes zero.

**Compact-remainder test.** Suppose a selfadjoint compact operator J on this phase, 0<δ<¼ and a fixed τ obey

    ⟨v,Fv⟩ ≤ (¼−δ)‖v‖²+⟨v,Jv⟩

on a dense linear span, hence by continuity on the whole space. The weak-null witnesses show x(1−x)≤¼−δ for every x=exp(−τE), E>m. These x fill (0,exp(−τm)). The interval on which x(1−x)>¼−δ is (½−√δ,½+√δ), so m≥−log(½−√δ)/τ. Conversely, m>0 implies that at any τ>log(2)/m, J=0 and δ=(½−exp(−τm))² work. No normalizable single-particle threshold state is required.

A fixed-cutoff observation of compactness is particularly misleading: at finite spatial volume the Wilson transfer has a smoothing, Hilbert–Schmidt kernel, so F is compact even **before** numerical truncation. All finite-volume essential norms can be zero without proving the corresponding limiting norm is small. Likewise, a direct integral over a nonatomic probability space of copies of the very same nonzero rank-one operator is not compact: apply it to orthonormal functions of the base times a retained vector. An error compact in one phase is not automatically compact on a mixture or vice versa. PhaseBridge.md transfers excluded bands by positivity and continuity, not compactness. A translation-invariant compact remainder on a purely nonatomic spatial momentum representation must be zero: its positive compact operator J*J would otherwise have a nonzero finite-dimensional eigenspace invariant under translations, containing a simultaneous momentum eigenvector.

### Holdout in the correct symmetry class
A free massless scalar on 3+1-dimensional Minkowski spacetime has one-particle measure d³p/(2|p|) and energy |p|. The energy E*=log(2)/τ is not a normalizable eigenvalue: its sphere has measure zero. The multiparticle energy, a sum of non-atomic radial energies, likewise has no atom there, and the vacuum has energy zero. Therefore every nonzero state strictly satisfies ⟨v,Fv⟩<¼‖v‖². Every finite-dimensional test space even has a positive margin by compactness of its unit sphere. The field is nevertheless gapless.

For n≥1 let v_n be the normalized indicators of the one-particle radial shells
    ½+2^(−n−2)<exp(−τ|p|)<½+2^(−n−1).
These have positive finite measure and are disjoint. We have 0≤¼−⟨v_n,Fv_n⟩≤2^(−2n−2), so the margins must tend to zero. Approximation by a dense probe algebra to accuracy o(1) preserves this bounded-operator conclusion. This is not an interacting Yang–Mills model, but it disproves the inference from finite tests *even in a relativistic field theory*.

[Comparator covariance axioms](https://raw.githubusercontent.com/yang-mills-group/OpenAI-YM-20261104/main/lean/YangMills/Wightman.lean); [Jaffe’s constructive QFT review](https://arthurjaffe.net/Assets/pdf/CQFT.pdf).
