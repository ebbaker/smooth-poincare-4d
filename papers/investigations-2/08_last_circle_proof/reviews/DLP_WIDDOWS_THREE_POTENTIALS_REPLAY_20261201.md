# Widdows projection and the three Gerig potentials

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Base \(\texttt{d59b9740a3b5}\). Actual serving variant and effort unavailable. Independent review of the specified Widdows ansatz against the [marked R01 tensors][pair] and their [physical gauge][r01]. The exact identities apply on the full first matching chart containing \(H_+\) and a two-sided collar. The sign comparison uses the existing whole-boundary positive primitive on this marked sphere.

## Signed projection and cutoff

In \((x,y,u,v)=(x_0,x_1,x_2,x_3)\), use the Euclidean metric and complex orientation. Set
\[
 \sigma_1=dx\wedge dy+du\wedge dv,\quad
 \sigma_2=dx\wedge du-dy\wedge dv,\quad
 \sigma_3=dx\wedge dv+dy\wedge du,
 \qquad \sigma_j(X,Y)=\langle J_jX,Y\rangle.
\]
The metric tangent endomorphisms satisfy \(J_1J_2=J_3\). Widdows imposes the quaternionic product on **covectors**. His explicit Cartesian convention gives
\(I_j\eta=(J_j\eta^\sharp)^\flat=-\eta\circ J_j\), with
\(I_jdx_0=dx_j\), \(I_1dx_2=dx_3\), \(I_2dx_3=dx_1\), \(I_3dx_1=dx_2\).
The unsigned transpose reverses composition. [Widdows, §2.1, pp. 18–19][w-sign] · [Cartesian convention, (6.4), p. 85][w-frame]

For smooth real \(h_j\) put \(H=h_0+\sum_{j=1}^3\mathbf i_jh_j\). With right multiplication in the projection formula, \(4\pi_B\eta=\eta-\sum_j (I_j\eta)\mathbf i_j\); hence
\[
 \operatorname{Re}\mathcal A=dh_0+\sum_{j=1}^3 I_jdh_j,\qquad
 \mathcal A=4\pi_BdH.
\]
The real part \(a=\operatorname{Re}\mathcal A\) determines the \(B\)-valued form by \(\mathcal A=a-\sum_j\mathbf i_j I_j a\). This follows from Widdows's condition \(a=I_j(\operatorname{Im}_j\mathcal A)\). [Widdows, Lemma 6.2.3, (6.7), and (6.9), pp. 87–88][w-proj]

Write the marked normalized core as \(\Omega_0+\Omega_1+\Omega_2\) where \(\Omega_m=\sum_j f_{jm}\sigma_j\) has homogeneous coefficient degree \(m\). The three coefficient columns are
\[
 (-1,0,0),\qquad
 (0,-\lambda v,-\lambda u),\qquad
 (x^2+y^2-u^2-v^2,-xv-yu,xu-yv),\qquad \lambda=2^{80}.
\]
Let \(E=\sum_a x_a\partial_{x_a}\), \(Q=\sum_a x_a^2\), and \(\alpha_0=\iota_E\sigma_1/2\). Since the \(\sigma_j\) are self-dual and constant,
\[
 *_{\rm Euc}(df\wedge\sigma_j)=I_jdf,\qquad I_jdQ=2\iota_E\sigma_j.
\]
The displayed coefficients satisfy \(\sum_j I_jdf_{jm}=0\) for each \(m\). For the linear column the two contributions are \(-\lambda dy\) and \(+\lambda dy\). For the quadratic column the first contribution has coordinate vector \((-2y,2x,2v,-2u)\) and the other two each have \((y,-x,-v,u)\). In particular, the homogeneous pieces are separately closed. [Original birth polynomial and first matching][pair]

