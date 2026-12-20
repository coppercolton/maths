# Replica-odd transfer, exact gauge-orbit conditioning, and an actual Wilson holdout

Sixth-pass note. The reductions and counterexamples below do not establish a Yang–Mills mass gap.

## 1. Exact normalization and replica spectrum
Let T be the positive vacuum-normalized transfer on a physical Hilbert space with a unique unit vacuum Ω. Set Q=Ω⊥ and R=T|Q. For independent copies the transfer is T⊗T. Its odd space for replica exchange splits orthogonally as
```
Λ²H = (Ω∧Q) ⊕ Λ²Q,
(T⊗T)|Λ²H = R ⊕ R^∧2.
```
The map v↦(v⊗Ω−Ω⊗v)/sqrt(2) is an isometry and intertwiner. It is exactly the space tested by centered one-copy differences, not generally the whole odd sector. Since ||R^∧2||≤||R||²≤||R||, the unrestricted odd norm is *equal* to the one-copy nonvacuum norm. The identity does not offer a stronger gap.

In a positive-energy Poincaré phase with at least one nonvacuum sector, write m for the infimum of invariant masses in the nonvacuum spectral support, allowing m=0. The spectrum condition and boosts give one-copy energy infimum sqrt(m²+|p|²) at each nonzero spatial momentum p, as a statement about joint support, not necessarily an eigenvector. The support of the other block lies in the closure of sums of two nonvacuum momenta. Future causal vectors with invariant masses m₁,m₂ have sum of invariant mass at least m₁+m₂, by the reverse timelike Cauchy–Schwarz inequality (and continuity at null vectors). Thus the excited×excited block cannot lower the energy edge already present via Ω∧Q. At finite lattice momenta no boost relation was used, and a product block must be audited instead of assumed harmless by relativistic kinematics.

For an unselected mixture of phases with phase-dependent means m_χ(F), the covariance of independent copies gives the total covariance
```
Cov_mix(F,G) = ∫ Cov_χ(F,G) dπ(χ) + Cov_π(m_χ(F),m_χ(G)).
```
The second term is a zero-energy phase mode, not physical decay within a chosen vacuum. In Hilbert language a multidimensional invariant space can have a nonzero vacuum∧vacuum sector. Conditioning both copies on the same phase and independently sampling internally instead yields only the first term; the fiberwise same-vacuum wedge vanishes. This is a different doubled law, not independence under the unselected table. If the phase is available only as a reconstructed state, the same formula is read algebraically in terms of expectations. Nonzero momentum also removes vacuum–vacuum contamination, but leaves the exact Ω∧Q channel.

## 2. What can be recovered with true gauge-invariant boundary conditioning
At any finite Wilson cutoff let S be complete boundary link information shielding two sets of fields as classical regions. For gauge-invariant observables F and G in the two interiors, raw conditional independence says E[FG|S]=m_F(S)m_G(S). The means are invariant under the action on S of all gauge choices at its vertices: apply those transformations globally, use invariance of the measure and of F,G, and average over the compact boundary gauge group to obtain invariant versions. On the compact gauge-orbit quotient this factors through the full boundary orbit [S]. The tower property therefore gives
```
E[FG|[S]] = E[F|[S]] E[G|[S]].
```
It applies to bounded functions of all gauge-invariant interior observables, not only to single Wilson loops. A few selected boundary characters need not determine the full boundary orbit.

Disintegrate on [S], and sample two copies independently in the chosen conditional law. Their half mean squared difference is precisely E Var(F|[S]); for nested boundary observations the difference of the losses is a positive martingale increment by total variance. This is an exact way to synchronize a *gauge-invariant* conditioning step without assuming raw relative links are close. It deliberately changes the replica coupling and is not an event of positive measure under two independent unconditional copies. It also does not prove contraction between two **crossed, nonnested** periodic cuts. With N,F the two observation sigma algebras and U=N∨F, each loss Var(V|N or F) in expectation contains the same residual E Var(V|U), plus the respective loss for E[V|U]. Their difference can have either sign until a genuine relative comparison of the crossed orbit observations is proved.

