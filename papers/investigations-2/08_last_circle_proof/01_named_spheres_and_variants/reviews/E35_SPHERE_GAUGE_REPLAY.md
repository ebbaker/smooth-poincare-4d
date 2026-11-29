# NSV-E35 · Independent reconstruction of the spherical-fibre gauge

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The E35 packet designates GPT-6.2 Sol/ultra. Actual serving variant and effort are unavailable. This fixed non-author review uses base `7d7a0b949290` and the working inputs linked below. The [E35 request](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) has SHA-256 prefix `ce6774722546a72e`, the [marked atlas](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md) `ea60a02278bd296a`, and the [nested marks](../notes/E17_NESTED_CRADLE_MARKS.md) `a619cc84b4abe3e4`. The calculation fixes the original smooth oriented Riemannian minus sphere, both marked belts and coordinate framings, the reflected puncture, and the pole and coefficient \(u_1\).

The original common annulus gives \(\int_i^o J(s)\,ds\le (177251/288)(F_o-F_i)\), so \(D_{\min}/F_o<157\,697\). An independent helicity inequality gives the complementary upper bound for \(\int_i^o ds/J(s)\). The scalar cutoff class passes the strict preliminary test exactly when that reciprocal integral exceeds \(44799/(2F_o)\). In particular it fails when \(F_i/F_o\ge 1/44800\).

## Physical metric and tangential curvature

Set \(i=1/8\), \(o=3/16\), \(\ell=o-i=1/16\), and \(T_s=S^1_t\times S^2_n\), with \(t\in\mathbb R/\mathbb Z\). The same smooth exact physically self-dual field \(\Omega=dA\) on the singly restored punctured background restricts to every \(W_s\). Use \(F_s=\int_{W_s}|\Omega|^2\,dV\) and \(\Delta F=F_o-F_i>0\). The outward slice orientation is \(dt\wedge dA_n\), where \(dA_n\) is the unit-sphere area. The previously replayed existence and positivity of this \(u_1\) field give \(F_i>0\). Write \(\alpha_s=A|_{T_s}\) and \(\beta_s=d_{T_s}\alpha_s=\Omega|_{T_s}\). [Restored field](../notes/E11_RESTORED_CRADLE.md) · [Outward orientation and flux](E18_NESTED_MARKS_REPLAY.md)

