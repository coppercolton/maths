# Renormalized stress shell and null-window audit

**Fourth Yang–Mills pass.** What follows derives a contact-free stress/trace relation for the actual comparator fields and matches its fixed-radius cutoff observables. It does not prove a positive spectral excess in a momentum window.

## 1. Exact dilation-shell subtraction on the published fields

Fix a compact configuration of strictly separated Euclidean word insertions, including a strictly reflected left word when evaluating an OS form. Denote the other insertions by W, set C_{μν}(y)=⟨T^E_{μν}(y) W⟩, and put Θ_E=Σ_μT^E_{μμ}. The public derivative-insertion and stress-divergence statements imply Σ_μ∂_μ C_{μν}=0 away from the word sites. For a smooth cutoff χ with its derivative supported away from all sites, and a smooth vector field X, define
```
D_X(χ;W) = − Σ_{μν} ∫ (∂_μχ)(y) X_ν(y) C_{μν}(y) dy.
```
Choose nested χ_out, χ_in with η=χ_out−χ_in vanishing near **every** word insertion. Integration by parts now takes place entirely on a compact separated set:
```
D_X(χ_out;W) − D_X(χ_in;W)
  = ∫ η(y) Σ_{μν}(∂_μ X_ν)(y) C_{μν}(y) dy.
```
For X=y−o the integrand is ⟨Θ_E(y)W⟩, with a **positive** sign. For a Euclidean conformal Killing vector only (div X)/4 times the trace survives, by symmetry of T^E. This is a contact-free consequence of conservation, not a dilation Ward identity that controls the coinciding endpoint. It remains true after subtracting a constant vacuum stress tensor independently in the given state. Subtracting a mixed expectation is not the same as making a subtraction in each character.

If χ isolates site x_j, the published translation Ward identity fixes the entire change under moving the center:
```
D_{y−o}(χ;W) = D_{y−x_j}(χ;W)+(x_j−o)·∂_{x_j}⟨W⟩.
```
No additional sign information follows from choosing o so the second term is a desired translated-word derivative. Positivity of a Euclidean reflection norm is different from positivity of this inserted stress form. On a sesquilinear word matrix, average with the reflected adjoint to retain a Hermitian form; Hermitianity does not fix its sign.

**Cutoff transport.** Choose the annulus compactly contained in the strict positive-time half and separated from every right word slot; its translated copy travels with that right word under spatial filtering. At finite Wilson cutoff (after the usual reflection setup) CS gives
```
|⟨Θ U(x)F_i, U(y)[T_{μν}(z) F_j]⟩|
 ≤ ||F_i||_OS · ||T_{μν}(z)F_j||_OS.
```
The norm on the right adds two stress insertions in its reflected product, but they are strictly separated from one another and from all original slots. The public separated, uniform-on-compact matching bounds those on-axis norms in the ordered limits for z on the fixed annulus, using the real microscopic stress token and its starred adjoint. Thus the same double Schwartz spatial Riemann sum and tail argument as the momentum criterion transports the annulus forms to the *unselected* limit, without taking a lattice time derivative and without identifying a finite-volume ground state. This argument needs the usual rounding/periodic seams and finite stencil margins. It does not by itself establish joint continuity or uniform-in-character bounds for these new integrated stress observables: continuity in χ at every fixed separated configuration is not that statement. A selected-phase extension needs suitable compact/smearing bounds; ordinary phase transfer for bounded energy moments can be done independently.

**Where coercivity fails.** The identity makes a renormalized shell telescope meaningful at fixed scales, but its increment is a *state-dependent* trace matrix element ⟨Θ_E(y)Θ(F_i)F_j⟩, not the vacuum trace–trace two-point function. The specified anomaly controls the latter at short distances only. The ordinary OPE and scale matching are asymptotic on fixed separated configurations; they do not fix a sign for the matrix or a common estimate controlling its shrinking inner-shell endpoint as the word length/grade varies. A proof must get a quantitative signed bound beyond those equalities. There is no free dimension-two scalar stress-improvement loophole within the comparator's named physical grades: its free frame has curvature weight j+2 at derivative order j, so at degree at most two only constants and linear undifferentiated curvature can occur. An adjoint-invariant linear functional annihilates [𝔤,𝔤]=𝔤 for simple 𝔤, so only constants remain; the standard scalar CCJ improvement is zero in that grade. This observation does not promote the trace anomaly to a positive operator.

## 2. Real-time virial check with the surface term retained

In a reconstructed phase write η_M=diag(+,-,-,-), T^{μν} for the continued symmetric conserved stress, and Θ_M=T^{00}−Σ_iT^{ii}. All expressions below are spacetime-smeared forms on the common field domain. With fixed compact spatial χ_R and temporal f, set
```
H_R(t)=∫χ_R T^{00},   B_R(t)=∫χ_R x^j T^{0j},
S_R(t)=∫x^j(∂_iχ_R)T^{ij}.
```
Conservation gives ∂_t B_R=∫χ_RΣ_i T^{ii}+S_R. Hence the integrated trace identity is
```
∫ f(t)χ_R(x)Θ_M(t,x) dt dx = H_R(f)+B_R(f′)+S_R(f).
```
Both B_R(f′) and the surface flux S_R(f) are genuine signed forms. The public continued-stress Ward identity implements translation/Lorentz generators in local commutators; it does not bound these terms uniformly on normalized near-null vectors, nor justify interchanging infinite radius/time and momentum localization. Taking an infinite region first without estimating them is not a derivation of a Hamiltonian lower bound.

