---
name: mathematical-proof-methods
description: Distill large human- or AI-generated mathematical proofs into understandable mechanisms and reusable proof-search methods. Use when reading Lean or research proofs, attacking open conjectures, designing auxiliary constructions, or translating a technique across disciplines. Do not claim a conjecture is solved solely from a formal certificate or analogy.
---

# Mathematical Proof Methods

## Goal

Turn a large proof into a small, reusable library of mechanisms rather than memorizing thousands of lines. Treat **discovery, formal correctness, statement fidelity, understanding, and transfer** as separate outcomes. A validated proof term is not automatically an understood proof, and a useful analogy is not a theorem.

Start with [the worked Langlands extraction](references/langlands-case-study.md), then use the [high-rank mechanism map and exact-rational tests](references/rank-window-mechanism.md) as an example of tracing source lemmas, separating assumptions, proving the elementary mechanism, and falsifying the small-rank case. This skill is an original research workflow inspired by that case and is not a replacement for its mathematical proof.

## 1. Extract the mechanism

1. Identify the exact target statement, quantifiers, definitions, hypotheses, allowed axioms and scope. Pin source and revision.
2. Work backward from the target and forward from established lemmas. Trace the actual proof dependencies, not just module imports, and draw a small directed acyclic graph. Mark every node as established, checked formal statement, source claim, provisional inference, or missing.
3. Find the smallest bridge between fields: name the original object, transformed object, map, invariant, and how the result returns. For a new definition, compare it with standard definitions; look for a vacuous or weakened target.
4. Isolate the non-obvious bottleneck. State the decisive estimate or structural construction before giving its proof. Ask what breaks if it is deleted.
5. Reduce it to a toy example with explained numbers or symbols. Label the example as didactic, never evidence for the full theorem.
6. Convert the mechanism into a recipe (trigger, inputs, move, expected gain, cost, descent, failure test, precise verification). Keep an explicit dependency list and references.
7. Ask an independent reviewer, if authorized and available, to falsify the mechanism and independently reproduce a narrow result. Fix objections and log what survived. Do not equate model agreement with correctness.

## 2. Method library

Each recipe is a proposal generator, not a universal implication.

### M1. Local-to-global arithmetic

- Trigger: a global obstruction is difficult to inspect but leaves residue, local, finite-volume, or boundary signatures.
- Move: reduce at many primes/scales/places; identify invariant local observations and a compatibility law. Derive a global reconstruction or rigidity theorem.
- Required: precisely specify exceptional places, uniformity, compatibility and how local data reconstructs the global object. Do not mistake finite samples for an all-but-finitely-many hypothesis.
- Falsify: two inequivalent global objects sharing the proposed local statistics; a counterexample to descent or hidden exceptional places.
- Example: the p-curvature bridge translates polynomial solution systems modulo almost all primes into existence of algebraic solutions in characteristic zero.

### M2. Change representation or add geometry

- Trigger: arithmetic/analytic data has structure but direct estimates fail.
- Move: encode data in a geometric, spectral, probabilistic or operator representation. Identify what is faithful (or loses information) and which counting/positivity theorem becomes applicable.
- Required: prove equivalence or directional implication, not comparable-looking diagrams. Track rank and nonvanishing under rescaling and limits.
- Falsify: build two original objects with the same encoding but different target behavior; detect collapse of positive rank under normalization.

### M3. Auxiliary ranks, dimensions and stacks

- Trigger: a desired inequality fails because the saving is too small relative to a dimensional, discretization or denominator cost.
- Move: introduce auxiliary rank m, a tensor product, a tower of lifts, or a sequence of layers. Express saving S(m, scale), loss L(m, scale), and the feasible parameter interval. Optimize m only after fixed constants are identified.
- Required: explicit map back to the original rank/dimension; control the errors and constants uniformly; prove the quantity does not vanish on descent. An added dimension without a return theorem is only a diagnostic.
- Falsify: cost grows as fast as or faster than gain; new layer changes the theory; nonuniform constants collapse as scale tends to its limit.
- Example (schematic): if an auxiliary construction produces net m*A - B*m² with A,B>0, maximize at m≈A/(2B), subject to integer and admissibility constraints. Do not assume these growth laws: derive them from the problem.

### M4. Competing error terms and optimal scale

- Trigger: a bound has a controllable scale h trading one error for another.
- Move: derive both terms independently, balance them, and verify the resulting scale is admissible.
- Example: minimize a/h + b*h*X over h>0 with a,b,X>0; h=sqrt(a/(b*X)) gives 2*sqrt(a*b*X). The square-root exponent is a consequence of the particular scaling, not a universal law.
- Falsify: omitted costs, scale-dependent a or b, incorrect domain, or uniformity lost in the continuum/large-volume limit.

### M5. Tensor with conjugate / amplify forbidden behavior

