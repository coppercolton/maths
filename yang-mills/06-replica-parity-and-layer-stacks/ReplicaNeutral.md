# Neutral replica covariance: an ordered conditional Wilson counterexample

**Sixth Yang–Mills pass.** In the actual finite 4D periodic SU(2) Wilson law, the conditional swap-odd channel can support uniformly long-range correlations of disjoint gauge-invariant plaquette probes, even when every prescribed plaquette is weak-field. This rules out an exterior-uniform replica contraction, not an averaged Wilson bound or a mass gap. A second exactly solvable Wilson calculation on a cube boundary isolates a neutral representation channel without conditioning on a special exterior.

## 1. The two-copy identities and conditioning being tested

Take independent Wilson configurations U,V at the same β. For real gauge-invariant observables F,G set ΔF=F(U)−F(V). Then ⟨ΔF,ΔG⟩/2 = Cov(F,G). Let ℳ record the unordered pair {U_e,V_e} separately on every oriented positive link e. Given representatives (u_e^+,u_e^−) of each pair, let η_e∈{±1} indicate the labelling into the first copy, so U_e=u_e^(η_e), V_e=u_e^(−η_e). The exact conditional label law, relative to independent fair spins before tilting, is proportional to
```
exp[ β Σ_p (τ(U_p(η)) + τ(V_p(η))) ],    τ=Tr/2 .
```
This follows from product Haar on all links and the Wilson product density; pair-swapping preserves that product reference measure. Equal pairs may be assigned redundant fair labels, since they do not change either configuration. Global label reversal exchanges replicas and leaves the conditional density unchanged, so E(ΔF|ℳ)=0 and
```
Cov(F,G) = (1/2) E[ Cov(ΔF,ΔG | ℳ) ].
```
Thus the physical covariance is an *averaged* swap-odd covariance. Color and swap parity are different symmetries: a difference of two local traces is invariant under gauge transformations in each copy, yet is globally swap-odd. It is not in a nontrivial continuous gauge representation to which the colored connector contraction can apply.

## 2. An ordered conditional swap model inside the 4D Wilson support

Use an even periodic lattice side L≥4. Select the temporal bonds from t=0 to t=1. At each spatial site x prescribe the unordered pair {diag(e^(iθ),e^(−iθ)),diag(e^(−iθ),e^(iθ))} on that temporal bond, except at two holes where both copies are the identity. These are the active swaps. Prescribe both copies to be the identity elsewhere with two exceptions: take two active probe sites x₁,x₂ in the plane x₃=0; their holes are the corresponding neighbors x_i+e₃, out of the plane. On the spatial link from x_i to its hole at t=1, prescribe the same matrix diag(e^(iψ),e^(−iψ)) in both copies. The probes may be chosen far enough apart that all these links and their probe plaquettes are disjoint.

All prescribed matrices commute. For an active slab plaquette on spatial bond x→y, its angles in the two copies are φ+θ(η_x−η_y) and φ−θ(η_x−η_y), with inactive θη=0 and φ the common spatial angle difference. Thus the sum of its normalized traces is 2cos φ·cos[θ(η_x−η_y)]. For active-active bonds φ=0 and
```
2β cos[θ(η_x−η_y)]
  = 2β cos²θ + (2β sin²θ) η_x η_y .
```
On a hole bond the trace sum is independent of the one active spin, even if φ=ψ. All remaining plaquettes produce constants or the other nearest-neighbor bonds in this slab. The conditional law of the active η is therefore **exactly** zero-field ferromagnetic Ising on the spatial 3D torus with two deleted vertices, coupling J=2β sin²θ.

At a probe plaquette p_i, define F_i(U)=β(1−τ(U_p_i)). Its measurable swap difference is
```
ΔF_i = 2β sinψ sinθ · η_{x_i}.
```
This is a genuine gauge-invariant scalar plaquette probe of each copy, and conditional mean zero by symmetry. Its conditional L² norm is |2β sinψ sinθ|. Divide by that value to obtain unit-norm probes with inner product ⟨η_x₁η_x₂⟩. Orient the two probe plaquettes consistently for the displayed sign. Under θ=b/√β, ψ=b′/√β with fixed b,b′>0, the normalization tends to 2bb′ and J→2b². Every plaquette in either prescribed copy has angle bounded by a constant times 1/√β, uniformly over all η. In particular 1−τ(U_p)=O(1/β). Choosing b a sufficiently large fixed constant gives low-temperature swap order **while all prescribed plaquettes stay in a fixed weak-field envelope**. The implication only refutes a scheme whose good-field threshold permits those fixed constants; it is not an assertion of order below every smaller threshold.