**Why a raw link swap/alignment does not give that comparison.** A partial swap of elementary links need not descend to the pair of gauge orbits. In one plaquette with differing swap flags on adjacent edges, start both copies flat. Pure-gauge one copy by a noncentral g at their shared vertex and then swap the prescribed edges. The resulting two plaquette traces are those of g and g⁻¹ instead of the identity. Taking identical flat representatives and swapping gives identity traces. Thus the same original orbit pair can give different output orbit pairs. On a connected cubic plaquette lattice, enforcing a constant swap flag on each plaquette forces a global flag (share edges); this is a restriction on this raw-link prescription, not on all possible orbit couplings.

More strongly, under independent Wilson copies, fix any forest of edges in one copy. Conditional on arbitrary gauge-invariant data of that copy and any independent data of the other copy, the first-copy links of the forest have **product Haar**. Indeed simultaneous vertex gauges act transitively on all edge assignments of a forest (choose a root per tree and recurse). Their unique invariant probability is product Haar, which one can explicitly obtain by applying independent vertex Haar gauges to any starting assignment. This proves the assertion by gauge averaging, or by conditional disintegration. Therefore the raw relatives U_e^(1)(U_e^(2))⁻¹ along any fixed self-avoiding path of ℓ edges have iid Haar under that conditioning. Even conditioning both copies to be flat via an invariant fixed-orbit law does not imply raw relative alignment. For τ small, the probability such a path lies entirely in the group ball B_τ of the identity is Haar(B_τ)^ℓ. The number of paths from a fixed vertex is at most 2d(2d−1)^(ℓ−1), ruling out the needed long raw-aligned path by a simple union bound. This concerns independence, not the deliberately synchronized boundary-orbit coupling.

## 3. An actual finite SU(2) Wilson charged–neutral separation
Work on a cubic periodic spatial lattice of side L≥5 and use the physical one-slice Wilson transfer
```
T=M K_β M,
K_β=⊗_e k_β*,   k_β(g)= exp(β χ_(1/2)(g)/2)/∫ exp(β χ_(1/2)/2),
M=exp(−S_sp/2).
```
Here χ_(1/2) is the fundamental SU(2) character, Haar is normalized, and equivalent overall transfer normalizations cancel. On the gauge-invariant subspace one can use the above kernel (or its equivalent gauge average). It is strictly positive and compact at this fixed cutoff. The positive Perron vector is invariant under spatial translations and center sheets.

Let C_i multiply by −I the links crossing a fixed dual sheet perpendicular to direction i. This commutes with T because plaquettes have even intersection with the sheet. The electric sector considered is odd under C_i, not an open line with external charges. In a gauge-invariant Peter–Weyl expansion, the vertex gauge −I forces each vertex to have an even number of incident half-integer-representation links. The corresponding edge graph decomposes into mod-2 cycles. Odd C_i charge implies one such cycle crosses the dual sheet an odd number of times, so lifts to a path with nonzero winding number in direction i and contains at least L edges. The restriction of one-link K_β to functions odd under g↦−g has norm ≤sinh β: the odd part of its normalized kernel is sinh(β χ_(1/2)/2) divided by a normalization at least 1, and its L¹ norm is at most sinh β. The unrestricted kernel norm is 1. For small β, the charged transfer norm therefore obeys
```
||T_−|| ≤ ||M||² (sinh β)^L.
```

