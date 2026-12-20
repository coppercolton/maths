# Exact finite checks: paths, diffusion, and SU(2) loop joining

These checks are finite algebra and countermodels. They do not prove the cutoff-uniform estimate for the physical Wilson trajectory.

## 1. Sharp path resistance and the actual multistep cost

For a path with edge resistances r_i>0 and potential increments d_i, put x_i=d_i/r_i. Then

    (Σ_i d_i)² ≤ (Σ_i r_i)(Σ_i d_i²/r_i).

The exact deficit is nonnegative; equality occurs when all slopes d_i/r_i are equal. In a canonical-path comparison, choose any such resistances, multiply the defect estimate by the target pair weight, and regroup edge terms. For each edge the comparison constant is the sum of target weights times their total path resistances over all paths using that edge, divided by its resistance times its actual reference conductance. Multiplicities must be counted if the path revisits an edge. With random paths average over their conditional laws and keep the same per-edge bound. At unit resistance, the target weight on an edge is charged the **entire length** of each path using it; local favorable steps do not cancel this cost.

`PathResistance.lean` proves the exact integer form and extremal constant-slope case. Rational data clear common denominators and real data follow by finite continuity. This is a scalar path bound, not the Wilson interface estimate. In a geometric splice argument, the measured density or cross-ratio bound must be included in the actual edge load before comparing it to the Wilson energy form. An interface cost exp(4β b_i+24β) is not uniformly benign just because the individual path changes only one fine link per step.

## 2. One physical slab can fail despite connected local steps

On n sites with uniform stationary law, let T have probability 1/4 for each available nearest-neighbor move and keep the remaining mass at the starting site. Reflecting endpoints have one available move. Write T=I−L/4 where L is the path graph Laplacian. Since 0≤L≤4I by summing (x−y)²≤2(x²+y²) over edges, T is a positive contraction. The centered ramp f(i)=2i−n+1, i=0,…,n−1, has unnormalized squared norm n(n−1)(n+1)/3, and differences exactly 2 along edges. The stationary Dirichlet form equals (n−1)/n; dividing by the stationary variance (n−1)(n+1)/3 gives the exact Rayleigh quotient 3/[n(n+1)]. The gap is **at most** this number, not asserted equal.

For n steps, 1−λ^n≤n(1−λ) for λ∈[0,1]; therefore the norm loss on the normalized ramp after n steps is at most 3/(n+1). On the physical choice temporal mesh a=1/n, this is one fixed unit of time, but its norm loss tends to zero. Connected nearest-neighbor dynamics with positive transfer and constant-size local updates is not enough. This is an exact abstract holdout, not a Yang–Mills lattice family or a relativistic spectrum. `RampHoldout.lean` checks the centered moments and the unbounded family of rational thresholds.

## 3. Exact SU(2) loop closure does not preserve localization

For complex 2×2 matrices and det B=1, the adjugate is the inverse. The componentwise identity

    tr(AB)+tr(AB⁻¹)=tr(A)tr(B)

gives τ(A)τ(B)=[τ(AB)+τ(AB⁻¹)]/2 for τ=tr/2. `LoopJoin.lean` checks the underlying polynomial identities over integer entries; the same expansion applies over the complex numbers. Thus observable multiplication has an exact convex expansion at finite N=2; no statistical independence or factorization was used.

To join loops based at different vertices, conjugate B by the holonomy along a connecting path, which leaves its trace unchanged. A connector of d links adds up to 2d traversals to each concatenated loop before reduction. Hence a bound in a norm with length weight e^(μℓ) can lose a factor e^(2μd) relative to the original product of weights if one cannot find cancellations. Exact bounded convex coefficients do not give locality or a bound on connected expectations, and this identity does not assert closure of a weighted Wilson dynamics on quantitatively controlled operators.

## Reproduce

Run `bash verify-congestion.sh /path/to/lean` with Lean 4.8.0 and its bundled library. The log reports standard Lean axioms only. Path-to-operator conversion, Wilson density/congestion estimates, analytic field theory and continuum identification are not formalized in these files.
