# E15b · A quantitative extension from the common marked collar

29 November 2026, prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed E packet on working base fe5ddadc2805 and revision 1 of the [R10 request](../research-progress/handoffs/REQUEST_R10_R11_20261129.md). Exact serving model and effort are unavailable. The calculation uses the smooth oriented Riemannian native cap and restored cradle at the original \(s=3/16\) cut. [B04 metric](../../../01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md) · [E06 framing and flat step](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md) · [E07 signed atlas](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md) · [E17 common annulus](E17_NESTED_CRADLE_MARKS.md)

## Extension and energy bound

Put \(a=1/8\), \(b=3/16\), \(\ell=b-a=1/16\), \(K=(\mathbb R/\mathbb Z)_t\times S^2\), and \(I=[a,b]\). The actual annulus \(I\times K\) lies inside both fillings \(U_b,W_b\), with identical metric \(g\), equal there to both the native \(h\) and the restored metric. If \(e\) is any smooth exact two-form up to the boundary of this annulus, write \([\alpha_e]\) for the class of the outer tangential trace of any primitive, modulo single-valued exact gauges and real multiples of \(dt\). This class is intrinsic to \(e\), since two such traces differ by a closed one-form and \(H^1(K;\mathbb R)=\mathbb R[dt]\). With the E11 conventions \(D_{\min}(\alpha)=\inf_{\lambda\in\mathbb R}D_U(\alpha+\lambda dt)\), and \(D_W\) already invariant under that shift, both square roots satisfy

\[
\max\{\sqrt{D_{\min}(\alpha_e)},\sqrt{D_W(\alpha_e)}\}
\le 274000\,\|e\|_{L^2(I\times K,g)}. \tag{1}
\]

The same smooth extension in the physical collar proves both bounds. [Filling conventions and longitude optimization](E11_RESTORED_CRADLE.md)

Use the reference metric \(g_*=ds^2+dt^2+g_{S^2}\), with the unit round sphere and circle parameter of period one. Write \(e=ds\wedge u(s)+v(s)\), with \(u,v\) tangential. Exactness gives \(v(s)\) exact on each slice, and closedness gives \(\partial_s v=d_K u\). Choose a mean-value slice \(s_0\in I\) with \(\|v(s_0)\|_K^2\le\ell^{-1}\int_I\|v(s)\|_K^2 ds\). The smallest such \(s_0\) gives a definite choice. Choose the co-closed, harmonic-orthogonal primitive \(\beta_0\) of \(v(s_0)\) on \(K\). It exists by Hodge decomposition and obeys \(\|\beta_0\|_K\le\|v(s_0)\|_K/\sqrt 2\). The product Laplacian splits into the circle and sphere Laplacians. The first positive circle eigenvalue is \(4\pi^2\), and the first positive scalar sphere eigenvalue is \(2\). Exact and coexact sphere one-forms inherit the positive scalar spectrum by \(d\) and the sphere Hodge star. Thus on harmonic-orthogonal one-forms the product spectral gap is at least \(2\), and co-closedness identifies the Hodge energy with \(\|d_K\beta_0\|_K^2\).

In temporal gauge set
\[
\beta(s)=\beta_0+\int_{s_0}^s u(x)\,dx,
\qquad d\beta=e .
\]

By Cauchy–Schwarz and the slice choice, throughout \(I\)
\[
\|\beta(s)\|_K
\le (2\ell)^{-1/2}\|v\|_{L^2(g_*)}+\sqrt\ell\,\|u\|_{L^2(g_*)}
\le \sqrt{(2\ell)^{-1}+\ell}\,\|e\|_{L^2(g_*)}. \tag{2}
\]

Take the scalar ramp \(q(s)=(s-a)/\ell\) temporarily. The tangential and normal components of curvature are orthogonal in the reference metric. Using \(\partial_s\beta=u\) in the cross term and integrating by parts gives the exact identity
\[
\|d(q\beta)\|_{L^2(g_*)}^2
 = \int_I q(s)^2\big(\|u(s)\|_K^2+\|v(s)\|_K^2\big)\,ds
   + \ell^{-1}\|\beta(b)\|_K^2
\le 130\,\|e\|_{L^2(g_*)}^2. \tag{3}
\]

For a fixed smooth cutoff use the original step \(H\), extended by zero and one outside \([0,1]\). With \(y=(s-a)/\ell\), \(\delta=10^{-8}\), put \(f(y)=H(y/\delta)H((1-y)/\delta)\), \(m=\int_0^1 f(y)dy\), and \(\chi(s)=m^{-1}\int_0^y f(z)dz\). The function is flat at its endpoint values \(0,1\), with \(0\le f\le1\) and \(m\ge1-2\delta\). Since \(f^2\le f\), the squared \(L^2(0,1)\) distance from \(f/m\) to \(1\) is at most \(2\delta/(1-2\delta)\). Write \(\eta=\sqrt{2\delta/(1-2\delta)}<1/7000\). Then \(\|\chi-q\|_\infty\le\eta\) and \(\|\chi'-q'\|_{L^2(I)}\le\ell^{-1/2}\eta\). By (2), the product rule bounds the difference between the two extension curvatures by \((1+\sqrt{129})\eta\,\|e\|_{L^2(g_*)}\), which is at most \(0.002\,\|e\|_{L^2(g_*)}\). Therefore the one-form \(C=\chi\beta\), continued by zero on the inside of the annulus in either filling, is smooth and satisfies
\[
\|dC\|_{L^2(g_*)}\le (\sqrt{130}+0.002)\,\|e\|_{L^2(g_*)}. \tag{4}
\]