For \(P=2^{-200}\), choose the proposed imaginary potentials
\[
 h_j=P\sum_{m=0}^2\frac{Q f_{jm}}{2(m+2)}
      +\frac{P\,\delta_{j1}}4\int_0^Q b(t)\,dt.
\]
The product rule cancels the terms \(\sum_j Q I_jdf_{jm}\). For \(h_0=0\) the remaining terms give, with the physical factor retained,
\[
 \operatorname{Re}\mathcal A
   =P\left(\sum_{m=0}^2\frac{\iota_E\Omega_m}{m+2}+b(Q)\alpha_0\right)
   =\alpha.
\]
Here \(m+2\) also follows from Cartan's formula for the Euler primitive. Componentwise exterior differentiation gives
\[
 \operatorname{Re}(d\mathcal A)=d\alpha
  =P\left(\sum_{m=0}^2\Omega_m+b(Q)\sigma_1+b'(Q)dQ\wedge\alpha_0\right)
  =\omega .
\]
The \(b'\) term is included on the entire matching overlap. Indeed on \(H_+\), \(Q\le(d+\sqrt{2+h_+})^2<3\) by the frozen \(0<d<1/256\) and \(0\le h_+<2d^2\). Thus the entire sphere and a sufficiently thin ordinary collar fit in this chart, including both sides of \(Q=2\). [Gerig, Example 1.7, p. 3](https://arxiv.org/pdf/1905.10938v3#page=3) · [Taubes, §2, (2.5)–(2.7)](https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806605523900329985-1806605523900329985-9fa5106dca972fdc95f65c34eac2bf03.pdf#page=3) · [Fixed physical scale and spheres][pair]

## Type and gauge

Widdows's \(B\) is \(F_{1,-1}\). The derivative of a section of \(F_{1,-1}\) takes values in \(F_{2,0}\), since the lowered summand is absent. In his notation
\[
 \mathcal F=d\mathcal A=4\,\delta\bar\delta H\in F_{2,0}.
\]
This is the mixed degree-two summand in his quaternion-valued double complex. The \(F_{2,2}\) component vanishes. In dimension four \(F_{2,0}^{\uparrow}=\mathbb H\otimes\Lambda^-\), while \(F_{2,0}^{\downarrow}\) is the lower summand from \(\mathbb H\otimes\Lambda^+\). Both occur where \(b'>0\) on the collar. The real anti-self-dual part there comes from \(b'dQ\wedge\alpha_0\), whose nonzero simple two-form has nonzero anti-self-dual projection. The real self-dual part is nonzero because the physical form is symplectic and positive in the complex orientation. [Widdows, Definition 7.1.3 and Theorem 7.1.5, pp. 102–103][w-type]

Adding a real \(h_0\) sends \(\operatorname{Re}\mathcal A\) to \(\alpha+dh_0\) and leaves \(\operatorname{Re}\mathcal F=\omega\). The imaginary components of \(\mathcal F\) change by \(-d(I_jdh_0)\), generally nonzero. Their closure is the componentwise identity \(d^2=0\). The construction is for the fixed flat hypercomplex triple. Its equations are separate from the polar \(J\) spinor equation and the nonabelian curvature equation. The freedom in \(h_0\) supplies all exact real gauges of the represented primitive.

## Whole-boundary positive lift on the fixed \(H_+\)

Let \(K\) be the original physical characteristic on the fixed boundary, \(\Phi_t\) its flow and \(L=\alpha(K)\). Given the already established comparator
\(\beta_+=\alpha+d_{H_+}g\) with \(\beta_+(K)\ge q_0>0\), choose finite \(T>0\) and set
\[
 h_T(x)=\frac1T\int_0^T (T-t)L(\Phi_t x)\,dt.
\]
Differentiation along the flow and integration by parts give
\[
 L+K h_T=\frac1T\int_0^T L(\Phi_t x)\,dt
  \ge q_0-\frac{\operatorname{osc}_{H_+}g}{T}.
\]
The inequality uses the endpoint difference \(g(\Phi_T x)-g(x)\) after integrating \(Kg\). Thus every \(T>0\) with \(T\ge 2\operatorname{osc}_{H_+}g/q_0\) gives the physical rate at least \(q_0/2\) at every launch. Smoothness follows from the smooth flow on the compact boundary for this finite time. Pull back \(h_T\) under the normal collar projection and use a cutoff equal to one near the boundary if needed to preserve the end germ. Entering the extension in the real slot of \(H\) gives \(d_{H_+}\operatorname{Re}\mathcal A=\omega|_{H_+}\) and lifts the known positive comparison on the same boundary. The lower bound uses its previously verified \(q_0\). [Marked positive and negative action controls][pair-actions]

For \(h_0=0\), \(\operatorname{Re}\mathcal A\) is exactly the raw Euler primitive and inherits its adverse steps. Every exact shift integrates to zero over the negative periodic orbit on \(H_-\). The Widdows projection identities leave the gauge and the positive input on a new boundary to be established independently. [Physical action replays][pair-actions]

[w-sign]: https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=23
[w-frame]: https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=90
[w-proj]: https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=92
[w-type]: https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=107
[pair]: ../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres
[pair-actions]: ../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#signed-graph-genuine-adverse-passages-and-the-negative-control
[r01]: ../research-progress/handoffs/DLP_R01_REQUEST_20261201.md
