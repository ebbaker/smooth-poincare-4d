# Returning section measures after the narrow annular height change

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. E57 is a bounded analytical calculation on one fixed R28 graph at base `7c644bae2097`. The requested helper setting is Sol 6.2/ultra. Actual serving model and effort are unavailable. The frozen R28 request has SHA-256 prefix `7f694ea04f68`. The working R26 folded disk and action notes have prefixes `2f598ced7a5a` and `451bf2fc03dc`, and the B15 note has prefix `f221513640d5`. The calculation uses the R28 embedding on a neighborhood of the tracked section. [R28 request](../research-progress/handoffs/DLP_R28_ANNULAR_TWIST_20261201.md) · [R26 geometry](DLP_B17_FOLDED_DISK_20261201.md) · [R26 physical action](DLP_B17_SECOND_FACE_ACTION_20261201.md) · [B15 moving wall](DLP_R15_MATERIAL_DISK_ACTION_20261201.md)

The mean on the full section has the same strictly negative numerator as in R26 and uses the new physical clock. The entire noncircular B15 suspension retains its R26 embedding and clock. Each radial cutoff transition contains at least two radii whose circles give simple strictly negative physical returns after one turn. The disks about the center of the height change have strictly negative physical means, including the disk bounded by the positive marked circle.

## Physical graph, area and both legs

