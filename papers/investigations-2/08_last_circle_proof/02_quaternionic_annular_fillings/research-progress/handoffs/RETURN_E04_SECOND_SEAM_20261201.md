# QAF-E04 · Positive second seam and singular native center

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded request designates GPT-6.2 Sol/ultra. The executing Codex helper has no independently exposed serving variant or effort. Baseline **ec84b4dcc674**, frozen E04 request **c18ce7e83c16**, E02 return **e56cc7560b6b**, POLE atlas **e50de55e90f5**, and CERT handle geometry **b626d8389f39**. Working calculation for the original smooth oriented minus Miller–Schupp puncture with its original ordered framings and closing. [Frozen request](REQUEST_E04_SECOND_SEAM_20261201.md) · [Opening primitive](RETURN_E02_BOX_20261201.md)

The same primitive reaches the full native second signed collar and its punctured cap. Its curvature square is strictly positive there. The \(u=0\) square density tends uniformly to zero in Cartesian disk coordinates, and the curvature is unbounded near every point of the center sphere. In the separately restored cradle, the same signed collar primitive extends smoothly and positively across the central circle.

## Exact exterior transport and route

Write \(q=(X,Y)\), \(P(\phi,\theta)=(\sin\phi\cos\theta,\sin\phi\sin\theta,\cos\phi)\), and \(m(t)=(\cos 2\pi t,\sin 2\pi t)\). For \(0<\phi<\pi\) the north logarithm is \(L(q,P)=(q,\phi m(t))\) with \(\theta=2\pi t\). The sphere block can also be written \((\phi/\sin\phi)(N_1,N_2)\). At the north direction this has the analytic expression \(\big(\arcsin h/h\big)(N_1,N_2)\), \(h^2=N_1^2+N_2^2\), and equals the north sphere block in E02 on their entire overlap. The outward area is \(dA_N=\sin\phi\,d\phi\wedge d\theta\). With \(y=L\), \(dy^1\wedge\cdots\wedge dy^4\) is \((\phi/\sin\phi)dX\wedge dY\wedge dA_N\) away from the north direction, and the multiplier extends there with value \(1\). The only zero of \(L\) in this domain is the removed pole with \(q=0\). For \(\rho^2=|q|^2+\phi^2\) and \(G=L/\rho^2\), the primitive and curvature on the exterior sphere face are
\[
 A=G^*\lambda_\infty
 =\frac{1}{2\sqrt2\,\rho^4}\left(X\,dY-Y\,dX-\phi^2\,d\theta\right),
 \qquad F=dA=G^*\beta.
\]
Indeed \(y_3dy_4-y_4dy_3=\phi^2d\theta\), and terms differentiating the common radial scale of \(G\) cancel. The expression using \(G\) gives the smooth primitive across the north direction for \(q\ne0\). It agrees exactly with the incoming primitive in E02 and the fixed gauge on the marked end. Inversion has determinant \(-\rho^{-8}\), and \(\beta^2=-dx^1\wedge\cdots\wedge dx^4\) in raw end coordinates. The physical square is positive on this exterior domain. [Marked and face charts, §§3–5](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md)

Start at \(q=0\), \(N=P(\arcsin(1/8),0)\), the interior test point of the old box. First move \(q=(0,Y)\) to \(Y=3\) at this north \(N\). Its colatitude avoids both enlarged tubes. Along such a planar segment the distance from either hole circle is \(\sqrt{1+Y^2}-1/4\ge3/4\), and from the outer circle it is at least \(1\). These estimates exceed the rounding collar width \(3\delta=3/128\). Next at \(q=(0,3)\), follow longitude zero through the equator to
\[
 \phi_*=\phi_2+\epsilon(1+7/64),\qquad \phi_2=2\pi/3,\quad \epsilon=1/16.
\]
The planar \(Y\)-coordinate of every expanded tube is at most \(1+5/64\), so this entire meridian arc avoids both. The open face patch \(P_{(1,+)}\) contains the arc, since \(N_1=\sin\phi>0\), and overlaps the initial \(P_{(3,+)}\) patch with exact equality of \(L\). Finally return \(q=(0,Y)\) to zero at \((\phi_*,\theta=0)\). The colatitude exceeds \(\phi_2+\epsilon\) and also misses the first tube. At the endpoint \(c_2(0)=0\), and the exterior signed coordinates are \(s=7/64,\ t=0,\ n=e_3\). The strict clearances give an open neighborhood of the concatenated path in the retained sphere face. Its endpoint is in the open shared band \(3/32<s<1/8\), with \(s>1/16\) also meeting the product pieces of the compact cover. [Original face domains and tube coordinates, §§1–3](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md)

