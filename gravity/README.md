# Differential expansion hypothesis

Colton Schwartzberg · Exploratory research · 24 December 2026

**Question.** Could gravity arise because space tends to expand or return to a uniform state, while mass locally slows or reverses that expansion? If so, what measurement would distinguish that mechanism from ordinary gravitational curvature?

**Finding.** Slower outward flow alone fails in the stationary model below. A flow that reverses direction can match the target acceleration exactly. Reversing every velocity gives the same acceleration, so even perfect acceleration data cannot identify which way this flow goes.

## 1. Suppression alone

Take outward as positive. Assume test particles follow a differentiable radial velocity field $v(r,t)$. The chain rule gives

$$
a=\partial_t v+v\partial_r v.
$$

For a steady outward flow $v=H_0 r f(r)$ with $H_0>0$, $0\le f\le1$ and $f'\ge0$ (suppression weakens with distance),

$$
a=H_0^2 r f(f+rf')\ge0.
$$

This rules out inward acceleration under these assumptions. The result need not hold for time dependence or a different law of motion. At Earth's surface $H_0^2 R$ is about $3.08\times10^{-29}$ m/s² versus measured gravity near 9.81 m/s². That scale comparison alone cannot bound an arbitrary gradient.

## 2. Allowing contraction

For a pressureless uniform sphere with fixed enclosed mass $M$, substituting $\rho=3M/(4\pi r^3)$ into the matter-plus-vacuum acceleration equation gives

$$
\frac{\ddot r}{r}=H^2-\frac{4\pi G\rho}{3},\qquad
a=H^2r-\frac{GM}{r^2},\qquad H^2=\Lambda c^2/3.
$$

Here $H$ is the constant vacuum contribution, distinct from today's total Hubble rate $H_0$. Use this acceleration as a target for a stationary radial model. Integrating $vv'=a$ gives

$$
v^2=H^2r^2+2GM/r+C.
$$

A smooth reversal requires $a=0$ where $v=0$. Thus $r_0=(GM/H^2)^{1/3}$ and $C=-3H^2r_0^2$. Factoring yields

$$
v_\pm(r)=\pm H(r-r_0)\sqrt{1+2r_0/r}.
$$

The plus branch flows inward below $r_0$ and outward above it. The minus branch does the opposite. Both have $vv'=(v^2)'/2$. An expanding outer boundary selects the plus branch by assumption. The balance radius is distinct from a black hole horizon.

### Numerical check

Run [checks.js](checks.js) with Node.js. It uses centered differences on both branches. Units are $r_0$ for radius, $Hr_0$ for velocity and $H^2r_0$ for acceleration.

| Radius | Plus velocity | Acceleration, either branch |
|---:|---:|---:|
| 0.1 | −4.12432 | −99.9 |
| 0.5 | −1.11803 | −3.5 |
| 1 | 0 | 0 |
| 2 | 1.41421 | 1.75 |
| 10 | 9.85901 | 9.99 |

This checks algebra. The assumed target already contains $G$ and the inverse-square law.

## 3. Physical limits and next tests

- **Galaxies.** For circular motion the target gives $v_c^2=GM/r-H^2r^2$. At an illustrative 26 kpc and 180 km/s the vacuum contribution is about 0.0064% of the required acceleration and points outward. It cannot supply missing inward attraction. A real galaxy test needs the disk and gas distribution and uncertainties.
- **Black holes.** At fixed radius as $H\to0^+$ the plus branch tends to $-\sqrt{2GM/r}$. Setting its magnitude equal to $c$ recovers $2GM/c^2$. Interpreting that location as a horizon requires a spacetime metric and a light propagation law. A coordinate flow does not establish a physical medium.
- **Density and information.** A maximum density, a bounce, and information spreading on a horizon are separate conjectures. The flow diverges toward zero radius and supplies no microscopic theory or layered surface.
- **Decisive next step.** Specify how clocks, light and freely falling bodies couple to the proposed field. Compare a clock frequency ratio and a light deflection angle at fixed physical distances with general relativity. A coordinate rewrite of the same metric gives identical observables. A distinct mechanism needs an independently specified evolution law and a prediction that could fail.

## Related work

- [Caltech cosmology notes](https://astro.caltech.edu/~george/ay127/Theuns_cosmology.pdf) — spherical collapse.
- [Pavlidou & Tomaras](https://arxiv.org/abs/1310.1920) — maximum turnaround radius in ΛCDM.
- [Volovik](https://arxiv.org/abs/2209.02698) — related sign-changing coordinate shift in Schwarzschild–de Sitter geometry. The metric and time normalization matter.
- [Susskind, Thorlacius & Uglum](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.48.3743) — stretched horizon and complementarity.