For a neutral comparison take any nonzero allowed spatial lattice momentum p. Let z be the Fourier sum of translates of a fixed oriented elementary plaquette character χ_(1/2)(U_plaq). It is nonzero: distinct translates have distinct supports when L≥5, and their Haar inner product vanishes by integrating a link belonging to only one plaquette. Every term transforms trivially under all center sheets. Each is an eigenfunction of K_β with eigenvalue μ_(1/2)(β)^4 because only its four links carry the fundamental irrep. By Schur's lemma and Haar orthogonality, the one-link eigenvalue is ∫χ_(1/2)(g) k_β(g) dg /2 = β/4+O(β³). The trial vector M⁻¹z has the same momentum and center charge, hence is vacuum-orthogonal. Its Rayleigh quotient gives
```
||T_{neutral,p}|| ≥ μ_(1/2)(β)^4 / ||M⁻¹||².
```
Consequently the charged/neutral-p transfer ratio is O_L(β^(L−4)) as β↓0 at a fixed L. The same ratio holds after dividing both blocks by the same vacuum eigenvalue. By compactness an actual positive neutral-p transfer eigenmode realizes the lower edge of energy (the trial vector need not itself be an eigenvector). Wedge that mode with Ω in the other copy: it is separately center-neutral in both copies, replica-odd, and has exactly the same normalized transfer eigenvalue. Thus charged contraction can be arbitrarily stronger than neutral odd decay for the *actual Wilson action*, even testing nonzero momentum, with the proper vacuum normalization. This disproves a charge-to-neutral ordering based on gauge symmetry or exchange alone. The estimate is at strong coupling on fixed lattices and is not uniform in L; it does not disprove either confinement or a gap on the weak-bare Yang–Mills trajectory.

Primary sources for standard inputs: [Lüscher, positive Wilson transfer](https://doi.org/10.1007/BF01614090); [Osterwalder–Seiler, gauge field theories on a lattice](https://doi.org/10.1016/0003-4916(78)90039-8); [’t Hooft, electric and magnetic flux](https://doi.org/10.1016/0550-3213(79)90595-9); [Wilson, confinement](https://doi.org/10.1103/PhysRevD.10.2445). No historical novelty is claimed for the standard transfer, conditioning, or center-parity ingredients.

### Fixed strong coupling, large-volume strengthening (neutral momentum unspecified)
The preceding separation can also be made uniform at a sufficiently small *fixed* β, if the comparison is with the second neutral eigenvalue without prescribing its momentum. For each simple winding cycle C define J_C=I on its links tensor K_β on the other links. These operators are jointly diagonal with K_β on the Peter–Weyl link sectors. On a charged spin network at least one such cycle has all its links half-integer, so the K_β eigenvalue is bounded by that J_C eigenvalue times (sinh β)^|C|. Thus on the charged subspace, in quadratic form order,
```
K_β ≤ Σ_{winding C} (sinh β)^|C| J_C .
```
Congruence by M preserves the charged subspace. Delete from the spatial multiplier just the plaquettes touching C, writing M=B_C M_R. The deleted plaquette count is at most 2(d−1)|C|. With nonnegative Wilson plaquette action these weights give (sup B_C/inf B_C)^2≤exp(4(d−1)β |C|). The operators M_R K_β M_R and M_R J_C M_R have the same norm λ_R: they factor into the identical rest transfer with Markov convolution or identity on the C links, respectively. The decoupled positive Perron vector is gauge invariant; pulling it back by B_C⁻¹ in the Rayleigh quotient gives λ₀(T)≥(inf B_C)^2 λ_R. Consequently ||M J_C M||/λ₀(T)≤exp(4(d−1)β |C|). There are at most N·2d·(2d−1)^(ℓ−1) candidate cycles of length ℓ rooted anywhere among N spatial sites, and winding forces ℓ≥L. Setting q=(2d−1)sinh(β)exp(4(d−1)β), one obtains
```
||T_−||/λ₀(T) ≤ [2d/(2d−1)] N q^L/(1−q),     q<1.
```
For a volume-uniform neutral lower bound perform the same deletion on the four links of one elementary plaquette. The decoupled transfer then has two orthogonal center-neutral vectors, constant and fundamental plaquette on these links tensored with the rest Perron vector, with eigenvalues λ_R and λ_R μ_(1/2)^4. Pull their span back by B_C⁻¹ and use minmax; λ₀(T)≤(sup B_C)^2 λ_R. The second neutral eigenvalue after vacuum normalization is at least exp(−16(d−1)β) μ_(1/2)^4, independent of volume. Thus at fixed sufficiently small β the normalized charged norm divided by this neutral odd norm tends to zero exponentially as L grows on cubic tori. This argument does not locate the volume-uniform neutral lower bound in a prescribed momentum sector; the earlier fixed-volume argument does locate it at any nonzero allowed momentum. Neither statement is a result at weak bare coupling.
