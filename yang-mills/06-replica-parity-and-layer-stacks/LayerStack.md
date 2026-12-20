# Extra-dimensional detour: integrate transverse links, not spectral guesses

**Sixth research pass.** This is an exact weak-*mixed-coupling* expansion at finite Wilson regulators with a volume-uniform *local interaction norm*. It is not a 4D or higher-dimensional mass-gap result. It applies to the anisotropic stack specified below.

## End-first target and finite model
The 4D target is still a uniform strict physical transfer or Ward form on matched neutral words. If a higher-dimensional model supplies a bound for the same layer probes with a positive margin uniform as all transverse couplings tend to zero (and in the required cutoff/volume limits), then the decoupled-layer model inherits that bound by convergence of all required reflected forms. At fixed finite volume the limit at zero coupling is immediate; commuting it with the physical limits requires evidence independent of dimension. Dimension alone gives no comparison.

Stack copies of the even-sided four-dimensional base torus (periods ≥6) along one extra periodic axis. Use SU(2) Wilson coupling β within each layer and mixed plaquette weight exp(λ τ(U_p)), τ=Tr/2, λ an independent small parameter. Parallel link fields A,B in adjacent layers are held fixed initially. The conditional transverse link variables X_x have product Haar before the mixed tilt; a base edge e=(x,y) contributes
```
w_e = τ(A_e X_y B_e^{-1} X_x^{-1}),     |w_e|≤1
```
for real configurations. This is orientation independent for SU(2) since normalized trace is real and trace is cyclic. The conditional factor for each adjacent layer pair is
```
Z_⊥(A,B;λ) = ∫ ∏_e exp(λ w_e) ∏_x dX_x .
```
Different transverse slabs use disjoint X variables given parallel fields. In six dimensions or beyond, effects along each chosen extra axis similarly factor **only when extra–extra plaquettes are not coupled**; a fully isotropic higher-dimensional action is not analyzed here.

## First field-dependent term
Flipping X_x→−X_x on every even base site sends every w_e to −w_e and leaves Haar invariant. Thus all odd coefficients vanish. In a product of w_e's, changing the sign of one remaining X_x shows that every even-order coefficient vanishes unless the supporting multigraph has even degree at each vertex, counted with multiplicity. To order two the only survivor is the same edge twice, with a Haar-constant average. To order four, repeated-edge components are trees (one edge four times or two edges twice) and have constant integrals by integrating leaves. Specifically one-edge Haar moments ∫τ(U)²=1/4 and ∫τ(U)⁴=1/8 with the endpoint rotations absorbed by invariance. There are no odd cycles, multiple base edges or 4-link winding cycles for the indicated torus. The only new graph is therefore the four distinct edges of an elementary base square.

For an oriented square let e_i=(x_i,x_{i+1}), indices cyclic. Expand the four ordinary traces into matrix entries and use ∫ X_{ab} (X^{-1})_{cd}dX=δ_{ad}δ_{bc}/2 at each x_i. The indices of A form an ordinary trace in cycle order, the indices of the inverse B form the reversed cycle trace. There are four kernel factors 1/2, four normalized trace factors 1/2, and two final traces contributing a factor 2 each to normalize:
```
 ∫ ∏_{i=1}^4 w_{e_i} dX
   = (1/64) W_p(A) W_p(B),   W_p=τ(U_p).
```
Each ordering appears once in the exponential coefficient after cancelling 4!, and subtracting (second-order term)²/2 in log removes only a constant at that order. The leading effective interaction is therefore
```
 log Z_⊥ = (field-independent terms) + (λ⁴/64) Σ_p W_p(A)W_p(B)
          + field-dependent remainder.
```
Thus extra links initially produce a **neutral double trace** between adjacent 4D layers, not a proof that a neutral mode stops propagating. At fixed volume the first field-dependent coefficient of a single-layer marginal is simply the β shift (2λ⁴/64) E_β W_p when that layer has two equivalent adjacent slabs; use the sum over orientations if anisotropic β. For observables F,G on distinct adjacent layers, the first connected coefficient is (1/64) Σ_p Cov_β(F,W_p) Cov_β(G,W_p); for an identical translated real probe it is nonnegative. These follow by expanding normalized expectations against the independent layered measure and subtracting its means. No volume-uniform error for this covariance expansion is asserted.

