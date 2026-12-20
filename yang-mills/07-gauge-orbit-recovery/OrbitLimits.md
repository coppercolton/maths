# Gauge-orbit cuts and registration: what exact normalization does not buy

**Seventh Yang–Mills pass.** The orbit projection and separator are exact. The following are exact tests of the proposed missing contraction. They do not prove masslessness or a positive mass gap for continuum pure Yang–Mills.

## 1. Exact quotient and a gauge-invariant interior Gaussian holdout

On a finite lattice split into two slabs along complete common boundary slices, conditional independence holds given the boundary links. A site gauge transform on shared boundary vertices extends to either side by using the identity on interior vertices. Because each side's law is covariant and its reports gauge invariant, their conditional laws depend only on the boundary gauge orbit O. Conditional independence therefore persists for invariant reports given O. For F and G on opposite slabs,
```
Cov(F,G)=Cov(E[F|O],E[G|O]).
```
Two interiors freshly drawn independently with a **shared** O reproduce this factorization, not an unconditional independent pair. For a stationary conditional resampling block the Dirichlet form on F is E Var(F|O), so a genuine missing estimate is how much of a physical normalized word remains unexplained by its cut orbits. For purely orbit-measurable functions nothing is unexplained.

There is a stronger holdout using **interior** gauge-invariant words: noncompact free lattice Maxwell at nonzero spatial momentum p. Spatial Fourier decomposition and exact gauge quotient remove the gradients; the two transverse components remain. An independently specified zero/harmonic sector is irrelevant here. For p along direction 1, F₁₂(p) is a nonzero constant times the transverse A₂(p) and is therefore an actual gauge-invariant mode. Its positive quadratic action has time precision 2+hat(p)² on the diagonal and −1 on each neighbor; consequently its stationary two-time covariance is proportional to q^|j| with q=exp[−arcosh(1+hat(p)²/2)]. Normalizing one real component to variance 1 gives an AR(1) variable X_j. Given **both** cut orbits at times −n,+n, all other transverse Gaussian modes are independent of this variable. The relevant endpoint covariance matrix has diagonal 1 and cross q^(2n). Gaussian regression gives
```
E[X₀ | O] = q^n (X_−n+X_n)/(1+q^(2n)),
E Var(X₀ | O)/Var(X₀) = (1−q^(2n))/(1+q^(2n)).
```
At physical cut distance n a→T and fixed physical p this tends to tanh(T|p|), vanishing in the subsequent soft-momentum limit. For the centered Wick square of a unit-variance component, the unexplained fraction is 1−[2q^(2n)/(1+q^(2n))]² by Gaussian conditional Hermite identities. One can sum over free colors, or use the complex circular sine/cosine mode and its centered square to give a color-singlet word at nonzero total momentum 2p. The latter has one-slab correlation q^(2n)→e^(−T|2p|), exactly the continuum light-cone boundary, no strict excess. This is a Gaussian abelian-color holdout, not the pure nonabelian Wilson trajectory. It falsifies deductions from exact orbit conditioning and time separation alone.

## 2. Exact compact Wilson orbit kernel: central torons

