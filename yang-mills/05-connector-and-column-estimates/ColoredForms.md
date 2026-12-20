# Local Wilson form comparison, polynomial colored sums, and an exact recovery obstruction

**Private fifth-pass research note. No continuum Yang–Mills mass-gap proof.** This note tests a multistep comparison on the Wilson weight and a separate degree-bounded gradient recovery. The two estimates have different domains; neither yields the strict physical momentum bound on the matched continuum words.

## 1. Conditional Wilson canonical paths: area load, not volume load

Take any finite block B of m fine links, with all other links frozen. Its conditional Gibbs density p is relative to product Haar. The plaquette weight uses a normalized real faithful character f with |f|≤1 and common β; the anisotropic variant replaces β by the largest coupling. Let D_i(F) be the averaged variance under single-link heat bath, conditioned on the other block links. Order the block links and update x to y in that order. Just before updating i, the hybrid configuration is z=(y_{<i},x_{≥i}), with complementary hybrid w=(x_{<i},y_{≥i}). The (x,y)→(z,w) map is a product-Haar coordinate permutation. Plaquette energy contributions in p(x)p(y)/[p(z)p(w)] cancel unless that plaquette contains both an already updated and a not-yet-updated block link. If b_i is the number of such plaquettes, the ratio is at most exp(4β b_i). The exterior configuration and the partition normalization need not be estimated.

The variance identity averages |F(x)−F(y)|²/2. Telescoping along the m updates and applying Cauchy–Schwarz costs m. At the i-th edge the difference is between F(z) and F(z_{−i},w_i). Integrate all w except w_i: its marginal has Haar density ≤exp(12β) because a link has six incident plaquettes and each normalization is bounded between exp(−6β) and exp(6β). The actual heat-bath density at z is ≥exp(−12β). Thus

    Var_p(F) ≤ m Σ_i exp(4β b_i + 24β) D_i(F).                     (1)

Order link origins lexicographically in a rectangular 4D block, with first coordinate leading. A crossing plaquette starts on one of at most two leading-coordinate layers, has six possible orientations, and its transverse coordinates lie in the block widened by one site. Hence b_i≤12∏_{j=1}^3(L_j+2) for side counts L_j. This is uniform over arbitrary exterior and total torus volume. On a fixed physical box, (1) replaces an exponential in fine volume by an exponential in fine interface area; its inverse still tends to zero very rapidly at weak coupling.

Applied to V=E[F_s|S_s,S_H] from the exact paired-cut formulation, choose B disjoint from the far slice S_H, and possibly containing parts of S_0 and S_s. Average (1) over the exterior. Only links in B∩S_s affect V. Each corresponding all-but-one-link variance is bounded by the near-cut loss D_near=E Var(V|S_0,S_H), by monotonicity under added conditioning. If B∩S_s is nonempty this gives

    D_near ≥ E Var(V|exterior B) /
        [m |B∩S_s| exp(4β max_i b_i+24β)].                        (2)

This is a genuine relative comparison on the regulator, but it does not recover the full OS norm from the conditional variance, nor supply a physical lower bound on D_near−D_far.

**Sharp-order holdout for raw splicing.** In SU(2) take x all identity and y the flat pure gauge y_{v→w}=g_v^−1g_w, where g is identity on the exterior and a layer x₀=0, and g on the adjacent internal layer x₀=1 is the central checkerboard (−I)^{x₁}. Use a transverse patch away from its edge. Splice lower-origin links from y and upper-origin links from x. On each interface (0,1) plaquette, the two vertical y links give opposite signs while the upper x link is I. In the complementary splice all lower links are I and the upper y link is −I. Thus both hybrids have plaquette −I, while both original plaquettes are +I. If there are A such plaquettes, p(x)p(y)/[p(z)p(w)]≥exp(4β A); all other contributions are nonnegative in the exponent since x,y are flat. By continuity, an exponential lower bound remains on positive-Haar open neighborhoods with arbitrarily good original plaquettes. This is a defect in the raw deterministic hybrid comparison; it does not rule out an adaptive gauge-aligned path or an averaged flow.

