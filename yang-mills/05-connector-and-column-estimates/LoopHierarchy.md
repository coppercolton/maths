# Finite-rank-gauge Wilson loop hierarchy: a controlled connector channel

**Fifth Yang–Mills pass.** A finite-N estimate on the genuine weak-coupling Wilson law controls the colored remainder of joining two loops. It does not bound the connected singlet correlation that the mass gap requires. No large-N factorization or strong-coupling convergence is assumed.

## 1. A quantitative one-link lemma at arbitrary coupling

Let G be a compact matrix Lie group with identity component G°, R a fixed finite-dimensional unitary representation, and V₀ the subspace fixed by G°. The orthogonal complement V₁ is G-invariant because G° is normal. Consider a conditional link law ν(dg)=Z⁻¹exp(β f(g)) dg, β≥0, where the second derivative of f(g exp(tu)) is uniformly bounded by C||u||². The bound is independent of the exterior configuration for a Wilson link: f is the sum of at most six normalized real-trace plaquette staples, and the action representation is fixed. We claim
```
|| ∫R(g)dν(g) |_{V₁} || ≤ 1 − c_R/(1+β).                 (1)
```
Constants can depend on G, the (fixed) action and probe representations, not on the volume, lattice spacing, or frozen neighboring links.

**Proof.** Choose an invariant metric on the Lie algebra and r=r₀(1+β)^−1/2. Put W(g)=exp(β f(g)). For each g, choose the half-ball H_g={||u||≤r: d f_g(u)≥0}, choosing any half if the derivative vanishes identically. Taylor's inequality gives W(g exp u)≥exp(−Cβr²/2)W(g) there. For any unit v∈V₁ and any constant vector w, the first jet of R(g exp u)v−w is R(g)v−w+R(g)dR(u)v. The sum of squares of the coefficients of this linear term is at least λ_R>0: the compact Lie algebra generators have common kernel exactly V₀, and V₁ is finite dimensional. The covariance matrix of a uniform unit half-ball, centered on its own mean, is positive definite with the same two eigenvalues in every rotated orientation. Consequently the L² distance of the linear jet to the constants on H_g is ≥c r^(d/2+1), d=dim G. The L² Taylor error is O(r^(d/2+2)), uniformly in g and v. Reducing r₀ gives
```
∫_{||u||≤r} W(g exp u) ||R(g exp u)v−w||² du ≥ c W(g) r^(d+2).
```
Integrate over g with Haar. Right invariance changes g exp u back to g at every fixed u, so the left side equals Vol(B_r) times ∫W(g)||R(g)v−w||²dg. (The u integration is simply Lebesgue in the Lie algebra; no logarithm-coordinate Jacobian is asserted.) Cancel the volume, divide by Z, and set w=∫R(g)v dν(g). The variance is 1−||w||²≥c r², proving (1). If G is disconnected this only concerns V₁; fixed vectors for G° cannot be discarded by this argument. The adjoint action on a simple Lie algebra has no such fixed vectors.

**SU(2) check.** The six SU(2) staples add as quaternions. Their sum is r′V with r′≤6 and V unitary, so the conditional law is a translate of exp(κτ(U)) Haar, κ=βr′, τ=Tr/2. On the adjoint the central mean has scalar I₃(κ)/I₁(κ), with value 0 at κ=0. This follows from χ_ad=sin(3θ)/sin θ and Haar weight proportional to sin²θ; the integral Bessel differences are I₂−I₄ and I₀−I₂. The recurrence gives the displayed ratio after dividing by 3. Since I₃/I₁=1−4/κ+O(κ⁻²), the order of (1) cannot in general be improved when the staples are all aligned.

## 2. Conditional connector estimate, with exact singlet left behind

Let C run along m geometrically distinct, unoriented links (so each oriented variable occurs once, in one direction or its inverse) between two endpoint loops A,B. For a straight non-wrapping coordinate path all its links share no plaquette. For any nonrepeating path, select an independent set of at least m/19 in the link conflict graph: one link belongs to at most six four-edge plaquettes, so degree ≤18. Condition on all other links; the selected variables are independent with one-link Wilson laws because no plaquette uses two of them. Assume endpoint matrices and any spectator S do not depend on the selected links. The other connector factors are fixed unitaries, and the norm of the expected R(U⁻¹) equals that of the adjoint of the expected R(U). Multiplying conditional independent factors gives
```
|| E[R(C)|exterior] |_{V₁} || ≤ exp[−c_R m/(1+β)].
```
If some endpoint links cannot be selected, take m to count the available nonrepeating links before the independent-set selection. If the connector retraces a selected link, the product argument does not apply.

For SU(N) in its defining representation, decompose A=A₀+τ(A)I and B=B₀+τ(B)I into traceless and scalar parts. This is an exact representation identity, including after translating or reflecting the geometry:
```
τ(A C B C⁻¹) = τ(A)τ(B) + N⁻¹Tr(A₀ Ad(C) B₀).
```
The second term lies in the adjoint transport channel, so
```
| E S[τ(A C B C⁻¹)−τ(A)τ(B)] |
 ≤ N⁻¹ exp[−c m/(1+β)] E[ |S| ||A₀||_HS ||B₀||_HS ].       (2)
```
For group-valued endpoint holonomies the Hilbert–Schmidt product is at most N. More generally for arbitrary gauge groups use the orthogonal projection onto the G°-commutant in the endomorphism representation; only its complement is estimated, and components outside G° may act nontrivially on that commutant. On the actual comparison trajectory β=O(log(1/a)), a connector of fixed physical length has m≍1/a. Thus the colored error vanishes faster than any power of a. The same is true for explicitly controlled insertion/spectator factors with log norms o(m/(1+β)), including polynomial or logarithmic growth. This is an exact conditioned estimate, not a pointwise inequality on individual holonomies.

