# Raw two-replica Wilson swaps: exact sign algebra and unavoidable dense local activation

**Private sixth-pass note; not a mass-gap proof.** We work on actual independently sampled, unfixed Wilson replicas. Positive local swap expansions are algebraically possible despite frustrated signs. In the weak isotropic regime, however, an averaged high-density obstruction holds for a class of local positive expansions, not merely for one worst-case configuration.

## 1. Exact sign and separator identities

Let X,Y be independent Wilson fields with normalized Wilson class function f(g)=Re tr ρ(g)/dim ρ in a fixed faithful unitary representation of a compact connected Lie group G. Given the unordered pair at every link, choose any measurable label convention and let σ_e∈{±1} record the current choice. For the product Haar reference the conditional signs are independent fair labels away from coincident pairs. For each link in its positive orientation set A_e=(ρ(X_e)+ρ(Y_e))/2 and B_e=(ρ(X_e)−ρ(Y_e))/2 in the fixed convention. In a negatively oriented plaquette occurrence take adjoints. The ordered products of A_e±σ_e B_e give

    f(X_p)+f(Y_p)=2 Σ_{S⊆p, |S| even} a_{p,S} σ_S,              (1)

where a_{p,S} is normalized real trace with B at edges in S and A otherwise. There are six pair terms and one quartic term besides the empty term.

For commuting SU(2) pairs with angles α_e±δ_e and oriented edge signs η_e, (1) equals 2 cos(P) cos(Σ η_e δ_e σ_e) with P=Σ η_e α_e. The pair coefficient is −2 cos(P)η_iη_j sinδ_i sinδ_j Π_{k≠i,j}cosδ_k, while the quartic coefficient is +2 cos(P)Π_i(η_i sinδ_i). Take P=0 and δ_e=ε∈(0,π/2) on one plaquette, so switching the orientation signs makes all six pair coefficients negative. The sign product around any triangle is negative and invariant under arbitrary link sign relabeling. A log-supermodular Ising sign law would require every relabeled pair coefficient nonnegative, since averaging the mixed second difference over the other signs gives four times that coefficient. Here those edge pairs occur together on only this plaquette (all lengths ≥4). Therefore no local sign relabeling establishes ferromagnetic FKG. Both originals can be flat pure gauges, from ± the phase gradient of a site function affine on the chosen plaquette and extended arbitrarily to the whole torus. Every hybrid of this plaquette has angle bounded by 4ε. Frustration thus survives arbitrarily close to a flat configuration and on a positive-Haar neighborhood.

But positivity does not require FKG. For each even product use

    exp(J σ_S) = exp(−|J|)[1+(exp(2|J|)−1) 1_{σ_S=sign J}].

It is a positive parity constraint (possibly antiferromagnetic), invariant under simultaneous flips on S. Alternatively use the whole-plaquette minimum as a constant term and its nonnegative remainder as an activated full hyperedge. More generally, write each plaquette's positive factor h_p(σ)=Σ_r w_{p,r}(σ), with nonnegative local mark weights, assigning each r a partition of the four links and requiring w_{p,r} to be invariant under flipping signs on any partition block. Parameters may depend on the fixed unordered pairs. Conditional on the two configurations, the mark choices are independent because the factors multiply. Both preceding expansions are in this class, after collecting all constraints within a plaquette into their component partition.

Given marks, on the event of no marked graph path between supports A and B, flip the union of all components touching A. Unordered data are unchanged; each local mark weight is unchanged; no link in B is flipped, and all links of A are flipped. The standard covariance identity 2 Cov(F,G)=E[conj(F(X)−F(Y))(G(X)−G(Y))] then cancels on this event. For bounded observables the residual absolute covariance is bounded by 2‖F‖∞‖G‖∞ times the connection probability. This exact identity holds in unfixed configurations, including for gauge-invariant probes. The issue is whether the connection probability is small, not whether such positive swap identities exist.

## 2. Every allowed local mark decomposition becomes densely connected

Fix any proper nonempty subset S of a plaquette's four edges. Labels whose partition has no connection across the cut S|Sᶜ have w_r(σ)=w_r(σ^S), where the superscript denotes flipping labels on S. They sum to at most h_p(σ^S) and at most h_p(σ). Thus, conditional on the original configurations,

    Pr(no local mark connection across S | X,Y)
        ≤ min(1, h_p(σ^S)/h_p(σ)).                              (2)

Let U_p,V_p be the original plaquette holonomies and W_p the first mixed holonomy when S is swapped. Put v=1−f. In common isotropic action with β≥1 the logarithm of the ratio in (2) is at most −β v(W_p)+β[v(U_p)+v(V_p)] because the second mixed defect is nonnegative. Use the elementary bound min(1,e^x)≤e^(x/8).