## 2. A different actual estimate: recover a colored single-link sum at bounded degree

In temporal gauge on a finite spatial torus, let P be the one-step ground-state Markov transfer, with Ω the positive real normalized top eigenfunction. The stationary triple law at times −1,0,1 has positive density proportional to Ω(U_−)K(U_−,U₀)K(U₀,U₊)Ω(U₊). Given adjacent slices and all links at time 0 outside one color class A, the U₀ links in A are independent if no spatial plaquette contains two of them. The conflict graph has degree ≤12 (four spatial plaquettes per link, three partners each), so 13 colors suffice. No factorization of Ω over links is needed.

Suppose a gauge-invariant test F is a sum of functions each depending on at most d₀≥1 spatial links, and, with other links held fixed, its function of each single link belongs to a fixed finite Peter–Weyl space 𝒜 containing constants. Both conditions are linear and do not bound the number of translated summands. In the product Hoeffding decomposition conditioned as above, every nonzero component involves at most d₀ links. The variance of the whole product is the sum of squared components; the sum of single-coordinate variances weights a component by its cardinality. Thus the whole variance dominates 1/d₀ times this sum. Since conditioning reduces averaged variance, for each color and then summing over the colors,

    ⟨F,(I−P²)F⟩ = E Var(F(U₀)|U₊)
        ≥ (13 d₀)^−1 Σ_i E Var(F(U₀)|U_−,U₊,U₀,−i).              (3)

This does not claim product structure for the unconditioned spatial law.

### Half-ball averaging improves the local loss from exponential to polynomial

Let W=e^Φ on G, with the second derivative of Φ along unit-speed bi-invariant geodesics bounded in absolute value by C B₀. Let r=c(1+B₀)^−1/2 smaller than the injectivity radius. At every center g choose the half ball of u in Lie algebra coordinates where dΦ_g(u)≥0. Taylor's formula gives W(g exp u)≥e^−C′W(g) on that half ball. This uses neither a unique maximum nor a lower curvature bound.

There is a fixed finite order k such that jets of orders 1 through k separate 𝒜 modulo constants. Otherwise a nonconstant real-analytic function in a finite subspace would have all its nonconstant Taylor coefficients vanish, by stabilization of the nested kernels. Uniformly in the half-ball direction, in its center, and for every constant c₀, rescaling Taylor's polynomial on that half ball gives

    ∫_{half ball} |F(g exp u)−c₀|² du
        ≥ c_ℱ r^(dim G+2k) Var_Haar(F).

The degree-k polynomial Gram matrix is bounded below uniformly over half-ball directions by compactness; the nonconstant coefficient norm dominates r^k times the original jet norm. Derivatives of the Taylor remainder are controlled uniformly by finite dimensionality, with L² remainder of order r^(dim G/2+k+1). Translation preserves the finite space and Haar norm. Haar's Jacobian in the fixed small chart is uniformly bounded above and below. Integrate the weighted lower bound over all centers g and bound the left by its full-ball integral. Haar invariance makes that integral exactly the ball volume times ∫W|F−c₀|². Cancel volume and normalization and minimize in c₀. For the tilted law ν this yields

    Var_ν(F) ≥ c_ℱ (1+B₀)^−k Var_Haar(F).                         (4)

For the conditional one-link Wilson law in (3), the geodesic derivative bounds have B₀=4β_s+2β_t from the four spatial and two temporal plaquettes. The conditional variance for the ground spatial law with only U₀,−i given is at most the squared supremum norm of F minus its Haar mean, hence ≤C_ℱ Var_Haar(F) for these finite-degree functions. Therefore (3) gives a **volume-independent sum** bounded below by c_ℱ (1+4β_s+2β_t)^−k/(13d₀) times the sum of the averaged ground-spatial single-link conditional variances; (4) directly also gives the version with averaged Haar variance. This is polynomial in the weak bare β instead of a pointwise lower bound on a global slice density.

