# Scalar propagation on the unchanged first-cap product

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead GPT-6.2 Astra/ultra. The executing helper's serving variant and effort are unavailable. Input checkout 9e102441525e577ebf8d7b8da2fc540e599ec8eb. Written derivation for the original marked member and a local conditional test. Lean checks the signed consequence of the exact scalar period. [Frozen request](../research-progress/handoffs/CURVED_PILOT_REQUEST_20261130.md) · [Scientific marking](../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md) · [Lean integral proof](../../../SmoothPoincare/MasterTwo/SignedProductPilot.lean)

## The physical product and the scalar equation

Write \(U=D_{1/4}\times S^2\) for \(\tau=|\zeta|<1/4\) in the original first free cap. Here the frozen connection \(A_1\) vanishes, the disk radial factor is \(a_1(\tau)=\tau\), and the marked blow-up factor is one. In positively oriented Cartesian disk coordinates \(\zeta=(x,y)\), the metric and physical volume on \(U\) are \(h=dx^2+dy^2+g_{S^2}\) and \(dV_h=dx\,dy\,dA\), with \(dA\) the outward area on the unit sphere. Regard \(\sigma=dA\) as pulled back to the product. The outward-first convention gives disk followed by sphere. The two factor areas are parallel unit forms and \(*_h(dx\wedge dy)=\sigma\). Thus \(J=(dx\wedge dy+\sigma)/\sqrt2\) is a parallel unit self-dual form. [Frozen metric, first-cap formula](../../../../papers/investigations-1/07_positive_subcritical_entry/notes/MARKED_CONNECTION_ASSEMBLY.md#one-whole-smooth-trial) · [Oriented cap charts](../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#2-cartesian-caps-and-signed-seams)

Use \(\omega=Lu_1\) throughout, with unit anti-self-dual input \(u_1=(dy^{12}-dy^{34})/\sqrt2\) in the original oriented normal coordinates at the retained north pole. A1 supplies a smooth globally exact and physically self-dual two-form on the connected puncture \(X\). Its leading term on the inverted end is physically self-dual because the raw inverted coordinates reverse orientation. Closedness implies \(d_h^*\omega=0\). Set \(f=\langle\omega,J\rangle_h\), so \(|f|\le|\omega|_h\). The plus sign in \(J\) uses the physical cap orientation. [A1, §§1–3](../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md) · [Marked end orientation](../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#4-marked-chart-and-compact-cover)

With the div-grad sign write \(\mathcal L=\partial_x^2+\partial_y^2+\Delta_{S^2}\). The scalar equation is \(\mathcal Lf=0\). One can check this using only product bidegrees. At each planar point let \(a=f/\sqrt2\) and write the self-dual decomposition
\[
 \omega=a(dx\wedge dy+\sigma)+dx\wedge\alpha-dy\wedge *_S\alpha ,
\]
where \(\alpha\) is a smooth family of one-forms on the oriented sphere. The mixed sign follows from \(*_h(dx\wedge\alpha)=-dy\wedge *_S\alpha\). Comparing the \((1,2)\) and \((2,1)\) components of \(d\omega=0\) gives
\[
 d_S\alpha=a_x\sigma,\qquad d_S(*_S\alpha)=-a_y\sigma,\qquad
 d_Sa=\partial_y\alpha+\partial_x(*_S\alpha).
\]
Since \(\delta_S=-*_Sd_S*_S\) on one-forms and \((*_S)^2=-1\) there, \(\delta_S\alpha=a_y\) and \(\delta_S(*_S\alpha)=a_x\). Apply \(\delta_S\) to the last equation and commute it with the planar derivatives. The resulting \(-\Delta_{S^2}a=a_{yy}+a_{xx}\) has the claimed sign. Equivalently, the Weitzenböck curvature term on two-forms is self-adjoint and kills \(J\), because \(J\) is parallel and Hodge harmonic. Pairing the Weitzenböck identity for \(\omega\) with \(J\) therefore gives the same scalar equation.

## Zero period and the remaining two components

On each actual oriented fibre \(S_\zeta\) the pullback is \((f/\sqrt2)\sigma\). A1 gives \(\omega=d\lambda\) with \(\lambda\) smooth on \(X\), so Stokes on the entire closed sphere gives
\[
 \int_{S_\zeta}\omega=\frac1{\sqrt2}\int_{S^2} f(\zeta,n)\,dA(n)=0 .
\]
The smooth projection is integrable for round area, which is positive on every nonempty open set. On every complete fibre \(f\) has a zero. If \(f(\zeta,\cdot)\) is nontrivial then its positive and negative sets are both nonempty. This forbids a strictly positive lower bound for either fixed sign on any patch containing an entire fibre. Even a cover by patches with separately chosen signs for this same projection misses its zeros. This exact obstruction concerns the scalar target \(J\). [Previously checked complete-fibre period, §1](../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E08_CAP_TRACE.md#1-complete-cap-fibres)

The basepoints with a nontrivial scalar fibre form an open dense subset of \(D_{1/4}\). Openness follows from continuity at one angular point with nonzero value. If the complement contained a nonempty disk, \(a\) and both of its planar derivatives would vanish on that disk times the sphere. The first two equations above would give \(d_S\alpha=\delta_S\alpha=0\) there. Each such closed one-form is exact on the simply connected sphere. Coclosedness and integration of its squared norm give \(\alpha=0\). It would follow that \(\omega\) vanishes on a nonempty open subset of the connected \(X\). Aronszajn–Krzywicki–Szarski, §2, Theorem 1 applies to this smooth form and smooth metric with \(d\omega=d_h^*\omega=0\). Vanishing on an open set gives the required infinite-order zero inside it. Continuation would force \(\omega=0\) throughout \(X\), contrary to the unit residue. There exist proper product patches with strict sign for each sign. Locating them and measuring a margin for the actual \(Lu_1\) requires further data. [Exact imported hypothesis](../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/references/AKS_TRACE_20261127.md) · [Primary paper](https://archive.ymsc.tsinghua.edu.cn/pacm_download/116/6988-11512_2007_Article_BF02591624.pdf#page=1)

The product equations also identify what would certify a point on the scalar zero set. Let \(G\) solve \(-\Delta_{S^2}Gg=g\) with zero mean on smooth zero-mean inputs. The planar derivatives of \(a\) have zero mean by the exact period, so the equations for \(d_S\alpha\) and \(\delta_S\alpha\) determine
\[
 \alpha=d_SG(a_y)-*_Sd_SG(a_x),\qquad
 |\omega|_h^2=f^2+\left|d_SG(f_y)-*_Sd_SG(f_x)\right|^2 .
\]
Indeed, the right side in the formula for \(\alpha\) has the required \(d_S\) and \(\delta_S\), and uniqueness follows from the same vanishing of harmonic one-forms on \(S^2\). Thus a positive lower enclosure for the displayed mixed one-form at scalar zeros would certify those points. In a local control take \(a=e^{\sqrt2 x}n_3\) and \(\alpha=-e^{\sqrt2 x}*_Sdn_3/\sqrt2\). It comes from the exact primitive
\[
 \lambda_{\mathrm{loc}}=e^{\sqrt2 x}
     \left(\frac{n_3}{\sqrt2}\,dy-\frac12 *_Sdn_3\right)
\]
using \(d_S*_Sdn_3=-2n_3\sigma\). The projection has the required zero mean, while the full norm squared is \(e^{2\sqrt2 x}(1+n_3^2)>0\). This control carries no marked residue or matching to the pilot exterior.

## An observable on a proper patch

For example, fix a unit \(p_0\in S^2\), let \(V=\{p_0\cdot n>1/2\}\), and take \(\Omega=D_b\times V\) with \(b=1/8\). The entire closure is inside \(U\). Stereographic coordinates \(t\) from the opposite pole give \(|t|<1/\sqrt3\) and
\[
 g_{S^2}=\frac4{(1+|t|^2)^2}(dt_1^2+dt_2^2),\qquad
 \mathcal L=\partial_x^2+\partial_y^2+
       \frac{(1+|t|^2)^2}{4}(\partial_{t_1}^2+\partial_{t_2}^2).
\]
The volume is \(4(1+|t|^2)^{-2}\,dx\,dy\,dt_1\,dt_2\) in positive angular coordinates. If \(m\) is a verified lower bound for \(\varepsilon f\) on the complete frontier, \(\varepsilon\in\{-1,1\}\), then \(\varepsilon f\ge m\) on the closure. Indeed \(\mathcal L(\varepsilon f+\delta(b^2-|\zeta|^2))=-4\delta<0\) for \(\delta>0\), excluding an interior minimum by the positive diagonal coefficients. Compactness gives a frontier minimum and sending \(\delta\) to zero gives the claim. This proof uses continuity at corners and two derivatives in the interior.

Both frontier faces have a tangential observable with the physical metric. On \(\partial D_b\times\overline V\), let \(\tau\) be the measured tangential trace of \(\omega\) and evaluate it on the oriented unit sphere two-plane. Its value is \(f/\sqrt2\). On \(\overline D_b\times\partial V\), evaluate \(\tau\) on the oriented unit planar two-plane \((\partial_x,\partial_y)\), again obtaining \(f/\sqrt2\). These agree at the corners. Equivalently on each smooth face with inclusion \(j\), \(f=2\langle j^*\omega,j^*J\rangle_{h_\partial}\), by self-duality and tangential-normal orthogonality. The test uses both faces of the actual product patch. With verified signed trial sample lower bound \(m_0\), one-sided sample error \(e\), coordinate net radius \(\eta\), and coordinate Lipschitz bound \(L\) for \(f\), the bound is \(m_0-e-L\eta\). The formal coordinate distance is the maximum of the two Euclidean plane distances. In that distance a Euclidean four-gradient bound \(L_2\) on the convex product coordinate closure gives \(L=\sqrt2 L_2\). A strictly positive resulting bound controls the physical norm through this patch. [Checked scalar net comparison, pilotProduct_net_lowerBound](../../../SmoothPoincare/MasterTwo/SignedProductPatch.lean)

Such a bound also has a quantitative consequence on the untested part of each of these fibres. The cap \(V\) has physical area \(2\pi(1-1/2)=\pi\). If \(\varepsilon f\ge m>0\) on \(V\), the zero full period makes its integral over \(S^2\setminus V\) at most \(-m\pi\). The complement has area \(3\pi\), so its compact minimum of \(\varepsilon f\) is at most \(-m/3\).

For a comparison with a smooth trial scalar \(q\) on a neighborhood of the closure, suppose its signed trace error satisfies \(\varepsilon(f-q)\ge-e_\partial\) on both faces, and \(\mathcal L(\varepsilon q)\ge-B\) on \(\Omega\), where \(e_\partial,B\ge0\). With \(\psi=(b^2-|\zeta|^2)/4\), one has \(\psi\ge0\) and \(\mathcal L\psi=-1\). The function \(\varepsilon(f-q)+e_\partial+B\psi\) has nonpositive \(\mathcal L\) and nonnegative boundary values. The same minimum principle yields
\[
 |\omega|_h\ge\varepsilon f\ge\varepsilon q-e_\partial-B\psi .
\]
In particular a positive value of \(\inf_{\overline\Omega}\varepsilon q-e_\partial-Bb^2/4\) suffices. The explicit local control with \(n_3\) replaced by \(p_0\cdot n\) has harmonic scalar \(q=\sqrt2e^{\sqrt2 x}(p_0\cdot n)\). It gives \(B=0\) and \(q\ge e^{-\sqrt2/8}/\sqrt2\) on \(\overline\Omega\), so a trace comparison with signed error less than this threshold would certify the actual \(Lu_1\) there. The input is a pointwise enclosure of the incoming actual trace on both faces. An integrated Gram matrix or the global error \(E=\|P_h^-dA\|_{L^2(X,h)}\) by itself supplies no such enclosure. [Checked scalar trial comparison, pilotProduct_trial_lowerBound](../../../SmoothPoincare/MasterTwo/SignedProductPatch.lean) · [Known trace and Gram scopes](../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E08_MARKED_RESULT.md) · [Global residual identity](../../../../papers/master-2/notes/B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md)

The available coupled B08 trial takes \(A=0\) in the first cap and through the adjacent band to \(s=1/8\). Consequently \(Q=P_h^+dA=0\) throughout this product and all trial scalar samples there vanish. In this gauge the exact response on the patch is \(d b_0\), where the B08 weighted correction is \(b_0=D_h^{-1}(0,-\sqrt2 P_h^-dA)\) at weight \(-3/2\). This specifies the global source whose signed face evaluations need enclosure. The second-cap shell moments and residual bounds do not furnish its first-cap trace error or sign. No trace or mixed-field enclosure for the actual member is yet available on the displayed patch. A successful proper-patch test would leave the scalar zero regions, the rest of the first cap including the connection region, the second cap, both exterior bands and the rest of the original core to certify on the same \(u_1\). Recognition on arbitrary smooth types and strict variational entry have separate hypotheses. [Available trial](../../../../papers/master-2/notes/B08_COUPLED_NATIVE_CAP_20261129.md#matching-the-incoming-field) · [Compact-core replay](COMPACT_CORE_TRIAL_20261130.md)
