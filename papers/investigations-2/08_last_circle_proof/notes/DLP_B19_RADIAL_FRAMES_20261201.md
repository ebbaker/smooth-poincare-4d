# Quaternionic frames and the physical derivative on the translated boundary

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. Lead serving variant and effort unavailable. B19 / E38, local calculation and complete-boundary classification on one marked Gerig control at `d59b9740a3b5`. The [frozen request](../research-progress/handoffs/DLP_R17_R19_SPIN_AND_FRAME_20261201.md) specifies the two auxiliary forms, the end framing, a trial rotation and the comparison class. The [original model](TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres) supplies the physical primitive, all cutoffs and the displacement.

## End-framed connection

Use the three Euclidean self-dual forms in the signed scaled Cartesian frame
\[
 \sigma_1=dx\wedge dy+du\wedge dv,\quad
 \sigma_2=dx\wedge du-dy\wedge dv,\quad
 \sigma_3=dx\wedge dv+dy\wedge du.
\]
Set \(Q=x^2+y^2+u^2+v^2\), let \(E\) be its Euler vector field, and take \(\chi=1-\beta(Q-2)\), where the original smooth \(\beta(t)\) rises from zero at \(t=1\) to one at \(t=2\). Thus \(\chi=1\) for \(Q\le3\) and \(\chi=0\) for \(Q\ge4\). On the original zero-free shell prescribe \(\gamma_j=P\chi\,\iota_E\sigma_j/2\) for \(j=2,3\), \(P=2^{-200}\). These radial auxiliary forms use the two marked Cartesian directions. Their definition requires no solution for companion pole forms. The real \(\alpha=P\lambda_G\) is the actual Euler primitive with all of its matching terms; \(d\alpha=\omega\). Choose coupling parameter one.

For \(A=\mathbf i\alpha+\mathbf j\gamma_2+\mathbf k\gamma_3\), with \([\mathbf i,\mathbf j]=2\mathbf k\) cyclically, the full curvature is
\[
 F_1=\omega+2\gamma_2\wedge\gamma_3,\qquad
 F_2=d\gamma_2+2\gamma_3\wedge\alpha,\qquad
 F_3=d\gamma_3+2\alpha\wedge\gamma_2,
\quad
 d\gamma_j=P\big(\chi\sigma_j+\tfrac12 d\chi\wedge\iota_E\sigma_j\big).
\]
Expanding \(dF_1+2(\gamma_2\wedge F_3-\gamma_3\wedge F_2)\) cancels the differentiated transverse wedge, with the repeated factors zero. Cyclic permutation gives \(d_A F=0\) everywhere including the cutoff. On the flat end \(A=\mathbf i\alpha\), \(F=\mathbf i\omega\). With the transverse parameter set to zero the fixed-frame formulas give the same abelian embedding throughout.

Write \(A^q=q^{-1}Aq+q^{-1}dq=\sum I_j a_j\) in a chosen smooth quaternion frame. Direct differentiation yields \(F^q=q^{-1}Fq\) and
\[
 da_1=(q^{-1}Fq)_1-2a_2\wedge a_3.
\tag{1}
\]
For \(q=1\) the transverse wedge cancels exactly and \(a_1=\alpha\). For the end-based trial \(q=\exp(\mathbf j\pi\chi/4)\), the selected direction \(q\mathbf i q^{-1}\) equals \(-\mathbf k\) on \(\chi=1\). The full translated sphere lies there since \(Q\le (d+\sqrt{2+h_+})^2<3\). Thus its real primitive candidate is \(-\gamma_3\) and its derivative is \(-P\sigma_3\). At the lower point \(Z=0,\ W=t=d-\sqrt{2+h_+}\), the matching function vanishes on a neighborhood. The coordinate vectors \(\partial_x,\partial_y\) are tangent to the translated sphere there, and the physical two-form takes the value \(-P(1+t^2)\) on them. The candidate takes value zero on that pair after differentiation. The first failed implication is recovery of the physical *tangential* derivative, before any proposed sign.

## All frames depending on the marked ambient radius

