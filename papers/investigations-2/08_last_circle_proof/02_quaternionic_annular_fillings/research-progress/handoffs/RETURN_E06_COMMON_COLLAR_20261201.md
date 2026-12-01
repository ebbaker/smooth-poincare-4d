# QAF-E06 · A positive trace cannot extend over both marked fillings

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E06, request rev. 1, baseline **ec84b4dcc674**. The request designates GPT-6.2 Sol/ultra. Exact serving variant and effort are unavailable. Scope is a proof for the fixed signed product marking, with an exact local control, pending lead integration. [Request](REQUEST_E06_COMMON_COLLAR_20261201.md) · [Native signed atlas, §§1–2](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md) · [Native closing](../../../01_named_spheres_and_variants/notes/LCP_NATIVE_INTAKE_20261129.md)

## Claim

Let \(T=S^1\times S^2\), with \(t\in\mathbb R/\mathbb Z\) and \(n\in S^2\). Put \(m(t)=(\cos 2\pi t,\sin 2\pi t)\) and let \(dA\) be the outward unit-sphere area form. Use the respective inside collars \((t,(1+s)n)\) in the restored cradle \(B=S^1\times D^3\) and \(((1+s)m(t),n)\) in the cap \(C=D^2\times S^2\), for \(s\le0\). The common exterior is on \(s\ge0\). A full boundary tensor means a section of \(\Lambda^2(\mathbb R\partial_s\oplus TT)^*\), with positivity measured against \(ds\wedge dt\wedge dA\).

If a smooth two-form of positive square on all of \(B\) induces a full boundary tensor \(f_B\), no smooth two-form of positive square on all of \(C\) can induce a full boundary tensor homotopic to \(f_B\) through positive full boundary tensors in this marking. This includes equal full signed germs and allows continuous homotopies. Positivity alone gives the obstruction, so it also applies to closed and exact extensions.

## Signed model and homotopy

Double the three-ball with the identity on the sphere, giving \(S^3=D^3_w\cup D^3_v\). Take the model \(S^1\times S^3=B\cup E_0\) with \(E_0=S^1\times D^3_v\). Orient its two pieces using \(-dt\wedge dw_1\wedge dw_2\wedge dw_3\) on \(B\) and \(+dt\wedge dv_1\wedge dv_2\wedge dv_3\) on \(E_0\). The cap has usual Cartesian disk orientation followed by outward sphere orientation. In the identification with \(T\), the three collar volume forms are

| Piece | Radial variable | Oriented volume in the signed collar |
| --- | --- | --- |
| \(B\) | \(w=(1+s)n\), \(s\le0\) | \((1+s)^2ds\wedge dt\wedge dA\) |
| \(E_0\) | \(v=(1-s)n\), \(s\ge0\) | \((1-s)^2ds\wedge dt\wedge dA\) |
| \(C\) | \(\zeta=(1+s)m(t)\), \(s\le0\) | \(2\pi(1+s)ds\wedge dt\wedge dA\) |

