# Yang–Mills mass gap: research pass

**We did not solve the Millennium Prize Problem.** Nothing was submitted or posted publicly.

- **ShellRoute.md** develops a candidate reduction from correlations of the fine Wilson lattice to correlations of its full block-boundary variables. Exact conditional factorization is not the missing discovery. The open part is proving a cutoff-uniform physical decay bound for the resulting shell law, with the right normalized observables in a dense sector of the published continuum construction.
- **TransferMoments.lean** proves statements about finite positive spectral moment models and explicit counterexamples. It does not formalize the open shell estimate, the spectral theorem for the continuum operator, or the Clay conclusion.
- **FiniteGap.lean** is the earlier small counterexample for gaps tending to zero.

Run `lean TransferMoments.lean` and `lean FiniteGap.lean` using Lean 4.8.0. No Mathlib install is needed. The transcript `TransferMoments.verification.txt` records the axiom audit; the proofs use only standard Lean axioms where indicated.

Read the [official Clay definition](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf) and the [published existence and perturbative-matching comparator scopes](https://github.com/yang-mills-group/OpenAI-YM-20261104) separately. Neither comparator claims the mass gap.

Also see **LatticeStressTest.md** for the on-paper interacting anisotropic bound and why it misses the desired scaling, **TechnicalSupplement.md** for the comparator and scope audit, and **ExactMomentTwins.lean** for an exact matched-samples counterexample. Run `lean ExactMomentTwins.lean` with the same toolchain.