For the vector-valued map F(g)=R(g)v of a fixed nontrivial irreducible representation, the complete first-derivative squared norm is the positive Casimir times ‖v‖² at every g. The half-ball argument then uses k=1 and gives ‖∫R(g)dν(g)‖≤1−c_R/(1+B₀). Do not transfer that k to arbitrary individual scalar entries, whose first jet might vanish.

Neither the spatial gradient sum nor the degree restriction has been related to a physical gap on the actual dense continuum sector. A conditional word V can have unbounded representation degree, and time-spread smeared insertions are not those single-slice functions. Dividing by fine time or iterating (3) does not fix this missing identification or prove a norm lower bound.

## 3. Long colored columns: recovery can fail on actual SU(2)

For comparison, condition on unchosen color columns throughout a slab and full endpoint slices outside the probe cuts. Chosen columns are independent compact-link chains; each tilted one-step likelihood cross ratio is ≤exp(4β_t), so forward and reverse TV coefficients are at most tanh β_t. Along N steps the coefficients are at most (tanh β_t)^N. The alternating positive conditional operator has centered norm at most its square by the oscillation/density argument, and the product channel tensorizes without loss in the number of columns. This supplies a strong form only on the remaining conditional variance. In standard SU(2) one-loop normalization the slope 11/(3π²)<1/2 is compatible with N∼τ/a and this factor tending to zero. That scale observation is not a verification of the comparator's full sequence, nor a claim for other groups or normalizations.

Here is an exact recovery obstruction in the winding sector. Let W=Tr(U_γ)/2 for a fundamental loop winding once around a spatial cycle with L fine links. Center symmetry gives E W=0 and E W²≥1/4 at every cutoff: W²=(1+χ_adj(U_γ))/4. To see E χ_adj≥0, use the winding direction as the transfer direction at finite periodic volume. Fix all links in that direction except the seam. Inserting the adjoint character of the remaining seam link corresponds, after Haar integration, to the adjoint isotypic projector divided by its dimension at that site, with trivial projectors at the other sites. The unprojected positive transfer commutes with these gauge projectors, so their common trace against its power is nonnegative. The fixed-spatial-regulator temporal vacuum limit preserves this inequality.

For i∈γ in a chosen color, any adjoining spatial plaquette has its other three links in unchosen columns. They predict a value of U_i that makes the plaquette identity. Replacing U_i by this value in W changes W by a squared difference at most 2v(U_p), v=1−Re Tr(U_p)/2, by the Hilbert–Schmidt inequality. Product Efron–Stein in the chosen columns gives E Var(W|G_A)≤2Σ_{i∈γ∩A} E v(U_p). The weak-Wilson chessboard exponential moment proved/copied in the third pass yields E v≤C/β on even rectangular tori after the temporal ground limit at fixed spatial regulator. Therefore the sum of remaining conditional variances over the colors is at most CL/β. It goes to zero at fixed spatial site count while the original variance is bounded below. This is an actual Wilson restriction on abstract all-state recovery. It is **not** an obstruction for the matched neutral local-word sector in a fixed physical box as a→0: the witness winds globally, and L∼a^−1 on that trajectory defeats the displayed upper bound.

**Prior foundations.** [Diaconis–Stroock](https://doi.org/10.1214/aoap/1177005980) for geometric Dirichlet comparisons; [Osterwalder–Seiler](https://doi.org/10.1016/0003-4916(78)90039-8) and [Lüscher](https://doi.org/10.1007/BF01614090) for Wilson reflection positivity and transfer. No priority claim. The finite lattice estimates and limits in their specified scope do not establish the continuum momentum-patch estimate.