Use the original oriented Riemannian puncture, real exact form \(\Omega\), fixed metric, outward orientation and positive longitude period \(P=\ell a\). Write \([x,y]=\det(x,y)\), \(J(x_1,x_2)=(-x_2,x_1)\), \(dA=du_1\wedge du_2\), and \(\lambda(u)=[u,du]/2\). The physical chart has \(\Omega=dt\wedge dL+dv_1\wedge dv_2\) and chart primitive \((a-L)dt+\lambda(v)\) in the physical primitive class. The increasing material parameter is \(s\). For \(b=1/4\), \(\mu=p_*/4\), and the frozen \(\omega=-2\mu/\delta^2\), put \(y=R_{-\omega s}u\) and \(I=|y-d|^2/2\), with \(h=\delta/64\), \(d=27\delta e_1/64\), \(I_0=h^2/2\). The changed graph and its physical transport are
\[
 F_k=p_*-\mu |u|^2/\delta^2+\delta^4H(y/(b\delta))+k(I),\quad
 L_k=F_k+g(s)-[q'(s),u],\quad v=u+q(s),\quad t=s+B(L_k).
\]
Here \(q,g,B\) are the unchanged R26 translation, height pulse and base shear. Use \(E_k\) for this embedding and use subscript \(0\) for R26 without \(k\). The R28 support lies in \(B(d,2h)\), since \(|y-d|\le h\sqrt{1+w/I_0}\le h\sqrt{5/4}<2h\). The whole disk \(\overline B(d,2h)\) lies in \(25\delta/64\le |y|\le29\delta/64\), strictly inside the undriven R26 annulus \(3\delta/8\le |y|\le\delta/2\). The bound \(|k|\le\nu w\le p_*/128\) holds throughout the face. The resonant deck \(u(s+\ell)=-u(s)\) makes \(y\) a periodic section coordinate. [Frozen support and resonance](../research-progress/handoffs/DLP_R28_ANNULAR_TWIST_20261201.md) · [Undriven annulus](DLP_B17_SECOND_FACE_ACTION_20261201.md#closed-circles-and-the-fixed-boundary-consequence)

The shear term drops out of \(dt\wedge dL_k\). The mixed term in \(dv_1\wedge dv_2\) cancels \(-ds\wedge d_u[q',u]\). Thus
\[
 E_k^*\Omega=ds\wedge d_uF_k+dA,\qquad X_k=\partial_s+J\nabla_uF_k.
\]
Every fixed \(s\) has section area \(dA\) even where the physical \(t\) varies on the section. The full material disk \(D_R=\{|u|\le R\}\), \(R=\delta/2\), still has tangential velocity \(\omega Ju\) at its wall. In the translated plane the wall has normal speed \(q'\cdot n\) at increasing \(s\), where \(n=u/R\). The transported full area stays \(A=\pi R^2\) and the returning ends match by the deck. The full area \(A\) leaves the old transverse footprint on the outward traversal and reenters it on the return. The full footprint is still \(q(s)+D_R\), and the overlap with \(D_R\) is entirely determined by \(|q(s)|\). The physical heights on the twisted part of the disk have changed. By the R26 bounds the full disk still lies above \(3p_*/2\) at the high section \(s=\ell/2\), since there \(L_k\ge(15/16-1/32+1-1/128)p_*\). The original middle core orbit exhibiting a reversal of \(t\) is disjoint from the modification. [Original full area crossing](DLP_B17_FOLDED_DISK_20261201.md#area-and-signed-action-at-the-actual-crossings)

The outward volume pulls back to \(-D_k\,ds\wedge dA\). Set \(M_k=(L_k)_s-\nabla_uL_k\cdot q'\) and evaluate \(Q,\rho_{\rm ax}\) of the R26 metric on \(E_k\). The actual density is
\[
 D_k=\frac{\sqrt{M_k^2+Q(1+B'(L_k)M_k)^2+
 (L_k)_{u_1}^2/\rho_{\rm ax}^2+\rho_{\rm ax}^2Q(L_k)_{u_2}^2}}{Q}>0,
 \qquad K=-E_{k*}X_k/D_k.                                      \tag{1}
\]
For the local defining function \(L-L_k(t-B(L),v-q(t-B(L)))\), its differential is \((1+B'M_k)dL-M_kdt-\nabla_uL_k\cdot dv\). Its negative side is compact. The ambient coordinate Jacobian of the local transport is one, and the physical volume density in the chart is \(1/Q\). This gives (1) from the conormal length. In particular \(D_k|ds|\) is the positive elapsed time along the decreasing material orientation, including at a turning point of \(t\). [R26 density derivation](DLP_B17_SECOND_FACE_ACTION_20261201.md#transported-trace-and-physical-clock)

For \(W'(L)=(a-L)B'(L)\), normalized to vanish below the shear support, let \(\Phi_k=[q,u]/2+W(L_k)\). Every primitive \(\beta\) of the full boundary trace pulls back to
\[
 E_k^*\beta=(a-F_k)ds+\lambda(u)+(-g+[q,q']/2)ds+d(\Phi_k+f).
\]
Here \(f\) accounts for exact gauge differences on the marked three-sphere and between the chart primitive and the physical primitive in its longitude class. Its signed rate has numerator
\[
 D_k E_k^*\big(\beta(K)\big)=N_k+g-[q,q']/2-X_k(\Phi_k+f),
 \qquad N_k=F_k-a-u\cdot\nabla_uF_k/2.                           \tag{2}
\]
For any physical leg from \(s_+\) down to \(s_-\) along \(u(s)\), its time is \(\int_{s_-}^{s_+}D_k(s,u(s))\,ds\). Its action is \(\int_{s_-}^{s_+}(N_k+g-[q,q']/2)(s,u(s))\,ds\) plus \((\Phi_k+f)(s_-,u(s_-))-(\Phi_k+f)(s_+,u(s_+))\). On each of \(\ell\to\ell/2\) and \(\ell/2\to0\) the unchanged pulse and transverse path contribute \(p_*\ell/16+\pi\delta^2/2\). In the chart gauge the midpoint contributes \(\delta u_2(\ell/2)+W(L_k(\ell/2,u(\ell/2)))\) on the first leg, with the opposite sign on the second. At the seams \(q=0\) and \(L_k<4p_*/3\), below the shear support. The whole section's last contact on exit and first contact on return occur at the R26 material parameters, where \(|q(s)|=2R\). For an individual orbit use the roots of \(|u(s)+q(s)|=R\) along its actual R28 trajectory and identify crossings by a change of side. Apply the same leg formula between the resulting endpoints, with physical event times from (1). [R26 signed traversals](DLP_B17_SECOND_FACE_ACTION_20261201.md#signed-rates-and-both-traversals) · [R26 section contacts](DLP_B17_SECOND_FACE_ACTION_20261201.md#moving-wall-and-full-section-probability)

## Moving-wall formula for a transported disk

Suppose \(U_s\) is a smooth returning material disk of area \(A_U\) transported by \(X_k\). Write \(\fint\) for its normalized section integral, \(m(s)=\fint_{U_s}u\) for its centroid, and
\[
 \mathcal B_k(s)=\frac{1}{2A_U}\oint_{\partial U_s}F_k\,u\cdot n\,d\sigma.
\]
In the translated plane before shear the height is \(\widetilde F_k=F_k+g-[q',u]\) and the wall is \(q+\partial U_s\). Its corresponding normalized radial integral is
\[
 \widetilde{\mathcal B}_k=\mathcal B_k+g+\tfrac12q\cdot\fint_{U_s}\nabla F_k
            -\tfrac32[q',m]+\tfrac12[q,q'] .                      \tag{3}
\]
Indeed \(v=u+q\), and the planar divergence theorem applied to \([q',u]\,(u+q)\) gives \(3[q',u]+[q',q]\). The section average of \(\widetilde F_k\) is \(\fint F_k+g-[q',m]\). The wall formula then gives
\[
 2\fint\widetilde F_k-a-\widetilde{\mathcal B}_k
 =2\fint F_k-a-\mathcal B_k+g-[q,q']/2-\tfrac12([q,m])'.          \tag{4}
\]
The area-preserving material transport gives \(m'=\fint J\nabla F_k\), so \(q\cdot\fint\nabla F_k=[q,m']\). The last term in (4) integrates to zero over a full return because \(q,m\) are antiperiodic. The shear adds the exact derivative of \(W(L_k)\) to the primitive and changes the physical clock to (1). [B15 fixed-section divergence formula](DLP_R15_MATERIAL_DISK_ACTION_20261201.md#flux-on-a-moving-disk)

Let \(\langle\cdot\rangle_U\) be the uniform material average on a turn over these disks. Since \(X_k\) has zero divergence and is tangent to the returning wall, the pushed-forward measure with density
\[
 dm_{k,U}=\frac{D_k|ds\,dA|}{\ell A_U\langle D_k\rangle_U}
\]
is a \(K\)-invariant probability. The physical mean of every boundary primitive is
\[
 \int\beta(K)\,dm_{k,U}
 =\frac{\displaystyle \langle N_k\rangle_U+\frac{p_*}{8}+
                                     \frac{\pi\delta^2}{\ell}}
        {\langle D_k\rangle_U}.                                    \tag{5}
\]
One obtains the numerator either from (2) by invariance of material volume or by integrating (4). These formulas use moving domains in the material sections and the physical clock after the fold.

## The old full and noncircular disks

On \(D_R\) the added height vanishes on the wall. Its section integral is zero for every \(s\), since the support is entirely contained in the disk and
\[
 \int_{D_R} k\,dA=2\pi\int_{I_0-w}^{I_0+w}k(I)\,dI=0
\]
by the oddness of \((I-I_0)\chi((I-I_0)/w)\). The added term in the mean numerator is \(2\fint_{D_R} k\) minus its radial wall integral, hence zero on every material section. The centroid is zero and \(\mathcal B_k=F_b=p_*-\mu R^2/\delta^2\). Equations (3)–(4) give the same wall integral \(F_b+g+[q,q']/2\) and signed section average as in R26. The old taper contributes \(\delta^4J_\zeta/2\), where \(J_\zeta=\int_1^{9/4}\zeta(r)(1-r)(1-3r)\,dr\) lies in \((0,225/64)\). Thus
\[
 \int\beta(K)\,dm_{k,D_R}=
 \frac{9p_*/8-a+\pi\delta^2/\ell+\delta^4J_\zeta/2}
      {\langle D_k\rangle_{D_R}}
 <\frac{2p_*-a}{\langle D_k\rangle_{D_R}}<0 .                     \tag{6}
\]
The bounds used are \(\pi\delta^2/\ell\le p_*/2\), \(\delta^4\le p_*/64\), and \(p_*\le a/128\). The exact change in the full clock denominator is \((\ell A)^{-1}\int_0^\ell\int_{I_0-w<I<I_0+w}(D_k-D_0)\,dA\,ds\), with both densities given by (1) on their respective graphs. The integral is confined to the changed band. The contribution of the height change to the uniform section average of \(N_k\) is zero on each half-turn as well. In the chart gauge the mean midpoint endpoint is also the same. The disk average of \(\delta u_2\) is zero and the whole midpoint is above \(8p_*/5\), so \(W\) there is the same constant above the shear support. Thus area averaging at launch gives the same chart-gauge action on each half-turn, with its elapsed physical time averaged using \(D_k\). [R26 taper and full mean](DLP_B17_SECOND_FACE_ACTION_20261201.md#moving-wall-and-full-section-probability)

The B15 noncircular disk has \(|y|/(b\delta)<3/5\). This disk and the larger core disk \(|y|\le b\delta\) stay strictly away from the support. Each retains its old material wall motion, embedded physical domain, conormal and clock from R26. On both legs the elapsed time and the action in the common chart gauge agree with R26. In (5) the noncircular numerator is exactly
\[
 9p_*/8-a+\pi\delta^2/\ell+\delta^4(2\fint_{B_{15}}H-1/2)<0,
\]
where \(B_{15}\) is the B15 component of \(H\ge1/2\) in \(Y=y/(b\delta)\). In particular \(2\fint_{B_{15}}H-1/2\le5/3\). The local section diffeomorphism supported in \(B(d,2h)\) that carries the marked strip edge is the identity on this noncircular disk and on the full disk wall. As a section relabeling it maps the full disk onto itself. The changed physical trace and the density (1) enter (6). [B15 noncircular measurement](DLP_R15_MATERIAL_DISK_ACTION_20261201.md#a-noncircular-wall-on-the-measured-face)

## Compensation inside the modified annulus

In \(B(d,2h)\) set \(z=y-d\). The R26 quadratic rotation cancels when changing to \(y\), so in the increasing material parameter \(z'=k'(I)Jz\). The magnitude \(I\) is constant. In these coordinates \(\lambda(u)=\lambda(y)+\omega|y|^2ds/2\), which cancels the quadratic height in the primitive, and \(\lambda(y)=\lambda(z)+d[d,z]/2\), with \(d[d,z]\) the differential of the scalar bracket. Equation (2) on a fixed radius becomes
\[
 D_k E_k^*\big(\beta(K)\big)=p_*-a+g-[q,q']/2+\Delta(I)
                -X_k\big(\Phi_k+f+[d,z]/2\big),
 \qquad \Delta(I)=k(I)-I k'(I).                                   \tag{7}
\]
For a given launch the two leg times use \(u(s)=R_{\omega s}(d+R_{k'(I)s}z(0))\) in (1). Each leg has the constant contribution \(C/2+\ell\Delta(I)/2\) and the endpoints from (7), with \(C=\ell(9p_*/8-a)+\pi\delta^2\). On any radius with \(k'(I)=\pm\nu\) the bracket \([d,z]\) agrees at both endpoints of each leg because \(n\) is even. Such a circle closes simply after one material turn, and the full action is \(C+\ell\Delta(I)\) with period \(\int_0^\ell D_k(s,u(s))\,ds\). The affine part of the height change has \(\Delta=\nu I_0\), giving on the marked circle \(C+\ell\nu I_0>\ell p_*\). For any other fixed radius, the sign of an invariant physical mean on that radius is the sign of \(C/\ell+\Delta(I)\). To see this, subtract the derivative of a periodic function of \(s\) to replace \(g-[q,q']/2\) in (7) by its mean. Then exact derivatives integrate to zero and the remaining constant is multiplied by \(\int D_k^{-1}\,d\mu>0\).

For \(0<r\le2h\), put \(I_r=r^2/2\) and take the moving physical disk with material sections \(R_{\omega s}\overline B(d,r)\). It returns under the deck, has area \(2\pi I_r\), and is invariant since \(z'\) is tangent to its wall. Direct radial averaging in (7), or (4) with its moving centroid, gives its exact mean
\[
 \frac{\displaystyle C/\ell+\frac{2}{I_r}\int_0^{I_r} k(I)\,dI-k(I_r)}
      {\displaystyle\langle D_k\rangle_{B(d,r)}} .                  \tag{8}
\]
Here \(\int_0^{I_r}\Delta\,dI=2\int_0^{I_r}k\,dI-I_r k(I_r)\). The correction vanishes for disks reaching beyond the full band because both the integral of \(k\) and its outer wall value are zero. For every \(r\) the magnitude of the correction is at most \(3p_*/128\), whereas \(C/\ell\le13p_*/8-a\). In particular (8) is negative even for \(r=h\), whose wall carries the marked positive orbit. On this disk the exact numerator gain is
\[
 \frac{2\nu w^2}{I_0}\int_0^1 x\chi(x)\,dx\in(0,p_*/512],
\]
using \(w\le I_0/4\) and \(\nu w\le p_*/128\). Area averaging at launch gives the correction in the numerator of (8) times \(\ell/2\) for the chart-gauge action on each half-turn. The translating midpoint endpoint has the same average as in R26 since the section centroid is the same, and \([d,z]/2\) has zero angular average. The plateau supplies the positive constant \(\nu I_0\) on a band of \(I\)-width \(w\), and \(\int_{I_0-w}^{I_0+w}\Delta(I)\,dI=0\). With \(J_\chi=\int_0^1x\chi(x)\,dx\), the exact averages of \(\Delta\) on the inner and outer tapers are \(-\nu I_0+4\nu wJ_\chi\) and \(-\nu I_0-4\nu wJ_\chi\), respectively. Both are negative by \(w\le I_0/4\) and \(J_\chi\le1/2\).

Closed adverse returns are forced on both tapers. Each taper has length \(w/2\) and sees a height increase of \(\nu w/2\) as \(I\) increases. On the inner taper the endpoints have heights \(0,+\nu w/2\), and on the outer taper they have heights \(-\nu w/2,0\). In each case the average of \(k'\) is \(+\nu\). The endpoint derivatives are \(0\) at the outside of the support and \(-\nu\) at the affine portion. By continuity and this average some point inside each taper has \(k'>\nu\). The intermediate value theorem gives at least two interior radii on each taper with \(k'=+\nu\). On the outer taper such a radius satisfies \(k<0\) and \(I>I_0\), so \(\Delta< -\nu I_0\). On the inner taper \(k\le\nu w\) and \(I\ge I_0-w\), giving \(\Delta\le-\nu(I_0-2w)\le-\nu I_0/2\). These inner adverse circles lie in the disk bounded by the marked circle. Every phase at any of these radii therefore gives a simple negative physical return, and its normalized physical time measure has strictly negative mean for every primitive. The area probabilities (6) and (8) give a source of the obstruction independent of the existence of these special rational radii.

Invariance of (6) bounds the least invariant mean of the full changed boundary and the infimum over launches of every common physical-horizon average from above by its strictly negative value. This conclusion is for the single R28 prepared boundary with the given physical metric and trace. [Fixed-boundary variational criterion](../manuscript/quaternionic_boundary_potentials.tex)
