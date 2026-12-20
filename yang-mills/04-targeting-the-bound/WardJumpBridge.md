# From a periodic one-step jump to the continuum Ward form

This is a derivative-transfer bridge. It does not establish a strict lower bound on the jump or a Yang–Mills mass gap.

## 1. What survives on a periodic regulator: convexity, not monotonicity

Use a finite positive-transfer trace space, positive self-adjoint temporal transfer Q, M time steps, and an insertion kernel A occupying a common m-step block. Leave a positive step margin from both cuts. For a word advanced b steps from the near reflection, the reflected norm is

    C_b = Tr(A* Q^(2b) A Q^(M−2b−2m))/Tr(Q^M).

A word or finite linear combination is encoded in a single A; different temporal extents can be padded to a common block, and spatial averaging changes A without enlarging its temporal extent. Reflection must give the adjoint shown in the formula. In an eigenbasis the numerator is a sum of |A_ij|² λ_i^(2b) λ_j^(M−2b−2m). On strictly interior placements zero eigenvalues contribute zero; with positive factors, each summand is a positive weight times a geometric progression in b, with ratio (λ_i/λ_j)². That ratio can be greater than 1. Nevertheless its second difference is nonnegative, because r^j−2r^(j+1)+r^(j+2)=r^j(r−1)². The complete norm sequence is convex wherever all three placements have positive separation from the cuts. The trace series is nonnegative and finite; finite sums can be exhausted to pass the inequality to the limit.

At a finite Wilson cutoff the kinetic Wilson factor is positive type and the spatial factors split as multiplication on either end of a step. In temporal gauge the closing gauge integral is the orthogonal projector onto gauge-invariant slice functions, commuting with the step and with gauge-invariant inserted words. For a bounded gauge-invariant word F in the padded slab, integrate its product with the positive Wilson path weight between boundary links U,V to define A(U,V); one has |A(U,V)|≤‖F‖∞ Q^m(U,V) before the compatible gauge projection. The reflection reverses this kernel and conjugates its value, producing A*. The finite periodic closing trace is then the expression above, without selecting a ground state. For the cutoff limit check that the actual renormalized tokens, their prescribed adjoints, spatial filtered sums and separated placements are the same reflected forms matched by the comparator. A ground-state-first interpretation is **not** needed.

## 2. Squeeze the fine jump with two coarse lags

Let the correlation step be δ_a=2a because advancing the word by one lattice step moves both reflected placements. Center C_a at an advanced earlier word leaving fixed positive temporal room for shifts in both directions. Convexity gives, with H=Nδ_a a coarse positive lag,

    [C_a(0)−C_a(H)]/H
       ≤ [C_a(0)−C_a(δ_a)]/δ_a
       ≤ [C_a(−H)−C_a(0)]/H.                 (1)

Indeed successive forward slopes are nondecreasing; a secant is the average of those slopes. PeriodicSecant.lean verifies signed geometric convexity and the exact finite two-sided averaging bounds, not the spectral representation or regulator matching. Assume the two coarse lag forms and zero lag match C(t)=<u,e^(−tH_cont)u> through the actual ordered cutoff limits for each fixed small t, rounding both coarse shifts to whole steps. Take those regulator limits for a fixed coarse lag H, then H↓0. No fixed-volume differentiability assumption is required before the ordered limits. The two bounds converge to the same continuum Ward form <u,H_cont u>, because advancing from an earlier vector gives an open power-domain interval around t=0. With matched norms this transfers a hypothetical fine jump bound >= E_* C_a(0)−o(1) on the required momentum-filtered linear test family. To obtain a gap, E_* must exceed the lower light-cone threshold of the patch. No such strict inequality follows from (1).

## 3. Separate quantitative estimate when a ground-state positive contraction is available

Let T_a be a positive contraction, u_a=T_a^m w_a, J_a=<u_a,(I−T_a)u_a>/a, J_{n a}=<u_a,(I−T_a^n)u_a>/(n a). Exact scalar telescoping for x∈[0,1] gives

    0 ≤ n(1−x)−(1−x^n) ≤ n(n−1)(1−x)²/2,
    (m+1)(1−x)x^m ≤ 1.

The first error is (1−x)∑_{j=0}^{n−1}(1−x^j), and each inner difference is at most j(1−x). The second follows by bounding (m+1)x^m by the geometric sum. The spectral theorem gives

    0 ≤ J_a−J_{n a} ≤ ((n−1)a)/(2((m+1)a)²) ‖w_a‖².

This uses a proved positive-contraction representation, not the periodic trace moment of a word. After advancing by fixed physical s>0, the right side is O(n a) for uniformly bounded earlier norms, with no assumed bare lattice energy moments. TransferJump.lean checks the exact rational scalar inequalities. The periodic holdout below explains why one cannot use this one-sided ground-state estimate blindly on the comparator's period.

## 4. Exact periodic holdouts

For a strictly positive two-state reversible transfer with eigenvalues 1 and r=1/2, choose the flip in its eigenbasis. A full period M=2m gives correlation (r^n+r^(M−n))/(1+r^M). The equal coincident endpoints are both one, but the midpoint is strictly below one: the sequence is convex, not monotone. In a second holdout let A=|0><1| in the eigenbasis. Its edge word uses A(i,j)/Q(i,j) in the state basis, bounded because the matrix entries are positive. The reflected norm is r^(M−2b−2)/(1+r^M)=2^(2b+2)/(2^M+1), strictly increasing on each finite ring while both placements fit, but tending to zero at fixed b and M→∞. A wrong-sign finite periodic jump on such a thermal-null word is not evidence of a wrong-sign continuum Ward form. PeriodicTraceHoldout.lean verifies the arithmetic. The paper trace representation, regulator limit and spectral criterion are not formalized in these Lean files.

Reproduce with Lean 4.8.0 via `bash verify-jump.sh /path/to/lean`.