For a finite spatial torus in temporal gauge, the gauge projection is Haar integration over site transformations on a time slice. The one-step physical kernel, up to two multiplicative spatial endpoint factors, is
```
K_β(X,Y)=∫∏_e exp[β τ(X_e⁻¹ g_(tail e) Y_e g_(head e)⁻¹)] dg.
```
Gauge invariance makes this descend to the orbit space. Endpoint factors cancel in K(X,Y)/sqrt(K(X,X)K(Y,Y)), and in relative-translation registration probabilities at fixed shapes. See [Lüscher](https://doi.org/10.1007/BF01614090) for the transfer construction; the following calculations retain that projection instead of fixing a boundary representative in the probability law.

Take SU(2), X all identity, Y a flat central toron with −I on the direction-1 seam of a cubic L³ torus, identity elsewhere. In either diagonal kernel the integrand is the ferromagnetic O(4) product on quaternion unit spins: τ(g_u g_v⁻¹) is their dot product. The mixed kernel is the same integral with an antiperiodic sign on seam bonds. Thus the normalized orbit overlap is exactly Z_AP/Z_P. Expanding each O(4) dot-product exponential by component monomials gives nonnegative periodic weights (odd site powers vanish, even ones integrate positively). The twist multiplies each term by the parity sign of total seam multiplicity. Therefore 0<Z_AP/Z_P≤1, strictly below one for β>0 on a nondegenerate torus because a once-traversed winding row contributes positive mass with a minus sign. This is the classical O(N) graphical expansion; see [Benassi–Ueltschi, §6](https://arxiv.org/abs/1807.06564).

The exact zero-temperature rate at each fixed L follows without a determinant estimate. Along each direction-1 row the product of twisted increments is −I, so their geodesic angles have sum at least π. Lowering angles to sum π can only improve their total cosine. For this sum, replacing a pair by its average cannot reduce total cosine, because its mean is in [0,π/2]; repeated averaging reaches all π/L. Thus every row has cost at least L(1−cos(π/L)); a uniform quaternion twist attains it simultaneously and has no transverse cost. Fixed-L Laplace principle gives
```
−lim_(β→∞) β⁻¹ log(Z_AP/Z_P) = L³(1−cos(π/L)).
```
Uniformly in L there is also a rigorous **lower** bound for the overlap. Spread the antiperiodic seam to the increment a=exp(iπσ₃/L) on each x₁ bond using a site change of variables. Under the untwisted law global conjugation averaging gives E τ(g_x a g_y⁻¹)=cos(π/L) E τ(g_x g_y⁻¹). Jensen and τ≤1 now yield Z_AP/Z_P≥exp[−β L³(1−cos(π/L))]. This controls twist free energy from above uniformly, removes a spurious volume entropy term in that direction, but does not justify the matching upper bound for the overlap along β≈log L. Nor does center-toron information itself control neutral local modes.

## 3. Uniform-in-shape one-step registration can fail in the actual weak Wilson law, on near-flat shapes

Let V=L³ with L≥3 and take the spatial fields
```
U₁(x)=exp(iθ b_x σ₃),   U₂(x)=U₃(x)=I,    θ=A/sqrt(β),
```
with signs b_x chosen as follows. For iid fair signs, let M_r count mismatches between b_x b_(x+e₂) and its translated sequence at any translation r≠0. The two unordered bond pairs are different for L≥3, so each mismatch probability is 1/2. Changing one b changes at most four indicators. The bounded-differences estimate and a union over V−1 translations give, for all sufficiently large L, a deterministic pattern with M_r≥V/4 simultaneously. In particular the resulting **gauge orbit** has trivial spatial-translation stabilizer. Every plaquette has action ≤2θ²≤2A²/β, and every link is O(β^−1/2) from identity at fixed A.

At a mismatched 12 plaquette, one orbit has holonomy I and the translated orbit has holonomy exp(±2iθσ₃). Its Hilbert–Schmidt distance from I is ≥cθ for small θ, under **any** gauge conjugation. Unitary telescoping around the plaquette and then Cauchy–Schwarz turn this into a sum of four link mismatch squares ≥cθ². Summing over the mismatched plaquettes (bounded edge incidence), the seam energy
```
E_r(g)=Σ_e [1−τ(U_e⁻¹ (g·τ_r U)_e)]
```
satisfies E_r(g)≥cθ²V for every g and every r≠0. Also E_r(g)≥(1/2)E_0(g)−Cθ²V by squared triangle and the uniform O(θ) difference between U and τ_r U. A convex combination with a small fixed coefficient gives E_r≥c′θ²V+κ E_0 with κ>0 fixed.

Write I_0(b)=∫exp(−bE_0(g))dg. Its upper bound at b=κβ follows by dropping edges except a spanning tree and leaf-integrating: I_0(κβ)≤[C β^−3/2]^(V−1), using the SU(2) one-link Laplace bound. For a lower bound at β, choose a root gauge g₀ in a radius c/A ball about I, and the others as g₀w_v with radius β^−1/2 for w_v. Because U_e−I=O(A/√β), common conjugation by g₀ changes it by O(β^−1/2) (write its commutator using deviations from I), and the individual changes have that size too. Hence βE_0≤C V throughout; the product Haar volume is ≥c A^−3[c β^−3/2]^(V−1). This proves I_0(κβ)/I_0(β)≤C A³ C₁^V, with C₁ independent of A for β sufficiently large compared with A². Consequently
```
K_β(U,τ_rU) / K_β(U,U) ≤ C A³ exp[(log C₁−c′A²)V],  r≠0.
```
Choose A sufficiently large once. Thus conditional relative registration at the identical shapes concentrates at identity as V→∞ even along the weak tuned sequence, with all nonzero translation Fourier coefficients tending to 1. Although the aligned shape pair itself is a single point, at each finite cutoff strict inequalities extend by continuity to open neighborhoods of both shapes with disjoint translates and positive physically normalized pair measure (strictly positive Wilson kernel). The enlarged curvature cutoff can also be kept fixed there. This is a worst-case, **one-time-step** obstruction, not a typical-shape estimate, not a fixed-physical-time proof, and not a lower bound on the physical sector transfer norm.

## 4. Why weighted shape norms remain relevant, even for an already gapped theory

At fixed positive physical time t, a single sine/cosine Fourier pair of a free massive field is a circular complex stationary Gaussian Markov pair z,z′ with z′=qz+sqrt(1−q²)ξ, q=exp(−t sqrt(m²+|p|²)), normalized complex standard Gaussian. Spatial translation acts by phase and the corresponding orbit shape is radius. At endpoint radii r,s the relative phase law is proportional to exp[(2 q r s/(1−q²)) cosϕ]. Its kth Fourier coefficient tends to 1 as rs→∞ for every fixed k, despite the underlying **positive mass gap**. Large radii form positive-measure neighborhoods. Accordingly requiring a common strict pointwise bound on every shape registration multiplier fails even at physical time in a gapped theory.

The true angular transfer norm is q^|k|: Hermite degree is at least |k| on this Fourier sector, and the holomorphic/antiholomorphic monomial saturates it. More concretely the radial Fourier kernel is positive (modified Bessel coefficient), and the nonconstant Schur weight w(r)=r^|k| solves K_k w=q^|k|w by conditional Gaussian expectation of z^|k|. Thus a weighted averaged Schur comparison works exactly where the uniform pointwise comparison fails. This is the informative residual target in the actual Wilson shape channel, not an assertion that the Wilson weights have been found.

**Bottom line:** removing relative gauge frames preserves the right physical separator, and can eliminate coupling artifacts, but it does not remove the neutral orbit information needed for a strict physical-time bound in the actual continuum sector.
