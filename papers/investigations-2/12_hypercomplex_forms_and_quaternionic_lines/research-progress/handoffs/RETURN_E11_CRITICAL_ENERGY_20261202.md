# HCX-E11 · Critical energy and a twisting comparison

2 December 2026, America/New_York. Prepared for Edward Baker with OpenAI Codex (GPT-6, exact variant and effort unavailable to this reader). Independent replay of the E10 observation under [the frozen E11 request](REQUEST_R03_E11_CRITICAL_ENERGY_20261202.md) and [R03 B06](../REGISTER.md). The inputs are baseline 273b3271, [E02](RETURN_E02_IMMERSIONS_20261202.md), and the prescribed cutoff twist. Work is in the smooth oriented Riemannian four-dimensional category with left quaternionic multiplication on the positive side.

## Critical energy with a held end

**Conditional project proof.** Let \(M\) be a closed connected oriented smooth integral homology four-sphere, \(p\ne q\), and \(\phi:M-\{p,q\}\to\mathbb R^4\) a smooth immersion which agrees literally with the prescribed positive inverse-coordinate chart on a tail at \(p\). Let \(F\) denote \(\phi\) in a positive smooth coordinate ball at \(q\), with \(q=0\). If
\[
\int_{0<|x|<r_0}\|DF_x\|_{\mathrm{op}}^4\,dx<\infty,
\]
then \(\phi\) extends to a homeomorphism \(M-\{p\}\to\mathbb R^4\), smooth with smooth inverse off the image of \(q\). This energy condition is unaffected by smooth changes of chart at \(q\), by bounded norm and volume comparisons on smaller closed coordinate balls. One can equally measure it with respect to any smooth positive source metric near \(q\).

First, for \(g_r(u)=F(ru)\) on the unit \(S^3\),
\[
\operatorname{diam}F(S_r)^4\le C r \int_{S_r}\|DF\|_{\mathrm{op}}^4\,dS_r .
\]
Here is a direct sphere estimate. For a smooth \(g:S^3\to\mathbb R^4\), subtract its sphere average and join a fixed \(u\) to each \(v\) by the shortest geodesic. In polar coordinates about \(u\), integrate the geodesic derivative to bound \(|g(u)-\fint g|\) by a dimensional constant times
\[
\int_{S^3} |\nabla g(v)|\,W(d(u,v))\,dS(v),\qquad
W(s)=\frac{\int_s^\pi\sin^2 t\,dt}{\sin^2 s}.
\]
Indeed the polar volume element is \(\sin^2t\,dt\,d\theta\), and exchanging the two radial integrals gives this kernel. Its \(L^{4/3}\) norm is uniformly finite. The kernel is \(O(s^{-2})\) at zero and \(O(\pi-s)\) at \(\pi\). Hölder's inequality and the estimate at two points give the diameter bound in terms of \(\|\nabla g\|_{L^4(S^3)}\). Taking \(g=g_r\) bounds the unit sphere tangential derivative by \(r\|DF\|_{\mathrm{op}}\), and \(dS_r=r^3\,dS\). The energy hypothesis makes the right side of the diameter inequality integrable against \(dr/r\). Thus there are strictly decreasing radii \(r_j\to0\) with \(\operatorname{diam}F(S_{r_j})\to0\).

For each such radius use an enclosing Euclidean ball \(C_j=\overline B(c_j,\epsilon_j)\), where \(c_j\in F(S_{r_j})\) and \(\epsilon_j>\operatorname{diam}F(S_{r_j})\) tends to zero. Compactify the target to \(S^4\) and attach \(p\mapsto\infty\) using the literal held tail. This produces a smooth orientation-preserving local diffeomorphism \(\widehat\phi:M-\{q\}\to S^4\), with unique preimage \(p\) of \(\infty\). The orientation sign is positive by the held tail and connectedness. On the compact domain \(M-\operatorname{int}B_{r_j}(q)\), the degree at every \(y\in S^4-C_j\) is one. This complement is connected, its points avoid the boundary image, and the degree at \(\infty\) is one. Every preimage there is interior and has positive local degree. Thus each \(y\in S^4-C_j\) has precisely one preimage in that compact domain.

Pass to a subsequence with \(c_j\to a\) in \(S^4\). For each \(y\ne a\), the exclusions \(y\notin C_j\) hold eventually, and the truncated domains exhaust \(M-\{q\}\). It follows that \(y\) has exactly one preimage in \(M-\{q\}\). If \(a=\infty\), every finite point has exactly one preimage and \(\infty\) has the preimage \(p\). That makes \(\widehat\phi\) a bijective local diffeomorphism from the noncompact \(M-\{q\}\) onto the compact \(S^4\), an impossibility. Hence \(a\) is finite.

