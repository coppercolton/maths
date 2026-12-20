# Exact parity and flat-field active marks

Finite SU(2) and Boolean identities only. They isolate a limitation of uniform activation estimates; they neither show typical long-distance connectivity under the tilted Wilson measure nor settle a physical gap.

## Exact parity principle

For a list of edge indices S and bit functions σ (swap signs written in bit form) and u (toggle), parity_S(σ xor u)=parity_S(σ) xor parity_S(u). Thus every active factor that only depends on the parity of a support is unchanged exactly when the toggle meets that support evenly (for a nonconstant factor). A flip of all four edges of a plaquette meets its support evenly. In a signed exponential expansion,
    
    e^(J σ_S)=e^(−|J|)[1+(e^(2|J|)−1) 1{σ_S=sign J}],

where σ_S is the product of signs. All active row factors are preserved by a toggle in the simultaneous parity kernel. Integrating observable cancellation also needs the toggle to exchange all of the first observable's replica data, leave the second unchanged, and preserve any other weights in the conditional model. This is a separate geometric/measure requirement. PlaquetteParity.lean verifies the finite parity statements with no axioms.

## Exactly flat replicas can force strongly activated rows

On the oriented four plaquette edges choose the commuting SU(2) holonomies exp(±i d_j σ₃), with d=(θ,θ,−θ,−θ). Both replicas multiply to identity around the plaquette. They extend to two pure gauges on any finite box or torus containing those four distinct sites by assigning the cumulative site angles and extending the site angles arbitrarily; then *every* plaquette is flat in each replica. With swap signs σ_j∈{−1,+1}, put t_j=sign(d_j)σ_j. For f=Re tr/2, the sum of the two plaquette terms is

    f₁+f₂ = 2 cos(θ Σ_j t_j)
          = 2c⁴−2c²s² Σ_{i<j} t_i t_j + 2s⁴ t₁t₂t₃t₄,

where c=cos θ and s=sin θ. At θ=π/4 this is exactly the finite Walsh table in FlatActivation.lean. At the original t=(+,+,−,−), the energy is +2, whereas it is −2 for all equal signs. In the raw minimum-based whole-plaquette expansion the conditional mark thus has probability 1−e^(−4β) at the flat assignment.

For any θ>0 with θ≤π/4, the negative pair marks 13,14,23 are satisfied at that flat assignment. Each of these is present with conditional probability 1−e^(−4β c²s²), independent in the auxiliary expansion conditional on the chosen swap signs and fields. If all three are present, their even-overlap constraints force all four toggle bits equally (only the trivial or whole-plaquette toggle survives among these four edges). Therefore the conditional failure probability for obtaining this locally saturated constraint is at most 3e^(−4β c²s²). The local rank claim concerns this explicit plaquette, not every configuration.

## The obstruction persists under increasingly good qualitative alignment

Take n≥2, c=(n²−1)/(n²+1), s=2n/(n²+1) and β=n⁴. These rational coordinates lie exactly on the unit circle; each oriented U and V link approaches identity even in a common gauge, and both replicas remain exactly flat. Yet c≥1/2 and s≥1/n give 4β c²s²≥n², so conditional failure is at most 3e^(−n²). The raw minimum attainable at t all equal gives f₁+f₂=2cos(4θ); its difference from the actual +2 is 16c²s². Raw conditional mark failure is therefore also bounded by e^(−4n²). AlignedActivation.lean verifies the exact rational identity and denominator-cleared exponent inequality.

On a bipartite box or even torus, take the two site phases 0 and θ on alternating vertices, with opposite phases for the other replica. Every four-edge circuit has two positive and two negative oriented differences (a permutation of the same verified table). Conditional on these fixed fields and unshifted swaps, a union bound gives simultaneous activation of the three designated rows on all P plaquettes with probability at least 1−3P e^(−n²). In any connected plaquette-edge slab those rows force a constant toggle across it. This extends the conditional holdout to polynomially growing slabs without claiming these field choices have positive typical Wilson weight.

This refutes a uniform rarity estimate deduced merely from small individual plaquette curvature, or from replica mismatch that tends to zero at an unspecified rate. It does not rule out a sufficiently strong mismatch estimate specifically on the scale β^(-1/2), a result about typical gauge-coupled configurations instead of fixed configurations, or another proof using different marks.

## Reproduce

Run `bash verify-flat.sh /path/to/lean` with Lean 4.8.0. The verification log identifies the seven declarations proved without axioms and the four arithmetic declarations using only Lean's standard axioms. The trigonometric expansion, pure-gauge embedding, conditional measure interpretation and continuum scope are analytic, not Lean theorems.