The outward normal direction of each inside is \(+\partial_s\), while that of \(E_0\) is \(-\partial_s\). Thus each join has opposite induced boundary orientations \(+dt\wedge dA\) and \(-dt\wedge dA\). The full tangent identification at either join sends the signed \(\partial_s\) on the inside to the signed \(\partial_s\) on the exterior and fixes \(TT\). On the native exterior, the signed atlas uses \(\Phi_i(t,(1+s)n)\) and has the same orientation and normal signs. [Native signed atlas, §2](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#2-cartesian-caps-and-signed-seams)

Fix an oriented global frame of \(T(S^1\times S^3)\), using the product Lie group and choosing the frame orientation as above. Express the forms as maps to the cone \(\mathcal P=\{q\in\Lambda^2(\mathbb R^4)^*:q\wedge q>0\}\). For the oriented Euclidean metric of this frame, positivity is \(|q^+|>|q^-|\). Shrinking \(q^-\) to zero and then normalizing \(q^+\) gives a deformation retraction to the unit \(S^2\subset\Lambda^+\). The map of \(B\) to \(\mathcal P\) given by its positive extension is nullhomotopic since \(B\) retracts to \(S^1\) and \(\pi_1(\mathcal P)=0\). Its boundary map is therefore nullhomotopic in the same frame. The signed tangent identification carries the hypothesized cap homotopy into this frame, so the transported cap tensor \(f_C\) also has a nullhomotopic boundary map.

Use that nullhomotopy on an inward collar of \(E_0\), from the map \(f_C\) at \(s=0\) to a constant in the global frame at an inner slice. Extend by that constant on the rest of \(E_0\). This gives a continuous positive two-form on \(E_0\) whose full boundary value agrees with the cap's under the signed tangent identification. Gluing it to the cap gives a continuous positive two-form on the closed comparison \(E_0\cup C\). A continuous tensor suffices for the obstruction. It can also be uniformly smoothed on the compact comparison while preserving the open positivity condition.

## Closed comparison

The glued model is the smoothed boundary of \(D^2\times D^3\). For an explicit smooth identification with the unit sphere in \(\mathbb R^2\times\mathbb R^3\), set \(k=\pi/4\) and use the maps
\[
\begin{aligned}
 E_0\ni(t,v)&\longmapsto
 \left(\cos(k|v|)m(t),\,\frac{\sin(k|v|)}{|v|}v\right),\\
 C\ni(\zeta,n)&\longmapsto
 \left(\frac{\sin(k|\zeta|)}{|\zeta|}\zeta,\,\cos(k|\zeta|)n\right).
\end{aligned}
\]
Their images are the two regions of \(S^4\) separated by \(|q|=|z|=1/\sqrt2\) in ambient coordinates \((q,z)\). Both formulas equal \((\sin(k(1+s))m(t),\cos(k(1+s))n)\) on their portions of the signed seam. They are smooth with smooth inverses at the centers by the even radial coefficients, with nonzero linear radial term, and the common seam expression has full rank. The orientations agree with the outward-first sphere orientation, as can be checked at the center of the \(E_0\) disk, where the outward normal is \((m(t),0)\) and the positive order is \((dt,dv_1,dv_2,dv_3)\).

A positive two-form on an oriented four-manifold gives a compatible almost-complex structure. For example, write \(F(u,v)=g(Au,v)\) with \(g\) any Riemannian metric. Then \(J=A(-A^2)^{-1/2}\) is continuous for continuous \(F\), has \(J^2=-I\), and gives the orientation of \(F^2\). On \(S^4\), the complex tangent bundle would satisfy \(c_1=0\) since \(H^2(S^4;\mathbb Z)=0\), and \(\langle c_2,[S^4]\rangle=\langle e(TS^4),[S^4]\rangle=2\). The radial normal identifies \(TS^4\oplus\mathbb R\) with the trivial ambient bundle, so \(p_1(TS^4)=0\). But \(p_1=c_1^2-2c_2\) would give \(\langle p_1,[S^4]\rangle=-4\). This proves the claim. As a check, Hirzebruch–Hopf §4.6 for a closed oriented smooth four-manifold requires the square of an integral characteristic class modulo torsion to evaluate to \(3\sigma+2\chi=4\) on this comparison. Its only degree-two class is zero. [Milnor–Stasheff, §§14.2 and 15, Corollary 15.5](https://www.cjhb.site/Files.php/Books/Topology/John%20W.Milnor/Characteristic%20Classes%20by%20Stasheff%20and%20Milnor.pdf#page=183) · [Hirzebruch–Hopf, Math. Ann. 136 (1958), §4.6, pp. 170–171](https://hirzebruch.mpim-bonn.mpg.de/id/eprint/161/1/20_Felder%20von%20Fl%C3%A4chenelementen.pdf#page=15)

## Tangential restrictions

Write a full tensor along \(T\) as \(F=ds\wedge a+b\), where \(b\) is its tangential restriction. Its square is \(2ds\wedge a\wedge b\), so positivity forces \(b\) nowhere zero. For fixed \(b\) the admissible \(a\)'s form a convex open half-space at every point. Equal tangential two-forms therefore give a straight-line homotopy of positive full tensors. More generally, a homotopy \(b_u\) of tangential two-forms that stays nowhere zero lifts by choosing \(a_u=*_T b_u\) for any metric on \(T\) oriented by \(dt\wedge dA\), and adjoining the straight-line homotopies at the endpoints. The obstruction thus applies under equality of tangential curvature, or under such a nowhere-zero tangential homotopy. Equality of periods or flux supplies neither condition.

## Scalar tests and scope

The scalar conditions can all pass on a trace that is forbidden. On \(B\) take
\[
 A_B=w_1\,dt+w_2\,dw_3,\qquad
 F_B=dA_B=-dt\wedge dw_1+dw_2\wedge dw_3,\qquad
 F_B^2=-2\,dt\wedge dw_1\wedge dw_2\wedge dw_3.
\]
This is positive on \(B\). Its expression under \(w=(1+s)n\) gives a positive exact germ on the full signed band, including on a cap-side collar. The period on \(\{t_0\}\times S^2\) is zero by exactness. That seam sphere represents the cap belt class if an extension exists. The flux using the induced orientation of \(\partial C\), which agrees with that of \(\partial B\), is
\[
 \int_T A_B\wedge dA_B=\int_B F_B^2=\frac{8\pi}{3}>0.
\]
Thus even whole-collar positivity together with these two scalar tests is insufficient for positive extension over the whole cap.

Positive exact cap fillings do exist for other traces. The plan's embedding \(J((a,b),n)=((2+a)n,b)\) into \(\mathbb R^3_z\times\mathbb R_b\) has pullback volume \((2+a)^2 da\wedge db\wedge dA\). Pulling back the constant form \(dz_1\wedge dz_2+dz_3\wedge db\) gives a smooth positive exact two-form \(F_C\) over all of \(C\). Its belt period is zero, and its boundary flux is \(I_C=\int_C F_C^2>0\). Scaling its primitive and curvature by \(\sqrt{(8\pi/3)/I_C}\) matches the flux of \(A_B\) while preserving the zero period. The two traces still belong to different tangential and full positive homotopy classes by the obstruction.

The criterion applies at either native seam if its trace is shown to belong to a cradle-extendible class. Equivalently for continuous positive tensors, test the nullhomotopy of the map into \(\mathcal P\) in the model frame. Necessity was proved above, and sufficiency follows by using the nullhomotopy on a collar inside \(B\) and extending by a constant frame coefficient. The actual closed native specimen uses the exterior of both original tubes in the rounded \(\partial(F\times D^3)\), the two original attaching maps and both caps. The identification with \(S^4\) uses the auxiliary exterior \(E_0\). Application to the native program requires an actual end-connected trace and a separate argument to cover all admissible fillings of the puncture. [Native closing and inverse](../../../01_named_spheres_and_variants/notes/LCP_NATIVE_INTAKE_20261129.md)
