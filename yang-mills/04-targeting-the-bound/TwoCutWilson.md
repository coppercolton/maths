# Exact two-cut Wilson conditional variance and the strict momentum threshold

**Private research note; no Yang–Mills gap proof.** This fourth pass replaces a ground-state approximation by an exact paired conditional-variance identity on the periodic Wilson regulator. It gives two independent holdouts for proposed upgrades.

## 1. Moving the near cut and moving the far cut are different losses

Work on a spatial torus with even temporal mesh length 2H (integer site times), and let s be a positive integer with s<H. Let S_t be the sigma field of all spatial links lying in time slice t, without gauge fixing. Choose a finite linear combination F of positive-time, gauge-invariant lattice word representatives supported in times strictly between 0 and H−s. Require this of **all** links on which it depends, including temporal links and plaquette vertices for field approximations. A spatial patch filter uses a periodic discrete spatial convolution; it preserves this temporal support. Define F_s by advancing F by s. This is supported strictly inside (s,H).

Write

    V = E[F_s | S_s,S_H],
    U_n = E[V | S_0,S_H],        U_f = E[V | S_s,S_{H+s}].

Conditional on all links tangential to the two cuts at s,H, the links in the two slabs are independent. Every plaquette crossing a cut in the temporal direction uses links on the cut and in *one* slab, never both, because the cuts pass through sites and plaquettes use one time step. Plaquettes lying entirely on a cut are common boundary factors. Product Haar gives the conditional independence directly, including temporal links, and no Markov assumption about a *compressed* boundary is needed. Therefore U_n=E[F_s | S_0,S_H] and U_f=E[F_s | S_s,S_{H+s}]: the inner conditional law stays the same when adding outer information, and then one uses the tower property.

The same split at 0,H, now with reflection relating the two laws, gives the exact site reflection inner product C_a(2s a)=E|U_n|². This is the standard positive-time half advance of the reflected word, not a pointwise estimate on a microscopic field. The two cut positions s,H+s are translates of 0,H. Time translation invariance, including the word's translation, gives C_a(0)=E|U_f|². These identities hold also for the spatially weighted complex word; reflection includes adjoint/conjugation. Define conditional variance of a complex vector by E|V−E[V|cuts]|². Then

    D_near = E Var(V | S_0,S_H),    D_far = E Var(V | S_s,S_{H+s}),
    C_a(0)−C_a(2s a) = D_near−D_far.                               (1)

Thus a strict patch transfer bound C_a(2s a)≤q C_a(0) is equivalent to

    D_near ≥ (1−q) E|V|² + q D_far.                                (2)

Under the continuum matching and boost criterion from the previous pass, physical half-lag s a→τ>0 and q=exp(−2τ E*) with E*>r (infimum of the nonzero momentum patch radii) would certify invariant mass at least sqrt(E*²−r²). Allowing an additive error vanishing for each fixed combination in the ordered construction is sufficient. A statement for a fixed finite list, or relative on cutoff laws but not stable in the matching, is not enough. The identity above is stated only on even site-reflection tori; an odd-length extension requires handling the opposite link reflection, not pretending its boundary is an integer slice. No ground-state temporal limit, periodic vacuum identification, or far-cut vanishing is used in (1).

## 2. Actual lower-bound attempt and why it misses

Let M_s be the number of spatial sites in a slice. Given every other link, only 3M_s spatial plaquettes and 6M_s adjacent temporal plaquettes depend on the moved slice. Since each normalized real Wilson character lies in [−1,1], the conditional product-Haar density there is between ε and ε^−1 with ε=exp(−18β M_s). Averaging preserves these bounds given S_0,S_H or given S_H only. Use Var(f)=inf_c E|f−c|² to compare both laws, treating the S_H input of V as a parameter. This proves on the actual Wilson measure

    D_near ≥ ε² E Var(V | S_H),     D_far ≤ E Var(V | S_s).           (3)

The second bound is conditional variance monotonicity under adding information. These facts do not give (2): the first coefficient decays exponentially with the number of fine spatial sites times β, and even the relative size of E Var(V | S_H) is uncontrolled. A contiguous bridge has interacting plaquette factors, not independent slice links, and the ordinary product Efron–Stein inequality goes in the upper-bound direction. A conditional link-reveal martingale decomposes the first loss into nonnegative increments, but no lower bound on enough increments in the physical slab is proved. Simultaneously gauge-transforming boundary links preserves the gauge-invariant V and supplies no increment. The needed quantitative estimate must use non-gauge physical propagation and distinguish the two losses.

**Thermal holdout.** A two-state symmetric strictly positive Markov kernel Q with eigenvalues 1,r∈(0,1) is already enough. A bounded edge word can realize any matrix A by F(i,j)=A_ij/Q_ij in the state basis. On a periodic ring of M even steps, for an edge b→b+1 choose A=|ground⟩⟨excited|. The RP norm is Tr[A*Q^(2b) A Q^(M−2b−2)]/Tr Q^M=r^(M−2b−2)/(1+r^M), which *increases* under advancing b. It tends to zero at fixed b as M grows but the ratio for a positive advance is r to a strictly negative power. Thus RP alone cannot even give the cutoff-relative contraction uniformly over all reversible thermal words, and small absolute null errors cannot be divided by cutoff norms.

## 3. Gauge-invariant and color-neutral infrared holdout