This closes only the *connector-dependent* remainder. The scalar τ(A)τ(B) survives **unchanged** under the conditional integration and can still fluctuate jointly with the exterior. Equation (2) replaces the two-trace expectation by a joined trace up to a small remainder; it does not replace it by the product of the two expectations. The joined loop has a retraced colored path whose scalar part is unsuppressed. Thus the result cannot be promoted to the physical mass-gap estimate or a continuum area law. The comparator matches finite local stencils and ordered separated moments; it does not identify the renormalization of macroscopic joined lines or authorize coefficient bounds on arbitrary growing loop expansions. Any such transfer to fixed renormalized tokens must prove the weighted norm hypotheses rather than assuming them.

## 3. Exact loop equation and why ordinary weighted contraction fails

Take SU(2), normalized τ, and Wilson action S=Σ_p(1−τ(U_p)). Write L_β=Σ_e(Δ_e−β∇_e S·∇_e) for the reversible mathematical Langevin generator in the link metric −Tr. For smooth F,G, finite-volume Haar integration by parts gives
```
Cov(L_β F,G) = −Σ_e E⟨∇_e F, ∇_e G⟩
```
using the bilinear convention (conjugate G for a sesquilinear version). The RHS vanishes for edge-disjoint supports. This operator is not the physical time-translation Hamiltonian. Use an orthonormal anti-Hermitian basis of su(2) and the standard Fierz identity. For a common positively oriented edge, choosing the holonomies A,B based at its tail gives
```
Σ_b D_b τ(A) D_b τ(B) = 1/4 [τ(A B⁻¹)−τ(A B)].
```
A simple loop ℓ using each unoriented link only once has ΔWℓ=−(3/2)|ℓ|Wℓ. Its exact covariance row with edge-disjoint G is therefore
```
Cov(Wℓ,G) = β/(6|ℓ|) Σ_{e∈ℓ,p∋e}
                 Cov(W_{ℓ#p⁻¹} − W_{ℓ#p}, G).
```
Orient the plaquette traversal consistently with the loop occurrence; τ invariant under inversion permits the matching convention. For a repeated edge, derivatives also hit distinct occurrences and give the finite-N splitting terms; if G shares an edge the integration-by-parts term is the joining/merger correction, not zero. SU(2)'s prior single-trace closure is exact Cayley–Hamilton: τ(A)τ(B)=½[τ(AB)+τ(AB⁻¹)]; products of rooted traces become convex combinations of single traces. This keeps the raw ℓ¹ mass and rooted total written length but is not stable in an unrooted support/length norm: moving B's base to A inserts two traversals of a connector of length d, yielding an exp(2αd) cost in the corresponding exponential weight. Positive averaging of the joined terms alone does not preserve locality. For general SU(N), the fundamental signed trace identity allows N+1 factors to be reduced iteratively to at most N through other permutation cycles, not an analogous convex bound.

A simple local planar rectangle already exposes the naive absolute row sum. Each edge has four incident plaquettes that leave its plane and meet ℓ only in that edge; their two deformations have distinct written reduced lengths |ℓ|+2 and |ℓ|+4. These are distinct in the formal cyclic loop alphabet. The absolute covariance row with weight exp(α a|ℓ|), α≥0, is at least (2β/3)(exp(2αa)+exp(4αa)). It diverges on the matched weak sequence. This rules out that particular unsigned length-weight contraction, not an estimate in a quotient norm retaining cancellations or a centered OS-word norm.

A separate exact **local** stress test for that missing cancellation: in the one-plaquette SU(2) Wilson law, X=τ(U), and Z=β(1−X) converges in all moments to Gamma(3/2,1), because its density on [0,2β] is proportional to e^(−z)√z√(2−z/β). This gives κ₃(Z)→3. The signed deformation with A=B=U is D=1−τ(U²)=2(1−X²); then β Cov(D,Z)=4 Var(Z)−2 Cov(Z²,Z)/β→6. Thus fine-link concentration does not by itself make a normalized paired deformation or centered third cumulant small. This uses an overlapping single-plaquette probe, not a counterexample to the separated 4D limit. To establish the actual gap one still needs a signed, separation-sensitive neutral estimate in the OS norm of all matched physical words. There is no derivation of that estimate here.

## Verified primary context

- [Simon–Yaffe, rigorous perimeter upper bound](https://doi.org/10.1016/0370-2693(82)90815-2) uses an external-charge transfer-matrix comparison with a different exp(−O(β)) coefficient, not the neutral mass gap. This is relevant prior art, not a claim that perimeter suppression is new.
- [Shen–Smith–Zhu, finite-N master loop equations](https://doi.org/10.1214/24-EJP1090) and [Kazakov–Zheng, SU(2) single-trace closure](https://link.springer.com/article/10.1007/JHEP03%282025%29099). The trace-algebra extension is classical [Razmyslov](https://doi.org/10.1070/IM1974v008n04ABEH002126).
- [Wilson action](https://raw.githubusercontent.com/yang-mills-group/OpenAI-YM-20261104/main/lean/YangMills/WilsonLattice.lean), [actual local token/reflection data](https://raw.githubusercontent.com/yang-mills-group/OpenAI-YM-20261104/main/lean/YangMills/LatticeFields.lean), [cutoff trajectory](https://raw.githubusercontent.com/yang-mills-group/OpenAI-YM-20261104/main/lean/YangMills/CutoffTrajectory.lean), and [continuum contract](https://raw.githubusercontent.com/yang-mills-group/OpenAI-YM-20261104/main/lean/YangMills/Existence.lean).
