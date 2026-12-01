# QAF-E11 · Non-author replay of the marked second-cap window

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen request designates GPT-6.2 Sol/ultra. The executing helper's exact serving variant and effort are unavailable. Baseline **ec84b4dcc674**, E11 request SHA-256 prefix **75e5393e1e09**, author-final E10 **5b758c8b9cdb**, native atlas **ea60a02278bd**, and CERT handle geometry **0718114604f5**. Exact non-author replay for one smooth oriented marked puncture using the common source charts, sector, incoming primitive and target-isotopy mechanism. [E11 request](REQUEST_E11_WINDOW_REPLAY_20261201.md) · [E10 request](REQUEST_E10_CHANGED_CAP_CHART_20261201.md) · [E10 return](RETURN_E10_CHANGED_CAP_CHART_20261201.md)

The entire marked sector has the prescribed signed primitive, and a connected open domain carries that primitive from the original end to a smooth exact positive filling of the entire native second cap. The fixed exterior in this construction consists of the north neighborhood, the window and an open neighborhood of the specified connecting path. The complete old trace of E04 is subject to the common-collar obstruction.

## Native coordinates and orientation

In the signed source chart for the second attachment put \(u=1+s\), \(m(t)=(\cos 2\pi t,\sin 2\pi t)\) and \(w=un\). The actual exterior is \(\Phi_2(t,w)\) for \(s\ge0\), with sphere colatitude \(\phi=\phi_2+\epsilon w_3\), longitude \(2\pi t\), and planar point \(q=c_2(t)+\epsilon(w_1,w_2)\), where \(\phi_2=2\pi/3\) and \(\epsilon=1/16\). The actual cap uses \((\zeta,n)=((a,b),n)\) with \(\zeta=um(t)\) there for \(s\le0\). The chart identifies the seam through the original attachment in exactly these coordinates. The exterior inverse recovers \(t\) from longitude, \(w\) from the scaled transverse differences, and \(s,n\) from \(|w|-1,w/|w|\). The longitude and transverse variables are single-valued on a local lift even at a repetition of the planar curve. Cap orientation is \(da\wedge db\wedge dA_n\), with \(dA_n\) the outward sphere area. Since \(da\wedge db=2\pi u\,ds\wedge dt\), its signed representative has positive direction \(ds\wedge dt\wedge dA_n\). This is also the exterior direction from \(dq_1\wedge dq_2\wedge \sin\phi\,d\phi\wedge(2\pi\,dt)\). [Native atlas §§1–3](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md) · [Original framing and rounded boundary](../../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md)