## Full signed collar, sign and margin

In the given signed chart take \(u=1+s\), \(w=u n\), and set
\[
 q=c_2(t)+\epsilon w_{12},\qquad \phi=\phi_2+\epsilon w_3,\qquad
 y=(q,\phi m(t)).
\]
These are the actual exterior formulas for \(s>0\). On the native cap side their arguments are the signed coordinates of \((u m(t),n)\). They define the same \(A\) as above on the whole exterior overlap, with \(d\theta=2\pi\,dt\). The expression is smooth through \(s=0\) in the signed atlas. A lift change replaces \(t\) by \(t+k\) and preserves \(m,c_2,dt\). Changes of sphere chart retain the geometric vector \(n\). Each slot join has the same \(c_2=0\) and all derivatives match by flatness of the step. The longitude of \(\phi m(t)\), with \(0<\phi<\pi\), recovers \(t\bmod 1\) including at repeated planar points. On the exterior it then recovers \(w\) by the prescribed chart inverse. The entire signed domain \(|s|<3/16\) with all \(t,n\) is connected, so the shared exterior band extends through all of the requested collar. In particular it contains the plan's \(3/56\le t\le5/56,\ n_3>0,\ n_1^2+n_2^2\le1/64\) sector, joined to the endpoint by varying \(t\) to \(1/14\) at \(s=7/64,\ n=e_3\). The continuation here is smooth at the flat joins. [Atlas §§1–2, 5](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md) · [Ordered paths and signed gluing](../../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md#framed-handles-and-the-two-collar-identifications) · [Planned sector](../../research-plan/PLAN.md#the-first-attachment-and-an-alternative-filling)