- Trigger: signs, phases or weak signals obscure the quantity to be bounded.
- Move: construct an exact pairing with the dual/conjugate, or a family of twists. Seek a sum-of-squares, positive kernel, Gram determinant, or controlled repeated interaction. Translate a hypothetical bad state into a measurable forbidden contribution.
- Required: prove positivity and nonvanishing; track multiplicities, diagonal/off-diagonal bounds and cancellation; bound contributions of all other terms. Use a uniform family bound before increasing the family size.
- Falsify: scalar sign cancellations, invisible modes, multiple counting, or an uncontrolled kernel. A two-copy model does not automatically capture a gauge-neutral correlation.
- Example: for unit complex w, sum over i,j of w^(i-j) = |sum over i of w^i|² ≥ 0. A contradictory negative upper bound would rule out the hypothesis producing it.

### M6. One-sided constraints and contradiction

- Trigger: proving a two-sided estimate is harder than needed for a nonexistence statement.
- Move: translate a violation into an analytic singularity, pole, negative positive-form value, or forbidden spectral band. Prove the one-sided bound strong enough to exclude it. Treat any unresolved endpoint separately.
- Required: prove the implication in the direction used; exact analytic domain, convergence, pole cancellation and sign. Excluding an intermediate range is insufficient without a theorem ruling out remaining values.
- Falsify: a known gapless or degenerate model also satisfies your certificate.

### M7. Converse tests and reconstruction

- Trigger: a putative global object is specified by measurements, coefficients, local factors or partial data.
- Move: couple it with a rich family of known test objects. Determine if all resulting responses uniquely identify the candidate or certify membership in the desired class.
- Required: exact data completeness, admissible tests, transfer and uniqueness claims. Distinguish weak matching from full equivalence.
- Falsify: incomplete test family; higher-order correlations not determined by pairwise statistics; fixed states outside the test span.

### M8. Independent statements and layered formal checks

- Trigger: a long proof is formally valid but unclear whether it proves the intended mathematics.
- Move: an independent reader writes shorter statements in standard vocabulary and proves their relation to the source. Pin toolchains and hashes; distinguish source build, proof kernel, exact statement comparison, allowed axioms, and human statement audit. Run an independent checker; isolate untrusted builds and use published data-only exports where possible.
- Required: no hidden assumptions, placeholders in the solution or circular lemmas. Verify exact supplied exports and report actual command, version, exit status, scope and resource limits.
- Falsify: definitions silently change, theorem only asserts existence of a specially defined object, assumption includes the target, comparison tests weaker targets, or a kernel did not finish. Never describe an unsupported checker as rejection or a partial run as acceptance.

## 3. Research loop

Use a fixed iteration budget chosen by the user or available resources. Start with the method that offers a decisive intermediate bound **for the actual model**. Generate distinct candidates from the recipes; vary representation, direction and failure mode rather than changing notation. For each:

- State the open obstruction and measurable win condition.
- Identify the smallest lemma that would move the actual problem, and an adversarial control.
- Try a constructive proof; derive quantitative dependencies and choose scales. In parallel or sequentially, attack the same lemma with counterexamples, limiting cases, and standard results.
- Keep successes that are rigorous, noncircular, relevant and checkable. Drop failed assumptions; record the reason and what a different candidate must avoid.
- Reallocate effort to candidates with verified substantive progress. Do not inflate a finite exercise into a continuum result. No indefinite loop, paid computation, sharing unpublished work, or publishing without separate authorization.

### Output card (one per method/iteration)

```yaml
target: exact statement and scope
source: revision / theorem / reference
evidence: established | formally checked | reported claim | analogy | open
mechanism: one-sentence insight
representation: original -> auxiliary -> original
gain: precise intended inequality or invariant
cost: quantified assumptions, constants, dimensions, errors
failure_test: adversarial case and what would refute the route
attempt: derived steps; first unproved step explicitly named
verification: command/version/revision/axioms/status or not run
transfer: conditions that must hold in the new setting
decision: keep | revise | reject
```

## 4. Example transfer: Yang–Mills (research hypothesis only)

Try M1/M3/M5/M6 on the unresolved gauge-neutral physical-time bound: can an auxiliary family of gauge-invariant probes provide a positive comparison controlling *all* near-lightlike modes, with constants uniform as lattice spacing goes to zero and volume grows? Require complete physical-state coverage, an actual Wilson-model estimate, a gapless control, descent to the correct continuum vacuum, and a separately justified existence/reconstruction step. Do not assume that arithmetic geometry, higher rank, or the Selberg eigenvalue result implies a Yang–Mills mass gap. The earlier finite lattice results are separate evidence.

## Success criteria

Produce an understandable mechanism map, a compact method card, one independently checkable result where feasible, a failed or adversarial test, and a list of the exact open steps. Accuracy and transferability are more valuable than the number of generated proof lines.