## Uniform local interaction remainder
As a function of complex λ, let f_e=e^(λ w_e)−1 and q=e^|λ|−1. Decompose each nonempty chosen set of edges in the product expansion into components connected by sharing base vertices. A polymer γ is a finite nonempty connected edge set with activity z_γ=∫∏_{e∈γ} f_e over its incident X variables. Vertex-disjoint polymers factor, so the integral is the usual hard-core polymer partition function, incompatible on sharing a vertex. Bound |z_γ|≤q^m, m=|E(γ)|. Each connected edge set of m edges through a fixed vertex has a lexically determined Euler tour after doubling its edges; the walk of length 2m determines the set. Thus there are at most Δ^(2m) such polymers through a vertex of degree Δ, here Δ=8.

Apply the [Kotecký–Preiss criterion](https://doi.org/10.1007/BF01211762) to modified magnitudes |z_γ|e^m with a(γ)=|V(γ)|. The incompatibility sum is bounded by
```
 |V(γ)| Σ_{m≥1} Δ^(2m) q^m e^(3m) ≤ |V(γ)|/2
```
whenever Δ² q e³≤1/3. The extra e^m is a local interaction decay weight. The cluster sum anchored at a given vertex is bounded uniformly: insert an auxiliary zero-activity polymer supported on that vertex in the same criterion (a=1), or sum the marked KP bounds over the polymers containing the vertex. This bounds the sum of absolute cluster contributions whose union support touches the vertex, including the e^(total edge count) weight, by a fixed constant. All bounds are uniform in the background A,B, parallel β and volume. Each activity is even in λ by the same even-sublattice transformation, as is every cluster function. Cauchy estimates on a fixed smaller disk give a remainder O(|λ|⁶) in this anchored interaction norm after subtracting its Taylor polynomial through order four. For example bound each cluster on the larger disk by the absolute convergent cluster majorant there; summing those Cauchy coefficient bounds in the anchored norm gives the standard geometric tail. The computed sum of all coefficients through order four is as in §2. Removing field-independent constants has no effect on normalized expectations.

This theorem controls the effective **interaction** not the variation of a continuum **spectral gap**. The total log-weight error grows with volume; small interactions could cause nonuniform infrared effects at critical scaling. One must measure the same neutral layer covariance with the correct Hilbert normalizations, and prove stable, ordered limits as λ tends to zero to infer anything in 4D. Related simulations/treatments use anisotropic dimensional reduction [compactified 5D SU(2)](https://arxiv.org/abs/0911.3609) and [anisotropic 5D SU(2)](https://arxiv.org/abs/1111.0795). No claim of priority or extrapolation to the fully isotropic higher-dimensional continuum is made.


## Which neutral covariance does a fifth-dimensional chain measure?
For an open extra axis, take identical real F in layers 0 and k and independently parameterize the k intervening mixed slab couplings. A connected coefficient must involve every intervening slab: setting any one coupling to zero factorizes the two sides even if other layers are attached. The normalized interaction in each slab first depends on its fields at fourth order, with κΣ_p W_{j,p}W_{j+1,p}, κ=1/64. Thus the interlayer connected covariance has zero coefficients below total order 4k. With a common λ its leading possible coefficient is
```
 [λ^(4k)] Cov(F_0,F_k) = κ^k uᵀ C^(k−1)u,
 u_p=Cov_β(F,W_p),    C_{pq}=Cov_β(W_p,W_q).
```
To see it, take the connected derivative of log Z with external sources for the two probes and one leading interaction from each successive slab. Center each W within its own layer. Constant or one-sided terms cannot connect the chain (substituting such a term at any bond factorizes the variables across that bond). With all two-sided terms centered, the only surviving contribution is the full joint moment: any partition of the insertion chain into more than one cumulant-block moment has a cut in that chain and leaves a centered singleton in some layer of that moment. Independence by layer then gives the endpoint u factors and the middle C factors. The k=1 case gives κ||u||²; C is positive semidefinite, so the displayed coefficient is nonnegative in all cases. The same proof applies on a periodic extra axis if there is a unique shortest layer path; other paths require more slabs (if tied, sum the two leading path coefficients). This is an exact finite-volume Taylor coefficient, not a uniform expansion of the covariance at large k or physical continuum separation. In particular the fifth-dimensional response uses powers of the original four-dimensional **neutral** covariance matrix; it does not independently bound that matrix's physical spectral edge.