The incoming map into raw target \(\mathbb R^4_x\) is \(G=I\circ L\), where \(L=(q,\phi m(t))\) and \(I(y)=y/|y|^2\). The model primitive is \(\lambda=\iota_{E_x}\beta_1/2\) for \(\beta_1=(dx^1\wedge dx^2-dx^3\wedge dx^4)/\sqrt2\), so \(\beta_1^2=-d^4x\). For negative \(s\) the expression for \(G\) defines a map using signed cap parameters. Over a signed parameter ball with \(u>0\), \(0<\phi<\pi\) and one longitude lift, it is an embedding. Apply \(I\) again, read \(\phi\) and \(t\) from the last two components, then recover \(w\) and \(s,n\) as above. The raw oriented determinant contributions come from
\[
 L^*d^4y=2\pi\epsilon^3\phi\,dw_1\wedge dw_2\wedge dw_3\wedge dt
       =2\pi\epsilon^3\phi u^2\,ds\wedge dt\wedge dA_n,\qquad
 I^*d^4x=-|y|^{-8}d^4y.
\]
All \(c_2'(t)dt\) terms are killed by the longitude differential. The minus in the inversion determinant comes from the one radial eigenvalue of sign opposite to the three tangential eigenvalues.

The candidate map from the cap and its added collar into the same target is \(J_-((a,b),n)=((2+a)n,-b)\). Its inverse recovers \(a=|x_{1:3}|-2\), \(b=-x^4\) and \(n=x_{1:3}/|x_{1:3}|\). The radius \(2+a\) is positive on the whole extended cap and on the parameter ball below. Polar volume in the first three target coordinates is \((2+a)^2da\wedge dA_n\). Inserting the fourth coordinate \(-b\) gives
\[
 J_-^*d^4x=-(2+a)^2da\wedge db\wedge dA_n.
\]
Both embeddings reverse the raw orientation. The required target map carries \(J_-\) to \(G\) and preserves the raw orientation.

## Entire window and target flow

For \(v=(n_1,n_2)\) use \(n=(v_1,v_2,\sqrt{1-|v|^2})\) and let \(p_0=(3/64,1/14,0,0)\) in the parameter order \((s,t,v_1,v_2)\). Reconstruct the parameter ball and open window by
\[
 f=\left(\frac{64s-3}{7}\right)^8+\big(28(t-1/14)\big)^8+(4|v|)^8,\qquad P=\{f<1\},
\]
\[
 W=\Psi_2\big\{-17/512<s<73/512,\quad |t-1/14|<1/49,\quad |v|<1/7\big\}.
\]
The closure of \(P\) lies in \([-4/64,10/64]\times[1/28,3/28]\times\{|v|\le1/4\}\) within the native signed chart, the first slot and the positive hemisphere. Homogeneity about \(p_0\) gives a smooth positive radial boundary with radial derivative nonzero. The corresponding radial function \(R(\omega)\) yields a smooth ball chart by setting the output radius to \(r[(1-\theta(r))a_0+\theta(r)R(\omega)]\) for \(0\le r\le1\), where \(0<a_0<\min R\) and \(\theta\) is smooth nondecreasing, zero near \(0\) and one near \(1\). Its radial derivative is positive and it is linear near the center. On \(\overline W\), the three scaled quantities in \(f\) are bounded by \(7/8,4/7,4/7\) in absolute value, so \(f\le(7/8)^8+2(4/7)^8<1/2\). The marked sector satisfies \(|t-1/14|\le1/56<1/49\), \(|v|\le1/8<1/7\) and \([-1/32,1/8]\subset(-17/512,73/512)\). Hence all sector faces and corners have open margin, including the negative-\(s\) part. The radial segment from \(s=7/64\) to \(s=9/64\) at \((t,v)=(1/14,0)\) also has open margin. [Frozen sector](../../research-plan/PLAN.md#the-first-attachment-and-an-alternative-filling)

For either \(e=J_-\) or \(e=G\) restricted to \(P\), the rescaled contraction on \(P\) is
\[
 e_r(p)=e(p_0)+\frac{e(p_0+r(p-p_0))-e(p_0)}r,\qquad 0<r\le1.
\]
The difference quotient is the integral of \(De(p_0+\ell r(p-p_0))(p-p_0)\) over \(0\le\ell\le1\), giving smooth extension to the affine map with derivative \(De(p_0)\) at \(r=0\). For \(r>0\) the argument contraction stays inside \(P\), and the affine scales and injectivity of \(e\) give an embedding. Join the two affine endpoints in the component of negative determinant. In their polar decompositions, the symmetric positive factors can be interpolated linearly and the orthogonal factors joined via a rotation path for their quotient in \(SO(4)\). Moving the affine origins along a segment and reparametrizing the three path segments with flat endpoints gives a smooth path \(e_\tau\) of embeddings from \(J_-\) to \(G\).

Push its velocity to the target using \(e_\tau^{-1}\), multiplying there by the pullback of a smooth function of \(f\) which is one for \(f\le1/2\) and zero for \(f\ge3/4\). The inverse is smooth in the parameter-time image since the spatial derivative is invertible. The support stays in the image of the compact set \([0,1]\times\{f\le3/4\}\). Extension by zero therefore defines a smooth target vector field \(V_\tau\) with support uniformly bounded in space. Its flow \(h_\tau\) has positive determinant
\[
 \det Dh_\tau(x)=\exp\left(\int_0^\tau (\operatorname{div} V_\ell)(h_\ell(x))\,d\ell\right)
\]
from the linearized flow equation. In \(\{f<1/2\}\) a point \(e_\tau(p)\) follows the full velocity throughout. Uniqueness gives \(H\circ J_-=G\) there for \(H=h_1\). This is equality of smooth maps on an open neighborhood of the entire window closure. For \(\lambda=\iota_{E_x}\beta_1/2\), the pullback coefficient for input index \(i\) is \(\lambda_\alpha(G)\partial_i G^\alpha\) on that neighborhood. The first derivatives of these coefficients coincide because the maps and their derivatives through order two coincide. This checks the normal derivative even at \(s=0\), and all higher derivatives agree as well.

## Connected domain and overlap check

Let \(X\) be the original punctured manifold and \(E^\circ\) its unrounded sphere-face domain with \(b(q)>\delta=1/128\), outside both closed unit tubes, off the south direction and off the puncture. The source foot cuts have the same physical \((q,N)\) on both sides, so the product coordinates identify this open set without a second sheet. On it \(\phi m(t)\) is the smooth north logarithm and is zero just at \(N=e_3\). Thus \(L\) has no zero in \(E^\circ\). The physical product volume gives
\[
 \big(d(G^*\lambda)\big)^2=|L|^{-8}\frac{\phi}{\sin\phi}\,dq_1\wedge dq_2\wedge dA_N
\]
with ratio one at the north direction. The north neighborhood \(U_N\) is the union of the punctured marked chart \(0<\rho<1/4\) and the opening product box neighborhood from E03. Both miss the expanded tube bands by latitude. They include the entire \(r>R\), \(R\ge32\), with literal equality of the primitive to \(\lambda_\infty\). [Native atlas §§3–5](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#4-marked-chart-and-compact-cover) · [Opening replay](RETURN_E03_OPENING_REPLAY_20261201.md)

Take \(U_c=\operatorname{int} C_2\cup\Psi_2(\{-3/16<s<9/64\})\) with all angular values in the signed charts. Its closure is \(C_2\) with the entire exterior collar up to and including \(s=9/64\). Define \(O=E^\circ\cap((X\setminus\overline{U_c})\cup W)\). The specified route in \(O\) begins at the north-box point \(q=0,\ N=(1/8,0,\sqrt{63}/8)\).

1. With \(N\) fixed go to \(q=(0,3)\). The colatitude is less than \(1/4\), below both radius-\(5/4\) tube bands.
2. At \(q=(0,3)\) interpolate colatitude and longitude to \((\phi_2+1/8,\pi/7)\). Every \(|q-c_i(t)|\) is at least one by \(|c_i|\le2\), and the angles stay below the south direction.
3. With those angles fixed go straight to \(q=(-2,0)\). The colatitude is outside both radius-\(5/4\) tube bands since \(1/8>5/64\). The line \(3X-2Y+6=0\) has respective distances \(3/\sqrt{13}\) and \(9/\sqrt{13}\) from the two hole centers \((-1,0)\), \((1,0)\).
4. At \(t=1/14\) the first slot of row two is \(x^{-1}\), and the midpoint of the flat step gives \(c_2(1/14)=L_x(-1/2)=(-2,0)\). At this fixed \(q,t\) decrease colatitude to \(\phi_2+\epsilon(1+7/64)\). The transverse radius for tube two decreases from \(2\) to \(1+7/64\), remaining outside the closed unit tube, and the first tube remains separated by latitude. When the path reaches \(\overline{U_c}\), it has \(7/64\le s\le9/64\) and \(n=e_3\), lying in \(W\).

Along the route \(|q|\le3\) and the minimum distance to the hole boundaries is at least \(3/\sqrt{13}-1/4>1/2\). These margins exceed the \(3\delta\) rounding width. The puncture is avoided by the nonzero starting colatitude and then the positive planar or angular distances. The compact path \(\gamma\subset O\) has positive product-metric distance to the complement of \(O\) under its identification in \(\mathbb R^2\times S^2\). Take the open neighborhood \(V_\gamma\) of radius half that distance. It is connected because each ball is connected and meets the path. Set
\[
 U_e=U_N\cup V_\gamma\cup(W\cap E^\circ),\qquad U=U_e\cup U_c .
\]
The collar portion \(W\cap E^\circ\) is the positive-\(s\) part of the signed window. The source tube latitude and planar clearance put it entirely in the unrounded face outside both closed unit tubes. The path joins it to \(U_N\), and \(U_c\) meets it, making \(U\) connected and open.

In particular \(U_N\cap\overline{U_c}=\varnothing\) and \(V_\gamma\subset O\). Both inclusions give the entire actual open overlap
\[
 U_e\cap U_c=W\cap E^\circ\cap U_c
 =\Psi_2\{0<s<9/64,\ |t-1/14|<1/49,\ |v|<1/7\}.
\]
The signed window extends past the overlap into the cap. There \(G\) denotes the signed expression for comparison. The overlap formula rules out any other exterior/cap identification or corner passage that would impose the old primitive. It also excludes an additional fixed complete exterior tube in the domain of the old primitive. [Source charts and actual transitions](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#5-transition-and-two-form-rules)

## Square, center and flux

Put \(A_c=(H\circ J_-)^*\lambda\) on \(U_c\) and \(A_e=G^*\lambda\) on \(U_e\). The overlap identity gives a single smooth real one-form on \(U\). In actual Cartesian disk coordinates throughout the extended cap the square is
\[
 (dA_c)^2=(\det DH)(J_-)(2+a)^2\,da\wedge db\wedge dA_n .
\]
For \(M=\int_0^1\|\operatorname{div}V_\tau\|_\infty\,d\tau\), this square is at least \(e^{-M}(55/64)^2\) times the stated volume on \(u\le73/64\), including the closure of the collar. At the belt \(\zeta=0\) the formula uses the genuine Cartesian disk map, with \(2+a=2\) and an invertible derivative for every \(n\). The smooth closed sphere \(Q_2=\{0\}\times S^2\) has zero curvature period by exactness. Stokes on the actual cap, with seam orientation \(+dt\wedge dA_n\), gives
\[
 \int_{T_2} A_c\wedge dA_c
  =\int_{C_2} (dA_c)^2
  \ \ge\ e^{-M}\left(\int_{D^2}(2+a)^2\,da\,db\right)(4\pi)
  =17\pi^2e^{-M}>0.
\]
This is the flux of the new complete native trace.

## Comparison and limits

E10's reported signs, window, path and overlap, derivative agreement and Cartesian square and flux all check. Its source hash matches the replay request. The old E04 primitive \(G^*\lambda\) also has a separate positive extension through the restored cradle in \((t,w)\), because the determinant there is proportional to \(\epsilon^3\phi |L|^{-8}\) in oriented volume \(-dt\wedge d^3w\) and stays positive at \(w=0\). The common-collar result then forbids matching that old full positive tensor on the entire native seam, even up to positive homotopy there. The same test applies on a parallel complete cut within the added collar by scaling both signed radial models to that cut radius. E10 explicitly changes the allowed exterior domain. It requires the old signed primitive on the window and puts no matching condition on the rest of the cap collar. The already checked full E04 collar is a distinct construction with a different required trace. The prescribed end and opening box stay fixed. The first cap, side and rounded faces, and exterior outside \(U_e\cup U_c\) remain open obligations for a whole marked filling. [Full old signed collar](RETURN_E04_SECOND_SEAM_20261201.md) · [Common-collar obstruction](RETURN_E06_COMMON_COLLAR_20261201.md)
