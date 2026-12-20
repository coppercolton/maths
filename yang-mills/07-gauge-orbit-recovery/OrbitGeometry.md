# Exact orbit data and a worked thick-seam comparison

**Seventh 4D Yang–Mills pass.** These are exact finite Wilson statements. One is about information loss under smaller boundary labels; the other distinguishes a true orbit-transfer overlap from its minimum classical action. Neither asserts the continuum mass gap.

## A full boundary orbit is not a table of single and pair traces

Take an SU(2) spatial graph with three elementary square loops sharing only a root vertex and no edges, with Wilson plaquette weights for those faces. Such a graph embeds in the cubic lattice; here links and spatial plaquettes outside it are absent. Work with the reflection-positive Wilson transfer and its stationary ground state at arbitrary fixed finite spatial and temporal couplings β_s≥0, β_t>0. In a spanning-tree parametrization the three holonomies A,B,C transform by simultaneous conjugation at the root. Write their vector parts in unit-quaternion coordinates a,b,c; conjugation acts by SO(3). Consider
```
  F = [τ(ABC)−τ(ACB)]/2 = ±det(a,b,c).
```
The sign depends on the convention for quaternion basis; all claims below are independent of it. Individual traces determine the scalar parts; pair traces then determine pairwise dot products, hence the Gram matrix of the three vectors. They determine F²=det Gram but not its sign. Reversing all three loop orientations negates each vector part, leaves all these trace labels fixed, and changes the sign of F. This reversal is a graph automorphism fixing the root. It reverses or permutes oriented spatial edges; the normalized real Wilson temporal convolution is invariant under applying those inversions to both endpoint arguments, and the face weights are unchanged. The positive Perron ground state is invariant by uniqueness. Thus F and P^n F are odd under this reversal, and their conditional expectations given the six coarse trace labels vanish. F has positive norm because triples with nonzero determinant form a nonempty open set of positive stationary probability.

Let the two physical probes be F at slices ±n about the middle separator. On the full separator orbit the half observables are conditionally independent and their conditional means are both P^nF. On the coarse trace separator their conditional means vanish, but the ordinary covariance left after this conditioning is
```
 E[ Cov(F_−n,F_n | six trace labels)] = ||P^nF||² >0.
```
The inequality follows from injectivity of the positive Wilson transfer; one-link Fourier coefficients on a faithful SU(2) fundamental Wilson convolution are strictly positive, and multiplication by the spatial weight is invertible at finite cutoff. The complete orbit retains this orientation data, so the statement is not an objection to the exact full orbit disintegration.

When β_s=0 the stationary slice law is Haar and each edge occurs linearly once in F (or once with inverse in a term). Then P^nF=(I₂(β_t)/I₁(β_t))^(n·total loop length)F. This gives an explicit **normalized** counterexample to conditional independence of the reduced labels for every fixed finite number of time steps, even in the β_t→∞ limit. At physical n≈τ/a and β_t∼log(1/a) that normalized correlation tends to zero (1−I₂/I₁∼3/(2β_t)); no fixed-physical-time counterexample is claimed. Nor is the omitted mixed-word data asserted to be only one chirality bit for a general separator graph.

## Thick center-twist comparison: classical action versus Haar entropy

In the pure SU(2) Wilson transfer on a spatial torus of side L, let x be the vacuum-flat slice and y a flat toron with direction-1 holonomy exp(iθσ₃), 0<θ≤π, on each parallel row. The two full spatial gauge orbits differ even though all their spatial plaquettes are trivial. Under an open slab of N time steps, temporal gauge and telescoping of the row holonomy give the exact least Wilson action above the flat endpoints, in bare units before multiplication by β_t,
```
 E_N = N L³[1−cos(θ/(LN))].
```
For each of L² rows, the telescoping group-distance estimate forces temporal plaquette angles summing to at least θ over its LN positions. Among nonnegative angles with total θ≤π, pair-average to minimize Σ(1−cos angle): on a pair with sum r≤π, 2−2cos(r/2)cos[(a−b)/2] is minimized when a=b. This gives the row lower bound; uniform commuting spin-wave interpolation U₁(t)=exp[i tθσ₃/(LN)] attains it, with all spatial terms zero. This is an action minimum, not yet a normalized partition overlap.

In the special anisotropic model β_s=0, the thick kernel after removing gauge redundancies is particularly explicit. With normalized central temporal density p_β(g)∝e^(β τ(g)), it is the gauge average of a product of p_β^{*N} for all spatial links:
```
 K_N([U],[V]) = ∫ ∏_ell p_β^{*N}(U_ell^-1 (g·V)_ell) dg.
```
This uses product convolution before restriction and gauge projection, which commutes with the transfer and can be inserted once. For SU(2), character expansion gives irrep coefficient I_(j+1)(β)/I₁(β) for highest weight j (dimension j+1). Bessel-ratio monotonicity bounds it by r_β^j, r_β=I₂/I₁, and 1−r_β∼3/(2β). Therefore, for N/β large, ||p_β^{*N}−1||_∞≤Σ_(j≥1)(j+1)²r_β^(Nj)≤C e^(−cN/β). The sum estimate is uniform in endpoint group variables. A product over 3L³ links bounded between (1−ε)^(3L³) and (1+ε)^(3L³) stays between those values upon gauge averaging. Thus the normalized thick overlap K_N(x,y)/sqrt(K_N(x,x)K_N(y,y)) tends to 1 uniformly if L,N∼1/a and β_t∼log(1/a). At the same time β_t E_N tends to infinity (L/N fixed away from 0). The exact model therefore defeats extrapolating the fixed-L,N minimum-action asymptotic to this joint limit. It is not the weak isotropic Wilson trajectory because β_s=0.

For **one** step at the center twist θ=π, the companion orbit-kernel note identifies the full overlap with the periodic/antiperiodic O(4) spin-system partition ratio. Microscopic orbit separation can be estimated even in joint volume/coupling, but that single-step result is not a physical slab comparison. Many-step propagation through interacting spatial fields remains the issue. [Osterwalder–Seiler](https://doi.org/10.1016/0003-4916(78)90039-8); [Lüscher transfer](https://doi.org/10.1007/BF01614090); [Bessel monotonicity](https://doi.org/10.1017/S000497271000002X); [Bessel asymptotic](https://dlmf.nist.gov/10.40).