**Uniform finite-period correlation.** Expand e^(Jση)=e^J[(1−p)+p·1_{σ=η}] with p=1−e^(−2J). Summing the spins gives bond weights proportional to 2^{#clusters}; conditional on bonds, each cluster has an independent fair sign. Thus ⟨η_x₁η_x₂⟩ is a connection probability. Given all other bonds, the minimum open probability is p/(2−p)=tanh J (an edge joining two distinct components). Sequential uniform coupling therefore dominates independent bond percolation at parameter tanh J on the entire intact 2D coordinate plane containing the probes. Write q=1−tanh J. In the planar torus if the probes do not connect, the dual of the cut around the first open component is an even subgraph of closed edges, and decomposes into simple cycles. A path between the probes crosses the cut an odd number of times. Hence a contractible dual cycle encloses one endpoint, or there is a noncontractible cycle of length at least L. The first type is bounded by CΣ_{k≥4}k²(3q)^k after lifting to the square lattice and counting possible starts within distance k of an endpoint. The second is bounded by CL²Σ_{k≥L}(3q)^k. For sufficiently large fixed J their sum is less than 1/2 uniformly in L≥4. Thus these normalized conditional gauge-invariant probes have inner product at least 1/2, even when their distance is of order L. This is compatible with a fixed physical region and distances of order 1/a on the Wilson cutoff trajectory.

**Support, gauge, and probability.** The formula on finite label spins is continuous in the chosen ordered representatives, including where the two are equal. Unit probe norms are nonzero in the example and thus stable in a neighborhood. Slightly split all degenerate pairs and take sufficiently small open neighborhoods; these have positive product Wilson measure at each finite β,L (the density is strictly positive). Such neighborhoods violate any claimed *all-exterior* neutral swap contraction, or an almost-sure upper bound uniform in distance. The conditioning is on raw edge pairs, covariant under a common gauge rotation, not an averaging over independently gauged pair orbits. A different coarser/gauge-fixed decomposition is not disproved.

The example does not contradict averaged decay. Indeed the active temporal links are a matching, hence a forest. Under any gauge-invariant finite Wilson law the links on a forest have joint product Haar: average over independent vertex gauge transformations and integrate the tree from its leaves; the result is independent of the original link values. The two copies are independent. Requiring merely the relative product U_e⁻¹V_e to be within O(β^(−1/2)) of identity on m such links already has probability ≤(Cβ^(−3/2))^m, since the relative product is Haar on SU(2). The prescribed neighborhoods may be chosen inside that event and are very rare. No lower bound on the original unconditioned covariance follows.

## 3. A separate neutral finite-graph formula: the cube boundary

Use the Wilson action on the sphere consisting of the six faces of a single cube, with one variable per edge and no exterior plaquettes. This is a different finite graph, not the 4D periodic comparator. It gives a clean unconditional check with truly disjoint opposite plaquettes. Let n be the number of faces on a spherical plaquette complex (n=6 for the cube), w(g)=e^(βτ(g)), d_j=2j+1 the SU(2) dimensions, and
```
c_j = d_j⁻¹ ∫ w(g)χ_j(g) dg = (2/β) I_{d_j}(β)>0,
p_j = d_j² c_j^n / Σ_r d_r² c_r^n,
r_j = c′_j/c_j .
```
Using Haar character orthogonality on each edge, adjacent oriented faces carry the same representation; the face, edge, and vertex dimension factors yield d_j^(F−E+V)=d_j². Inserting τ on one face replaces c_j by its β derivative there. Hence exactly
```
Cov(τ(U_p), τ(U_q)) = Var_{j∼p}(r_j)   (different faces p,q).
```
The remainder here is an explicit *shared neutral representation* variance, not an unremoved colored connector. There is no factorization assumption. The same formula also follows by tree gauge and the spherical convolution w^{*n}(1).

At fixed n and β→∞, tree gauge gives n−1 face holonomies with product-Haar prior and last holonomy inverse to their product (conjugations do not affect trace). The density is proportional to the product of the n Wilson face weights. At its unique minimizing tuple all independent face holonomies are identity. Write g_i=exp(i y_i·σ/√β) in Lie-algebra coordinates. On bounded sets the last log has rescaled vector −Σ_{i<n}y_i+o(1), and the leading density is proportional to exp[−(Σ_{i<n}|y_i|²+|Σ_{i<n}y_i|²)/2]. Integrals and all fixed energy moments converge by Gaussian domination of the first n−1 energies in a small chart, triangle control of the product distance, and exponential suppression outside the chart. Thus the limit is n independent standard N(0,I₃) vectors conditioned on sum zero. Z_i=β(1−τ(U_{p_i})) tends with moments to |y_i|²/2; for i≠j,
```
Cov(Z_i,Z_j) → 3/(2n²),   Var(Z_i) → (3/2)(1−1/n)².
```
Normalized opposite-face correlation tends to 1/(n−1)²=1/25 for the cube, unchanged in the swap-odd Hilbert realization (Z_i(U)−Z_i(V))/√2. This is not a masslessness diagnosis; it is a positive exact model of the neutral degree of freedom copy-odd projection does not remove.

## Sources and open step

[Actual periodic Wilson action](https://raw.githubusercontent.com/yang-mills-group/OpenAI-YM-20261104/main/lean/YangMills/WilsonLattice.lean), [matched local Wilson data and cutoff behavior](https://raw.githubusercontent.com/yang-mills-group/OpenAI-YM-20261104/main/lean/YangMills/LatticeFields.lean), [continuum contract](https://raw.githubusercontent.com/yang-mills-group/OpenAI-YM-20261104/main/lean/YangMills/Existence.lean); [Edwards–Sokal joint spin/bond representation](https://doi.org/10.1103/PhysRevD.38.2009); [Lévy surface convolution and holonomy construction](https://arxiv.org/abs/math/0101239). The necessary new input is a genuinely **averaged**, separation-sensitive neutral estimate for all matched renormalized words in the reflected physical norm. Uniform colored connector contraction and uniform good-field conditional swap mixing cannot substitute for it.
