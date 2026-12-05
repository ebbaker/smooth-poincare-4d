# CET-E08e r1 · Small-core transfer and the chiral heat coefficient

5 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. Bounded E reader configured `gpt-6.2-sol` / `ultra`. Independent serving telemetry is unavailable. Project baseline `909f3d2226d1af1aeb615a6ca3e47133a654603e`. The working-tree issue has Git blob `bf450778ffc2a40da1ee2cbec57191e6b04bafbb`. This is a written check of the two estimates and the fixed perturbation. [Frozen issue](34_EXTERIOR_AND_SPECTRAL_CONTROL_FREEZE.md) · [Sole register](../REGISTER.md)

**Result.** The difference of compressed physical transfers is \(O(r^4)\) in \(L^2\) operator norm, uniformly in the smooth core under the specified exterior identification. The positive-spin heat coefficient is \(11/180-e/(80\pi^2)\). The fixed perturbation has positive \(e\) independent of its scale, even as its exterior transfer converges to round.

## Transfer across the common round exterior

Let \((M_0,g_0)\) be the oriented unit round sphere. The coordinate graft \((M_r,g_r)\) is a smooth oriented Riemannian integral homology four-sphere. It has the same metric and orientation as the round sphere on an identified exterior containing \(S^4\setminus B_{\lambda r}(q)\) for fixed \(\lambda\). Let \(T_i\), \(i=0,r\), be the real \(L^2\) chiral isometries satisfying \(T_i(d^-a)=d^+a\). The vanishing of real \(H^1,H^2\) gives the closed graph of exact forms on each carrier. Let \(f\) be an anti-self-dual \(L^2\) input supported in one fixed exterior source region, and \(v\) a self-dual \(L^2\) test supported in another. Both regions are a positive distance from \(q\). All exterior sections are identified using the common metric and extended by zero when used as inputs or tests. [POLE §2, closed chiral transfer](../../../../investigations-2/01_chiral_transfer_and_pole_forms/manuscript/chiral_transfer_and_pole_forms.tex#L97)

The round graph forms \(F_0=f+T_0 f\) and \(H_0=T_0^*v+v\) are closed and respectively pure positive and pure negative near \(q\). There they are weakly harmonic by closedness and their Hodge chirality. On a fixed smaller coordinate ball about \(q\), interior elliptic estimates and the round isometry bound their supremum norms by \(C\|f\|_2\) and \(C\|v\|_2\). The radial Poincaré operator on this ball gives \(d\alpha=F_0\) and \(d\beta=H_0\), with \(|\alpha(x)|\le C|x|\|f\|_2\) and \(|\beta(x)|\le C|x|\|v\|_2\) in coordinates centered at \(q\).

Take \(\chi_r=1\) through a ball slightly larger than \(B_{\lambda r}\), and zero outside a further fixed multiple of \(r\), with \(|d\chi_r|\le C/r\). The round forms
\[
 \widehat F=F_0-d(\chi_r\alpha),\qquad
 \widehat H=H_0-d(\chi_r\beta)
\]
vanish near the changed core, and extend by zero across it on \(M_r\). On each carrier they are closed \(L^2\) two-forms, hence exact by \(H^2(M_i;\mathbb R)=0\). Their chiral parts are common exterior sections. The two defects \(a=\widehat F^- - f\) and \(b=\widehat H^+-v\) are supported in the common annulus where \(d\chi_r\) may be nonzero. Indeed the terms \(\chi_r F_0\) and \(\chi_r H_0\) have the opposite chirality from the respective defects. The primitive bounds and round annular volume \(O(r^4)\) yield
\[
 \|a\|_2\le Cr^2\|f\|_2,\qquad
 \|b\|_2\le Cr^2\|v\|_2 .
\]
These constants involve only round geometry, the support separation and the fixed cutoff scales.

The exact graph identities are \(T_i(f+a)=\widehat F^+\) and \(T_i^*(v+b)=\widehat H^-\), the second using surjectivity of \(T_i\). Consequently
\[
 \langle T_i f,v\rangle_i
 =\langle\widehat F^+,v\rangle_i-\langle a,\widehat H^-\rangle_i
  +\langle T_i a,b\rangle_i.
\]
The first two scalar pairings agree for \(i=0,r\). The difference of the remaining pairings is at most \(2\|a\|_2\|b\|_2\) by the two isometries. Taking the supremum over unit source and test sections gives the \(O(r^4)\) compressed operator bound. The estimate requires no interior curvature, distortion or injectivity-radius bound. Its domain is fixed exterior \(L^2\) inputs and tests.

## The untwisted positive-spin coefficient

Use the ordinary trace on complex spinors, with \(a_j(L)\) defined by \(\operatorname{Tr}e^{-sL}\sim a_0(L)s^{-2}+a_2(L)s^{-1}+a_4(L)+\cdots\) for a smooth closed four-manifold. The integral homology sphere has a unique spin structure. Write \(D\) for the full untwisted Dirac operator, \(B=D^-D^+\) for the positive block of \(D^2\), and use sphere-positive scalar curvature \(R\). Connes–Marcolli's equation (1.596) on full complex spinors, with \(N=1\) and zero gauge curvature, gives
\[
 a_4(D^2)=\frac{1}{16\pi^2\cdot360}
 \int_M\bigl(5R^2-8|\operatorname{Ric}|^2-7|\operatorname{Rm}|_{\rm tens}^2\bigr)\,dV .
\]
With \(\mathcal E=|\operatorname{Rm}|_{\rm tens}^2-4|\operatorname{Ric}|^2+R^2\), the numerator is \(11\mathcal E-18|W|_{\rm tens}^2\). Gauss–Bonnet gives \(\int\mathcal E\,dV=32\pi^2\chi\), so
\[
 a_4(D^2)=\frac{11\chi}{180}
              -\frac{1}{320\pi^2}\int_M|W|_{\rm tens}^2\,dV.
\]
The full round value is \(11/90\), also obtained from equation (27) and Remark 9 immediately before the appendix of Chamseddine–Connes. [Connes–Marcolli, Noncommutative Geometry, Quantum Fields and Motives, equation (1.596)](https://www.math.fsu.edu/~marcolli/bookhyper.pdf#page=196) · [Chamseddine–Connes, arXiv:0812.0165v1, equation (27)](https://arxiv.org/pdf/0812.0165v1#page=15) · [Remark 9](https://arxiv.org/pdf/0812.0165v1#page=29)

The two chiral blocks have equal multiplicities at positive eigenvalues by the \(D^+\) and \(D^-\) correspondence. At zero, the difference is the index \(\widehat A[M]=-\sigma(M)/8=0\). Thus the positive heat trace is half the full trace here, including its constant term. RTD §1 uses the Hilbert–Schmidt norm on \(\Lambda^\pm\), so the tensor integral is \(4(E_++E_-)=8e\) when \(\sigma=0\) and \(E_+=e\). With \(\chi=2\) this gives
\[
 a_4(B)=\frac{11}{180}-\frac{e}{80\pi^2}.
\]
For positive Yamabe class the strict Chang–Gursky–Yang hypothesis is \(8e<16\pi^2\chi\), or \(a_4(B)>1/90\) in this normalization. Its smooth alternatives are \(S^4\) and \(\mathbb{RP}^4\), of which only \(S^4\) has the prescribed integral homology. [Atiyah–Singer, The Index of Elliptic Operators III, §§5–6](https://math.uchicago.edu/~shmuel/tom-readings/AS%20III.pdf#page=28) · [RTD §1](../../../06_real_time_dynamics/manuscript/real_time_geometric_evolution.tex#L75) · [Chang–Gursky–Yang, Publ. Math. IHÉS 98 (2003), Theorem A and Remark 2](https://www.numdam.org/item/10.1007/s10240-003-0017-z.pdf#page=3)

On \(S^+\), \(P^*P=\nabla^*\nabla-\tfrac14B\) and \(B=\nabla^*\nabla+\tfrac14R\). Thus \(A=\tfrac43P^*P=\nabla^*\nabla-R/12\) and \(B=A+R/3\). With \(R>0\) constant, the ordinary \(a_2\) density for \(A\) uses \(R/6+R/12=R/4\), giving \(a_2(A)=R\,a_0(A)/4\), with \(a_0(A)=2(4\pi)^{-2}\operatorname{Vol}(M,g)\). The heat trace shift \(e^{-sR/3}\) gives
\[
 \begin{aligned}
 a_4(B)
 &=a_4(A)-\tfrac R3a_2(A)+\tfrac{R^2}{18}a_0(A)\\
 &=a_4(A)-\tfrac{4a_2(A)^2}{9a_0(A)} .
 \end{aligned}
\]
The global shift uses the constant-scalar-curvature hypothesis. The expression for \(a_4(B)\) in terms of \(e\) applies without that hypothesis. [CET note 04, twistor Dirichlet normalization](../../notes/04_FIXED_COORDINATE_PUNCTURE.md) · [Connes–Marcolli, Theorem 1.154](https://www.math.fsu.edu/~marcolli/bookhyper.pdf#page=192)

## A fixed smooth perturbation at shrinking coordinate scale

In a stereographic chart with \(q=0\) and \(g_0=\Omega(x)^2\delta\), \(\Omega(x)=2/(1+|x|^2)\), choose a smooth cutoff \(\rho\) supported in the unit ball and equal to one near zero. Fix \(\varepsilon>0\) small and set
\[
 h=(1+\varepsilon\rho(x)x_1^2)^2\,dx_0^2
       +dx_1^2+dx_2^2+dx_3^2.
\]
At zero its only independent nonzero Riemann component is \(R_{0101}=-2\varepsilon\), and removing the Schouten part gives \(W_{0101}=-2\varepsilon/3\). The smooth compactification \(\bar g=\Omega^2 h\) equals round near the chart pole and has \(e(\bar g)>0\) by the signature identity. [ZERO, lapse-metric curvature formula](../../../../investigations-2/02_zero_circles/manuscript/zero_circles_of_self_dual_pole_forms.tex#L302)

Use the dilation \(D_r(x)=x/r\), extended to a diffeomorphism of the sphere, and set \(g_r=\Omega(x)^2 r^2D_r^*h\). Its perturbation lies inside the coordinate ball of radius \(r\), with exact round agreement outside. On the chart,
\[
 g_r=\left(\frac{r\Omega(x)}{\Omega(x/r)}\right)^2D_r^*\bar g.
\]
The ratio equals \((r+|x|^2/r)/(1+|x|^2)\) and extends smoothly and positively across the pole. Diffeomorphism and conformal invariance give \(e(g_r)=e(\bar g)\) for every \(r>0\). The compressed exterior transfers converge to round by the two-sided bound, while the global \(a_4(B)\) stays a fixed positive distance below its round value. This establishes the stated failure of an implication from exterior convergence to vanishing global Weyl energy. No point-source limit, exact exterior coincidence or smooth-type classification enters the comparison.
