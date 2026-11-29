# NSV-E51 · Independent reconstruction of the signed interface period

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed non-author E review on checkout 7d7a0b949290. Actual serving model and effort are unavailable. The calculation uses the original outward-oriented smooth Riemannian minus specimen, the coordinate framings on both belts, the reflected pole chart, the unit residue \(u_1\), and period-one longitude. Only the second cradle is restored in \(Y\). Working inputs are the [R17/R18 freeze](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) (SHA-256 prefix `90558df12086`), the [restoration](../notes/E11_RESTORED_CRADLE.md) (`76ca9452e634`), the [B11 seed](../notes/B11_WIDER_PHYSICAL_FACE.md) (`23692da5f610`), and the [E33 masks](../notes/E33_CONNECTED_GRAM.md) (`69e6d2feaf6d`). This review reconstructs the period test and classifies the earlier trials by their actual support. It takes the exact \(A_Y\) and the bound \(F_o<22\) from the cited inputs.

## Product domain and boundary signs

Let \(g_Y\) be the unblown compact metric. On the retained product face, let \(dV=dX\wedge dY\wedge dA_{S^2}\) in the orientation inherited from the rounded boundary. Set \(b=1/64\) and
\[
 F_b=\{\,|q|\le 4-b,\ |q-(1,0)|\ge1/4+b,\ |q-(-1,0)|\ge1/4+b\,\}.
\]
From \(F_b\times S^2\) remove the interior of \(W_{1,o}=\Phi_1(S^1\times\overline B^3_{19/16})\), giving \(D\). The planar distance \(b\) exceeds the rounding width \(1/128\). Throughout the enlarged attaching charts, the distance to either hole center is at least \(1-5/64\) and \(|q|\le 2+5/64\). Hence the entire first tube lies strictly inside the planar cuts. Its boundary is beyond the end \(s=1/8\) of the first metric blend, with the nonproduct first cap outside \(D\). The restored second mark and the pole lie in the interior of \(D\). The latitude bands are disjoint, and the restored-and-retained metric agrees smoothly with the product across the second mark. These checks give a product metric on a neighborhood of \(D\) in the compact \(Y\). [Rounded face and framed charts](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md) · [Metric transitions and product orientation](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md)

There are four boundary components. The outer rim circle is counterclockwise, the two inner rim circles clockwise, each followed by the positive base sphere orientation. In the first attaching coordinates \((s,t,n)\), the product volume has positive sign \(ds\wedge dt\wedge dA_n\). Indeed, the raw signed Jacobian in \((t,w)\) moves the \(t\) direction across the three transverse directions and is negative. Writing \(w=(1+s)n\) reverses this sign in the order \((s,t,n)\). Thus the first tube cut has orientation \(-dt\wedge dA_n\) from \(D\), opposite its outward filling orientation. There is no boundary component at the restored second mark. The compact volume satisfies
\[
 \operatorname{Vol}(D)\le 4\pi^2\big[(255/64)^2-2(17/64)^2\big]
 =\frac{64447}{1024}\pi^2<\frac{127}{2}\pi^2.
\]
The test \(\omega_-=(dX\wedge dY-dA_{S^2})/\sqrt2\) is closed, parallel, anti-self-dual and unit in \(g_Y\), with \(\omega_-(p)=u_1\). Two-form projection and squared energy are the same in the original conformal blow-up metric. The displayed volume and all pointwise pairings in the following Stokes calculation are for \(g_Y\).

## Pole residue and Stokes identity