For a unit spatial direction n, conservation also holds for J^μ=T^{μ0}−n_jT^{μj}. The moving moment V_R(t)=∫χ_R(x)(n·x−t)J^0 has exact derivative
```
∂_t V_R = −∫χ_R (T^{00}+T^{nn}−2T^{0n}) + ∫(n·x−t)(∂_iχ_R)J^i.
```
It has the same boundary/timing issue. Even where the additional hypothesis of ANEC and the full null-plane charge identity are justified, integrating positive null energy over the transverse plane gives the lightlike momentum H−n·P up to normalization. A nonnegative transverse weight ≤1 then bounds a restricted plane average from **above** by that charge; it supplies no strict lower bound over the light cone. A patch oblique to n can have H−n·P>0 purely kinematically; such a bound is relevant only if it beats |P|−n·P (or is applied on its aligned ray).

There is a quantitative check on nearly null states. In the joint spectral region E≤R and H−n·P≤δ,
```
|P_perp|² ≤ (|P|−n·P)(H+n·P) ≤ 2Rδ.
```
Thus each normalized vector in that region satisfies ||(U(x_perp)−1)ψ||≤|x_perp|√(2Rδ). Such states become almost invariant under fixed transverse translations. This does not imply an exact null eigenstate and cannot be excluded by a theorem only against sharp massless particles.

## 3. Why a fixed local positive trace detector is not a replacement

For a bounded observable A in a bounded-region local von Neumann algebra, the following argument requires the usual local net and cyclic vacuum (do not assert affiliation/essential self-adjointness of arbitrary comparator stress fields). If A≥0 and ⟨Ω,AΩ⟩=0, the separating property already forces A=0. More generally suppose A=A* has zero vacuum mean. Pick a nonzero ξ=g(P)BΩ in the momentum filter range, with B bounded and local. Truncating the Schwartz position smearing for g(P) approximates ξ in norm by B_RΩ with B_R bounded and local in an expanded fixed region. For |x| sufficiently large, locality moves A through the translated B_R; then
```
⟨U(x)B_RΩ,A U(x)B_RΩ⟩ = ⟨AΩ,U(x)B_R*B_RΩ⟩.
```
Spatial Cesàro averages of the RHS converge to zero. The mean ergodic projection is the P=0 projection, which is the vacuum projection: a nonzero positive-energy vector supported on the spatial rest axis would give orthogonal vectors under arbitrarily small nontrivial boosts, contradicting strong continuity; (E,p)=0 is the unique invariant vacuum. The bounded observable and the norm approximation transfer the averaged vanishing to ξ, while all its translates preserve the same momentum range and norm. Therefore A cannot have a uniform strictly positive expectation lower bound there. This is not an obstruction to *moving* or unboundedly extended Ward forms, and extending this argument to unbounded local stress without common-domain control would be invalid.

## Sources and result boundary

[Public stress translation/divergence Ward law](https://raw.githubusercontent.com/yang-mills-group/OpenAI-YM-20261104/main/lean/YangMills/StressTensor.lean); [continued stress and physical phase](https://raw.githubusercontent.com/yang-mills-group/OpenAI-YM-20261104/main/lean/YangMills/VacuumReconstruction.lean); [actual lattice reflection, adjoints, stencil data](https://raw.githubusercontent.com/yang-mills-group/OpenAI-YM-20261104/main/lean/YangMills/LatticeFields.lean); [public continuum and anomaly scope](https://raw.githubusercontent.com/yang-mills-group/OpenAI-YM-20261104/main/lean/YangMills/Existence.lean), [trace and OPE formulas](https://raw.githubusercontent.com/yang-mills-group/OpenAI-YM-20261104/main/lean/YangMills/CorrelationHierarchy.lean), [short-distance matching](https://raw.githubusercontent.com/yang-mills-group/OpenAI-YM-20261104/main/lean/YangMills/ShortDistance.lean), [free curvature weights](https://raw.githubusercontent.com/yang-mills-group/OpenAI-YM-20261104/main/lean/YangMills/FreeFields.lean). Related primary sources: [Callan–Coleman–Jackiw improved stress](https://doi.org/10.1016/0003-4916(70)90394-5), [Faulkner–Leigh–Parrikar–Wang ANEC](https://arxiv.org/abs/1605.08072), [Reeh–Schlieder](https://doi.org/10.1007/BF02787889).

**Verdict:** the separated shell identity supplies computable matched data and excludes several unjustified positivity substitutions. The Ward identity, trace normalization and relabeling of null momentum alone do not prove the sought strict physical-scale response. The annulus estimate on the full matched physical word sector is the unresolved Yang–Mills work.
