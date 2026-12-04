# SP4-RTY-B01 · One smooth electric datum on the marked round sphere

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. Input HEAD 515d7317ac2f, [branch plan](../../research-plan/PLAN.md), and the Series 1 manuscript at SHA-256 5e2d46c84518b77be5cd19a6bc02a4a9de78bf30073030a7650eaa0255f472fa. The selected lead is retained (Astra/ultra default). Actual serving variant and realized effort are unavailable. B decision, revision 1, frozen before E execution.

Work with smooth fields on the closed oriented round \(S^4\) of fixed sectional curvature \(K>0\), on its positive chiral \(SO(3)\) bundle. In temporal gauge on \(-dt^2+g_0\) use \(A_t=e,\ e_t=-d_A^{*g_0}F_A,\ d_A^{*g_0}e=0\). Residual bundle gauges are time independent. The finite atlas, its selected oriented chart, base point and ordered frame are transported with the background under changes of marking. No end or puncture is introduced. For a concrete control take the sphere of radius \(K^{-1/2}\) in oriented \(\mathbb R^5\) with its boundary orientation, the north pole \(p\), and the first four positive coordinate axes tangent there. Complete the normal chart at \(p\) to a finite atlas, for example with the stereographic chart from \(p\). The auxiliary ordered frame reads tensor components at \(p\).

Let \(x\) be these oriented geodesic normal coordinates on \(|x|<2r\), \(r=1/(4\sqrt K)\). Let \(\theta^a\) be the orthonormal coframe extended by radial parallel transport. Put \(\Sigma=(\theta^{12}+\theta^{34},\theta^{13}-\theta^{24},\theta^{14}+\theta^{23})\). The matched radial orthonormal adjoint frame \(T_i\) has \([T_i,T_j]=\epsilon_{ijk}T_k\) and \(F_{A_0^+,i}=-K\Sigma_i\). Set \(d_0=d_{A_0^+}\), and use \(g_0\) in every adjoint below.

Choose the single bump \(\chi(x)=h(1-s)/(h(1-s)+h(s-1/4))\), \(s=|x|^2/r^2\), with \(h(y)=\exp(-1/y)\) for \(y>0\) and \(h(y)=0\) otherwise. Extend the following smooth fields by zero outside the chart:
\[
 B=-\frac{\chi(x)(x^1)^3}{6}\,(\theta^{12}-\theta^{34})T_1,\qquad
 u=\chi(x)x^1 T_2,\qquad a=d_0^*B+d_0u.
\]
Freeze **one** electric datum
\[
 e=(I-d_0Gd_0^*)a,\qquad G=(d_0^*d_0)^{-1}\text{ on }(\ker d_0)^\perp,\quad G|_{\ker d_0}=0 .
\]
The anti-self-dual potential was chosen so that the Gauss projection and its relevant two-jet can be checked exactly. The \(d_0u\) term puts an explicit longitudinal part into the seed. The localized polarization to check is \(\tfrac12(x^1)^2 dx^2 T_1\) to degree two at \(p\).

For any definite connection in the round-compatible component, fix \(\mu=\frac13\sum F_i\wedge F_i=2K^2dV_{\widehat g}\), \(F_i\wedge F_j=Q_{ij}\mu\), and \(\Sigma_A=-K^{-1}Q^{-1/2}F\). The polar frame identifies the positive chiral Levi–Civita connection of \(\widehat g(A)\) on the same bundle. The observable is \(b(A)=A-\Gamma^+_{\widehat g(A)}\) in this identification. Decide the value of its derivative at \(A_0^+\) on the frozen \(e\). The transverse prediction is a nonzero component at the marked point. The challenger predicts that Gauss and polar-frame variation cancel it. The first nonzero component is read in internal order \(1,2,3\), then coframe order \(1,2,3,4\). A vanishing at \(p\) alone would require checking the tensor on the support before concluding vanishing for this datum.

For endpoint comparison, convergence means smooth convergence on the original compact carrier after marked bundle comparisons covering orientation-preserving self-diffeomorphisms, transporting the fixed background along with the states. A smooth positive perfect limit or slice must retain this identification. The round equilibrium with \(e=0\) calibrates the endpoint. [Parent recognition criterion](../../../../../master-3/brainstorm/notes/03_REAL_TIME_ATTRACTORS_20261204.md) · [Opening comparison](../../../../../master-3/brainstorm/notes/05_CURVATURE_DYNAMICS_20261204.md)
