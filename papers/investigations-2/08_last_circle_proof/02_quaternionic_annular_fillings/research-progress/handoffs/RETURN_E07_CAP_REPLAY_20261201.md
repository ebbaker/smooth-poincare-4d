# QAF-E07 · Independent replay at the native second cap

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The request designates GPT-6.2 Sol/ultra. The executing Codex helper has no independently exposed serving variant or effort. Baseline **ec84b4dcc674**, native POLE atlas **e50de55e90f5**, B04 **69d0f72c93e2**, CERT handle geometry **b626d8389f39**. This exact replay uses the smooth oriented minus Miller–Schupp puncture, its original north pole and residue, both original ordered framings, and the original second cap. It tests the single end-connected trace and a relative obstruction at its marked cut. [Request](REQUEST_E07_CAP_REPLAY_20261201.md) · [Native atlas](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md) · [B04](../../../../01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md) · [Original handle geometry](../../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md)

## One primitive from the marked end to the complete cut

On the physical exterior sphere face write \(N=(\sin\phi\,m(t),\cos\phi)\), \(m(t)=(\cos2\pi t,\sin2\pi t)\), and \(\theta=2\pi t\). For \(\phi<\pi\) the north logarithm is \(y=L(q,N)=(q,\phi m(t))\). It is smooth at the north direction, where its last two components are the atlas inverse \((\arcsin h/h)(N_1,N_2)\), \(h^2=N_1^2+N_2^2\). Away from the marked pole put \(\rho=|y|\) and \(G=y/\rho^2\). With \(\beta_1=(dx^{12}-dx^{34})/\sqrt2\) and \(\lambda_\infty=\iota_{E_x}\beta_1/2\), the primitive and square are
\[
 A_e=\frac{X\,dY-Y\,dX-\phi^2d\theta}{2\sqrt2\,\rho^4},
 \qquad F_e=G^*\beta_1,\qquad
 F_e^2=\rho^{-8}\frac{\phi}{\sin\phi}\,dX\wedge dY\wedge dA_N .
\]
Here \(dA_N\) is outward sphere area, and \(\phi/\sin\phi\) has value one at the north direction. The primitive uses its smooth pullback expression there. The \(d(\rho^{-2})\) terms cancel in each antisymmetrized pair. For the square the negative raw determinant of inversion cancels \(\beta_1^2=-dx^{1234}\). The ordered planar and sphere factors have the outward-first orientation. The common expression for the north logarithm gives equality of one-forms on the whole overlap with the north-box primitive and hence on the literal prescribed open end via the marked chart. [Atlas §§3–5](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md) · [Opening replay](RETURN_E03_OPENING_REPLAY_20261201.md)

For an explicit open chain, take the interior box point \(q=0,\ \xi=35/128,\ \eta=0\), with \(N\) on longitude zero. Move \(q=(0,Y)\) to \(Y=3\) at this north latitude. The hole-circle clearance is at least \(3/4\) and outer-circle clearance at least \(1\) along this segment. The colatitude is below \(1/3\), so the segment misses both enlarged tube bands. At \(q=(0,3)\) follow longitude zero through the equator to \(\phi_*=\phi_2+\epsilon(1+7/64)\), with \(\phi_2=2\pi/3,\ \epsilon=1/16\). Every enlarged tube has \(|Y|\le1+5/64\), so this second segment is retained. The whole meridian section lies in the open \(N_1>0\) patch, which overlaps the north patch where \(N_3>0\). The formula for \(L\) is geometric on both patches. Return down the planar segment to \(q=0\) at this terminal sphere point. Its colatitude is above the unit second tube and above the first enlarged band. Strict clearance gives a thickened open path. The endpoint is \((s,t,n)=(7/64,0,e_3)\) in the original second signed chart, since \(c_2(0)=0\), and lies in the incoming band \(3/32<s<1/8\). [Slot and tube formulas](../../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md)

On the full signed collar \(u=1+s\), \(w=un\), use
\[
 q=c_2(t)+\epsilon w_{12},\qquad \phi=\phi_2+\epsilon w_3,\qquad
 y=(q,\phi m(t)).
\]
These are the literal exterior transition for \(s>0\). On the cap they define a map using the signed disk coordinates \((u m(t),n)\); on the restored cradle they use its own \((t,w)\). Lifts of \(t\) differ by integers and leave \(m,c_2,dt\) fixed. The sphere patches recover the same geometric \(n\). The latitude stays away from either pole and longitude recovers \(t\) even at repeated planar positions and the stationary slot joins. The flat endpoints of \(H\) make the continued form smooth across those joins. The full signed band is connected, including the planned sector \(3/56\le t\le5/56,\ n_3>0,\ n_1^2+n_2^2\le1/64\). For instance \(t\) can vary from \(0\) to \(1/14\) at \(s=7/64,n=e_3\). [Atlas §§1–2, 5](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md) · [Signed seam request](REQUEST_E04_SECOND_SEAM_20261201.md)

