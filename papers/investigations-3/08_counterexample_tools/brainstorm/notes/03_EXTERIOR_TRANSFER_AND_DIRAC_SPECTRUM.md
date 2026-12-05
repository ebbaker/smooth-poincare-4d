# What the exterior transfer and the closed Dirac spectrum can see

5 December 2026, America/New_York. For Edward B. Baker III with OpenAI Codex. CET-B09 at baseline 909f3d2226d1af1aeb615a6ca3e47133a654603e. Lead selection gpt-6.2-astra/ultra. Independent bounded reader configured gpt-6.2-sol/ultra. Independent serving telemetry unavailable. The comparison concerns smooth Riemannian metrics and the actual project operators. [Frozen predictions](../../research-progress/handoffs/34_EXTERIOR_AND_SPECTRAL_CONTROL_FREEZE.md) · [Independent derivation and normalization](../../research-progress/handoffs/35_EXTERIOR_AND_SPECTRAL_RETURN.md)

## Shrinking the region where the smooth filling changes

Fix two source and receiver regions \(U,V\) of the round sphere whose closures avoid a point \(q\). They may overlap. Replace \(B_r(q)\) by the punctured core of any smooth oriented integral homology four-sphere \(M\), using its coordinate connected sum with \(S^4\). Give the result any smooth metric agreeing with round on the common exterior, including the cutoff annulus. Use the common chiral frames or the intrinsic restriction on that exterior. For all sufficiently small \(r\),

\[
 \|\,1_V(T_r-T_0)1_U\,\|_{L^2(\Lambda^-)\to L^2(\Lambda^+)}
 \le C(U,V,q)\,r^4 .
\]

The comparison uses extension of inputs by zero and restriction of outputs to their common supports. It allows arbitrary smooth geometry inside the excision. The constant involves the round fields away from their sources. In contrast to a variation on a fixed interior, there is no comparison tensor or distortion bound inside the replaced ball.

To prove it, let \(f\) be supported in \(U\), and take the round exact two-form \(F=f+T_0f\). Near \(q\) it is smooth and bounded by \(C\|f\|_2\) because the off-diagonal kernel is smooth. The radial homotopy gives a local primitive \(\alpha\) with \(|\alpha|\le Cr\|f\|_2\) on the cutting annulus. Subtract \(d(\chi\alpha)\), where \(\chi=1\) near the hole and vanishes outside \(B_{3r}\), with \(|d\chi|\le C/r\). The resulting closed form \(\widehat F\) vanishes near the seam and extends on both manifolds by zero. It is exact on each by \(H^2=0\). Its minus component is \(f+a\), where \(a\) is supported in the common annulus and \(\|a\|_2\le Cr^2\|f\|_2\). Apply the same construction to \(z+T_0^*z\) for \(z\) supported in \(V\); its cut plus component is \(z+b\) with \(\|b\|_2\le Cr^2\|z\|_2\).