Take independent 4D free Maxwell fields with colors indexed by a basis of a compact simple Lie algebra and form the color-neutral, gauge-invariant scalar O=Σ_{a,μ,ν}:F^a_{μν} F^a_{μν}:. Its separated Euclidean two-point function is c/(t²+|x|²)^4 with c>0: Maxwell field strength covariance is obtained by differentiating the 1/(4π²|x|²) Gaussian potential covariance, and Wick gives the sum of squares, nonzero and rotation invariant. Spatial Fourier transforming, start at power 2 (transform π² e^(−t|p|)/t) and differentiate twice in t using [(t²+|x|²)^−j]'=−2j t(t²+|x|²)^−j−1. This yields

    C(t,p)= (cπ²/24) e^(−t|p|)(|p|²t^−3+3|p|t^−4+3t^−5)
          = (cπ²/192) ∫_{|p|}∞ e^(−tE)(E²−|p|²)² dE.

The spectral density vanishes on the light cone itself, but every neighborhood just inside the cone has positive spectral weight. In particular |p|+3/t≤−∂t log C(t,p)≤|p|+5/t. At any patch with radius infimum r>0 pick a nonzero subpacket with |p|<r+δ/2. For positive t>10/δ, its effective Ward energy is below r+δ, and C(t+h,p)/C(t,p)>exp[−h(r+δ)] for h>0 throughout that subpacket. These inequalities survive nonnegative compact time smearing (using t+s+s′≥t) and the spatial momentum integral. This kills strictness inferred merely from singlet selection, collinear kinematic zeros and Ward symmetry. It is a free abelian-color comparison, not the nonabelian Wilson limit; it does not refute a specific Yang–Mills dynamical estimate.

## 4. Combining rare path estimates with normalized probes

The rare bad-path probability is useful and does not by itself yield (2). Suppose on the **same stationary ground-state path law** with slice measure μ one establishes ‖exp(−tH)‖_(L²→Lᵖ)≤C at a fixed physical t>0 and p>2. This is an additional hypothesis, not an outcome here. For endpoint vectors w,v in the vacuum Hilbert space represented as functions of their respective slices, both supported at energy ≤E_max, write w=exp(−tH)exp(tH)w and likewise for v. For any slab-measurable event B, by stationary marginals and Hölder,

    |E[conj(w(X0)) v(Xτ) 1_B]| ≤
        C² exp(2tE_max) P(B)^(1−2/p) ‖w‖₂ ‖v‖₂.                    (4)

B can be a path event; the endpoints need not be independent or B slice measurable. The periodic weak-Wilson defect probability bound extends unchanged to rectangular even tori (site reflections and the 3M−3 determinant count only require even sides for the chessboard step). At fixed a, β and spatial torus, take the temporal length to infinity to get the bound on the ground-state probability for gauge-invariant events in a fixed slab via the positive transfer and its simple Perron eigenvector. This justifies using that probability in (4) *if* the smoothing bound is proved for its stationary law. Neither a periodic proof of (4) nor the matching of altered limit orders for a continuum spectrum follows. No uniform L²→Lᵖ estimate along that Wilson tuning was found. Even a verified (4) discards the crossing contribution and does not prove any strict decay on its complement.

**At a fixed Wilson lattice, without energy restriction.** For a positive-probability gauge-invariant slice event B, the slice vector represented by w=1_B/√μ(B) has norm one and ‖1_B w‖₂=1. There are arbitrarily small such events, for example narrow positive-probability intervals of a spatial plaquette trace for SU(2) under the strictly positive smooth slice law. Bounded invariant slice functions are dense, so continuous spin-network approximations give the same obstruction to any uniform relative estimate based on probability alone. These approximants need not obey any cutoff-uniform energy bound and are not fixed continuum words.

**Energy restriction alone fails uniformly.** For finite-volume free Maxwell, pick the lowest nonzero transverse oscillator of energy ω=2π/L_phys. Let R be the sum of squares of d′ standard Gaussian coordinates combining the two real sine/cosine modes and all colors, so R is invariant under spatial translations and global color rotations. For w_n=R^n/‖R^n‖₂ the energy is at most 2nω (Hermite polynomial degree), which stays bounded taking n proportional to 1/ω. Under |w_n|² dμ the law of R is χ²_(d′+4n), but under μ it is χ²_d′. Thus μ(R≥2n) is exponentially small in n, while ‖1_{R≥2n} w_n‖₂→1. One can multiply by a fixed independent color-neutral nonzero momentum oscillator polynomial if a patch is desired and if the finite total energy budget permits that fixed energy. This is a rare collective-coordinate event, not a local Wilson defect detector. In the same holdout the Gaussian smoothing operator itself fails the uniform L²→Lᵖ bound: for 0<b<1/4, e^(bR) lies in L²; after time t, the exponent of R becomes bρ²/[1−2b(1−ρ²)], with ρ=exp(−tω). The result is not in Lᵖ when 2b[1+(p−1)ρ²]≥1. Such b exist for large L_phys at any fixed t. A detector-specific bound not relying on unrestricted smoothing remains possible, but requires an actual estimate.

**Sources.** [Osterwalder–Seiler](https://doi.org/10.1016/0003-4916(78)90039-8) and [Lüscher](https://doi.org/10.1007/BF01614090) give the lattice reflection/transfer foundations. [Comparator Ward law](https://raw.githubusercontent.com/yang-mills-group/OpenAI-YM-20261104/main/lean/YangMills/StressTensor.lean) provides the translation-flux identity, not its strict spectral sign. For standard free abelian conformal correlators see [Osborn–Petkou](https://arxiv.org/abs/hep-th/9307010). The derivations above are on paper; the formalizer's separate arithmetic witnesses do not formalize the gauge-integral or continuum argument.