Since \(dy^3\wedge dy^4=2\pi\phi\,d\phi\wedge dt\), the terms from \(c_2'(t)\,dt\) in \(dq\) vanish in the four-fold wedge. The resulting curvature square is
\[
 F_e^2=2\pi\epsilon^3\phi\rho^{-8}(-dt\wedge d^3w)
      =2\pi\epsilon^3\phi u^2\rho^{-8}\,ds\wedge dt\wedge dA_n .
\]
The first volume is positive in the restored cradle, and the second is positive in the common signed collar. In oriented native Cartesian disk coordinates \((a,b)=u m(t)\), the disk Jacobian is \(da\wedge db=2\pi u\,du\wedge dt\). Thus on the whole punctured cap the square has density \(\epsilon^3\phi u\rho^{-8}\) relative to \(da\wedge db\wedge dA_n\). It is strictly positive for \(u>0\). On \(-1/32\le s\le1/8\), \(|q|<17/8,\ 3/2<\phi<9/4,\ u^2>3/4,\ \rho^2<613/64<10\). The signed density exceeds \(27/(4\cdot4096\cdot10^4)>10^{-7}\). The restored cradle has \(\rho\ge\phi>0\) everywhere and keeps the first strictly positive density also at its core circle \(w=0\). This verifies the full overlap of the two collar formulas in the original marking.

## Center sphere in the actual cap

On the punctured native disk the square density is bounded above by \(\epsilon^3u/(\phi_2-\epsilon)^7\), hence tends uniformly to zero. A continuous extension would therefore lose strict positivity at every point of \(\{0\}\times S^2\). The curvature itself is unbounded in every neighborhood of each point of this sphere.

To verify the last statement in Cartesian norm, fix \(n\) and use the orthonormal disk pair \(\partial_u,(2\pi u)^{-1}\partial_t\). Let \(K(t,n)\) be the \(u\to0\) limit of \(F_e(\partial_u,\partial_t)\) in the polar parameter space. On the \(y\)-space the inversion gives
\[
 I^*\beta_1=\rho^{-4}
   \left(\beta_1-2\rho^{-2}y^\flat\wedge\iota_y\beta_1\right).
\]
At any stationary slot join \(c_2=c_2'=0\), the reflection in the third–fourth plane reverses its area. With the \(u\) and \(t\) derivatives of \(L\), this gives \(K(t,n)=\sqrt2\pi\epsilon\,n_3/\phi_2^3\). This is nonzero for \(n_3\ne0\). If \(n_3=0\), let \(z=c_2(t)\), \(p=n_{12}\) and \([p,z']=p_1 z'_2-p_2 z'_1\). Substitution in the same inversion formula gives
\[
 K(t,n)=
 \frac{\epsilon\bigl[(\phi_2^2-|z|^2)[p,z']+4\pi\phi_2^2(z\cdot p)\bigr]}
      {\sqrt2\, (|z|^2+\phi_2^2)^3}.
\]
In this formula the two planar dot-and-wedge terms from the inversion combine using \((z\cdot p)[z,z']-(z\cdot z')[z,p]=|z|^2[p,z']\). The original second row traverses the \(x\)-loop forward and backward. At one of the two loop points \((-2,0)\), \((-1,1)\) the dot product \(z\cdot p\) is nonzero. The forward and backward velocities at that point are opposite by the symmetry of \(H'\), so averaging \(K\) at the two visits leaves the nonzero second term. At least one longitude has \(K(t,n)\ne0\). On that fixed ray the disk evaluation on the orthonormal pair diverges in magnitude like a nonzero multiple of \(u^{-1}\).

This is unboundedness along at least one approach to each center point. For \(n_3=0\), the fixed ray \(t=0\) has bounded curvature: its disk–disk numerator \(F_e(\partial_u,\partial_t)\) is smooth in \(u\) and vanishes at \(u=0\), and every sphere derivative of \(y\) is \(O(u)\). The full tensor therefore need not diverge along every approach. The evidence establishes failure of continuous extension of this specified continuation at every center point.

## Full cut flux and the fixed cutoff

The restored cradle and native cap each have outward direction \(+\partial_s\) at the cut and induced orientation \(dt\wedge dA_n\). Stokes on the restored cradle with the same prescribed primitive gives the exact flux
\[
 \int_{\partial C_2}A_e\wedge dA_e
 =2\pi\epsilon^3\int_{S^1\times D^3}\phi\rho^{-8}(-dt\wedge d^3w)>0 .
\]
For \(t\) of period one this volume integrates to \(4\pi/3\). On the entire restored unit cradle, \(\phi>1,\rho^2<10\) by the same estimates as for the larger collar. The normalized flux is greater than \(8\pi^2/(3\cdot4096\cdot10^4)>1/2{,}000{,}000\). The exact curvature has zero period on every fixed \(s,t\) sphere, and the section at fixed disk angle in the cap is homologous to the belt via a radial segment times \(S^2\). The belt period of any exact cap candidate is zero.

For \(k=2+a\) the frozen cap map is \(J_-((a,b),n)=(kn,-b)\), with \(k\ge1\). Its inverse on the image recovers \(n\) by normalization of the first three entries, \(a\) by their norm minus two, and \(b\) by negating the last entry. The Jacobian in the native orientation is \(-k^2\); the minus sign is from the last output entry with the disk-first orientation. Thus \(F_c^2=k^2da\wedge db\wedge dA_n>0\) for \(A_c=J_-^*\lambda_\infty,\ F_c=dA_c\), including all centers. These are smooth Cartesian formulas.

For \(\chi(s)=H(32s+1)\) with the prescribed constant extensions, put \(F_0=(1-\chi)F_c+\chi F_e\). The trial curvature is \(F_0+\chi'ds\wedge(A_e-A_c)\). Its square is
\[
 (1-\chi)^2F_c^2+2\chi(1-\chi)F_c\wedge F_e+\chi^2F_e^2
  +2\chi'ds\wedge(A_e-A_c)\wedge F_0 .
\]
The square of the cutoff term vanishes because it contains \(ds\). All forms agree under changes of \(t\) lift and of sphere chart and are smooth across the flat step endpoints. At \(s=-1/64,\ t=0,\ n=e_3\), write \(u=63/64,\ k=2+u\), \(\phi=\phi_2+\epsilon u\), and \(p_i=n_i\), \(i=1,2\), in the positive north sphere patch. The differential of \(y\) at that point is \((\epsilon u\,dp_1,\epsilon u\,dp_2,\epsilon ds,\phi\,d\theta)\); the differential of \(J_-\) is \((k\,dp_1,k\,dp_2,ds,-u\,d\theta)\). The inversion reflection acts in the third axis. Consequently both unmixed curvature matrices have only disk–disk and sphere–sphere components at the point. The primitive values are \(-\phi^{-2}d\theta/(2\sqrt2)\) and \(ku\,d\theta/(2\sqrt2)\), respectively, so the cutoff term has no disk–sphere component either. The logistic formula for \(H\) gives \(H'(1/2)=2\), hence \(\chi=1/2\) and \(\chi'=64\). The two surviving coefficients give
\[
 \sqrt2 F=
 \left(\tfrac12(u+\epsilon\phi^{-3})-32(\phi^{-2}+ku)\right)ds\wedge d\theta
 +\tfrac12\bigl(k^2+(\epsilon u)^2\phi^{-4}\bigr)dp_1\wedge dp_2.
\]
The disk coefficient is less than \(-31\) since its first term is less than one and \(ku>1\). The sphere coefficient is positive. Thus the square is negative at the point, and on an open neighborhood, in the positive signed orientation. This failure uses precisely the frozen \(f=0\), chart and cutoff. [Cutoff trial request](REQUEST_E05_FULL_CUTOFF_20261201.md)

## The signed closed comparison

The obstruction uses \(B=S^1\times D^3_w\) in the auxiliary double \(S^1\times S^3=B\cup E_0\), where \(E_0=S^1\times D^3_v\). Use \(-dt\wedge d^3w\) on \(B\) and \(+dt\wedge d^3v\) on \(E_0\). The complementary disk identification has \(w=(1+s)n,\ s\le0\) on \(B\), and \(v=(1-s)n,\ s\ge0\) on \(E_0\). In the common volume \(ds\wedge dt\wedge dA_n\), the two signed collar densities are \((1+s)^2\) on \(B\) and \((1-s)^2\) on \(E_0\). On \(C_2\) the density is \(2\pi(1+s)\). Under the native marked identification \(t,n\) are fixed and the oriented full normal direction \(\partial_s\) matches across the join. The boundary normal is \(+\partial_s\) for \(B\) or \(C_2\) and \(-\partial_s\) for \(E_0\).

Trivialize the tangent bundle of the auxiliary double by an oriented product Lie-group frame. In this frame, the fiber of positive forms \(\mathcal P=\{F:|F^+|>|F^-|\}\) retracts onto \(S^2\) by discarding \(F^-\) and normalizing \(F^+\). A positive form over \(B\) has a nullhomotopic coefficient map because \(B\simeq S^1\) and \(\pi_1(\mathcal P)=0\). This makes the marked full boundary tensor nullhomotopic in the frame of the double. Any homotopic positive full tensor from a putative cap is also nullhomotopic there, so it can be interpolated to a constant on an \(E_0\) collar and continued by that constant. Gluing this continuous positive tensor on \(E_0\) to the one on \(C_2\) uses equality of full tensors and gives a continuous positive tensor on the closed model. Smoothing on a compact manifold preserves positivity by openness. Closedness plays no role.

The signed \(E_0\) and \(C_2\) are exactly the two faces of \(\partial(D^2\times D^3)\), with opposite induced boundary signs at their common corner. One can check the smooth identification with the round \(S^4\) explicitly by setting \(\ell=\pi/4\). On \(E_0\) use \((\cos(\ell|v|)m(t),\sin(\ell|v|)\,v/|v|)\). On the cap use \((\sin(\ell|\zeta|)\,\zeta/|\zeta|,\cos(\ell|\zeta|)n)\). Both give \((\sin(\ell(1+s))m(t),\cos(\ell(1+s))n)\) near the seam, and their center radial coefficients and inverses are smooth and nonzero at their respective vanishing radii. The orientation at the \(E_0\) central circle is the outward-first sphere orientation \(dt\wedge d^3v\).

A nondegenerate positive two-form gives an orientation-compatible almost-complex structure by the polar normalization of its skew endomorphism in any Riemannian metric. On \(S^4\), \(H^2=0\) gives \(c_1=0\) and the Euler number gives \(\langle c_2,[S^4]\rangle=2\). Stable triviality from the normal line in \(\mathbb R^5\) gives \(p_1=0\), contradicting \(p_1=c_1^2-2c_2\). The same obstruction is given by the characteristic-class square requirement \(3\sigma+2\chi=4\) in Hirzebruch–Hopf §4.6, for which the available square is zero. The sources were checked at their stated passages on 1 December 2026. [Milnor–Stasheff, §14.2](https://www.cjhb.site/Files.php/Books/Topology/John%20W.Milnor/Characteristic%20Classes%20by%20Stasheff%20and%20Milnor.pdf#page=164) · [Milnor–Stasheff, Corollary 15.5](https://www.cjhb.site/Files.php/Books/Topology/John%20W.Milnor/Characteristic%20Classes%20by%20Stasheff%20and%20Milnor.pdf#page=183) · [Hirzebruch–Hopf, §4.6, pp. 170–171](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/hirzhopf.pdf)

In the marked splitting write a full boundary tensor \(ds\wedge a+b\), with \(b\) tangential. Positivity is \(a\wedge b>0\) in the \(dt\wedge dA_n\) orientation. For a fixed \(b\), admissible \(a\)'s form a convex half-space. A homotopy of nowhere-zero tangential \(b\)'s lifts to a positive full homotopy using \(a=*_{T}b\) with an oriented metric and straight paths at the endpoints. In particular equality of tangential curvatures suffices for the same obstruction. Equal periods or flux test weaker conditions.

## Comparison and disposition

Reconstructed the maps, determinant, center singularity, cutoff and signed comparison from the original geometry and frozen requests before reading the author returns. Their SHA-256 prefixes checked as **3121b0531d28** (E04), **9d6534e482ad** (E05), and **e70173929f7e** (E06). E04 agrees on the exact route and margin, both center behaviors, and pathwise unboundedness at each native center. The bounded equatorial ray above specifies the limit scope. E05 agrees on the normalized strictly positive flux, exact belt, smooth sign of \(J_-\), and all entries and sign of the frozen cutoff matrix. Its weaker Stokes lower bound also holds. E06 agrees on both signed tangent joins, the auxiliary \(S^4\), the positive homotopy statement, and its tangential form. The separate E06 sample \(A_B=w_1dt+w_2dw_3\) has \(F_B^2=-2dt\wedge d^3w\) and flux \(8\pi/3\) in the indicated normalization. Rescaling the different positive cap control can match that flux and zero belt period without matching the positive boundary homotopy class. No material discrepancy was found. [E04](RETURN_E04_SECOND_SEAM_20261201.md) · [E05](RETURN_E05_FULL_CUTOFF_20261201.md) · [E06](RETURN_E06_COMMON_COLLAR_20261201.md)

The common inputs are the signed native collar, original framings and slot paths, end residue and radial primitive. For this trace, the explicit restored cradle extension triggers the signed comparison and forbids every positive native cap extension with the same positive boundary homotopy class, even when the cap field is neither required closed nor exact. A change inside the fixed cut, or a change of exterior connected to the original by a positive deformation on the full marked seam, preserves the obstruction. A different exterior could still agree at the distant marked end. To escape this obstruction its full trace at the native second seam must leave the cradle-extendible class. The actual compact exterior contains the two marked attachments and rounded faces. The auxiliary closed comparison and the fixed-trace obstruction supply no classification of traces reachable from the distant end through that exterior.
