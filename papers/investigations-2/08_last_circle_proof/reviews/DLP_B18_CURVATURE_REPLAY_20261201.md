# DLP-E35 · Independent replay of the positive chiral curvature

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Actual serving variant and effort unavailable. Repository base `d59b9740a3b5`. This bounded E packet uses the original marked data and the R17 amendment, before comparison with E34. [R17](../research-progress/02_DIRAC_LIOUVILLE_PRIMITIVES.md#r17--b18-curvature-test-issued-1-december-2026) · [B18 handoff, `bc499de603d4`](../continuation-notes/02_DIRAC_LIOUVILLE_B18_QUATERNIONIC_20261201.md) · [R01, `ff42afbf4ef3`](../research-progress/handoffs/DLP_R01_REQUEST_20261201.md) · [Marked model, `e6edd1af3b87`][pair] · [Core and determinant, `e6ee37b5afc1`][core]

The positive Levi-Civita half-spin curvature has nonzero exterior \((0,2)\) component on an open part of the actual \(H_+\) exterior collar where the bracket growth is \((2,3,4)\). The real \(W\)-axis gives an exact nonzero coefficient and the bracket polynomial has at most finitely many roots on that axis.

## Prescribed metric and chiral convention

In complex-oriented coordinates \(Z=x+iy,\ W=u+iv\), let \(e_0,\ldots,e_3\) be the coordinate frame. On the actual unmodified region \(U=\{Q<2,\ S>0\}\) set
\[
 f=x^2+y^2-u^2-v^2-1,\qquad r=-(\lambda+x)v-yu,\qquad
 s=(\lambda-x)u+yv,\qquad S=f^2+r^2+s^2,\quad \lambda=2^{80}.
\]
The normalized form is \(f(dx\wedge dy+du\wedge dv)+r(dx\wedge du-dy\wedge dv)-s(dx\wedge dv+dy\wedge du)\). Here \(r+is=i(\lambda W-\bar Z\bar W)\). The completed form retains this core exactly because \(b(Q)=0\) for \(Q<2\). If \(g_0(A\,\cdot,\cdot)\) is the normalized form, then \(A^2=-SI\). The original polar structure is \(J=A/\sqrt S\) and its Riemannian compatible metric is \(\widehat g=P\sqrt S\,g_0=e^{2\phi}g_0\), where \(\phi=\tfrac12\log P+\tfrac14\log S\), \(P=\kappa\epsilon^2\). [Gerig, Example 1.7](https://arxiv.org/pdf/1905.10938#page=3) · [Taubes, §2](https://doi.org/10.4310/MRL.2006.V13.N4.A6) · [Marked model][pair] · [Polar metric][core]

Use the spin lift of \(E_i=e^{-\phi}e_i\), with Clifford generators \(c_i c_j+c_jc_i=-2\delta_{ij}\) and positive chirality \(-c_0c_1c_2c_3=+1\). In this block \(\tau_j=c_0c_j\), \(j=1,2,3\), satisfy \(\tau_1\tau_2=\tau_3\) and its cyclic versions. For the real skew matrix \(M(a,b)=ab^{\mathsf T}-ba^{\mathsf T}\), the spin lift of \(M(e_i,e_j)\) is \(-c_ic_j/2\) for \(i\ne j\). Its commutator with Clifford multiplication sends \(c_j\) to \(c_i\) and \(c_i\) to \(-c_j\), fixing the sign. Consequently the chiral lift of a skew matrix \(m\) is
\[
 -\frac12\bigl[(m_{01}+m_{23})\tau_1+(m_{02}-m_{13})\tau_2+
                   (m_{03}+m_{12})\tau_3\bigr].
\]
All exterior arguments below are coordinate tangent vectors, with complex bilinear extension. Replacing them by the physical orthonormal frame scales their curvature evaluation by \(e^{-2\phi}=1/(P\sqrt S)\).

## Curvature from the conformal frame

The metric connection matrix in the orthonormal frame is \(\Gamma_{ij}=\phi_j\,dx^i-\phi_i\,dx^j\), with \(x^0=x,\ x^1=y,\ x^2=u,\ x^3=v\). This follows by differentiating \(E_j\) with the conformal Levi-Civita formula, giving \(\Gamma(X)=M(X,\nabla_0\phi)\) in coordinate components. Put \(p=\nabla_0\phi\). The derivative term in \(d\Gamma+\Gamma\wedge\Gamma\) on \(X,Y\) is \(M(Y,D^2\phi\,X)-M(X,D^2\phi\,Y)\). The commutator is
\[
 [M(X,p),M(Y,p)]
   =(p\cdot Y)M(X,p)-(p\cdot X)M(Y,p)-|p|^2M(X,Y).
\]
Thus the tangent curvature matrix is \(M(CX,Y)+M(X,CY)\), with
\[
 C=-D^2\phi+p\otimes p-\tfrac12|p|^2I.
\]
Let \(L_C\) act on bivectors as \(L_C(X\wedge Y)=CX\wedge Y+X\wedge CY\). In an oriented orthonormal eigenframe of the real symmetric \(C\), two complementary coordinate planes have \(L_C\) eigenvalues summing to \(\operatorname{tr}C\). Hence \(L_C+*L_C*=(\operatorname{tr}C)I\), and \(\pi_+L_C|_{\Lambda^+}=(\operatorname{tr}C/2)I\).

The compatibility and complex orientation of \(J\) imply \(X\wedge Y\in\Lambda^+_{\mathbb C}\) for \(X,Y\in T^{0,1}_J\). Indeed in a positively oriented \(J\)-frame, with \(J a_0=a_1,\ J a_2=a_3\), expanding \((a_0+ia_1)\wedge(a_2+ia_3)\) gives a self-dual bivector. If \(q_{ij}=X_iY_j-X_jY_i\), the previous chiral lift then gives
\[
 F_B^{0,2}(X,Y)=F_B(X,Y)
   =-\frac{\operatorname{tr}C}{2}(q_{01}\tau_1+q_{02}\tau_2+q_{03}\tau_3),
 \qquad
 \operatorname{tr}C=-\Delta_0\phi-|\nabla_0\phi|^2
 =\frac{3|\nabla_0 S|^2-4S\Delta_0 S}{16S^2}.
\]
In these conventions the signed central line \(d-i\alpha\) adds \(-i\omega I_2\), so the full \(U(2)\) curvature is \(F_B-i\omega I_2\). Compatibility gives \(\omega(X,Y)=0\) on \(T^{0,1}_J\), hence the exterior \((0,2)\) projections of the full and chiral curvatures agree. The prescribed parallel end frame has zero spin curvature in the flat metric. Frame changes conjugate the spin curvature.

## Exact witness on the exterior overlap

On the real axis \(Z=0,\ W=t\), put \(a=1+t^2\), so \(f=-a,\ r=0,\ s=\lambda t\), \(S=a^2+\lambda^2t^2\). Differentiating the ambient polynomial before restricting to the axis gives
\[
 \nabla_0 S=(-2\lambda t^2,\,0,\,2t(2a+\lambda^2),\,0),\qquad
 \Delta_0 S=12t^2+4\lambda^2.
\]
For example, \(\Delta_0 f=0=\Delta_0r=\Delta_0s\), and \(\Delta_0 S=2(|df|^2+|dr|^2+|ds|^2)\), which gives the displayed Laplacian. Substitution factors the numerator exactly:
\[
 3|\nabla_0 S|^2-4S\Delta_0 S
 =-4\lambda^2\bigl((t^2-2)^2+\lambda^2t^2\bigr).
\]
For \(V=e_0+iJe_0\) and \(W_1=e_2+iJe_2\) the coordinate minors are \(q_{01}=i\lambda t/\sqrt S,\ q_{02}=1,\ q_{03}=-ia/\sqrt S\). In particular,
\[
 F_B(V,W_1)=
 \frac{\lambda^2\bigl((t^2-2)^2+\lambda^2t^2\bigr)}{8S^2}
 \left(\frac{i\lambda t}{\sqrt S}\tau_1+\tau_2-\frac{ia}{\sqrt S}\tau_3\right).
\]
The \(\tau_2\) coefficient is strictly positive at each point of the real axis in \(U\). A separate pointwise check is the origin, where \(J e_0=-e_1,\ J e_2=-e_3,\ d\phi=0\) and \(C=\operatorname{diag}(1,1,-(\lambda^2+2)/2,-(\lambda^2+2)/2)\). There \(M(CV,W_1)+M(V,CW_1)=-(\lambda^2/2)M(V,W_1)\), whose chiral lift is \((\lambda^2/2)(\tau_2-i\tau_3)\).

The lower point of the frozen positive translated sphere has \(t_0=d-\sqrt{2+h_+}\), where \(0<d<1/256\) is the original dyadic displacement and \(0<h_+<2d^2\). It is negative and
\[
 t_0^2=2+h_++d^2-2d\sqrt{2+h_+}<2+3d^2-2\sqrt2\,d<2.
\]
All \(t\) sufficiently close to \(t_0\) from below satisfy \(t^2<2\) and \(|t-d|^2>2+h_+\). Those points lie in the actual raw plateau on the exterior side of the true boundary, and enter any specified open exterior collar near \(t_0\). On this same real axis the original polynomial bracket determinant restricts to \(D(0,0,t,0)\). Its value at \(t=1\) is \(75\bmod 101\) from the exact bracket certificate, so its restriction is a nonzero polynomial in \(t\). Its finite root set misses points arbitrarily close to \(t_0\) from below. At any such point, continuity gives an ambient-open subset of the exterior collar with \(D\ne0\) and \(F_B^{0,2}\ne0\). The calculation concerns the genuine collar overlap where the matching cutoff is on its zero plateau. [Translated boundary and cutoff][pair] · [Exact bracket certificate][core]

[pair]: ../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres
[core]: ../notes/DLP_CORE_BRACKETS_20261201.md
