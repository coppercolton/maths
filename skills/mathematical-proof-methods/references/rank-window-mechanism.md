# Mechanism map: the high-rank parameter window

**Status:** source-grounded extraction plus independent algebraic reasoning and exact-rational stress test. Not a new proof of Langlands, not an independent kernel check of these particular modules, and not a proof of Yang–Mills. Source revision: [constantterm/gln 2e2c0bfdd88e](https://github.com/constantterm/gln/commit/2e2c0bfdd88e). The complete public audit is [MIT's record](https://math.mit.edu/~drew/gln/); the following source paths were fetched and inspected at that revision.

## The idea in one sentence

Expand to a sufficiently large auxiliary rank to reduce a geometric penalty, leaving an interval in which two competing constraints can simultaneously hold; then use a separately justified nonzero descent to return to the desired rank.

## Proof mechanism map

| Node | Exact source locator | Role and evidence status |
|---|---|---|
| A | [StatementPart02.lean, lines 114–116](https://github.com/constantterm/gln/blob/2e2c0bfdd88e/AutomorphicForms/GeneralLinear/NumberFields/AutomorphicForms/SteinbergConverse/StatementPart02.lean#L114-L116), `ConverseChoices.Key` | Conditional analytic estimate for an auxiliary function. Definition read directly. Its proof is not independently reconstructed here. |
| B | [StatementPart02.lean, lines 155–159](https://github.com/constantterm/gln/blob/2e2c0bfdd88e/AutomorphicForms/GeneralLinear/NumberFields/AutomorphicForms/SteinbergConverse/StatementPart02.lean#L155-L159), `St_key`, `ConverseThickness` | Quantifier order and a separate lower bound: exponent selected before the rank; series retains a nonzero witness. |
| C | [ChoiceOfParameters.lean, lines 15–31](https://github.com/constantterm/gln/blob/2e2c0bfdd88e/AutomorphicForms/GeneralLinear/NumberFields/AutomorphicForms/SteinbergConverse/ChoiceOfParameters.lean#L15-L31), `ParameterChoice.pick` | Elementary parameter choice; independently derived below and stress-tested. |
| D | [ChoiceOfParameters.lean, lines 34–85](https://github.com/constantterm/gln/blob/2e2c0bfdd88e/AutomorphicForms/GeneralLinear/NumberFields/AutomorphicForms/SteinbergConverse/ChoiceOfParameters.lean#L34-L85), `s_thick` | Combines conditional estimates, chooses even rank and then integers, supplies thick-region decay. Source read; its upstream hypotheses remain unverified by this local extraction. |
| E | [Limit.lean, lines 140–175](https://github.com/constantterm/gln/blob/2e2c0bfdd88e/AutomorphicForms/GeneralLinear/NumberFields/AutomorphicForms/SteinbergConverse/Limit.lean#L140-L175), `s_limit` | Uses `St_ht`, `St_ready` and the series to obtain limit data; source entry read, dependencies not re-proved. |
| F | [ConverseTheorem.lean, lines 9–16](https://github.com/constantterm/gln/blob/2e2c0bfdd88e/AutomorphicForms/GeneralLinear/NumberFields/AutomorphicForms/SteinbergConverse/ConverseTheorem.lean#L9-L16), `s_converse` | Applies `s_langlands` to the limit and then descent. This establishes the stated conditional converse, not an unqualified recognition theorem. |

```mermaid
flowchart TD
  A["A: Conditional analytic bound"] --> D["D: Thick-region decay, rank n+1"]
  B["B: Quantifiers + nonvanishing inputs"] --> D
  C["C: ParameterChoice.pick (elementary)"] --> D
  D --> E["E: Limit theorem + independent ready hypotheses"]
  E --> F["F: Langlands lemma and descent"]
  F --> G["Conditional weak automorphy at rank n"]
```

The larger-rank test space has rank m, the auxiliary series lives at rank n+1, and the desired result is rank n. These are mathematical representations, not extra physical dimensions.

## Independently understood core: why the window opens

Rewrite the source lemma in conventional notation. Let n≥1, 0<δ≤1, d,s≥0, m,Lq,Ll>0, c real, and set w=δ/(16n). Assume

`4d(s+4)/m ≤ w`.

For sufficiently large x, find natural numbers j,t satisfying

1. j Lq n ≤ (1−δ/8)x.
2. t Ll ≥ 4(s+4)x.
3. c + Ll d t/m − j Lq < −(1−δ/4)x/n.

Choose

`j=floor((1−δ/8)x/(n Lq))` and `t=ceil(4(s+4)x/Ll)`.

Then the first two inequalities are immediate. Since floor(z)>z−1 and ceil(z)≤z+1,

`c + Ll d t/m − j Lq < c + Ll d/m + Lq + 4d(s+4)x/m − (1−δ/8)x/n`.

Define k=c+Ll d/m+Lq. For x≥|k|/w, k≤wx; by the rank condition the other positive term is at most wx. Thus the displayed expression is strictly less than

`2wx − (1−δ/8)x/n = −(1−δ/4)x/n`.

This gives the third inequality including strictness and integer rounding. No numerical experiment is needed to justify this elementary step; the experiment below is an additional implementation check.

**Interpretation:** the allowable shift window has width proportional to x; the auxiliary rank makes its penalty smaller than half that width. Rounding costs are fixed, so a large enough x absorbs them. The nontrivial mathematical work is obtaining the conditional analytic bound in node A and the successful descent in E–F. This proof does not eliminate those steps.

## Computational stress tests

Using exact fractions with fixed random seed 20270102, we generated 5,000 admissible rational cases, selected x≥|k|/w, constructed j,t as above, and checked all three inequalities. All passed.

Explicit case n=2, δ=1/8, d=1, s=0, Lq=Ll=1, c=0, x=512:

| Rank m | j | t | Left side of constraint 3 | Upper bound | Result |
|---:|---:|---:|---:|---:|---|
| 8192 | 252 | 8192 | −251 | −248 | feasible |
| 128 | 252 | 8192 | −188 | −248 | infeasible |

For m=128, maximal admissible j and minimal admissible t already minimize the left side because d≥0. Since even that pair fails, **no integer pair works** in this parameter example. This falsifies the idea that arbitrary auxiliary rank suffices, not the theorem whose hypothesis is violated.

Reproduce: see [rank_window_check.py](rank_window_check.py). These tests use the elementary inequality only; they neither re-run Lean for the source nor establish the analytic estimates.

## Second mechanism: amplification by positivity

[InfinitePlace.lean, theorem no_quarter, lines 14–117](https://github.com/constantterm/gln/blob/2e2c0bfdd88e/AutomorphicForms/GeneralLinear/NumberFields/AutomorphicForms/GaussianField/InfinitePlace.lean#L14-L117) explicitly starts by assuming a forbidden real exponent of 1/4. It tensors a system with its conjugate, uses a family of auxiliary systems, forces multiplicity at a central zero, bounds off-diagonal terms, and finally contradicts positivity of a double sum. This is a **separate** mechanism, not a direct consequence of the parameter-window lemma.

Source dependency boundary: `ArchimedeanParameterRules`, `St_moves`, `St_growth`, the cofinal family hypothesis, `St_fejer` and `St_lines` are explicit inputs. The argument needs uniform bounds and positivity over the entire test family; a finite collection of sampled states is not enough. The conditional proof's final contradiction is readable in the source, but its upstream hypotheses were not independently established in this pass.

Toy exact identity: a finite sum of w^(i-j), |w|=1, equals the squared modulus of the sum of w^i, hence cannot be negative. If the hypothesized bad mode forces negative off-diagonal contributions large enough to dominate the diagonal, positivity contradicts it. This identity illustrates the technique; it is not a proof of a mass gap.

## Method card for a new research problem

- **Trigger:** two independently necessary inequalities cannot both be made true because an auxiliary resolution cost eats the admissible margin.
- **Transfer candidate:** design a lifted test family where one loss scales like C/m while the gain/margin remains uniform.
- **Quantifier order:** prove the exponent and constants are fixed before selecting m; then choose m, then choose discretization parameters and limiting scale.
- **Certificate:** exhibit the nonempty parameter interval, verify rounding and error absorption, and prove a nonvanishing projection or descent.
- **Falsification:** if the exponent grows proportionally to m, the penalty may not shrink. If descent collapses the witness, the lifted problem is not evidence for the original one. Test the small-rank infeasible example and a gapless control for any spectral application.
- **For Yang–Mills:** the corresponding open task is to derive an actual gauge-invariant Wilson-model bound (including the neutral sector), a uniform margin and a descent valid at fixed physical scale. We have not done this. The use of high rank in a different arithmetic proof is inspiration only.

This is the exact distinction the extraction skill seeks: a small mechanism we can explain, prove and test, surrounded by a map of its real dependencies and its limits.
