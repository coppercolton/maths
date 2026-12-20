# Electric coercivity: actual link bound and an exact fixed-momentum SU(2) holdout

This is a fifth-pass research note, not a proof of a Yang–Mills mass gap. We separate finite Hamiltonian, finite discrete Wilson transfer, and the continuum return.

## 1. The actual electric form, including vacuum subtraction
On a finite compact-group spatial graph use product Haar dμ₀ and the gauge-invariant subspace. Normalize the Kogut–Susskind form as
```
H=c_E Σ_e (−Δ_e)+V,      V=c_B Σ_p (1−Re χ(U_p)/dim χ).
```
Group Laplacians use a fixed bi-invariant metric; c_E is proportional to g²/a and c_B to 1/(a g²). By positivity improvement of the product heat kernel with bounded V at fixed cutoff, the ground vector h of the entire form can be taken strictly positive and unique. Gauge and spatial translation invariance follow because those actions commute with H and preserve positivity. The physical restriction therefore has the same vacuum. Integration by parts in the equation Hh=E₀h gives, exactly,
```
⟨hf,(H−E₀)hf⟩ = c_E Σ_e ∫ |∇_e f|² h² dμ₀,    ∥hf∥²=∫|f|²h²dμ₀.
```
This also holds for form-domain completions and complex f. The center is orthogonality in dν=h²dμ₀, and each translation sector is preserved by the unitary f↦hf. A uniform physical gap m needs the weighted electric Poincaré constant ≤c_E/m, or a corresponding lower form estimate on one matched nonzero physical momentum patch. Bare Haar Poincaré does not give this weighted inequality.

Indeed gauge invariance by itself increases the *bare* product Casimir bound only by a constant: in a spin network a vertex cannot be incident to exactly one nontrivial irrep edge if its intertwiner is invariant. Thus a nonempty support contains a cycle, and energy of at least the girth times the one-link Casimir is paid on a simple graph. On ordinary sufficiently large cubic tori the girth is four, and elementary fundamental Wilson loops realize that bare scale. The vacuum transform changes the measure, not merely the permitted spin-network labels.

## 2. Genuine uniform local estimate, but not tensorization
For one link e, write V=V_{not e}+V_e, with V_{not e} independent of e and 0≤V_e≤D=2c_B k_e, where k_e is the number of plaquettes touching e. Let p_s be the one-link group heat kernel. Positivity of h=e^(tE₀)e^(−tH)h and Feynman–Kac give for all configurations x,x′ differing only on e,
```
h(x)/h(x′) ≤ exp(tD) sup_z p_{c_E t}(x_e,z)/p_{c_E t}(x′_e,z).
```
To justify it, retain the same expectation over all other link Brownian paths for the numerator and denominator. Their common factor from V_{not e} is identical; replace the e-dependent path factor by 1 above and exp(−tD) below. The endpoint h is positive and now integrated against the respective one-link heat kernels with the same rest endpoint. This loses no volume-dependent constant. Compact-group heat kernel bounds give log of the sup ratio at most C_G(1+1/(c_E t)). Optimizing over t gives
```
R_e := sup_{x,x′ differing only on e} h(x)/h(x′)
       ≤ exp(C_G′[1+sqrt(D/c_E)]).
```
This scales no worse than exp(C(1+g^−2)). The conditioned link measure dν(e | rest) has density with sup/inf at most R_e² relative to Haar. If λ_G is the first nonzero Haar-Laplacian eigenvalue, its conditional Poincaré constant is at most R_e²/λ_G: use the Haar-optimal centering to bound weighted variance by M times Haar variance, then use ∫|∇f|²dμ≤(1/m)∫|∇f|²dν for the minimum density m and maximum M. This holds uniformly in spatial volume.

A similar explicit **local** bound follows directly on the isotropic Wilson transfer. In the usual slice kernel T=M K M with spatial factor M=exp(−S_sp/2), the temporal product K has one-link factors proportional to exp(β Re χ(x_e^−1 y_e)/dim χ); gauge averaging is allowed. Pointwise comparison of the integrands for x and x′ uses at most exp(k_e^sp β) from M(x)/M(x′) and exp(2β) from the changed temporal factor, so the positive Perron ground h has R_e≤exp((k_e^sp+2)β). This is for the discrete transfer, not an identification of −log T with the KS generator along the isotropic trajectory. Its exact ground-normalized Dirichlet form is the two-slice jump integral with symmetric edge law proportional to h(x)T(x,y)h(y)dμ₀(x)dμ₀(y), not a sum of independently updated coordinate gradients.

The first unproved extension is simultaneous vacuum-weighted tensorization/transport, not another one-link gap. The known component bound gives no control of how the link conditional depends on distant links. Even if approximate tensorization with factor A were obtained, the crude constants give only c_E λ_G/(A R_e²); the exponents must be strong enough on the actual physical scaling. At genuine **large g** in the Hamiltonian model, bounded finite-range magnetic perturbations are small relative to the gapped product electric operator (c_B/c_E∼g^−4). Grouping the outgoing links by site puts the periodic finite-volume problem under Yarotsky's product-ground-state gap theorem, which allows infinite-dimensional factor spaces and an unbounded local unperturbed Hamiltonian. This gives a genuine volume-uniform strong-coupling lower bound on H−E₀ there. It cannot be continued by that theorem to the required g→0 trajectory. Nor does the Hamiltonian limit at fixed spatial lattice prove uniform matching to the four-dimensional isotropic returns.

## 3. Exact compact SU(2) holdout at fixed nonzero physical momentum
This model tests the broad proposed inference from bare electric gap, compact simple gauge group, locally bounded magnetic interaction and one-link vacuum comparison. It is deliberately not the ordinary Wilson magnetic action.