For common inputs and tests write \(\delta(f,z)=\langle T_rf,z\rangle-\langle T_0f,z\rangle\). The exact graph identities give \(\delta(f+a,z)=0\) and \(\delta(a,z+b)=0\). Thus \(\delta(f,z)=\delta(a,b)\). Both full transfers have norm one, giving \(2\|a\|_2\|b\|_2\) as claimed. Smooth inputs suffice by density. This is an operator-norm statement on fixed exterior \(L^2\) regions. A distributional point source, a test region entering the graft, and a comparison requiring exact equality have different hypotheses. [POLE isometry, kernel and opposite orientation](../../../../investigations-2/01_chiral_transfer_and_pole_forms/manuscript/chiral_transfer_and_pole_forms.tex#L527) · [Earlier restricted distortion estimate](../../notes/03_ANGULAR_TRACES_OF_THE_POLE_FORMS.md)

As a result, on every such smooth filling the round exterior response lies in the norm closure of admissible responses. The same sequence makes the [finite twistor boundary Gram matrix](01_RELATIVE_TWISTOR_KHOVANOV_COMPLEX.md) tend to zero when the cap also avoids the graft. Neither a positive distance from the round transfer nor a positive distance of this pair of measurements from its round value can distinguish the filling. This statement leaves exact attainment, relative surface boundary conditions, and observations which enter the core available.

## Reading the inertial Weyl potential from a spinor operator

Let \(B=D^-D^+\) be the untwisted square on the positive complex spinors. Use the coefficient of \(t^0\) in the **ordinary full heat trace on that bundle**, with kernel included. On every smooth oriented spin integral homology four-sphere, with \(e=\int\|W^+\|_{\rm HS}^2\) in RTD's curvature-operator norm,

\[
                     a_4(B)=\frac{11}{180}-\frac{e}{80\pi^2}.
\]

Indeed the numerator of the full-spin integrated coefficient, with denominator \(360(4\pi)^2\), is \(5R^2-8|\mathrm{Ric}|^2-7|\mathrm{Rm}|^2\) in four-index norms. It equals \(11(|\mathrm{Rm}|^2-4|\mathrm{Ric}|^2+R^2)-18|W|^2\). The integral of the first parenthesis is \(32\pi^2\chi\). The chiral heat traces agree because the nonzero spectra pair and the spin index is \(-\sigma/8=0\). Now \(\chi=2\) and \(\int |W|^2=8e\). The independently evaluated full round coefficient is \(11/90\). This also gives the first variation of the heat coefficient along any of the smooth metrics allowed by the RTD Weyl model: \(d a_4(B)=-d e/(80\pi^2)\). [Full coefficient, equation (1.596)](https://www.math.fsu.edu/~marcolli/bookhyper.pdf#page=196) · [Round normalization, Remark 9](https://arxiv.org/pdf/0812.0165) · [RTD signature and norms](../../../06_real_time_dynamics/manuscript/real_time_geometric_evolution.tex#L75)

The project twistor operator alone gives the same number in constant-scalar-curvature gauge. For \(A=\frac43P^*P=\nabla^*\nabla-R/12\) on \(S^+\), the Schrödinger–Lichnerowicz identity yields \(B=A+R/3\). If \(R>0\) is constant, \(a_2(A)=R a_0(A)/4\). Multiplication of the heat trace by \(e^{-tR/3}\) gives

\[
 a_4(B)=a_4(A)-\frac{4a_2(A)^2}{9a_0(A)} .
\]

Thus one positive-Yamabe class with \(a_4(B)>1/90\) recognizes a homotopy sphere by the strict Chang–Gursky–Yang theorem. Conversely its supremum over all such classes on standard \(S^4\) is \(11/180\), attained by round. On an exotic homotopy sphere the supremum is at most \(1/90\), with the empty supremum understood as \(-\infty\). The same upper bound holds on the two group controls because their groups exclude both smooth alternatives in the sphere theorem. A proof of an upper bound over **all** positive-Yamabe classes on an unresolved simply connected carrier remains missing. This spectral expression recovers the chiral Weyl potential, including its existing threshold. [Chang–Gursky–Yang, Theorem A](https://www.numdam.org/item/10.1007/s10240-003-0017-z.pdf#page=3) · [Project curvature price](../../notes/04_FIXED_COORDINATE_PUNCTURE.md)

The two operators do distinguish different features of the same family. In stereographic coordinates insert a small smooth metric perturbation of the Euclidean metric in a ball with nonzero Weyl curvature somewhere. Compactify by the round conformal factor and choose the perturbation small enough at unit scale for positive scalar curvature on the compact model. Replace its coordinate coefficients \(h(x)\) by \(h(x/r)\) before compactifying. Each resulting metric is round outside the shrinking ball and is conformally diffeomorphic to the original perturbed class by dilation. Hence \(e>0\) and the closed heat coefficient stay fixed, while the exterior transfer converges to round at the rate above. All of these metrics live on the standard smooth sphere. One measured heat coefficient, including one smaller than round, is insufficient for an upper bound on the supremum. The same freedom limits the original cap-plus-loop transplant and any single refined-\(Q\) metric. [Explicit positive-Weyl perturbation](../../research-progress/handoffs/35_EXTERIOR_AND_SPECTRAL_RETURN.md) · [Cap and refined controls](../../notes/02_MARKED_SEAM_AND_SPHERICAL_DEVELOPMENT.md)

For an all-negative Yamabe example the positive-Yamabe test has empty domain. Two closed ground eigenvalues at unit-volume Yamabe minimizers still read the scalar constant. On the companion sphere \(E\) the resulting uniform twistor bound coexists with the shrinking-core exterior limit above. [December sphere calibration](04_DECEMBER_SPHERES_AND_THE_OPERATOR_TEST.md)