The wedge on the signed chart is computed directly from \(dy^3\wedge dy^4=2\pi\phi\,d\phi\wedge dt\). All \(c_2'(t)\) terms then wedge with \(dt\) and vanish. With \(dA_n\) the outward area on \(S^2\) this gives
\[
 \begin{aligned}
 dy^1\wedge dy^2\wedge dy^3\wedge dy^4
 &=2\pi\epsilon^3\phi\,dw_1\wedge dw_2\wedge dw_3\wedge dt\\
 &=2\pi\epsilon^3\phi\,u^2\,ds\wedge dt\wedge dA_n,\\
 F\wedge F
 &=\frac{2\pi\epsilon^3\phi\,u^2}{\rho^8}\,ds\wedge dt\wedge dA_n .
 \end{aligned}
\]
In the second equality \(dw_1\wedge dw_2\wedge dw_3=u^2\,ds\wedge dA_n\), so moving \(dt\) past the area form preserves the sign. The resulting positive volume agrees with the disk-first cap orientation and the signed exterior orientation of the source. The raw determinant of \(G\) is the negative of the positive coefficient in the last line with this domain volume, from inversion. [Source orientation](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md)

For the fixed collar \(-1/32\le s\le1/8\), one has \(31/32\le u\le9/8\), \(|q|\le 2+9/128<17/8\), and \(3/2<\phi<9/4\) by \(3<\pi<22/7\). Thus \(\rho^2<613/64<10\) and \(u^2>3/4\), giving the numerical rational margin
\[
 \frac{2\pi\epsilon^3\phi\,u^2}{\rho^8}
 >\frac{27}{4\cdot4096\cdot10^4}>\frac{1}{10^7}
\]
everywhere on that closed collar. This derives the square in the actual smooth oriented collar volume without using the native metric's Hodge star.

## Whole punctured native cap and every center point

Use the same expression on \(0<u=|\zeta|\le1\), \(t=\arg\zeta/(2\pi)\), \(\zeta=(U,V)\). The polar-to-Cartesian disk determinant is \(2\pi u\), namely \(dU\wedge dV=2\pi u\,du\wedge dt\). Every \(u>0\) admits the same smooth sector matches as on the collar. In oriented smooth Cartesian volume the square becomes
\[
 F\wedge F=\frac{\epsilon^3\phi\,u}{\rho^8}\,dU\wedge dV\wedge dA_n .
\]
It is strictly positive for \(u>0\) and its coefficient is at most \(\epsilon^3 u/(\phi_2-\epsilon)^7\), since \(\rho\ge\phi\ge\phi_2-\epsilon>0\). This tends uniformly to zero. Any continuous curvature extension would have zero square on the entire center sphere.

In fact \(F\) itself has no continuous extension at any point of that sphere. To see this, keep \(n\) fixed and set \([a,b]=a_1b_2-a_2b_1\) for planar vectors. The coefficient functions on the parameter space with angular coordinate \(t\) satisfy
\[
 A(\partial_t)=\frac{[q,c_2']-2\pi\phi^2}{2\sqrt2\,\rho^4},\qquad
 A(\partial_u)=\frac{\epsilon[c_2,n_{12}]}{2\sqrt2\,\rho^4}.
\]
Both functions are smooth down to \(u=0\) as functions of \(u,t,n\). Let \(K(t,n)\) be the \(u\to0\) limit of \(F(\partial_u,\partial_t)=\partial_u A(\partial_t)-\partial_t A(\partial_u)\). At the flat slot join \(t=0\) we have \(c_2=c_2'=0\), and differentiation gives \(K(0,n)=\sqrt2\pi\epsilon n_3/\phi_2^3\). This is nonzero for \(n_3\ne0\).

For \(n_3=0\), choose \(c=L_x(v)\), \(v\in\{1/2,1/4\}\), with \(c\cdot n_{12}\ne0\). The two possible \(c\)'s are \((-2,0)\) and \((-1,1)\). In the original second row, slot \(2\) is \(x\) and slot \(0\) is \(x^{-1}\). There are two visits to \(c\) with opposite planar velocities, using \(H(\tau)=v\), \(H(1-\tau)=1-v\), and \(H'(\tau)=H'(1-\tau)\). With \(c\) fixed, all terms of \(K\) involving \(c_2'\) cancel on averaging these visits. The remaining term is the radial derivative of the \(-2\pi\phi^2\) part of \(A(\partial_t)\), which at \(n_3=0\) equals
\[
 \frac{2\sqrt2\,\pi\epsilon\,\phi_2^2(c\cdot n_{12})}{(|c|^2+\phi_2^2)^3}\ne0 .
\]
At least one of those visits has \(K(t,n)\ne0\). Along its fixed \(t,n\), evaluation on the Cartesian unit radial and tangential vectors \(\partial_u,(2\pi u)^{-1}\partial_t\) diverges as \(u\to0\). This proves unboundedness approaching each center point \((0,n)\) and is independent of the primitive's gauge. [Cartesian cap charts and flat slots](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md)

## Separately restored cradle at the common cut

For \(s=0\) the specified restoration is \(B=\Phi_2(S^1\times D^3)\) with the original boundary mark. The chart extends to \(|w|<5/4\), so the same expression holds on the common collar and for restorations up to the parallel outer cut \(s=1/8\). In \((t,w)\) use the above \(y=(c_2(t)+\epsilon w_{12},(\phi_2+\epsilon w_3)m(t))\) and \(G=y/|y|^2\), with \(\rho\ge\phi>0\). This smoothly includes \(w=0\); the center is the circle \(S^1\times\{0\}\). The inverse recovers the genuine longitude first, then all three Cartesian \(w\) entries. The collar's orientation is that of \(dw_1\wedge dw_2\wedge dw_3\wedge dt\), whose coefficient is \(u^2\) in \(ds\wedge dt\wedge dA_n\) off the center. The curvature square in this smooth volume has coefficient \(2\pi\epsilon^3\phi/\rho^8>0\), also at \(w=0\). The pullback primitive agrees on the signed collar by \(w=(1+s)n\) with the original mark. This is a filling on the restored \(S^1\times D^3\) side. The native center calculation uses its own \(D^2\times S^2\) Cartesian charts. [Restoration and boundary mark](../../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md#framed-handles-and-the-two-collar-identifications)

The first failure for the frozen transported primitive in the original second cap is the center sphere. The calculation concerns that particular continuation from the fixed full collar and leaves a smooth replacement chosen inside the cap as a separate problem. Independent replay remains pending.