Let \(\beta\) be any smooth closed ASD two-form up to the boundary of \(D\), smooth across \(p\). In positive compact normal coordinates \(y\) let \(\rho=|y|\), \(E=\sum y_i\partial_{y_i}\), and regard \(u_1\) as a constant Cartesian form. Inversion \(x=y/\rho^2\) sends \((\iota_x u_1)/2\), using the raw inverted Cartesian indices, to \((\iota_Eu_1)/(2\rho^4)\). The B11 primitive equals the corrected \(A_*\) near \(p\); its subleading inverse-power correction is \(O(\rho^{-1})\) in compact one-form coefficients. The true \(A_Y-A_*\) in E11 is \(O(|x|^{-3/2})\) in inverted one-form coefficients, hence \(O(\rho^{-1/2})\) in compact coefficients after the inverse Jacobian. Compact smooth corrections, exact end matches, and these decaying corrections therefore give the same limit. More generally it suffices that the compact coefficient error from the leading term is \(o(\rho^{-3})\) uniformly on shrinking spheres. [Corrected primitive](../../../../master-2/notes/E24_COUPLED_END_20261129.md) · [Exact restored end and admissible truncation](../notes/E11_RESTORED_CRADLE.md)

On \(\partial B_\rho(p)\) oriented outward from the pole ball, replacing \(\beta\) by its constant value \(\beta(p)\) in the leading integral gives an \(O(\rho)\) error. Lower-order primitive coefficients also give a vanishing error. Since \(d\iota_Eu_1=2u_1\), Euclidean Stokes for the linear numerator gives
\[
 \lim_{\rho\downarrow0}\int_{\partial B_\rho(p)} A\wedge\beta
 =\frac{1}{\rho^4}\int_{|y|\le\rho}u_1\wedge\beta(p)
 =-\frac{\pi^2}{2}\langle u_1,\beta(p)\rangle .
\]
Here the middle expression is independent of \(\rho\). The minus sign uses \(*\beta(p)=-\beta(p)\) in positive compact coordinates, and the Euclidean unit four-ball volume is \(\pi^2/2\). This derivation works for any fixed coefficient in the corresponding compact ASD frame, with that coefficient replacing \(u_1\).

For \(A\) smooth off \(p\) with the prescribed end and finite \(L^2\) ASD residual, write \(B_\beta(A)=\int_{\partial D}A\wedge\beta\). Apply \(d(A\wedge\beta)=dA\wedge\beta=-\langle P^-dA,\beta\rangle dV\) on \(D\setminus B_\rho(p)\). Its small sphere orientation is the negative of the ball orientation. Finite residual and smoothness of \(\beta\) justify taking the limit in the bulk by Cauchy–Schwarz. The resulting identity and bound are
\[
 \begin{aligned}
 \langle P^-dA,\beta\rangle_{L^2(D)}
 &=-B_\beta(A)-(\pi^2/2)\langle u_1,\beta(p)\rangle,\\
 |B_\beta(A)-B_\beta(A_Y)|
 &\le \|\beta\|_{L^2(D)}\|P^-dA\|_{L^2(D)},\\
 B_\beta(A_Y)&=-(\pi^2/2)\langle u_1,\beta(p)\rangle .
 \end{aligned}
\]
A single-valued exact shift preserves every component integral by boundary Stokes. The global closed representative of the normalized period-one longitude, smooth across \(p\) and choosable to vanish there, preserves the sum by Stokes on \(D\). The latter argument allows any closed shift extending smoothly to \(D\). For multiple linearly independent closed ASD tests, write \(v_i=B_{\beta_i}(A)-B_{\beta_i}(A_Y)\) and \(G_{ij}=\langle\beta_i,\beta_j\rangle_D\). The squared projection of the residual onto their span is \(v^\mathsf T G^{-1}v\), a lower bound for the squared residual.

## Accuracy bound and support scope