**Construction.** In each cell x of the even n³ periodic cubic cell lattice put four edge-disjoint SU(2) links around a loop. The graph can be connected with unused connector links, which do not occur in this potential. Write U_x for the oriented loop holonomy and t_x=(1/2)tr U_x. The independent Haar link laws give independent Haar U_x. The trace t has Haar density (2/π)sqrt(1−t²) on [−1,1]. Let F be this cumulative distribution function, and B_x=exp(2πi F(t_x)). These gauge-invariant class variables are exactly independent uniform circle variables in product Haar. As functions on SU(2) they are C² with bounded derivatives: at t=cos α, F=1−α/π+sin(2α)/(2π); at each central element the deviation from the endpoint is O(dist³) with the corresponding radial expansion. C² suffices for the bounded diagonal potential below.

Define h²∝exp(β_XY Σ_nearest x,y Re(B_x conjugate(B_y))) and set
```
H=−c_E Σ_e Δ_e + c_E [Σ_e Δ_e h]/h.
```
Each diagonal term is c_E(Δ_e log h + |∇_e log h|²), local, gauge invariant, C⁰ bounded on the compact domains, and bounded by C c_E(β_XY+β_XY²) uniformly in n. Connector terms vanish. A scalar shift makes the diagonal potential nonnegative without changing H−E₀. The same transform identity proves H≥0 with exact positive gauge-invariant ground h before that shift. The conjugation-invariant Loop variables and every test below are true local-gauge singlets, and the bare electric form still has its positive SU(2) Casimir scale. The law of B_x under h² is exactly the classical nearest-neighbor XY Gibbs measure. If smooth diagonal potentials are wanted at each finite regulator, centrally mollify the real angle F(t) on SU(2) in C² with uniform error much less than (β_XY n³)^−1. The resulting positive smooth h² is uniformly comparable to the exact measure; the same variational quotient changes by at most a fixed constant.

**Nonzero-momentum variational state.** Let N=n³, M_k=Σ_x exp(−ik·x)B_x, and take k=(2π/n,0,0). Define f_k=(conj(M₀)M_k−M₀ conj(M_{−k}))/(2i), which is in the kth translation sector, up to the immaterial choice of sign convention, and has zero mean. For the XY angle θ_x set δ_k=Σ_x exp(ik·x)∂/∂θ_x. Then algebra gives
```
δ_k f_k = |M₀|² − (|M_k|²+|M_{−k}|²)/2.
```
At β_XY≥β₀ sufficiently large, the Fröhlich–Simon–Spencer infrared bound gives E|M_q|²≤C N/(β_XY q̂²) for q≠0, q̂²=Σ_j|1−e^(iq_j)|². Summing the bound with the Fourier sum rule Σ_q E|M_q|²=N², and using the uniformly finite three-dimensional averaged discrete Green sum, gives E|M₀|²≥c N², uniformly for large even n. At our lowest k, E|M_±k|²=O(N n²/β_XY)=o(N²), so the derivative expectation is at least c′ N². The Gibbs log density is denoted ℓ. Integration by parts on the θ circles gives
```
|E δ_k f_k|² ≤ E|f_k|² E|δ_k ℓ|²,
E|δ_k ℓ|² = −E δ_{−k}δ_k ℓ ≤ β_XY N k̂².
```
The final inequality follows bond by bond from |cos(θ_x−θ_y)|≤1. Hence E|f_k|²≥c″ N³/(β_XY k̂²). Each ∂_{θ_x} f_k is bounded by 2N, while at most four edge derivatives per cell act on θ_x with uniformly bounded norm (the derivative of the circle-valued class map is well-defined without choosing a global lifted angle). Thus the physical electric Dirichlet numerator is ≤C c_E N³. The sector's lowest vacuum-subtracted energy is at most C c_E β_XY k̂².

At spacing a with na=L fixed, this is a nonzero fixed physical momentum 2π/L; the upper bound is O(g² β_XY a). In particular choose β_XY=g^−2 along a weak-coupling scaling. Then the tested energy is O(a) while the local potential strength is O(c_E(β_XY+β_XY²))=O(1/(a g²)), the same order as the Wilson magnetic coefficient. Uniform one-link oscillation remains of order exp(O(g^−2)). Thus the proposed broad electric-coercivity inference fails even at nonzero physical momentum for the same compact simple group and comparable local coupling strength. The engineered interaction is not the Wilson plaquette potential, and the limit does not have the relativistic forward cone. This is not a counterexample to the specific Wilson comparator or to a genuinely Poincaré-covariant Yang–Mills sector.

Primary sources: [Kogut–Susskind Hamiltonian](https://doi.org/10.1103/PhysRevD.11.395); [Creutz on the Hamiltonian temporal limit](https://doi.org/10.1103/PhysRevD.15.1128); [compact heat-kernel short-time bounds, Varadhan](https://doi.org/10.1002/cpa.3160200210); [Yarotsky, Theorem 1](https://arxiv.org/abs/math-ph/0412040); [Fröhlich–Simon–Spencer, infrared bounds §§2–3](https://math.caltech.edu/SimonPapers/65.pdf).

**Simultaneous mesh/volume strengthening.** The Ward calculation works for any nonzero discrete k, with E δ_k f_k≥cN² whenever β_XY N k̂² is large enough by the same infrared bound. Thus let a→0 and L=na→∞ together on even cubic volumes. Given fixed physical p_*≠0, take the nearest available discrete k to a p_*; then k/a→p_* and β_XY N k̂² is of order β_XY L³|p_*|²/a→∞. With β_XY=g^−2 the sector energy upper bound is O(a |p_*|²) and still tends to zero. This confirms failure of a simultaneous volume/mesh inequality for the engineered model at a genuine nonzero limiting physical momentum; it makes no assertion of relativistic convergence.