For any constant nonzero real linear functional \(\ell\) on \(\mathbb R^4\), \(d(\ell\circ F)\) is nowhere zero in each closed annulus between successive selected radii. The extrema occur on its two boundary spheres. Given \(\delta>0\), both boundary images lie in \(\overline B(a,\delta)\) for all sufficiently late annuli. Applying the extremum statement to all linear functionals confines the whole intervening image to that ball. This proves continuity at \(q\) with value \(a\). If some \(x\ne q\) already mapped to \(a\), its local diffeomorphism neighborhood would cover an open neighborhood of \(a\). Images of points in a small punctured neighborhood of \(q\), disjoint from the neighborhood of \(x\), then include values in that target neighborhood different from \(a\), by continuity and local openness. Those values would have two preimages. Therefore \(q\) is the unique preimage of \(a\), and the continuous bijection of compact \(M\) onto \(S^4\) is a homeomorphism. Deleting \(p\) and then \(q\) gives the asserted maps. The proof uses the held end to normalize the truncated degrees and to exclude a second preimage of infinity.

## Exact rates for the cutoff twist

**Certificate.** Use the standard positive puncture charts \(X=\mathbb H\), \(q=0\), \(p=\infty\). Fix a smooth radial \(\chi\) identically one near zero and identically zero before the held tail. Write \(r=|x|\), \(\theta(r)=\chi(r)r^{-1/2}\), and
\[
F(x)=e^{\mathbf i\theta(r)}x .
\]
This map preserves \(r\). Its inverse off zero is given by the opposite phase at the same radius, and both maps agree with the identity on the held tail. For \(u=x/r\) the derivative is the orthogonal left multiplication by \(e^{\mathbf i\theta}\) after the shear
\[
v\longmapsto v+a(r)\langle u,v\rangle\,\mathbf i u,\qquad a(r)=r\theta'(r).
\]
The orthonormal pair \(u,\mathbf i u\) spans the shear plane, with matrix \(\left(\begin{smallmatrix}1&0\\a&1\end{smallmatrix}\right)\). The other plane is fixed. Thus \(\det DF=1\) and the singular values are \(s_+,1,1,s_-\), where
\[
s_\pm=\frac{\sqrt{4+a^2}\pm |a|}{2},\qquad s_+s_-=1 .
\]
When \(\chi=1\), \(a=-\frac12r^{-1/2}\). The annular supremum of the linear ratio \(H=s_+/s_-=s_+^2\) and the annular supremum of the outer distortion \(K_O=s_+^4\) are their inner-radius limits for all sufficiently small inner radii. The values on the residual fixed annulus are uniformly bounded, and these two expressions increase strictly toward zero where \(\chi=1\). With the conventions of [E02](RETURN_E02_IMMERSIONS_20261202.md), this yields
\[
k(r)\sim (4r)^{-1},\qquad k_O(r)\sim (16r^2)^{-1}.
\]
In particular,
\[
\int_0^\epsilon \frac{dr}{r k(r)}\sim 4\epsilon,\qquad
\int_0^\epsilon \frac{dr}{r k_O(r)}\sim 8\epsilon^2,\qquad
\int_{B_\epsilon^*} \|DF\|_{\mathrm{op}}^4\,dx
=2\pi^2\int_0^\epsilon r^3s_+^4\,dr
\sim \frac{\pi^2}{16}\epsilon^2 .
\]
Both distortion integrals converge at the puncture while the critical energy is finite. The phase and norm show that \(F(0)=0\) gives a homeomorphic extension. On the positive real ray \(F(r)/r=e^{\mathbf i r^{-1/2}}\) takes values \(1\) and \(-1\) along two sequences approaching zero, so there is no derivative there. This is the specified standard-sphere comparison, with no choice of pole normalization involved.

## Controls and bearing

**Project consequence.** On the spin of the Poincaré homology sphere and on the integral homology four-sphere with Higman's group, the relative immersion construction still applies. Every resulting held-end immersion has infinite critical energy at \(q\), since an immersion of finite energy would give the homeomorphism to the standard sphere after compactification, contradicting their nontrivial fundamental groups. This argument applies to both the finite binary icosahedral group and Higman's group.

**Bearing.** The challenger prediction in B06 holds. Finite critical energy is a sufficient hypothesis for the same topological endpoint as E02 and can hold when Zorich's rate hypothesis fails. Neither this comparison nor the relative existence theorem supplies a finite-energy developing immersion on a homotopy sphere of unknown smooth type. The remaining smooth-ball condition of E02 still applies. The example also isolates the lack of differentiability at the puncture within the class tested. No opposite implication between the analytic hypotheses is claimed here.

**Evidence and reproducibility.** The sphere estimate, annular confinement and truncated degree argument are given directly. No new analytic literature is imported for the energy implication. The Zorich coefficient and its interpretation are the inspected primary import of [E02](RETURN_E02_IMMERSIONS_20261202.md). The twist certificate uses the displayed \(2\times2\) shear and elementary one-variable integration, with \(|S^3|=2\pi^2\).