The tangential trace of \(C\) is \(\beta(b)\). For a specified representative of the same class, its exact gauge extends as the differential of a smooth cutoff potential on either filling. Its longitude shift is admissible in the \(D_U\) minimization and extends closed on \(W_b\).

## Actual speed, shear and energy comparison

In the E07 chart put \(R=1+s\), \(w=Rn\), \(\epsilon=1/16\), \(V(t)=(c_2'(t),0)\in\mathbb R^3\), and \(B=2\pi\sin(2\pi/3+\epsilon R n_3)\). The physical metric on this interval is exactly
\[
g=|\epsilon\,dw+V\,dt|_{\mathbb R^3}^2+B^2dt^2. \tag{5}
\]

The speed of every letter circle is \(2\pi\) in the letter parameter. In the step interior let \(z=2u-1\). Then
\[
H'(u)=\frac{2(1+z^2)}{(1-z^2)^2}\operatorname{sech}^2\!\left(\frac{2z}{1-z^2}\right)
\le \frac{2}{1+z^2}\le 2.
\]

The first inequality uses \(\cosh^2 h=1+\sinh^2h\ge1+h^2\). The step derivative attains \(2\) at \(u=1/2\), so \(\max|V|=28\pi\) on the actual second path. The stationary joins have speed zero. Further \(R\le19/16\), so \(|\epsilon Rn_3|\le19/256\). Using \(\sqrt3/2>433/500\), \(\cos h\ge1-h^2/2\), and \(\sin h\le|h|\), one obtains \(\sin(2\pi/3+h)>33/40\) throughout that band. Hence \(33\pi/20<B\le2\pi\).

At a point use a reference orthonormal coframe with \(ds\), two sphere covectors, and \(dt\), and express \(V\) in the spatial radial and tangent frame. The map to the physical coframe has matrix
\[
M=\begin{pmatrix}\operatorname{diag}(\epsilon,\epsilon R,\epsilon R)&V\\0&B\end{pmatrix},
\qquad \det M=\epsilon^3R^2B.
\]

The matrix \(MM^{\mathsf T}\) is the rank-one update of \(\operatorname{diag}(\epsilon^2,\epsilon^2 R^2,\epsilon^2R^2,0)\) by the outer product of \((V,B)\). For its largest two eigenvalues \(p_1,p_2\), the Rayleigh quotient gives \(p_1\le (\epsilon R)^2+|V|^2+B^2\). The min–max bound on the subspace orthogonal to \((V,B)\) gives \(p_2\le(\epsilon R)^2\). In degree two in dimension four, the eigenvalue relating the \(g\) and \(g_*\) squared-energy densities on any pair of singular directions is \(\det M/(p_i p_j)\). The complementary pair has its reciprocal. Thus the distortion factor in either direction is bounded by
\[
\frac{p_1p_2}{\det M}
\le \frac{(\epsilon R)^2+|V|^2+B^2}{\epsilon B}
\le 16\left(\frac{(19/256)^2+(28\pi)^2}{33\pi/20}+\frac{33\pi}{20}\right)
<24000. \tag{6}
\]

For the middle bound first substitute the upper estimates in the numerator except for \(B^2\), then use that \(B+((19/256)^2+(28\pi)^2)/B\) is decreasing for \(B\le2\pi\). The last strict bound follows from \(3<\pi<22/7\). Equations (4) and (6) give \(\|dC\|_{L^2(g)}\le24000(\sqrt{130}+0.002)\|e\|_{L^2(g)}\), using (6) once for each curvature norm. The coefficient is less than \(274000\), proving (1).

## Controls and trace enclosures

For \(e=d(n_3dt)=dn_3\wedge dt\), the quotient trace has positive energy in both fillings. Equip \(K\) with boundary orientation \(dt\wedge dA\) and its reference metric. In either filling let \(B_0=d(\chi *_K e)\) on the collar and zero farther in. It is a smooth closed test form. For every smooth extension \(A\) of the trace \(n_3dt\) modulo gauge and longitude, Stokes gives
\[
\int dA\wedge B_0=\int_K e\wedge *_K e=8\pi/3 .
\]

Thus Cauchy–Schwarz gives strictly positive lower bounds independent of both gauge and longitude. For \(e=0\), a primitive may have arbitrary exact and longitude trace, while the construction returns \(C=0\). The quotient is necessary for a curvature-only assertion of this kind on \(U_b\), where E11 proves \(D_U(dt)>0\).

The square-root filling energies on the quotient are seminorms by addition of smooth extensions and optimization of the periods. Given two smooth exact collar curvatures \(e_1,e_2\) with primitive traces \(\alpha_1,\alpha_2\), apply the reverse triangle inequality and (1) to \(e_1-e_2\). For each of \(Q=D_{\min},D_W\) this yields
\[
\left|\sqrt{Q(\alpha_1)}-\sqrt{Q(\alpha_2)}\right|
\le274000\,\|e_1-e_2\|_{L^2(I\times K,g)}.
\]

This supplies a common trace-error allowance at the physical cut for the normalized restored field and an exact trial. The preliminary flux ratio still requires bounds on the actual two energies with a discriminating margin.
