# All proper coordinate restrictions can pass

This is an abstract finite transfer obstruction and a sufficient matrix repair, not a Yang–Mills counterexample or a proof of its mass gap.

## Strictly positive Markov realization

For n≥2 let D=4n², s=1/4 and r=1−1/D. Use the 2n states (i,σ), σ∈{−1,1}, with uniform stationary law. With P₁ and Pσ the projections onto constants and the sign function, define T=sI+(r−s)Pσ+(1−s)P₁. Its entries are s δxy+[(1−s)+(r−s)σxσy]/(2n). The matrix is symmetric and stochastic, all entries are positive, and its eigenvalues are 1,r,s. Let eᵢ=√n σ 1{index=i}. This is an orthonormal basis for the centered invariant odd sector, and σ=Σeᵢ/√n. The even centered sector has eigenvalue s.

For k(x)=(1−x)(1/2−x), set a=k(s)=3/16 and b=−k(r)=(D−2)/(2D²)>0. The odd-sector guard is aI−(a+b)Pσ. For any set of k coordinates its exact minimum normalized guard is a−(a+b)k/n by Cauchy–Schwarz, with equality on its flat vector. For k≤n−1, this is at least 1/(16n), since a−b(n−1)≥1/16 by b≤1/(8n²). Thus *every* proper coordinate subspace in the odd sector passes, even after adjoining all even centered directions. Yet the full-support uniform vector fails, with guard −b and r→1. This is stronger than checking an entire basis or vectors with any fixed maximum number of nonzero entries. The local margin shrinks with n; no claim is made that fixed nonvanishing margins on large support fractions are always useless. To make the statement about literally every proper coordinate subspace of a complete centered basis, use 2m states, set n=2m−1 and D=4n², and rotate the centered basis so that σ is uniform across it. The latter coordinates are no longer explicitly site-local.

ProperSubspace.lean proves finite Cauchy–Schwarz, the exact bound and flat-vector equality, and the scaled stencil margin and violation. The Markov embedding and real/complex extension are analytic, not included in Lean.

## Quantitative repair with a genuine norm budget

For orthonormal physical coordinates let A be Hermitian with disjoint-block diagonal part D₀ and omitted cross-block part E. If D₀≤qI and each omitted absolute row sum Σⱼ|Eᵢⱼ|≤ε, then A≤(q+ε)I: for each omitted pair bound |2 Re(Eᵢⱼ x̄ᵢ xⱼ)| by |Eᵢⱼ|(|xᵢ|²+|xⱼ|²), then regroup endpoints. An independently bounded operator norm ‖E‖≤ε also suffices. These two budgets alone cannot improve q+ε: the positive contraction [[q,ε],[ε,q]] with 0≤ε≤q and q+ε≤1 has aligned top ray (1,1). For a lower guard, subtract ε from its local margin instead. If using overlapping windows χᵢ with Σχᵢ²=I in physical orthonormal coordinates, the analogous error entries are Aₓᵧ(1−Σχᵢ(x)χᵢ(y)), where that factor is half the squared distance of the vectors of window values. One still needs an independent bound on the error.

For nonorthogonal dictionary coordinates with true Gram G, estimate the desired defect B=qG−A, including the off-diagonal entries of G. Even when B has nonnegative diagonal blocks, a raw off-block row budget ε only gives A≤(q+ε/γ)G if G≥γI. A near-dependent dictionary can make γ vanish. The counterexample G=[[1,1−1/n],[1−1/n,1]], E=[[0,−1/n],[−1/n,0]] has raw coefficient row budget 1/n→0 but x*Ex=x*Gx=2/n on x=(1,−1). TailRepair.lean checks the pair bound, finite aggregation and aligned-case sharpness in exact arithmetic; GramHoldout.lean checks the normalization counterexample.

The needed input is still a cutoff-uniform Gram-relative estimate or another justified all-probe bound on the actual continuum trajectory. Locality of the lattice action alone does not establish the budget in orthonormal physical coordinates.

## Verify

Run `bash verify-local.sh /path/to/lean` with Lean 4.8.0. The source modules use only the bundled Lean library. The audit lists only standard Lean axioms and no admitted proofs.