For \(\beta=\omega_-\) the signed period of the actual \(A_Y\) is \(-\pi^2/2\). The B11 seed \(A^0\) has \(B_{\omega_-}(A^0)=0\). Thus at fixed seed every correction \(C\) with \(B_{\omega_-}(C)=0\) gives
\[
 e^2=\|P^-d(A^0+C)\|_Y^2\ge\pi^2/254>0.0388 .
\]
This is independent of polarization or dimension of the trial space. Conversely, a trial achieving \(e^2<F_o/44799\) must have
\[
 |B_{\omega_-}(A)+\pi^2/2|
 <\sqrt{(127\pi^2/2)\,22/44799}<0.556 .
\]
The decimal inequalities follow using \(157/50<\pi<22/7\). In particular the total is below \(-4.37\), so at least one boundary component contributes less than \(-1.09\) in any admissible global gauge. This necessary condition controls the restored \(L^2\) residual, with the same-field positive-chiral error identity as in B10. The actual native cap infimum requires its own comparison. [True flux ceiling](../notes/B11_WIDER_PHYSICAL_FACE.md) · [Same-field error identity](../notes/B10_COLLAR_CURRENT_AND_TRACE_ENCLOSURE.md)

| Earlier trial | Reason the fixed interface period is zero |
| --- | --- |
| E15a and E19 pole seeds, and B11 wider seed | They are supported nearer the pole. In the B11 chart, \(\rho\le.7\) gives planar clearance at least \(.75-.7=.05>1/64\) and lies below the first latitude band. |
| E31 scalar trial implemented by E33, E38 independent scalar modes, E41 shifted bridge and E44 mixed response | The common masks vanish with all jets at the two inner cut circles \(|q-c_\pm|=17/64\). The support closure can touch those circles. The outer taper ends at \(31/8<255/64\). Throughout the first latitude band, including the cut with transverse radius \(19/256\), the north and south masks vanish, and the window of radius \(3/50\) centered at \(c_v=(0,13/20)\) misses the first thickened footprint. The strict inequality is \(\sqrt{1+(13/20)^2}-1-3/50>5/64\). The additional shifted term and the differentiated angular mode obey the same boundaries. Hence the primitive \(-2d^*\sigma\) has zero trace there, including where a support boundary touches a cut. Optional exact-end flattening takes place near \(p\) and leaves these traces unchanged. |
| E47 finite mixed ASD source correction and its optimized amplitude in E48 | The entire support has \(\rho\le.72\), with clearance at least \(.03>1/64\) at the inner rims and with latitude below the whole first band. |
| E32/E40 and E44 local native fillings | These are fillings of trial traces, with no additional global \(Y\)-primitive in their construction. The period declaration applies to the restored source trial defining each trace. |
| B12 finite spectral prescription | Its corrections are global on \(Y\). Their interface periods are generally unspecified, and a spectral trial with residual below the stated accuracy threshold necessarily transmits a nonzero total period. |

[Small seed](../notes/E15A_RESTORED_SEED.md) · [Pole cutoff](../notes/E19_FLUX_LOWER.md) · [Scalar masks](../notes/E33_CONNECTED_GRAM.md) · [Shifted bridge](../notes/E41_SHIFTED_BRIDGE.md) · [Angular response](E44_MIXED_RESPONSE_REPLAY.md) · [Mixed source](E48_MIXED_SOURCE_REPLAY.md) · [Spectral prescription](../notes/B12_RESTORED_SPECTRAL_CORRECTION.md)

For an arbitrary smooth correction compactly supported within the unchanged open product face, its trace on a *fixed* artificial cut can be nonzero. For example, a bump in an annulus around the outer cut can multiply \(d\arg(q)\), equal that angular form on the cut, and vanish again before the metric rounds. For that assertion take a region with planar inward distance strictly greater than \(1/128\) and outside the first tube through \(s=1/8\), including the restored second cradle. By compactness of a support inside this open region, take \(1/128<b<1/64\) small enough that all planar cuts avoid the support, and take \(1/8<s<3/16\) sufficiently close to \(1/8\) that the first tube cut also avoids it. These cuts enclose the support, the seed near \(p\), and the second cradle. Their orientations and pole residue are the same, and their compact volume is still bounded by \(127\pi^2/2\). The uniform residual obstruction therefore holds on this class using domains adapted to the support. Corrections extending along the physical product/nonproduct transition and beyond it can avoid this compact-support hypothesis. The period condition gives a scalar necessary test for any such compatible trial.

