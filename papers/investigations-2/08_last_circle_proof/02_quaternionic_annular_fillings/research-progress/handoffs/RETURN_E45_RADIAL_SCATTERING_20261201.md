# QAF-E45 · Physical radial variation of the marked exit

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed analytical E45 under B20. The [R15 request](REQUEST_R15_E45_E46_20261201.md), blob **ae83a648a382**, designates gpt-6.2-sol/ultra. Exact serving variant and effort are unavailable to this writer. Checkout and scientific base **d3fa7e63d60a** with [E38](RETURN_E38_MATCHED_COMPLEMENT_20261201.md), blob **472a0bb38806**, [R14 E42](RETURN_E42_NATIVE_PASSAGE_20261201.md), blob **c72af5d27a31**, [R14 E43](RETURN_E43_CLOCK_AND_EXIT_20261201.md), blob **17922ae18302**, and [E44](RETURN_E44_ACTION_GENERATOR_20261201.md), blob **59b6760baf80**. This return derives identities on the actual family's open finite-flight domain and a bound conditional on full traversal. It does not measure the frozen free-region field.

## Fixed gate and moving terminal face label

Keep E38's positive real exterior primitive \(A'\) at its first signed-flux crossing, its original marking, \(s=1/128\), \(I_0=s^2/2\), \(D_0\), and the full \(Q=[-T,T]\times\overline B_L\). Use the physical E38 chart
\[
 j_I(t,W)=e^{it}(R,W),\qquad R=(2I-|W|^2)^{1/2},\qquad W=x+iy .
\]
On a sufficiently thin closed interval about \(I_0\), \(Q\) is the same box in \((t,W)\), in the regular positive chart. The thick E38 agreement and clearance of \(\overline D_0\) from \(\partial Q\) give common literal standard neighborhoods of the side and both faces after thinning. Put \(\omega=dx\wedge dy\), \(\eta=(x\,dy-y\,dx)/2\), and \(\nu=dt\wedge\omega\). On those neighborhoods \(A'=I\,dt+\eta\) and \(F=dA'=dI\wedge dt+\omega\). All other E38 data are held. [Fixed prism and agreements](RETURN_E38_MATCHED_COMPLEMENT_20261201.md#comparator-and-gate-geometry)

Write \(A'=a_I+c_I\,dI\), \(F=dI\wedge p_I+b_I\), \(b_I=d_Qa_I\), \(p_I=\partial_Ia_I-d_Qc_I\), and \(\iota_{X_I}\nu=b_I\). The closure equations are \(d_Qb_I=0\) and \(\partial_I b_I=d_Qp_I\). In the physical orientation
\[
 F^2=2\,dI\wedge p_I\wedge b_I
     =2\kappa_I\,dI\wedge\nu,\qquad \kappa_I=p_I(X_I)>0 .
\]
In particular \(X_I\) is nowhere zero. The side and face germs give \(p_I=dt\), \(b_I=\omega\), \(X_I=\partial_t\), \(c_I=0\), and \(\kappa_I=1\). Away from them the actual \(p_I\) is a mixed contraction of the transported seed. If \(g=h_{\tau_*}^{-1}\) is E38's fixed inverse relocation and \(\Omega=dA_{\rm seed}\), then
\[
 (p_I)_k=\Omega_{g(j_I)}(Dg\,\partial_I j_I,Dg\,\partial_k j_I),
 \qquad \partial_I j_I=e^{it}(1/R,0),\quad k=t,x,y .
\]
Here the same \(Dg\) acts on both vectors and retains their full radial and transverse components. The derivative \(\partial_I X_I\) for a variational test must also differentiate the coefficients and transported tangent vectors, with the inverse cutoff derivatives retained as in E42. [Actual transported coefficients](RETURN_E42_NATIVE_PASSAGE_20261201.md#exact-coefficients-from-the-ambient-inverse-transport)

Extend \(X_I\) by \(\partial_t\) outside \(Q\) using the common germs, and let \(\phi^I_v\) be the characteristic flow at elapsed \(X_I\)-time \(v\). With \(i_-(w)=(-T,w)\), set \(z(I,v,w)=\phi^I_v(i_-(w))\). Let \(\tau(I,w)\) denote the finite first hit time of \(t=T\) where it exists and write
\(z(I,\tau(I,w),w)=(T,\psi_I(w))\).
The finite-flight domain is jointly relatively open in \((I,w)\) and the hit is smooth by the implicit function theorem. The exit is invertible onto its finite-backward-arrival domain, with the inverse obtained by the backward hit. The face area forms are both \(\omega\) in the marked coordinates. They are preserved by \(\psi_I\) because the flow preserves \(b_I\) and variable-time terms are along its kernel. [Maximal exit domain](RETURN_E42_NATIVE_PASSAGE_20261201.md#conservation-and-the-maximal-open-exit-map)

At fixed \(v\), \(J=\partial_I z\) solves \(\dot J=D_zX_I\,J+\partial_I X_I\), \(J(0)=0\), since the marked \((t,W)\) entrance is fixed. At the hit,
\[
 \partial_I\tau=-J^t(\tau)/X_I^t(z_e),\qquad
 \partial_I\psi_I=\operatorname{pr}_W\big(J(\tau)+X_I(z_e)\partial_I\tau\big)
                  =\operatorname{pr}_W J(\tau).
\]
The last equality uses the literal exit \(X_I(z_e)=\partial_t\). Accordingly \(D_w\psi_I=\operatorname{pr}_W D_w z(I,\tau,w)\) with \(D_w z\) also taken at fixed elapsed time. The inverse differential used below is \((D_w\psi_I)^{-1}:T_{\psi_I(w)}B_L\to T_wB_L\). [Variable-hit differentiation](RETURN_E43_CLOCK_AND_EXIT_20261201.md#finite-certificate-and-exit-derivative)

## Radial clock and exact entrance one-form

Use the full flight map \(\Phi(I,v,w)=(I,z(I,v,w))\) and define
\[
 u(I,v,w)=\int_0^v\kappa_I(z(I,r,w))\,dr,\qquad U_I(w)=u(I,\tau(I,w),w).
\]
The \(v,w\) part of \(\Phi^*F\) is \(\omega\), since its contraction with \(\partial_v\) vanishes and its transverse value is the invariant entry form. The \(I,v\) coefficient is \(\kappa_I\circ z\) since \(b_I(J,X_I)=0\). Thus
\[
 \Phi^*F=\omega+dI\wedge\big[(\kappa_I\circ z)\,dv+q\big],\qquad
 q(\xi)=p_I(D_w z\,\xi)+b_I(J,D_w z\,\xi)
 \quad(\xi\in T_wB_L).
\]
By closedness, \(\partial_v q=d_w(\kappa_I\circ z)\). The entrance has \(q(I,0,w)=0\) by \(J(0)=0\) and \(p_I=dt\). It follows that \(q=d_wu\) and \(\Phi^*F=\omega+dI\wedge du\). The variable hitting-time graph contributes
\[
 q(I,\tau,w)+\kappa_I(z_e)\,d_w\tau=d_wU_I .
\]
In particular, the second summand is \(d_w\tau\) at the literal exit.

On the same graph the terminal map is \((I,w)\mapsto (I,T,\psi_I(w))\). There \(dI\wedge dt\) pulls back to zero, and the mixed coefficient of the pullback of \(\omega\) is \(\xi\mapsto\omega(\partial_I\psi_I,D_w\psi_I\,\xi)\). Thus
\[
 \boxed{\quad
 \iota_{Y_I}\omega=d_w U_I,\qquad Y_I(w)=(D_w\psi_I)^{-1}\partial_I\psi_I(w).
 \quad}
\]
Equivalently, on the finite backward-arrival domain set \(V_I=\partial_I\psi_I\circ\psi_I^{-1}\). Then \(\iota_{V_I}\omega=dH_I\) for \(H_I=(U_I-2T)\circ\psi_I^{-1}\), with the sign convention \(\iota_{X_H}\omega=dH\). The clock is strictly increasing along each flight. A side-collar flight has \(\tau=U_I=2T\) and identity exit. The integral from the marked entrance fixes the additive constant also on any other component of the finite-flight domain. On a disconnected domain the identity of one-forms alone would leave these constants undetermined.

## Variation of the normalized action

Define on each transiting label
\[
 \mathcal A_I(w)=\int_{\gamma_{I,w}} a_I,\qquad
 S_I(w)=\mathcal A_I(w)-2TI ,
 \qquad \gamma_{I,w}(v)=z(I,v,w),\quad 0\le v\le \tau(I,w).
\]
The standard side action is \(2TI\). The fixed-\(I\) endpoint variation gives \(d_wS_I=\psi_I^*\eta-\eta\). For radial variation at fixed \(w\), the path-variation term inside the integral is \(b_I(J,X_I)=0\). Its explicit primitive variation is
\(\int_{\gamma_{I,w}}\partial_I a_I=U_I+c_I(z_e)-c_I(i_-(w))=U_I\).
The entry is fixed and the exit variation is \(J(\tau)+X_I(z_e)\partial_I\tau\). Thus the \(I\,J^t(\tau)\) and \(I\,\partial_I\tau\) terms from the terminal \(I\,dt\) cancel, while its transverse contribution is \(\eta_{\psi_I(w)}(\partial_I\psi_I(w))\). It follows that
\[
 \boxed{\quad
 \partial_I S_I=U_I-2T+\eta_{\psi_I(w)}(\partial_I\psi_I(w))
              =\big(H_I+\eta(V_I)\big)\circ\psi_I .
 \quad}
\]
Taking \(d_w\) recovers differentiation of \(\psi_I^*\eta-\eta\) by Cartan's formula with the same sign. The face values of \(c_I\) and the terminal primitive are used here. A changed face gauge would add its endpoint contribution.

## Weighted volume and the invariant remainder

For each fixed \(I\), let \(D_I^-\) be the finite forward exit domain in the entrance disk and \(K_I\) the compact set of entire trajectories confined to \(Q\). On the incoming tube the fixed-\(I\) map has \(z^*\nu=dv\wedge\omega\). In fact \(X_I\) preserves \(\nu\) by \(d_Qb_I=0\), and the entry flux is \(\omega\). The truncated tube of time \(h\) has volume \(\int\min(h,\tau)\,\omega\le2T\pi L^2\), using \(\tau=\infty\) for a missing exit. Hence the forward-exceptional entry set has area zero, and reversal gives the same result on the exit face. Each one-sided region in \(Q\) consists of finite-time flow images of the relevant exceptional face labels, up to face sets, and has zero volume by countable time truncation. The complement of the through region therefore agrees in volume with \(K_I\). [Unweighted residence and exceptional sets](RETURN_E42_NATIVE_PASSAGE_20261201.md#residence-exceptional-labels-and-finite-time-bounds)

The positive smooth weight \(\kappa_I\) is bounded above and away from zero on the compact slab. Integrating it in the through region gives the exact balance
\[
 \int_{D_I^-} U_I\,\omega+\int_{K_I}\kappa_I\,\nu
   =\int_Q\kappa_I\,\nu
   =\frac12\frac{d}{db}\bigg|_{b=I}\ \int_{[I_{\rm ref},b]\times Q} F^2 .
\]
The last expression is the physical density per unit increasing \(I\), with signed integration if the integration interval is reversed. Thus \(U_I\) has finite first moment even if there are nontransiting labels. A trapped set of zero volume also has zero weighted contribution. The action balance of E42 has a different integrand, \(a_I(X_I)\), whose trapped integral is signed.

For an additional check, put \(V_0=2T\pi L^2\) and \(C(I)=\int_Q a_I\wedge b_I-I V_0\). The literal side germ cancels the lateral Stokes term of \(A'\wedge F-\lambda\wedge d\lambda\) on a radial slab, where \(\lambda=I\,dt+\eta\). Hence
\[
 C'(I)=2\left(\int_Q\kappa_I\,\nu-V_0\right).
\]
At \(I_0\), E38's signed-flux equality and common complement give \(C(I_0)=0\). They fix no derivative or trapped volume. On a fully traversing slab \(C(I)=\int S_I\,\omega\) and \(\int H_I\,\omega=\int_Q\kappa_I\,\nu-V_0\). Integrating the action derivative gives \(C'(I)=2\int H_I\,\omega\) also by the identity \(\eta(V_I)=-\frac12 E(H_I)\) for \(E=x\partial_x+y\partial_y\), with integration by parts and the common zero collar. These checks use the physical radial volume density, with no differentiation of the moving exceptional domains.

## Relative bound and missing base data

If each slice of a closed interval \([I_a,I_b]\) fully traverses, its smooth exit is a disk diffeomorphism and the exits form a smooth family on the fixed disk. Face transversality and compactness give a common residence bound. The common side germ makes \(H_I\) smooth and zero on a fixed side collar, so it extends by zero to the plane. Choose disjoint standard entrance and exit collars of longitudinal widths \(d_-,d_+>0\). Every through flight spends at least those times in the respective collars, where \(\kappa_I=1\). Therefore
\[
 H_I\ge -2T+d_-+d_+>-2T,\qquad
 \int_{I_a}^{I_b}(-\min H_I)\,dI
 \le (2T-d_--d_+)(I_b-I_a).
\]
Compactness on a verified transiting slab also gives the field-dependent upper bound \(H_I\le (\max\kappa)\max\tau-2T\). Positivity and the face data alone give no uniform upper bound. For \(I\) increasing from \(I_a\), the family \(\psi_I\circ\psi_{I_a}^{-1}\) starts at the identity and has Eulerian generator \(H_I\). Reversing the radial parameter reverses the sign of its generator. A whole traversal certificate at a single slice would yield a smaller slab of traversal by persistence of E43's strict common horizon margin. Such a certificate is unavailable on the frozen \(A'\). [Finite traversal test](RETURN_E43_CLOCK_AND_EXIT_20261201.md#finite-certificate-and-exit-derivative)

Even with a fully traversing slab, an absolute realization of \(\psi_{I_0}\) requires an independently controlled base exit in this marking, such as an identity reference slice or a verified realization of its exit within the available filling budget. The radial estimate controls only the subsequent relative change. A local check takes
\[
 A_{\rm loc}=(I+\alpha(I) f(t)G(W))\,dt+\eta
\]
in a standard prism, where \(f,G\) are smooth and compactly supported in the interiors of the time interval and disk, \(c_f=\int f\,dt\ne0\), and \(\int G\,\omega=0\). It has \(\kappa=1+\alpha'fG>0\) when the latter perturbation is small,
\(\psi_I=\phi_G^{\alpha(I)c_f}\), and \(U_I=2T+\alpha'(I)c_fG(w)\), since \(G\) is constant along the transverse flow. Here \(\phi_G\) is generated by \(\iota_{X_G}\omega=dG\). A small constant nonzero \(\alpha\) and a nonconstant \(G\) give a nonidentity exit with \(\kappa=1\), \(U_I=2T\), \(H_I=0\), and \(C(I)=2\alpha c_f\int G\,\omega=0\) on every slice. The case \(\alpha=0\) has the same radial and signed scalar data and identity exit. For the upper-bound test, instead take \(f,G\ge0\) and \(\alpha(I)=N(I-I_0)\). Then \(\kappa\ge1\), transversal traversal is complete, and \(C(I_0)=0\) because \(\alpha(I_0)=0\). Yet \(\max H_{I_0}=Nc_f\max G\) is unbounded in \(N\) with the same standard face germs. Both controls are within the prism and concern separately specified primitives.

The physical-family derivative and weighted balance are unconditional on their stated domains. The common traversal and base realization needed for a relative radial construction have not been exhibited on E38's \(A'\). E40 retains its held status.