In the original chart, \((X,Y,\phi)=(c_2(t),2\pi/3)+rn\) and \(\vartheta=2\pi t\), with \(r=(1+s)\epsilon\), \(\epsilon=1/16\). Embed \(v=c_2'(t)\) in \(\mathbb R^3\) with third component zero. Let \(v_T=v-(v\cdot n)n\), \(b=2\pi\sin\phi\), and \(L^2=b^2+(v\cdot n)^2\). Substitution into \(dX^2+dY^2+d\phi^2+\sin^2\phi\,d\vartheta^2\) gives
\[
g=|\epsilon n\,ds+r\,dn+v\,dt|^2+b^2dt^2,\qquad
g_s=|r\,dn+v_Tdt|^2+L^2dt^2 .
\]
The physical volume is \(\epsilon b r^2\,ds\,dt\,dA_n\), by taking the determinant in the radial, spherical and longitudinal directions. The slice volume is \(Lr^2\,dt\,dA_n\), so coarea gives \(|ds|=L/(\epsilon b)\). To compute norms on \(T_s\), use \(Ldt\) and the two components of \(r\,dn+v_Tdt\) in a unit-sphere orthonormal frame. Thus for \(a=a_tdt+\eta\) with \(\eta\) spherical, its weighted norm is
\[
\int_{T_s}|ds|\,|a|_{g_s}^2\,dS_s
 =\int_{S^1\times S^2}
\frac{L^2|\eta|^2+r^2|a_t-\eta(v_T/r)|^2}{\epsilon b}\,dt\,dA_n .
\tag{1}
\]
Here and below, the bare norms of spherical forms use the unit sphere. For \(\beta_s=\beta_{nn}+dt\wedge\beta_{tn}\) define \(\zeta=\beta_{tn}-\iota_{v_T/r}\beta_{nn}\). The same coframe gives
\[
 |\beta_s|^2_{g_s}=\frac{|\beta_{nn}|^2}{r^4}
                    +\frac{|\zeta|^2}{L^2r^2}.
\tag{2}
\]
In particular the contraction in \(\zeta\) has a minus sign. In the outward normal decomposition of the self-dual \(\Omega\), the tangential and normal-wedged parts have equal squared norms. Hence \(|\Omega|^2=2|\beta_s|^2_{g_s}\), and
\[
 F'_s=2\int_{T_s}|ds|^{-1}|\beta_s|^2_{g_s}\,dS_s
     =2\epsilon\int_{S^1\times S^2}
               b\left(\frac{|\beta_{nn}|^2}{r^2}+\frac{|\zeta|^2}{L^2}\right)\,dt\,dA_n .
\tag{3}
\]

## A primitive using only unit-sphere Hodge theory

At fixed \(s,t\), the form \(\beta_{nn}\) has integral zero because it is the pullback of the exact \(\beta_s\). Write \(G=\Delta_{S^2}^{-1}\) on the orthogonal complement of harmonic two-forms for the nonnegative unit-sphere Hodge Laplacian. Set \(\eta=d_S^*G\beta_{nn}\), so \(d_S\eta=\beta_{nn}\). The sphere metric and \(G\) are fixed in \(t\), hence \(\partial_t\eta=d_S^*G\partial_t\beta_{nn}\) is coexact. Closedness of \(\beta_s\) gives \(\partial_t\beta_{nn}=d_S\beta_{tn}\). It follows that \(\beta_{tn}-\partial_t\eta\) is closed and therefore exact on \(S^2\). Orthogonal projection of \(\beta_{tn}\) onto exact sphere one-forms returns precisely this difference. Choose the unique mean-zero \(a_t\) solving
\[
 d_S a_t=-\operatorname{proj}_{\mathrm{ex}}\beta_{tn}.
\]
The resulting \(a=a_tdt+\eta\) is smooth and periodic, by the fixed sphere inverses and smoothness of the data. Its curvature is \(d_Ta=d_S\eta+dt\wedge(\partial_t\eta-d_Sa_t)=\beta_s\).

The first positive scalar eigenvalue of the unit sphere is 2. For example, the integrated Bochner identity with \(\mathrm{Ric}=g_{S^2}\) and \(|\nabla^2 f|^2\ge(\Delta f)^2/2\) gives \(\lambda\ge2\) for every positive eigenvalue, and the three coordinate restrictions have eigenvalue 2. The same bound holds for the two-form Laplacian by the sphere Hodge star. At each \(s,t\), integration by parts and the mean-zero Poincaré inequality give
\[
 \|\eta\|^2=\langle G\beta_{nn},\beta_{nn}\rangle
          \le \tfrac12\|\beta_{nn}\|^2,\qquad
 \|a_t\|^2\le\tfrac12\|d_S a_t\|^2
          \le\tfrac12\|\beta_{tn}\|^2 .
\tag{4}
\]
All these norms and pairings are on \(S^2_n\). The one-form \(\alpha_s-a\) is closed on \(T_s\) and has the unique cohomology component \(m\,dt\) because \(H^1(T_s;\mathbb R)=\mathbb R[dt]\). Thus \(a\) is an admissible competitor for \(J(s)\), the minimum of (1) over all \(a=\alpha_s-d_Tf-m\,dt\). [Weighted trace and period convention](E23_COLLAR_CURRENT_REPLAY.md)

## Uniform constant in the physical weighted norm

Use \(b_0=3\pi/2\), \(b_1=2\pi\), \(V=28\pi\), and \(L_*^2=b_1^2+V^2\). The original latitude has \(|\phi-2\pi/3|\le 19/256\), so \(\sin\phi\ge\sqrt{3}/2-19/256>3/4\) and \(b_0<b\le b_1\). On each of the seven equal time slots the letter-circle speed in its own parameter is \(2\pi\). The flat step in that slot has \(|H'|\le 2\). In fact with \(z=2u-1\) its derivative is \(2(1+z^2)(1-z^2)^{-2}\operatorname{sech}^2(2z/(1-z^2))\le 2/(1+z^2)\), using \(\cosh^2 x\ge 1+x^2\). This gives \(|v|\le 28\pi\), including the stationary joins. Consequently \(L\le L_*\), with \(L^2+|v_T|^2=b^2+|v|^2\). [Original paths and timing](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md)

At fixed \(s,t\) put \(B=\|\beta_{nn}\|\) and \(Z=\|\zeta\|\) in the unit-sphere norm. Equation (2) gives \(\|\beta_{tn}\|\le Z+VB/r\), since contraction by \(v_T\) has operator norm at most \(V\). On expanding the numerator in (1), the terms quadratic in \(\eta\) are at most \((L^2+|v_T|^2)|\eta|^2\). Apply (4) and Cauchy–Schwarz on the fibre to the mixed term. The fibre integral of (1) for this primitive is then at most
\[
 \frac{(b_1^2+V^2)\|\eta\|^2+r^2\|a_t\|^2+2rV\|\eta\|\|a_t\|}
      {\epsilon b_0}
 \ \le\ \frac{b_1^2B^2+(rZ+2VB)^2}{2\epsilon b_0}.
\tag{5}
\]
Cauchy–Schwarz in the two variables \(B/r,\ Z/L_*\) bounds the final numerator by
\(r^2(b_1^2+4V^2+L_*^2)(B^2/r^2+Z^2/L_*^2)\).
By (3), \(F'_s\ge 2\epsilon b_0\int_{S^1}(B^2/r^2+Z^2/L_*^2)\,dt\). Comparing after the time integral and using \(r/\epsilon\le 19/16\) gives
\[
 J(s)\le C_*F'_s,\qquad
 C_*=\frac{(19/16)^2}{4b_0^2}(2b_1^2+5V^2)
     =\frac{177251}{288}<616 .
\tag{6}
\]
Thus \(\int_i^o J(s)\,ds\le C_*\Delta F<616\Delta F\). The use of (3) is the self-dual improvement. Taking an arbitrary two-form and replacing its energy by (3) would remove the justified factor 2.

## Reciprocal integral and the exact restricted test

Stokes and self-duality give \(F_s=\int_{T_s}\alpha_s\wedge\beta_s\) with the stated outward orientation. Every competitor \(a\) for \(J(s)\) gives the same integral, since the difference is closed and \(\beta_s\) is exact. At the minimizing \(a\), apply Cauchy–Schwarz with the reciprocal physical weights \(|ds|\) and \(|ds|^{-1}\). With (3) this gives
\[
  F_s^2\le J(s)\int_{T_s}|ds|^{-1}|\beta_s|_{g_s}^2\,dS_s
          =\tfrac12J(s)F'_s .
\tag{7}
\]
As \(F_s\ge F_i>0\), both \(J(s)\) and \(F'_s\) are positive throughout. Write \(Q=\int_i^o ds/J(s)\). Cauchy–Schwarz in \(s\) and (6) give the lower bound, and integration of \(F'_s/(2F_s^2)\) from (7) gives the upper bound.
\[
 \frac{\ell^2}{C_*\Delta F}\le Q\le
 \frac12\left(\frac1{F_i}-\frac1{F_o}\right)
 =\frac{\Delta F}{2F_iF_o}.
\tag{8}
\]

For the restricted class choose a scalar \(\chi=\chi(s)\) equal to zero near \(i\) and one near \(o\). Use the minimizing family \(f(s),m(s)\) for \(J(s)\). The weighted scalar elliptic projection away from exacts and the subsequent one-dimensional period minimization depend smoothly on \(s\), since the weight is strictly positive and \(dt\) has nonzero period. On the common annulus take the primitive \(\chi(A-df)+\lambda(s)dt\) with \(\lambda(i)=0\) and \(\lambda'=-\chi'm\). Here \(df\) is the full differential. Extend the primitive by zero inside and match the restored exterior using the exact gauge and the single constant \(\lambda(o)\) allowed by E11. The resulting anti-self-dual curvature on the annulus is that of \(\chi'\,ds\wedge a\) alone. A simple two-form has half its squared norm in each chirality, so coarea gives squared negative energy \(\frac12\int_i^o J(s)(\chi')^2ds\). The same expression is a lower bound at each \(\chi\) if other gauges or period profiles are used within this class.

Weighted Cauchy–Schwarz with \(\int_i^o\chi'\,ds=1\) gives the optimal value \(1/(2Q)\). Smooth ramps constant near the endpoints approach it by taking \(\chi'\) proportional to \(J^{-1}\) times nonnegative endpoint tapers converging to one in the open interval. Any extra matching cost at the prescribed corrected end has infimum zero, by E11's far cutoff, while the exterior field with the allowed gauge and longitude has zero negative curvature. Thus for the squared global negative residual \(E^2\) the exact restricted infimum is \(1/(2Q)\). The native \(D_{\min}\) uses every admissible extension with the same trace modulo gauges and longitude. Stokes in the native filling gives \(D_{\min}-F_o\le Q^{-1}\), and hence
\[
 1\le\frac{D_{\min}}{F_o}\le 1+\frac{C_*}{\ell^2}\frac{\Delta F}{F_o}
 <1+\frac{616}{\ell^2}=157\,697,\qquad
 \frac{\inf_{\rm scalar\ cutoff}E^2}{F_o}
   =\frac{1}{2F_oQ}\ge\frac{F_i}{\Delta F}.
\tag{9}
\]

The strict preliminary condition \(F_o>44799E^2\) is feasible in the restricted class exactly for \(Q>44799/(2F_o)\), with equality failing. By (9) this requires \(F_i/\Delta F<1/44799\), equivalently \(F_i/F_o<1/44800\). The flux condition is necessary and the criterion in \(Q\) is exact for the class. For the full native problem the exact feasibility criterion remains \(D_{\min}/F_o<1+2/44799\). These bounds leave the original \(u_1\) ratio, the measured flux fraction, and the native signed-shell bracket open. [Matching and the full minimum](../notes/E11_RESTORED_CRADLE.md) · [Weighted cutoff replay](E23_COLLAR_CURRENT_REPLAY.md)
