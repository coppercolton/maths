# Working backward from a Yang–Mills mass gap | Second pass

**Verdict: no proof of the continuum mass gap, and no validated claim of publishable novelty.** Nothing was published.

## Main finding
If arbitrarily low positive-energy excitations exist, changing inertial frames can move them through a whole interval of higher energies. Thus a proof that a particular *middle* band is absent from the entire relativistic state space can rule out lower positive energies too. This is stronger than what one can infer for a finite regulator without Lorentz symmetry.

Let H be the continuum energy operator, choose a physical time τ>0, and set T=exp(−τH). For any prepared state ψ write Cψ(t)=⟨ψ,exp(−tH)ψ⟩. The bound Cψ(τ)−Cψ(2τ) ≤ ¼ Cψ(0) is automatic. The useful test is to beat ¼ by *the same strictly positive margin* δ over the full state space. In a nontrivial positive-energy Poincaré-covariant theory, such an improvement at some τ is equivalent to a positive gap. The gap is then at least −log(½−√δ)/τ. This test does not require identifying or subtracting the exact vacuum. All finite sets can pass with individually positive margins in a gapless field.

## What to read
1. **SpectralGuard.md**: backward derivation, two-time filter and robustness. **CompactEscape.md** adds the compact-error version and an explicit massless relativistic holdout.
2. **PhaseBridge.md**: how an excluded band passes from the phase average exposed by the [published construction](https://github.com/yang-mills-group/OpenAI-YM-20261104) to all its vacuum characters, subject to common word and density conditions. The construction does not give the needed numerical margin.
3. **BlockedWilson.md**: actual interacting regulated result, on paper. Time-blocking improves the first pass’s sufficient coupling range from exponentially small to reciprocally small. The spatial grid stays fixed; an explicit argument proves that optimizing the time-block length cannot reach the required four-dimensional tuning. [Borgs](https://doi.org/10.1007/BF01225259) already treated this strong-coupling regime and the time-decimation strategy.
4. **NoveltyAndFailure.md**: adversarial tests, boundaries, and closest prior art. **FormalNotes.md**, the Lean sources and their verification logs distinguish machine-checked finite statements from the functional analysis and interacting lattice proofs.

## What is missing
Prove a uniform strict deficit for the actual matched local gauge-invariant fields, as both spatial and temporal cutoffs are removed and volume goes to infinity. Our regulator works when temporal and spatial inverse couplings have a small product. The target isotropic weak-coupling trajectory makes that product diverge; one-link mixing and worst-case plaquette variation demand incompatible block lengths. A different technique controlling joint spatial-temporal fluctuations in the physical regime is required. A compact-error estimate might suffice, but the error must really be compact in the reconstructed sector, not merely compact on every finite lattice.

This packet improves our own previous attempt, not the established theorem status. Scalar semigroup constants are classical; see [Chalendar, Esterle and Partington](https://arxiv.org/abs/1504.02383). [Jaffe and Witten’s Clay statement](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf) requires a nontrivial theory on four-dimensional infinite space with the stated axioms and gap for every compact simple gauge group. No file in this packet asserts that conclusion.