Allow any smooth unit-quaternion path \(q(Q)\) with its prescribed end value. Write \(n=q\mathbf i q^{-1}=(n_1,n_2,n_3)\) in the original signed frame. The first component is
\[
 a_1=n_1\alpha+n_2\gamma_2+n_3\gamma_3+\zeta(Q)\,dQ,\qquad
 \zeta=(q^{-1}q')_1 .
\]
Suppose just \(d_H a_1=\omega|_H\) on the whole \(H=H_+\). On its intersection with a regular \(Q\)-level, \(n_j\) are constant, \(dQ=0\) on tangents, and \(d\gamma_j=P\sigma_j\) there. The equation of \(H\) gives \(u=(Q+d^2-2-h_+)/(2d)\). This intersection is the entire two-sphere \(x^2+y^2+v^2=Q-u^2>0\). Use the orientation in \((x,y,v)\) and multiply all scalar area densities on this leaf by its common positive radius. The restricted \(\sigma_1,\sigma_2,\sigma_3\) then have densities \(v,-x,-y\). The actual two-form on the level is \(P[(f+b(Q))\sigma_1+r\sigma_2-s\sigma_3]\), since the matching term containing \(dQ\) pulls back to zero. Here \(f=x^2+y^2-u^2-v^2-1\), \(r=-(\lambda+x)v-yu\), \(s=(\lambda-x)u+yv\), and \(\lambda=2^{80}\). Its scalar density divided by \(P\) is
\[
 G=(f+b)v-rx+sy
   =(2Q-3u^2-3v^2-1+b(Q))v+\lambda xv+\lambda uy.
\]
Consequently the necessary equation on the two-sphere is
\[
 (n_1-1)G-n_2x-n_3y=0 .
\]
Take the part odd in both \(x\) and \(v\), using all four reflected points with \(y\) fixed. Only \((n_1-1)\lambda xv\) remains. Points with \(xv\ne0\) occur on every regular leaf. Hence \(n_1=1\); unit length gives \(n_2=n_3=0\). Continuity covers the two endpoint leaves as well. This argument includes the part of the translated sphere in the transition \(Q>2\) with its true \(b(Q)\).

Thus a radial frame gives the physical derivative on the complete boundary **if and only if** it commutes with \(\mathbf i\) on the radial interval of that boundary. Such a frame has a smooth real phase lift on the interval, \(q=e^{\mathbf i\psi(Q)}\), and \(a_1|_H=\alpha|_H+d_H\psi(Q)\). This equivalence concerns the projected equation on the boundary. It imposes no frame condition outside the interval.

## A point where every surviving radial phase has negative action

Put \(\rho=\sqrt{2+h_+}\), \(u=-d/(4\lambda)\), \(Z=x=\sqrt{\rho^2-(u-d)^2}>0\), \(W=u\). With \(k=\sqrt2\lambda\), write \(h_+=(1+\eta)d^2\), \(\eta=4/(k^2-12)+1/(100k)<1/(16\lambda)\). At this point
\[
 Q=2+(\eta-1/(2\lambda))d^2<2,\qquad 1<x<3/2 .
\]
The actual cutoff and its derivatives vanish there. Write \(a=(x^2-u^2-2)/4\), \(b_3=-u(\lambda/3-x/4)\), so that at this point the Euler primitive divided by \(P\) is the contraction of \(a\sigma_1+b_3\sigma_3\) with \(E\). Put \(f=1+4a\), \(s=(\lambda-x)u\). The outward Euclidean normal in the scaled chart is \((x,0,u-d,0)/\rho\). Self-duality on the plateau gives the physical characteristic \(K=c A(x,0,u-d,0)/\rho\), where \(c=\kappa\sqrt\epsilon\) and \(A\) represents \(\omega/P\) using the Euclidean metric. It has only \(y,v\) components. Hence \(KQ=0\). The nonzero components that enter the action are
\[
\begin{array}{ll}
 \alpha_y/P=xa-u b_3, & \alpha_v/P=ua+x b_3,\\
 \rho K^y/c=xf+(u-d)s, & \rho K^v/c=(u-d)f-xs .
\end{array}
\]
In particular \(a\le-7d^2/(64\lambda)\) by the bound on \(Q\); \(-u b_3\le d^2/(48\lambda)\), and \(b_3>d/16\). The marked bounds \(d<1/256\), \(\lambda=2^{80}\) give \(f=1+(\eta-1/(2\lambda))d^2-2u^2>7/8\). It follows that \(\alpha_y<0\), \(K^y>0\), \(\alpha_v>P d/16\), and \(\rho K^v/c<-7d/8+3d/8=-d/2\). Every radial frame solving the boundary derivative therefore obeys the same strict pointwise inequality
\[
 a_1(K)=\alpha(K)<-\frac{Pc\,d^2}{32\rho}.
\tag{2}
\]
This is a pointwise obstruction to a radial gauge prescription. At this point a phase with angular dependence can change the action. The previously certified least *mean* on this same \(H_+\) is positive, so a suitable unrestricted primitive exists, and the common physical-time averaging result applies. A smooth residual phase \(q\mapsto q e^{\mathbf i\theta}\) adds \(d\theta\); the class tested in (2) has \(\theta=\theta(Q)\). The neighboring \(H_-\) negative-period orbit, B13 probability and two B46 witnesses retain their own geometries and clocks. [Original positive and negative invariant actions](DLP_HEIGHTS_AND_BOUNDARY_HODGE_20261201.md) · [B13 probability](DLP_R13_DRIVEN_FACE_ACTION_20261201.md) · [B46](../reviews/INTERFACE_EXCHANGE_FINAL_20261130.md)
