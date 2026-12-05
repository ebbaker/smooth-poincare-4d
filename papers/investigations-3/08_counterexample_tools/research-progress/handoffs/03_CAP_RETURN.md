# CET-E03a · The exact marked cap in a closed twistor metric

5 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. The frozen issue specifies `gpt-6.2-sol` / `ultra` for the bounded reader. Actual serving settings are unavailable for independent verification. Input checkout `fcf83d50164b`, issue blob `6f18b4bf7414`, E28 geometry blob `86cafc1b51f9`, NMS note 07 blob `8de0f775acbd` and RTD TeX blob `b43bf7ee8bffc`. This is one analytical replay of the specified smooth oriented Riemannian cap and one standard comparator. [Freeze](01_OPENING_CHECKS.md) · [E28 chart](../../../../master-3/research-progress/handoffs/08_E28_P9_GEOMETRY.md#embeddedness-and-the-exact-attaching-chart) · [NMS note 07](../../../07_normalized_metric_spinor/notes/07_B03_REVERSE_OBSTRUCTIONS.md#what-the-native-cap-and-the-two-seam-measurements-detect) · [RTD §2](../../../06_real_time_dynamics/manuscript/real_time_geometric_evolution.tex#L91)

The frozen prediction holds. A smooth globally conformal round metric on the standard sphere realizes the entire marked free-jet cap isometrically, with the same \(a\), \(L\) and spin framing. The complement can be chosen to give volume \(8\pi^2/3\) while preserving the cap metric. The resulting closed metric admits a smooth untwisted positive twistor of unit \(L^2\) norm.

## Exact marked realization

Use \(b=10^6\), \(L=b/(2\pi)\), \(0<a\le\operatorname{sech}6\), \(f(s)=a\sinh(s/a)\), \(S=a\operatorname{arsinh}(L/a)\), and \(h=f'(S)/L\). Here \(a\) is the original E28 sphere radius. The frozen free-jet metric is
\[
 g_{\rm cap}=u(s)^2\bar g,\qquad
 \bar g=ds^2+f(s)^2d\theta^2+a^2g_{S^2},\qquad
 u(s)=1+\frac{h}{6S}(S^2-s^2),\quad 0\le s\le S.
\]
The outgoing seam has label \((e^{i\theta},v)=(e^{2\pi i t_0},v_{\rm fib})\) in the original ordered fibre chart, and the cap orientation is \(-ds\wedge d\theta\wedge dA_{S^2}\). Use the smooth radial identification of the original cap disk from the free-jet replay, linear near its centre and preserving the boundary labels. [Free-jet replay and spin restriction](../../../07_normalized_metric_spinor/research-progress/handoffs/29_RETURN_E03_PUNCTURE_CAP.md) · [E28 cap and radius bound](../../../../master-3/research-progress/handoffs/08_E28_P9_GEOMETRY.md#smooth-metric-seams-and-cap)

The join map of the unit round sphere is \((t,\theta,v)\mapsto(\sin(t)e^{i\theta},\cos(t)v)\in\mathbb C\oplus\mathbb R^3\), with round metric
\[
 g_0=dt^2+\sin^2(t)d\theta^2+\cos^2(t)g_{S^2}.
\]
Set \(\sinh(s/a)=\tan t\). Then \(ds=a\sec t\,dt\) and \(f(s)=a\tan t\), so \(a^2\sec^2t\,g_0=\bar g\). The exact conformal factor relative to \(g_0\) on the cap is
\[
 \Omega_{\rm cap}(t)=a\sec(t)\,u\bigl(a\operatorname{arsinh}(\tan t)\bigr),
 \qquad 0\le t\le T=\arctan(L/a)<\pi/2.
\]
The map expressed in the smooth disk coordinate \(w=s e^{i\theta}\) is
\[
 (w,v)\longmapsto
 \left(\frac{\tanh(|w|/a)}{|w|}w,\operatorname{sech}(|w|/a)v\right).
\]
The coefficient of \(w\) is smooth and even in \(|w|\), and equals \(1/a\) at zero. The second factor is smooth and even there as well. The derivative of \(\tanh(s/a)\) is positive throughout this closed disk. Thus the map is a diffeomorphism onto the round tube \(t\le T\), including the collapsed circle at \(t=0\), and \(\Omega_{\rm cap}\) is smooth at its core. At \(T\) the angular labels are unchanged and the radial derivative \(ds/dt=a\sec T\) is positive. Orient the comparator so the join map carries the stated cap orientation, or compose with a round reflection and transport the labels if the comparator is given the opposite orientation.

The spin structure of the cap is unique because \(H^1(D^2\times S^2;\mathbb Z/2)=0\), and the oriented comparison pulls the sphere's spin structure back to it. The boundary longitude at fixed \(v\) bounds the disk \(D^2\times\{v\}\) and has bounding spin in the product framing given by the disk radius and a fixed ordered tangent frame at \(v\). The radial comparison preserves that framing up to positive rescaling, and conformal changes act by positive rescaling of the oriented orthonormal frames. The spin lift is fixed by its sign on one marked frame. In this orientation the positive spinors are those on which self-dual two-forms act. [E28 orientation and boundary labels](../../../../master-3/research-progress/handoffs/08_E28_P9_GEOMETRY.md#embeddedness-and-the-exact-attaching-chart)

Both Weyl blocks vanish by the round conformal formula. The scalar sign can be checked on the cap itself since \(R_{\bar g}=0\), \(\Delta=\operatorname{div}\nabla\) and
\[
 \Delta_{\bar g}u=-\frac{h}{3S}\left(1+s\frac{f'}{f}\right)<0,
 \qquad R_{g_{\rm cap}}=-6u^{-3}\Delta_{\bar g}u>0.
\]
The term \(sf'/f\) has central limit one. At the seam \(u=1\), \(u'=-h/3\). The induced metric is \(L^2d\theta^2+a^2g_{S^2}\), and the outward principal curvatures are \((2h/3,-h/3,-h/3)\), from \((h,0,0)\) in \(\bar g\) by the conformal change. This gives the trace-zero seam with nonzero trace-free second fundamental form and retains every higher jet of the specified cap.

## Smooth extension and volume

The explicit positive \(\Omega_{\rm cap}\) continues across the seam to a thin collar \(T<t<T+\delta<\pi/2\). There interpolate \(\log\Omega_{\rm cap}\) to the logarithm of a positive constant by a smooth cutoff equal to one near \(T\) and zero near the other edge. Use the constant on the rest of the complement. The complement is \(S^1\times D^3\), with coordinates \((\theta,y)\) and join map \((\theta,y)\mapsto(\sqrt{1-|y|^2}\,e^{i\theta},y)\) for \(|y|\le\cos T\). The constant factor makes smoothness at the collapsed \(S^2\) explicit. The metric is positive and smooth across the seam, agrees with the full cap, and is globally conformal round. Scalar curvature is positive on the cap and in a sufficiently small unchanged outer germ. The RTD rest state requires smooth metric positivity and imposes no scalar sign on the remaining complement. [RTD constraints and conformal family](../../../06_real_time_dynamics/manuscript/real_time_geometric_evolution.tex#L93)

For volume, put \(A=S/a\) and \(x=s/a\). The exact cap volume is
\[
 8\pi^2a^4\int_0^A
 \left(1+\frac{\coth A}{6A}(A^2-x^2)\right)^4\sinh x\,dx.
\]
With \(y=A-x\), the factor in parentheses is at most \(1+y\coth(A)/3\), and \(\sinh x\le e^{A-y}/2\). Since \(\sinh A=L/a>2\), one has \(\coth A<6/5\) and \(e^A/2<(6/5)L/a\). Expanding the polynomial and integrating its monomials gives \(\int_0^\infty(1+2y/5)^4e^{-y}dy=4169/625<7\). As \(L<10^6/6\) and \(a\le\operatorname{sech}6<1/180\) (the exponential series gives \(e^3>19\)),
\[
 \operatorname{Vol}(g_{\rm cap})<8\pi^2\frac{(7/5)10^6}{180^3}
 <\frac34\,\frac{8\pi^2}{3}.
\]
In the extension, the collar contribution can be made arbitrarily small by narrowing it, since the continued factor is bounded near \(T\) and the logarithmic interpolation lies between its two factor values. The contribution from the rest of the complement can be made arbitrarily small by lowering the positive constant. This gives an extension with volume below \(8\pi^2/3\). Multiply its conformal factor by \(e^{\lambda\eta}\), where \(\eta\ge0\) is a smooth function supported in the interior of the complement and positive on an open set. Volume is continuous, strictly increasing for \(\lambda\ge0\), and unbounded, so some \(\lambda\) gives the prescribed volume with the exact cap and seam. A global homothety would also normalize any extension, with \(L\) and \(a\) multiplied by its length factor.

For the resulting metric \(g=\Omega^2g_0\), choose a round Killing spinor with a nonzero positive component at one point. Its positive component \(\psi_0\) is a twistor by chirality preservation of the twistor equation. Under the orientation-preserving rescaling isometry \(\beta_\Omega\) of spin bundles, \(\Omega^{1/2}\beta_\Omega\psi_0\) is a nonzero smooth positive twistor for \(g\). A constant multiple gives \(\int_{S^4}|\psi|_g^2\,dV_g=1\) and therefore a rest pair in RTD §2. [Bär, §2, Lemma 1](https://www.math.uni-potsdam.de/fileadmin/user_upload/Prof-Geometrie/Dokumente/Publikationen/sphere.pdf#page=2) · [Friedrich, §1, conformal covariance](https://dml.cz/bitstream/handle/10338.dmlcz/701462/WSGP_09-1989-1_7.pdf#page=2) · [RTD Theorem 2.1](../../../06_real_time_dynamics/manuscript/real_time_geometric_evolution.tex#L99)

## Comparison with the cap-plus-loop transplant

Retaining the E28 product seam germ would violate equality of second fundamental forms for a common normal, since the original product has zero form and the free-jet cap has nonzero trace-free form. Even with that germ replaced, the retained original exterior or a tube carrying its time loop would have nontrivial conformal holonomy. Its cylindrical developing charts are \(x=e^\tau Q\), and the loop advances \(\tau\) by \(mb\) for an integer \(m\ne0\). Its conformal holonomy is a similarity with factor \(e^{mb}\ne1\). A region of a globally conformal round sphere develops by restriction of the sphere's global conformal chart into the model sphere and has trivial holonomy. This prevents retaining the original conformal structure on the loop tube in this endpoint, even with a different cap and either spin lift there. [NMS exterior calculation](../../../07_normalized_metric_spinor/notes/04_B02_DIRICHLET_SELECTION.md#why-the-spinor-cannot-survive-on-the-retained-prism-exterior)

The earlier transplant copies the **original** E28 product cap with positive Weyl cost and a disjoint obstructed time-loop tube into one standard smooth sphere, using an arbitrary positive definite metric interpolation between the prescribed germs. The present comparator instead uses the **free-jet** cap with zero Weyl, maintains the round conformal structure everywhere, and realizes a normalized recognizing pair. Together they exhibit the cap and loop obstructions for one choice of metric and exact recognition for another on the known standard smooth type. The standard join gives no matching conformal exterior on the native \(P_9\) carrier, and no named smooth status follows. [Previous transplant](../../../07_normalized_metric_spinor/notes/07_B03_REVERSE_OBSTRUCTIONS.md#what-the-native-cap-and-the-two-seam-measurements-detect)
