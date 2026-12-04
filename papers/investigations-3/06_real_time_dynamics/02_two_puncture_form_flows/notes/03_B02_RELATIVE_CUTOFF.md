# SP4-RTF-B02 · Recovering an exact exterior on a time slice

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex, lead configuration gpt-6.2-astra / ultra. Tracked inputs at `515d7317ac2f`, plus the [B01 freeze](../brainstorm/notes/01_B01_MARKED_CAUCHY_CONTROL.md) and [matrix derivation](01_E01_MATRIX_HEAT.md). This note treats a static relative modification and the flat first variation.

## A primitive for the full flat variation

Work in the fixed geometric coordinates of B01. Write \(P_t f=G_t*f\), \(d=(d_1,d_2,d_3)=(-2,1,1)/3\), and \(J_i=L_{e_i}\). Then \(S_{ij}=\delta_{ij}d_i\Delta_x P_t\chi\). The following calculation retains the data the matrix forgets. Since the ordered \(\omega_j\) are closed and self-dual for the induced metric, \(d^*_{g_\omega}\omega_j=0\). The product rule in \(\tau_i=Q_{ik}d^*_{g_\omega}(Q^{kj}\omega_j)\) gives \(\dot\tau_i=\sum_j\iota_{\nabla S_{ij}}\beta_j\) at the flat triple. Integrating \(\partial_t\dot\omega_i=d_x\dot\tau_i\) with the **given** initial forms recovers a primitive of the full linearized perturbation,
\[
 b_i(t)=a_i^0+d_i\,\iota_{\nabla(P_t\chi-\chi)}\beta_i,\qquad
 \dot\omega_i(t)=d_x b_i(t).
\]
This uses \(\int_0^t\Delta_xP_s\chi\,ds=P_t\chi-\chi\), and fixes the static, matrix-invisible part by its initial value. Both \(b_i\) and \(d_xb_i\) are smooth through \(q\) and decay faster than any power at infinity for fixed \(t>0\) by the differentiated Gaussian convolution. For \(0\le t\le1/2\), their sup norms are uniformly bounded, since \(P_t\) commutes with spatial derivatives and is \(L^\infty\)-contractive. [Fine–Yao, (3.1), (3.4), (3.8)](https://arxiv.org/html/2001.11755v2#S3.SS1)

For comparison with the wave's exact \(m=1\), evaluate these actual linearized forms in the held \(q\) chart. Let \(C=\sup_{0\le t\le1/2,\,r\le1,\,|u|=1}|\sum_i u_i d_x b_i(t)|_0\). The affine approximation \(\beta+\varepsilon d_x b(t)\) has \(m\ge 1-|\varepsilon|C\) there. It need not retain the calibration. For \(0<t\le1/2\), radial symmetry gives \(\nabla^2 P_t\chi(0)=\tfrac14\Delta_xP_t\chi(0)I_4\), and
\[
 \Delta_xP_t\chi(0)=\int_{\mathbb R^4}
 G_t(y)\frac{|y|^2-8t}{4t^2}\,\chi(y)\,dy>0.
\]
The source lies at \(2<|y|<3\). Thus \(d_xb_i(t,0)=\tfrac12d_i\Delta_xP_t\chi(0)\beta_i\). By continuity the punctured-ball observer for this approximation approaches \(1-\varepsilon\Delta_xP_t\chi(0)/3\) as \(z\to0\) for \(\varepsilon>0\). This is an evaluation on a family of linear approximations. A constant ordered rotation \((\beta_1,-\beta_2,-\beta_3)\) has \(Q=I\) and \(m=-1\) in this same chart. The full two-forms and their alignment are essential.

## The prescribed cut and an asymptotic alternative

At a single time, suppose the native smooth exact triple is positive on \(V\), the two smooth charts are held, and on a marked exterior collar \(\omega_i=\beta_i+d_x h_i\). Keep \(A_i\) on the entire interior, including the held \(q\) neighbourhood. Choose a smooth radial \(0\le\rho\le1\) equal to one for \(r\le R\) and zero for \(r\ge R+w\), with \(|d_x\rho|\le C_\rho/w\). On the collar set
\[
 \widetilde\omega_i=\beta_i+d_x(\rho h_i).
\]
Use smooth plateau collars at both joins. On the annulus put \(h_u=\sum_i u_i h_i\), and let \(\|\cdot\|_\infty\) denote its Euclidean supremum norm. A sufficient hypothesis is
\[
 \delta=\sup_{|u|=1}\big(\|d_x h_u\|_\infty
              + C_\rho w^{-1}\|h_u\|_\infty\big)<1 .
\]
Indeed the two-form error has norm at most \(\delta\). For unit \(v,u\) its evaluation on \((v,J_u v)\) is bounded by \(\delta\), while \(\beta_u(v,J_u v)=1\). The cutoff form therefore tames \(J_u\) on the annulus for every unit \(u\). Taming implies positive square in this orientation, for the straight path from \(\beta_u\) through taming forms is nondegenerate. The interior triple was positive and the exterior is exactly \(\beta\). On the spherical collar \(A_i-A_i^0-h_i=df_i\) since \(H^1(S^3)=0\). Using \(A_i^0+\rho h_i+d_x(\rho f_i)\) there matches the original primitive on the inner plateau and the prescribed \(A_i^0\) on the outer one. Extend by \(A_i^0\) on the remaining exterior. Hence the operation keeps the literal interior primitives, the ordered labels, and all \(q\) data. This adapts the one-component cutoff in the [Master-2 recognition proof](../../../../master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex#L288).

For the **fixed** exterior \(r\ge5\) of B01 use \((R,w)=(4,1)\). The reconstructed linear family has \(h_i=\varepsilon b_i(t)\) and meets the inequality for sufficiently small \(|\varepsilon|\) uniformly on the frozen interval. Its interior is positive at these amplitudes by the same boundedness argument. This gives a cutoff of the affine approximation on the stated cut. Performing this operation changes the time slice. The unforced Cauchy equation would have to be checked anew for an evolution of cutoff states.

For a **variable radius in the same affine chart**, an explicit sufficient asymptotic hypothesis is \(\sup_{|u|=1}\|\omega_u-\beta_u\|_{L^\infty(S_r)}=o(1)\) as \(r\to\infty\), using full tensor norms over the sphere. Here the primitive estimate can be derived. In polar coordinates write \(\omega_i-\beta_i=dr\wedge\alpha_i(r)+\sigma_i(r)\), using angular forms on the unit \(S^3\). Closedness gives \(\partial_r\sigma_i=d_{S^3}\alpha_i\). At a fixed large \(r_0\) choose \(\lambda_i\) with \(d_{S^3}\lambda_i=\sigma_i(r_0)\), possible since \(H^2(S^3)=0\). Then \(h_i(r)=\lambda_i+\int_{r_0}^r\alpha_i(s)\,ds\) is a primitive on the end. If \(e(s)\) denotes the above full error norm, scaling of the angular one-form gives
\[
 \sup_{|u|=1}\|h_u(r)\|_0\le
 r^{-1}\Big(\sup_{|u|=1}\|\lambda_u\|_{L^\infty(S^3,g_{\rm unit})}
                  +\int_{r_0}^r s\, e(s)\,ds\Big)=o(r).
\]
Thus the displayed \(\delta\) tends to zero on \([R,2R]\) with \(w=R\). This recovers an exactly calibrated tail sufficiently far out. An estimate localized only at arbitrarily large radii leaves the bound on the prescribed collar \([4,5]\) to be supplied separately. Smallness of \(S\) or of \(Q-I\) alone supplies neither estimate.

## What must be constructed on a native carrier

TAM supplies positive exact triples with the prescribed end on \(M\setminus\{p,q\}\). Its relative existence argument gives no quantitative class at \(q\) on which a marked two-end Cauchy problem is known to be well posed. The standard example already extends through \(q\); a globally positive smooth extension with the exact \(p\) tail would itself be a filling. A native transfer needs a supplied datum, admissible estimates and a solution concept at the possibly singular \(q\) end, a short-time theorem compatible with both markings and form-level \(p\)-cutoff control, and an estimate attaining \(m>0\) throughout one punctured ball at one time. No uniform margin down to \(q\) is required for TAM at that last step. Fine–Yao Proposition 2.1 assumes a compact smooth spatial four-manifold. The TAM endpoint implies smooth recognition on the original carrier, at its inherited working status. Its global premise fails on both nontrivial-group homology-sphere controls. [TAM, triples at the second puncture (1)–(4)](../../../../investigations-2/10_tame_structures_and_punctures/manuscript/removal_of_a_puncture.tex#L379) · [Fine–Yao, Prop. 2.1](https://arxiv.org/pdf/1704.07620v2#page=4) · [Parent criterion](../../research-overview/OVERVIEW.md)
