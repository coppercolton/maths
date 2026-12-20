## Interacting check: how far a rigorously bounded lattice region actually extends

This calculation concerns a genuine interacting Wilson regulator but reaches **only an anisotropic region**, not weak isotropic coupling. It gives a concrete way to see where this method stops. It is an analytic derivation, not a Lean theorem or a claim of novelty.

Use temporal gauge on an open finite time interval with free ends. The variables are spatial links on successive three-dimensional spatial tori (side M≥5). There are temporal two-variable interactions between copies of a link at consecutive times and spatial four-link plaquette interactions within a time slice. Write their couplings β_t,β_s≥0, with normalized real character f∈[−1,1]. Gauge-invariant fixed-time observables are unchanged by the temporal gauge fixing. Normalize Haar measure. In one replica expand each interaction as
```
exp(βf)=e^(−β)(1+v),   v=exp(β(f+1))−1≥0.
```
Conditionally on the field, activation indicators in the expanded measure are independent with probabilities v/(1+v)≤1−exp(−2β). In the union of two independent replicas, use q_t=1−exp(−4β_t) and q_s=1−exp(−4β_s); it is dominated by independent bond/hyperedge indicators with these probabilities (conditional independent uniforms couple the variables). Swap both the field and activation labels between replicas on all union components hitting the first observable's support A. On the event of no path to the other support B, this preserves the joint law, reverses the sign of F₁−F₂ and leaves G₁−G₂ unchanged. Hence |Cov(F,G)|≤2‖F‖∞‖G‖∞ Pr(A↔B).

For supports on slices n time steps apart, take a simple incidence path. Its k distinct spatial plaquette traversals each have ≤12 local choices (four incident plaquettes and three outgoing links). Between them are k+1 vertical runs; the sites of each particular run belong to one fixed spatial link, so its time increments are monotone on a simple open-interval path. Their signed lengths l_j satisfy Σ|l_j|≥n. Count candidates by their runs and plaquettes; in the independent dominating model the probability of a simple path is at most q_t^(Σ|l_j|) q_s^k. If q_t e^u<1, summing over all integer lengths, including zero, costs B_u=(1+q_t e^u)/(1−q_t e^u) per run. Thus, when 12q_s B_u<1,
```
Pr(A↔B) ≤ |A| e^(−un) B_u / (1−12q_s B_u).
```
The bounds are uniform in the open time interval and spatial volume. Send the distances to both temporal boundaries to infinity at fixed n, obtaining the positive ground-state transfer covariance. At fixed finite spatial volume, bounded functions on one time-slice (restricted to the gauge-invariant sector and centered) on the compact group product form a dense family; the positive ground-state transform maps them to transfer vectors. The spectral test in the main note now gives a physical gap ≥u/a_t. For q_t>0 a sufficient region is
```
12(1−e^(−4β_s)) (2 e^(4β_t)−1) < 1 .
```
Inside it one may approach u_*=log[(1−12q_s)/(q_t(1+12q_s))]>0 from below: fix each u, send n→∞, then u↑u_*. The bound Δ≥u_*/a_t follows. The uniform gap here applies to finite spatial regulators in the stated region; a gap for the desired continuum theory does not follow. In particular as β_t→∞ this argument needs β_s to tend to zero exponentially fast, whereas the weak isotropic trajectory β_s=β_t→∞ leaves this region. A genuine estimate has been proved under the wrong coupling regime for Clay.

## Holdout: weak-coupling worst-case microscopic influence really can be large

For SU(2), given the neighboring links, the single-link conditional Wilson law is proportional to exp[(β/2) ReTr(U Σ_{j=1}^6 S_j)] dU, with S_j the surrounding three-link staples oriented consistently. For a sufficiently large lattice, an adjacent off-link edge in one staple affects just that staple among the six. Compare all S_j=I with S_1=g=diag(e^(iε),e^(−iε)), other S_j=I, with arbitrarily small but fixed ε>0. Then 5I+g=c h with c>0 and h=diag(e^(iθ),e^(−iθ)), θ=arg(5+e^(iε))≠0. As β→∞ the two conditional laws concentrate at different unique maximizers, U=I and U=h⁻¹. Even ReTr U/2 around an unchanged staple distinguishes their limiting values (1 and cos θ). Their total variation distance tends to 1, although every staple can be in an arbitrarily small *fixed* neighborhood of I. This rules out inferring a weak-coupling proof from microscopic worst-case total-variation contraction. It does not rule out fixed-physical-size blocks, typical-boundary bounds, gauge-aware L² estimates, or the mass gap.

No analogous uniformly positive physical lower bound was proved along the Yang–Mills continuum tuning.