**Gauge uniformity of the mixed holonomy.** Some vertex of the 4-cycle is a transition between the chosen and unchosen edges. Apply a Haar gauge transformation to *copy one* at that vertex only. Exactly one of the two mixed incident edges uses copy one, so W_p is a fixed left/right translate of the Haar element or its inverse. The original defects v(U_p) and v(V_p) do not change. In separately gauge-invariant independent Wilson replicas this artificial gauge averaging leaves their true law invariant. For vertex-disjoint plaquettes one may apply independent such rotations at their selected vertices, and each rotation touches no other chosen plaquette. Thus the mixed holonomies are jointly independent Haar, also when weighting by any function of the original gauge-invariant data. This reasoning uses labeled original pairs to compute (2), and does not posit a new gauge-invariant sign law.

**Joint estimates.** The rectangular version of the third-pass periodic chessboard bound gives, for distinct closed-cube anchors C on an even torus of volume M fine sites,

    E exp[(β/8) Σ_{c∈C} Σ_{p⊂c} v(U_p)]
         ≤ [C₀ β^(2 dim G/M)]^|C|.

It disseminates the local weight to all cubes, with each plaquette occurring four times, and uses Z(β/2)/Z(β)≤C₀^M β^(2 dim G). It is uniform with a constant per cube along any family where logβ/M is bounded. For vertex-disjoint selected plaquettes p choose their lower-coordinate anchors, distinct by disjointness. Multiplying the fractional-power bounds for (2), applying the two independent Wilson chessboard costs to v(U_p),v(V_p), and integrating the mixed Haar variables costs at most

    (C₁ β^(−dim G/2))^k

for k specified vertex-disjoint cuts. The last step uses ∫exp(−β v(g)/8) dg=O(β^−dim G/2) by faithfulness and the quadratic nondegenerate minimum at the identity.

A mark partition that is not fully connected fails to connect some nontrivial cut. There are at most seven cuts modulo complements. Among any k specified distinct plaquettes, choose a vertex-disjoint subset of size ≥k/96 by greedily removing plaquettes incident to the chosen vertices (each 4D vertex is incident to 24 plaquettes). Taking the union over at most seven choices per selected plaquette proves

    Pr(all k specified plaquettes are not fully connected)
        ≤ min(1, 7 C₁ β^(−dim G/2))^(k/96).                      (3)

**Actual macroscopic crossings.** In a rectangular 2D sheet of coplanar plaquettes in a chosen pair of directions, nearest neighbors share a link and fully connected plaquettes connect all their four link variables. Standard planar lattice separation says that absence of an open crossing in one direction requires a transverse star-connected path of non-fully-connected plaquettes. Take a sheet not wrapping the torus. If both side lengths are of order 1/a, that path has length at least c/a; the number of length j simple candidates is bounded by O(1/a)·8^j using a side as anchor. At β→∞ the factor in (3) to power 1/96 tends to zero. The path sum then vanishes, even across fixed physical slabs. For two given coplanar anchor plaquettes with enough room before wrap, take a square annulus enclosing both with width of order their separation in mesh steps. Failure of an open circuit in the annulus forces a star-closed radial path, again negligible. Given the open circuit, an anchor not connected to it is either closed or in a finite open component surrounded by a star-closed circuit. A length-j such circuit around a fixed anchor has at most (2j+1)²·8^j candidates, and (3) makes the sum of those probabilities vanish as β grows. Thus for these coplanar gauge-invariant plaquette probes the connection upper bound can actually tend to one, not just fail to rule out extended components.

## 3. Scope

The obstruction applies to positive **local raw link-pair** plaquette marks with the stated component-flip invariance. It includes positive decompositions of the even parity terms (even though ordinary ferromagnetic FKG is false), and applies to every such choice of the constant baseline, not just one minoration. Separate gauge invariance is the mechanism: a mixed plaquette can be Haar even when both original plaquettes have small defect. Coordinating gauge representatives changes the framework. A fixed maximal tree can be set to identity in each copy exactly, using product Haar on the unfixed links for gauge-invariant integrals, so a new local mark analysis on that free set is possible. The independent raw mixed-holonomy argument no longer applies. But good individual plaquettes alone still do not suffice for deterministic control: in an axial-fixed commuting SU(2) example choose all links identity except U₁(t)=exp[±iφ(t)σ₃] in the two copies, with φ equal to zero on the base tree and varying by O(1/L) across successive slices (taper periodically as needed). Original plaquette defects are O(L^−2), yet a single transverse-link swap at an interior (0,1) plaquette gives angle φ(t)+φ(t+1), which can be order one. This is a deterministic holdout, not a probability estimate in axial Wilson gauge. Arbitrary pair-dependent alignment must also account for the altered two-copy law and component flips; it is not a free change of variables. Signed global cancellations, nonlocal covariant couplings, and continuum mass-gap strategies are not refuted. None is supplied here.

Prior graphical method context: [Kandel–Domany](https://doi.org/10.1103/PhysRevB.43.8539), [Kandel–Ben-Av–Domany](https://doi.org/10.1103/PhysRevLett.65.941), and [Machta–Newman–Stein](https://arxiv.org/abs/0707.0073) treat general or frustrated cluster decompositions. The present Wilson calculations use the earlier determinant/chessboard estimate, with prior constructions described in [the existence overview](https://mgubi.org/yang-mills-informalization/summary.html). No priority claim or machine formalization of the Wilson gauge integrals.
