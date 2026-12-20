# Shared-orbit registration has no built-in Fourier loss

**Seventh Yang–Mills pass.** A structural obstruction on the exact two-cut Wilson variables. It does not disprove the desired comparison on matched continuum probes.

Work on a finite even-site temporal torus and take actual gauge-invariant slice orbits, with a finite spatial translation group A. Let X=[S_s], Y=[S_H] and V be the gauge-invariant intermediate predictor on (X,Y) from an interior positive-time word. Set P_N V=E[V|[S₀],Y], P_F V=E[V|X,[S_{H+s}]] as in the two-cut identity. The desired Hilbert-relative estimate is ||P_N V||≤√q ||P_F V|| on the physical matched momentum class. No pointwise density ratio on boundary measures is assumed.

## 1. Their exact positive kernels are supported on different shared diagonals

Let Γ_N and Γ_F be the joint pair measures obtained by conditionally independently resampling the two inputs (X,Y) on their respective common cut data. Then
```
||P_N V||²=∫ V̄(x,y)V(x′,y′) dΓ_N,   P_F analogously.
```
Γ_N freezes Y identically in both replicas; Γ_F freezes X instead. More strongly these measures are mutually singular even after passing to simultaneous-translation shapes of each input. To verify this on SU(2), choose a nonconstant analytic spatial gauge- and translation-invariant scalar J on each raw slice, e.g. its total Wilson plaquette action. Given the other cut boundaries the unshared slice laws have strictly positive densities relative to product Haar; this follows from integrating the strictly positive, continuous finite-cutoff Wilson density. J has no atoms: its level sets are zero sets of nonidentically-zero real analytic functions on the connected group product. This conclusion also applies after passing to gauge orbits. Thus Γ_N-almost surely J(Y)=J(Y′) and J(X)≠J(X′), while Γ_F-almost surely the reverse holds. These tests survive spatial-translation quotienting so the singularity persists there.

In particular Γ_N≤qΓ_F as positive measures is impossible for any finite q. An estimate cannot treat their difference as a small total-variation error or assume a relative density in the two observed boundary shapes. This is a statement about the exact full boundary kernels, not about the signed interference of a restricted quadratic form.

## 2. Relative registration is deterministic on the full shapes

On a positive Haar-density SU(2) slice law, almost every gauge orbit has trivial stabilizer under spatial translations. For any nonzero r in A, orbit invariance under r forces τ(U_p)=τ(U_{p+r}) for every plaquette p. Choose a plaquette with distinct support from p+r (spatial side at least four); varying an exclusive link proves these two trace tests are nonidentical real analytic functions. Such an equality therefore has probability zero, and the group of translations is finite. This is sufficient for the conditional slice laws used here.

For the simultaneous-translation quotient of (X,Y), choose a measurable representative a=(x_a,y_a) for each shape. Disintegrating any translation-equivariant paired law into a shape-pair law and relative registration r gives a momentum pairing
```
∫ f̄(a)g(b) [∫ χ_p(r) dπ_{a,b}(r)] dη(a,b).
```
A Schur bound on the absolute Fourier factor can be helpful only when the relative-registration law actually has spread. In Γ_N it does not: given the two composite shapes a,b, the relative translation is the unique r with τ_r y_b=y_a, because the original pair shares the full Y orbit and its stabilizer is trivial. In Γ_F the same holds using x_b and x_a. Consequently each full-shape Fourier multiplier has modulus 1 for every momentum character on its relevant pair law. The absolute kernel is Markov and its norm is exactly 1; taking absolute values offers no contraction.

Equivalently pick equivariant origin labels r_X(X),r_Y(Y) on free slice orbits, and set α=r_X−r_Y, an invariant function of the composite shape. In Y-anchored momentum coordinates the near positive kernel becomes a genuine positive Markov shape operator K_N without any phase. The far kernel is K_F (positive Markov in the X anchoring) conjugated by multiplication by χ_p(α), up to the inverse convention for shifts. The required strict inequality is a comparison of those two forms on the **matched word range**. It is not probabilistic loss of a phase within either full shared-boundary registration. An alternate deliberately coarsened observation would need additional error bounds relative to the transported physical norm.

## 3. All boundary momentum vectors are not the physical target

Choose nonconstant f_p(Y) in a nonzero momentum character. The near predictor fixes it, and the far predictor strictly contracts it because given X and the later cut, Y has positive conditional density and f_p is nonconstant. Thus the desired inequality already fails on the unrestricted boundary L² momentum space at each finite cutoff, even with q=1.

At fixed SU(2) β>0 it also fails if the allowed cutoff probe class includes arbitrary bounded gauge-invariant functions of two separated full interior slices. Here is a density check. On slice orbits, the transfer T=M K_β M is injective: one-link convolution has strictly positive Fourier eigenvalues (proportional to I_{2j+1}(β)/β, all j); tensoring, restriction to the gauge-invariant reducing subspace, and positive invertible multiplication preserve injectivity. Its orbit kernel is strictly positive and continuous. With endpoints x,y, and interior z,w, gaps u,v,w₀>0, the conditional path weight is
```
T^u(x,z) T^v(z,w) T^w₀(w,y) / T^(u+v+w₀)(x,y).
```
The periodic endpoint density is proportional to this denominator times the complementary-leg kernel. Orthogonality to all bounded interior two-slice functions would therefore force the tensor operator T^u⊗T^w₀ to annihilate the candidate orthogonal vector multiplied by that positive complementary kernel (the interior factor T^v is strictly positive and can be cancelled). This is impossible except for zero. Thus the conditional-mean range is dense in full endpoint L². Project spatially to the needed nonzero momentum; equivariance preserves the argument. It gives counterexamples strictly inside the time slab on the genuine Wilson cutoff. There is an older explicit rank-one thermal insertion in the fourth-pass notes, consistent with this result.

The density proof uses whole slices and has no control over deconvolution norms as β, mesh and volume vary. These are not fixed renormalized local words, and the result does not negate the ordered limiting comparison if errors vanish for every *fixed* comparator family. The full-shape obstructions identify mechanisms a proof must replace, not a bad physical spectral edge.

Primary context: [actual periodic Wilson action](https://raw.githubusercontent.com/yang-mills-group/OpenAI-YM-20261104/main/lean/YangMills/WilsonLattice.lean), [Lüscher's positive transfer matrix](https://doi.org/10.1007/BF01614090), [Osterwalder–Seiler](https://doi.org/10.1016/0003-4916(78)90039-8), [public matched continuum limit](https://raw.githubusercontent.com/yang-mills-group/OpenAI-YM-20261104/main/lean/YangMills/Existence.lean). This note adds an exact conditional-kernel contrast; the spectral mass gap remains unproved.
