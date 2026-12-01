# Signed action on the transported and folded disk face

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. E51 author calculation on the frozen B17 input at base `7c644bae2097` (packet SHA-256 prefix `feaa456f0605`). The packet requests Sol 6.2/ultra. Actual serving model and effort are unavailable. This calculation uses the marked embedding in the packet on an open neighborhood of the track. E50 owns the global extension, protected marks and full zero enclosure. E52 owns the separate reconstruction. [Frozen request](../research-progress/handoffs/DLP_R26_SECOND_FACE_20261201.md) · [B13 actions](DLP_R13_DRIVEN_FACE_ACTION_20261201.md) · [B15 moving wall](DLP_R15_MATERIAL_DISK_ACTION_20261201.md)

The transport increases each specified one-turn circulation by \(p_*\ell/8+\pi\delta^2\). The full returning section still carries an invariant probability of strictly negative physical mean. The annular circles and the three displaced core circles also have strictly negative circulations on the changed boundary.

## Transported trace and physical clock

Work on the oriented Riemannian puncture of the fixed B13 preparation with its real exact form \(\Omega\), original metric and outward boundary orientation. Set \(a=P/\ell>0\), \(b=1/4\), \(\mu=p_*/4\), and use the same admissible resonant thickness and extending frame as B13. Write \(dA=du_1\wedge du_2\), \(J(u_1,u_2)=(-u_2,u_1)\), and \(\lambda(u)=\det(u,du)/2\). The material disk has radius \(R=\delta/2=2b\delta\). Its old graph and the new embedding are
\[
  F(s,u)=p_*-\frac{\mu}{\delta^2}|u|^2+\delta^4 H(Y),\qquad
  Y=\frac{R_{-\omega s}u}{b\delta},\qquad \omega=-2\mu/\delta^2,
\]
\[
  E(s,u)=(t,L,v),\qquad L=F(s,u)+g(s)-\det(q'(s),u),\qquad
  v=u+q(s),\qquad t=s+B(L).
\]
Here \(g=p_*h\), \(q\) is the frozen transverse path, and the downstairs identifications are \((s+\ell,u)\sim(s,-u)\), \((t+\ell,L,v)\sim(t,L,-v)\). The anti-periodicity of \(q\) and periodicity of \(g\) give equivariance, including the derivatives. Flatness at the seams makes the track equal the original one in neighborhoods of both ends of a material turn, since \(B\) vanishes at the original heights. The ambient Jacobian of the two prescribed maps is one. The full pullback on the track is
\[
 E^*\Omega= E^*(dt\wedge dL+dv_1\wedge dv_2)
         =ds\wedge d_uF+dA.                                             \tag{1}
\]
The \(ds\wedge d_u\det(q',u)\) in \(dv_1\wedge dv_2\) cancels the term in \(ds\wedge dL\), and \(B'(L)dL\wedge dL=0\). Thus \(X=\partial_s+J\nabla_uF\) spans the material characteristic line on the whole disk torus. This argument uses the explicit local ambient map where the cutoffs equal one. The ambient isotopy used for the global marking may change the trace elsewhere.

For the density use the B13 metric in the physical coordinates \((t,L,V_1,V_2)\), where \(v=(V_1,V_2)\). Write \(\rho_{\mathrm{ax}}^2=x_1^2+x_2^2\), \(Q=\rho_{\mathrm{ax}}^2+4z_{\mathrm{ax}}^2\) at \(E(s,u)\). The metric is \(dt^2+dL^2/Q+\rho_{\mathrm{ax}}^2dV_1^2+dV_2^2/(\rho_{\mathrm{ax}}^2 Q)\). The physical defining function is locally \(\Psi(t,L,v)=L-L(s,u)\), with \(s=t-B(L)\), \(u=v-q(s)\) in its second term. Its negative side is the inside because \(\Psi\) pulls back to the initial height minus \(F\) under the ambient isotopy. Setting \(M=L_s-\nabla_uL\cdot q'\), the conormal and density are
\[
 d\Psi=(1+B'M)dL-M\,dt-L_{u_1}\,dV_1-L_{u_2}\,dV_2,
\]
\[
 D_B=\frac{|d\Psi|_{g_{\rm phys}}}{Q}
 =\frac{\sqrt{M^2+Q(1+B'M)^2+L_{u_1}^2/\rho_{\mathrm{ax}}^2+
                              \rho_{\mathrm{ax}}^2Q L_{u_2}^2}}{Q}>0.  \tag{2}
\]
Indeed the ambient density is \(Q^{-1}|dt\,dL\,dV_1\,dV_2|\) and the transverse pushforward of the initial increasing-height vector has \(d\Psi=1\). Contracting with the outward unit normal yields \(E^*\nu=-D_B\,ds\wedge dA\). The physical characteristic is \(K=-E_*X/D_B\). Its elapsed positive time is \(D_B|ds|\) in the direction of decreasing \(s\). All quantities in (2) are on the actual new embedding. [Original metric and orientation](DLP_R13_DRIVEN_FACE_ACTION_20261201.md#oriented-characteristics-and-the-old-leaves)

Along the specified middle critical trajectory, \(F\) is constant and \(q'=q''=0\) near \(s_0=7\ell/16\), so \(XL=g'\) there. Consequently \(Xt=1+B'(L)XL=-1\) at \(s_0\), and \(Xt=1\) near the seams. At \(s_0\), \(M=g'\) as well, since \(F_s=0\) at that critical point and \(q'=0\). Thus the projection Jacobian \(1+B'M\) also changes sign along this trajectory. On each monotone projected segment with \(Xt\ne0\), the elapsed time is \(D_B|dt|/|1+B'XL|\). Formula (2) in the material parameter covers the entire pass, including turning points of the projected coordinate.

## Signed rates and both traversals

Use the chart primitive \(\alpha_{\mathrm{ch}}=(a-L)dt+\lambda(v)\), in the original physical primitive class by its longitude period. Define \(C'(x)=(a-x)B'(x)\) and normalize \(C=0\) below the shear support. A direct pullback gives
\[
 E^*\alpha_{\mathrm{ch}}
 = (a-F)\,ds+\lambda(u)
    +\left(-g+\tfrac12\det(q,q')\right)ds+d\Phi,
 \qquad \Phi=\tfrac12\det(q,u)+C(L).                                  \tag{3}
\]
For example, \(\lambda(u+q)-\lambda(u)=\tfrac12d\det(q,u)-\det(q',u)ds+
\tfrac12\det(q,q')ds\). This records both the translation endpoint and the shear endpoint. The term along \(ds\) is closed but has a nonzero period on the material torus. For every primitive \(\beta\) of the full new boundary trace, its pullback differs from (3) by \(df\) for a smooth function on the torus. In fact the physical primitive agrees with \(\alpha_{\mathrm{ch}}\) up to an exact term on the chart, and every boundary primitive differs from the physical primitive by an exact term on the marked three-sphere. Thus, with \(N=F-a-u\cdot\nabla_uF/2\),
\[
  D_B\,E^*\big(\beta(K)\big)=N+g-\tfrac12\det(q,q')-X(\Phi+f).     \tag{4}
\]
In particular on any descending material leg \(s_+\to s_-\) with trajectory \(u(s)\),
\[
 \begin{split}
  T_{+,-}&=\int_{s_-}^{s_+}D_B(s,u(s))\,ds,\\
  A_{+,-}&=\int_{s_-}^{s_+}\big(N+g-\tfrac12\det(q,q')\big)(s,u(s))\,ds
   +(\Phi+f)(s_-,u(s_-))-(\Phi+f)(s_+,u(s_+)).
 \end{split}                                                           \tag{5}
\]
This includes a leg chosen as any monotone branch of the projected coordinate. Terms at successive leg endpoints cancel. The transverse path has
\[
 \det(q,q')=\delta^2(\cos\theta-1)\theta',\qquad
 \int_0^\ell\det(q,q')\,ds=-2\pi\delta^2.                             \tag{6}
\]
The lift with increasing \(s\) traces a clockwise circle of signed area \(-\pi\delta^2\). Each semicircle contributes \(+\pi\delta^2/2\) to the physical circulation, with the coefficient \(-1/2\) in (4) converting the determinant integral to positively oriented swept area. The step symmetry and the reflected descent give \(\int_0^{\ell/2}g\,ds=\int_{\ell/2}^\ell g\,ds=p_*\ell/16\). The two material traversals are the outward pass \(\ell\to\ell/2\) and the return \(\ell/2\to0\). On each, (5) gives the original numerator integral on that interval, plus \(p_*\ell/16+\pi\delta^2/2\), plus the respective endpoints. In the chart gauge write \(u_m=u(\ell/2)\). The endpoints from \(\Phi\) contribute \(+\delta u_{m,2}+C(L(\ell/2,u_m))\) on the outward pass and its negative on the return, as \(q(\ell/2)=(2\delta,0)\) and \(\Phi=0\) at the seams.

## Moving wall and full-section probability

In physical transverse coordinates the material section has footprint \(D_s=q(s)+D_R\), where \(D_R=\{|u|\le R\}\). Its physical two-form area is \(A=\pi R^2\) at every \(s\), including where \(t\) varies along the section: on fixed \(s\), \(dt=B'(L)dL\) and \(dv=du\). The old and new footprints are disjoint for \(|q|>2R=\delta\), equivalently \(\pi/3<\theta<5\pi/3\) during the specified turn. At the plateau the displacement is \(2\delta=4R\). The section returns to the old footprint at the seam and the end disks agree by the deck. At \(s=\ell/2\), \(g=p_*\), \(q'=0\) and \(F\ge15p_*/16-\delta^4\|H\|_\infty\ge11p_*/16\) on \(D_R\), so the whole section is above \(3p_*/2\). This holds on an open interval about this slice. The shear keeps the height unchanged.

For the normalized frozen rising step \(S:[0,1]\to[0,1]\), the last and first contacts with the original footprint, in increasing material order, occur at
\[
 s_e=(2+S^{-1}(1/3))\ell/8,\qquad s_r=(5+S^{-1}(2/3))\ell/8.
\]
In increasing material order, \(s_e\) marks full section exit and \(s_r\) marks first recontact. The section agrees fully with the old footprint from \(s=6\ell/8\) through the seam. In physical order the corresponding event times from the \(s=\ell\) seam are \(\tau_r=\int_{s_r}^{\ell}D_B(s,u(s))\,ds\) and \(\tau_e=\int_{s_e}^{\ell}D_B(s,u(s))\,ds\), with \(\tau_r<\tau_e\). Along this launch, \(\int_{s_e}^{s_r} D_B\,ds\) measures the guaranteed interval when the entire section is disjoint from the old footprint. The individual trajectory may spend additional time outside the old footprint. The footprint crossing contribution to the action on this middle leg is measured by (5) with \((s_+,s_-)=(s_r,s_e)\). This gives
\[
 \int_{s_e}^{s_r} N\,ds + p_*\ell/8+\delta^2(2\pi/3+\sqrt3/2)
                   +(\Phi+f)(s_e,u(s_e))-(\Phi+f)(s_r,u(s_r)).
\]
Here the \(\Phi\) endpoints are \(\delta u_2/4-\sqrt3\delta u_1/4+C(L)\) at \(s_e\) and \(\delta u_2/4+\sqrt3\delta u_1/4+C(L)\) at \(s_r\), each evaluated at its own point. The two complementary legs each contain a determinant gain \(\delta^2(\pi/6-\sqrt3/4)\), zero scalar gain, and the endpoint term from (5). For individual footprint crossings one uses the roots of \(|u(s)+q(s)|=R\) in the same formula.

For a constant-\(Y\) circle of (9), write \(F_Y=p_*-\mu b^2|Y|^2+\delta^4H(Y)\) and \(k_Y=3/2-F_Y/p_*\). Its two crossings of \(L=3p_*/2\) occur at \((3+S^{-1}(k_Y))\ell/8\) and \((5-S^{-1}(k_Y))\ell/8\), followed in reverse order by the physical flow. Here \(0<k_Y<1\). For sufficiently small fixed resonant thickness, \(R\delta\|\theta'\|_\infty<p_*/4\) ensures that both translation intervals remain below this height. Applying (5) with the two height-crossing parameters then uses the actual elapsed time and endpoint values for the high portion as well.

At the wall \(|u|=R\), \(H\) vanishes with its derivatives, and \(Xu=\omega Ju\). Hence \(Xv=q'+\omega Ju\) has outward normal component \(q'\cdot n\), \(n=u/R\), precisely the motion of the wall at increasing material \(s\). The wall is characteristic-invariant after the shear as well by (1). For an explicit comparison with the B15 moving-wall integral before the shear, use the physical graph over \((s,v)\), with height \(\widetilde F(s,v)=F(s,u)+g-\det(q',u)\). Its section average is \(\fint_{D_R}F+g\). On the wall, put \(F_b=p_*-\mu R^2/\delta^2\). The normalized radial integral is
\[
 \frac1{2A}\oint_{\partial D_s}\widetilde F\,v\cdot n\,d\sigma
       = F_b+g+\tfrac12\det(q,q').                                  \tag{7}
\]
To see the cross term, write \(v\cdot n=R+q\cdot n\) and integrate \(-R(Jq')\cdot n\,(q\cdot n)\) on the circle. Since \(\int n_i n_j\,d\sigma=\pi R\delta_{ij}\), its contribution is \(-A(Jq')\cdot q=A\det(q,q')\). Substitution in the moving-disk divergence formula gives the shift \(g-\det(q,q')/2\) in the instantaneous averaged numerator. The physical shear term is exact by (3), so the integrated numerator survives the fold. Its denominator is now the folded embedding's density. [Moving-wall formula](DLP_R15_MATERIAL_DISK_ACTION_20261201.md#flux-on-a-moving-disk)

Let \(\langle\cdot\rangle_R\) be the material average over the disk and a length-\(\ell\) interval. Since \(X\) preserves \(|ds\,dA|\) and is tangent to the wall, the pushforward of
\[
 dm_B=\frac{D_B|ds\,dA|}{\ell A\langle D_B\rangle_R}
\]
is a \(K\)-invariant probability on the entire changed solid torus. The integral of \(X(\Phi+f)\) in (4) is zero by invariance of material volume, or by the divergence theorem using the returning seams and tangent wall. On \(|Y|\le2\), the old average of \(H\) is \(J_\zeta/4\), with
\[
 J_\zeta=\int_1^{9/4}\zeta(r)(1-r)(1-3r)\,dr,\qquad 0<J_\zeta<225/64.
\]
The odd term cancels and the core radial integral over \(0\le r\le1\) is zero. The taper vanishes on the wall. Sectional planar divergence gives \(\langle N\rangle_R=p_*-a+\delta^4 J_\zeta/2\). For every boundary primitive the exact physical mean is therefore
\[
 \int\beta(K)\,dm_B
   =\frac{9p_*/8-a+\pi\delta^2/\ell+\delta^4 J_\zeta/2}
          {\langle D_B\rangle_R}<0.                                 \tag{8}
\]
In (8), \(\pi\delta^2/\ell=2\mu/(2N_0+1)\le p_*/2\), \(\delta^4\le p_*/64\), and \(p_*\le a/128\). These bounds put the numerator below \(2p_*-a\le-63a/64\). The same calculation on the inner invariant disk \(|Y|\le1\) deletes the taper term and uses its own average of \(D_B\). [Old disk and taper moments](DLP_R13_DRIVEN_FACE_ACTION_20261201.md#an-invariant-area-measure-in-the-physical-clock)

## Closed circles and the fixed-boundary consequence

The material annulus \(3/2\le|Y|\le2\) and the three critical points \(Y_i\) of the B13 drive give constant-\(Y\) trajectories under (1). They close simply after one turn by \(R_{\omega\ell}=-I\) and the deck, and their images are simple since the marking is an ambient diffeomorphism. A lift is \(u(s)=b\delta R_{\omega s}Y\), with \(Y\) the annular label or \(Y_i\). Put \(c=0\) on the annulus and \(c=\delta^4H(Y_i)\) at a core point. Then \(N=p_*-a+c\) along the orbit. Both leg times are given by (5), and each chart-gauge leg circulation is \(\ell(p_*-a+c)/2+p_*\ell/16+\pi\delta^2/2\) plus the endpoint there. The complete physical period and circulation are
\[
 T_Y=\int_0^\ell D_B(s,b\delta R_{\omega s}Y)\,ds,\qquad
 A_Y=\ell(9p_*/8-a+c)+\pi\delta^2.                                   \tag{9}
\]
In the core \(|c|\le p_*/4\), giving \(A_Y/\ell\le15p_*/8-a<0\) in both cases. Each normalized periodic time measure has mean \(A_Y/T_Y<0\). These are transported characteristic circles on the new face. Their original chart trajectories have moved through the exit and the return.

Suspending area on the annulus with physical density \(D_B\) gives the invariant mean \((9p_*/8-a+\pi\delta^2/\ell)/\langle D_B\rangle_{\mathrm{ann}}<0\). The noncircular B15 disk also transports its returning wall by (1). Its old coordinate-averaged numerator had upper bound \(p_*-a+5\delta^4/3\), and the transport adds \(p_*/8+\pi\delta^2/\ell\). The resulting bound is negative, with the new physical time given by (2). [B15 noncircular measurement](DLP_R15_MATERIAL_DISK_ACTION_20261201.md#a-noncircular-wall-on-the-measured-face)

For each common physical horizon \(T>0\), invariance of \(m_B\) gives
\[
 \min_{x\in E((\mathbb R\times D_R)/\!\sim)}\frac1T
       \int_0^T\beta(K)(\varphi_\tau x)\,d\tau
 \ \le\ \int\beta(K)\,dm_B<0.
\]
The launch can depend on \(T\) and the primitive. The least invariant mean of the full boundary is bounded above by (8), so every degree bound \(m_N\) in Appendix E is strictly negative on this marked ball. The exact quaternionic representation is applicable on the supplied smooth ball and every real gauge integrates to the same mean on this probability. A transfer certificate preserving a positive whole-boundary margin from the translated Gerig control is impossible on this target. The conclusion is for this changed B13 ball with its prescribed physical boundary trace. The native enclosure and the result on other enclosing boundaries are separate questions. [Appendix E, fixed-ball representation and finite-degree action criterion](../manuscript/quaternionic_boundary_potentials.tex)
