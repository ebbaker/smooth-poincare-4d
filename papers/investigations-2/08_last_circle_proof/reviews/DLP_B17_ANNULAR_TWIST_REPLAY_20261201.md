# DLP-E58 · Independent replay of the annular height change

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. E58 was assigned as a separate bounded Sol 6.2/ultra replay. Actual serving model and effort are unavailable. Base `7c644bae2097`. Inputs were the [frozen R28 request](../research-progress/handoffs/DLP_R28_ANNULAR_TWIST_20261201.md) (`7f694ea04f68`), the original [R26 geometry](../notes/DLP_B17_FOLDED_DISK_20261201.md) (`2f598ced7a5a`) and [R26 actions](../notes/DLP_B17_SECOND_FACE_ACTION_20261201.md) (`451bf2fc03dc`), the [B13 drive](../notes/DLP_R13_DRIVEN_FACE_ACTION_20261201.md), the [B15 wall](../notes/DLP_R15_MATERIAL_DISK_ACTION_20261201.md) and [Proposition E.5](../manuscript/quaternionic_boundary_potentials.tex). Hashes are SHA-256 prefixes. No R28 author calculations entered this replay.

The marked physical return has signed action in \((\ell p_*,\ell p_*+2\pi h^2]\), with the original positive disk flux. The full-section probability still has its old strictly negative numerator. The altered subdisk itself carries a negative returning probability and an open band of adverse circle suspensions, including a simple one-turn orbit with action below the old marked action \(C\). These checks concern one smooth compact ball on the stipulated oriented Riemannian, exactly prepared puncture with its fixed metric and real exact form \(\Omega=d\alpha\).

## Compact side and characteristic

Use the twisted chart \(\Omega=ds\wedge dp+du_1\wedge du_2\), \(u(s+\ell)=-u(s)\), \(R_{\omega\ell}=-1\), and \(y=R_{-\omega s}u\). Write \(dA=dy_1\wedge dy_2\), \(J(x_1,x_2)=(-x_2,x_1)\), and \(R=\delta/2\). The cutoffs in the frozen height are on \(I=|y-d|^2/2\), with \(h=\delta/64\), \(d=27h e_1\), \(I_0=h^2/2\). Its support is in \(|y-d|\le\sqrt{5/4}h\). Even \(\overline B(d,2h)\) is in \(25h\le |y|\le29h\), strictly between the drive edge \(3\delta/8=24h\) and the tracked wall \(R=32h\). Thus \(H(y/(b\delta))=0\) there. The height and all longitudinal derivatives descend because \(y\) is invariant under the combined deck action.

Put \(f=F+k\). Since \(|k|\le\nu w\le p_*/128\), a compactly supported field \(\xi(p)k(I)\partial_p\) with \(\xi=1\) over the entire height sweep gives precisely \(p=f\) on the graph at time one. One may choose its support in the R26 height chart and strictly away from the protected marks. The graph trajectories from \(F\) to \(f\) and the subsequent R26 translations, including their buffered neighborhood, remain on the plateaus. In units of \(p_*\), the \(|u|\le17\delta/32\) lower bound during the whole construction is at least \(1-(17/32)^2/4-1/32-1/128-1/16>3/4\). The upper bound is at most \(2+1/32+1/128+1/16<9/4\). The planar radius during translation is at most \((17/32+2)\delta<4\delta\). Here the terms cover, respectively, the quadratic height, old drive, new height and frozen determinant correction. These bounds require no bound on the new planar derivatives. After the same shear the physical graph embedding is
\[
 E_k(s,u)=(t,G,v),\qquad G=f+g-[q',u],\quad t=s+B(G),\quad v=u+q.
\]
The composition with the original positive marking is an ambient diffeomorphism of the compact ball and its collar. The new height flow is supported away from the central disk since \(y=0\) misses its transverse support and the negative-axis chart has the original sheet clearance. The old disk and its R26 image therefore coincide under the two constructions. The cap, end and entire complete zero circle are fixed, and the interior still contains the complete zero set of the fixed form. On the old fold witness in the core the chart embedding, velocity and physical density are unchanged. At the high section \(s=\ell/2\) the height on the full track exceeds \(3p_*/2\), even allowing the \(p_*/128\) perturbation. The old footprint and section footprint are still disjoint there.

The translation determinant cancels in the pullback of \(\Omega\), and the shear adds \(B'(G)dG\wedge dG=0\). Thus \(E_k^*\Omega=du_1\wedge du_2+ds\wedge d_uf\), and in \((s,y)\) this is
\[
 dA+ds\wedge d_y\bigl(\delta^4H(y/(b\delta))+k(I)\bigr).
\]
The quadratic rotation terms cancel. The increasing-material characteristic is \(X=\partial_s+J\nabla_u f\) in \((s,u)\) and gives \(dy/ds=J\nabla_y(\delta^4H+k)\). The increasing-height coorientation of the compact side gives outward volume \(-D_k ds\wedge dA\) and \(K=-X/D_k\). Here \(D_k>0\) is the Gram density in the original physical metric on \(E_k\). Explicitly set \(M=G_s-\nabla_uG\cdot q'\), and let \(\rho_{\rm ax},Q\) be the original R26 metric coefficients evaluated at \(E_k\). Then
\[
 D_k=Q^{-1}\sqrt{M^2+Q(1+B'M)^2+G_{u_1}^2/\rho_{\rm ax}^2+\rho_{\rm ax}^2 QG_{u_2}^2}.
\]
This follows from the conormal of the physical defining function \(p-G(t-B(p),v-q(t-B(p)))\) and the ambient volume density \(Q^{-1}\). The norm stays positive at a fold since this function differentiates to one along the image of the original increasing-height direction. Elapsed physical time on a descending material interval is \(\int D_k\,ds\) with increasing integration limits. At individual crossings one uses the actual roots \(|u(s)+q(s)|=R\) or \(G(s,u(s))=3p_*/2\) and the same time formula. The physical projection can turn while the material section remains regular.

## Both material half-turns and the marked strip

Let \(\lambda(y)=[y,dy]/2\), write \(\Gamma=\ell p_*/8+\pi\delta^2\), and put \(c=C/\ell=p_*-a+\Gamma/\ell\). In rotating coordinates the pullback of the physical chart primitive \((a-p)dt+\lambda(v)\) is
\[
 \bigl(a-p_*-\delta^4H-k-g+[q,q']/2\bigr)ds+\lambda(y)+dE,
 \qquad E=[q,u]/2+C_B(G),\quad C_B'(p)=(a-p)B'(p).
\]
The \(\omega|y|^2/2\) term from \(\lambda(u)\) cancels the quadratic term in \(F\). Normalize \(C_B=0\) below the shear support. On the changed subdisk use \(y=d+rR_\theta e_1\), where \(\lambda(y)=I\,d\theta+\tfrac12 d([d,y])\). In that subdisk \(I'=0\), \(\theta'=k'(I)\) for increasing \(s\). A descending physical arc has action given by the integral over increasing limits of \(p_*-a+g-[q,q']/2+k-I k'\) plus the lower-minus-upper endpoint of \(E+[d,y]/2\). An exact change of primitive adds its own endpoint difference. This is also the formula on actual footprint and height subarcs. Both fixed folded contributions are evaluated with \([q,q']=\delta^2(\cos\theta_q-1)\theta_q'\) for the R26 displacement angle \(\theta_q\). Each semicircle supplies \(\pi\delta^2/2\), and each height pulse supplies \(\ell p_*/16\).

At \(I_0\), \(k=0\) and \(k'=-\nu\), so the actual characteristic is \(y(s)=d+R_{-\nu s}h e_1\). It meets the launching section once per material turn, closes under the original deck and is a simple embedded curve downstairs. In physical orientation it has degree one over the decreasing material circle, with \(n\) positive meridional turns about \(d\) in rotating coordinates. Its additional degree about the original section center is zero because \(B(d,h)\) avoids that center. Its physical \(t\)-lift also has displacement \(-\ell\), given the returning height and equal seam values of the shear. The two elapsed times are \(\int_{\ell/2}^{\ell}D_k(s,u(s))\,ds\) and \(\int_0^{\ell/2}D_k(s,u(s))\,ds\). Their sum \(T_*>0\) is the physical period. Their equality is unnecessary and does not follow from the construction.

The signed action is \(A_*=C+\ell\nu I_0=C+\pi n h^2\). The resonance gives \(\pi\delta^2/\ell=p_*/(2(2N_0+1))\), so \(c\le13p_*/8-a<0\). The defining least positive even integer therefore guarantees
\[
 \ell p_*<A_*\le\ell p_*+2\pi h^2.
\]
Since \(n\) is even, \(y=y_*\) at both seams and at the turnaround. In the gauge removing \(dE\) the two half-turn actions both equal \(A_*/2\). In the displayed chart gauge their corrections are \(+E_m\) and \(-E_m\) in physical order, with \(E_m=\delta u_{m,2}+C_B(G_m)\) at \(s=\ell/2\). The cross term \([d,y]/2\) has equal endpoint values on each half. At the turnaround \(G_m\) lies above the shear support, so \(C_B(G_m)=\int B(p)\,dp\). The support width \(4p_*/15\), \(\|B\|_\infty<\ell/128\), and resonance give \(|E_m|<\ell p_*[7/(32\pi)+1/480]<\ell p_*/2\). Both chart-gauge half actions are thus strictly positive as well. The closed action and the mean \(A_*/T_*\) are independent of primitive. Open half actions depend on the gauge.

Three strips have different roles. The literal old physical strip has R26 flux \(-\ell\delta^4\) and is partly off the new boundary. Its unrelabelled radial height image on \(E_k\) has the same flux, since the exact extra integral is \(\ell(k(y_*)-k(0))=0\). The height changes between the edges wherever that radial segment crosses the active shell. Its outer edge is the literal old physical curve, since \(k(y_*)=0\), and this curve fails the characteristic test because \(k'(I_0)J(y_*-d)\ne0\).

For the actual comparison strip use \(y=\phi_s(r y_*)\), \(0\le r\le1\). Here \(\phi_s\) is the time-one flow of the vector \(d+R_{-\nu s}he_1-y_*\) times the stated cutoff. The entire chord traversed by the launch is in \(\overline B(d,h)\), so the cutoff gives the required endpoint exactly. For each \(s\) the time-\(\tau\) maps, \(0\le\tau\le1\), descend smoothly at the deck and are the identity at the seams and outside \(B(d,2h)\). They fix a neighborhood of the rim and the outer section wall. Using the same vector field in the boundary collar, multiplied by a cutoff in its normal coordinate, extends the isotopy to the compact ball and through both collar sides. This reparametrizes the boundary and retains its physical trace as a subset of the puncture, while moving its marked outer curve. The comparison strip is embedded because each \(\phi_s\) is a diffeomorphism and distinct material bases stay distinct under the embedding. The construction allows the local section center \(d\) to move in the relabeling. The protected central rim, extending frame near it and the degree of each boundary component are preserved.

The unchanged rim has increasing \(s\), and its disk flux is
\[
 \Phi=P-\ell(p_*+\delta^4)-\Gamma=-C-\ell\delta^4\ge P-(105/64)\ell p_*>0.
\]
Orient the comparison strip by \(ds\wedge dr\). Its boundary is the positive rim plus the actual outer characteristic oriented by decreasing \(s\). The latter sees the same longitudinal primitive as the unrelabelled edge, since \(H=k=0\) on it. Its extra term is \(\oint\lambda(y)=\pi n h^2\), the positive area of the new angular turns counted with multiplicity. Thus Stokes on the actual marked strip gives \(-\ell\delta^4+\pi n h^2\). Relative to R27 the signed strip gain is exactly \(e=\pi n h^2\), so \(e-\Phi-\ell\delta^4=A_*>0\). The once-covered outer edge satisfies Proposition E.5 on the geometry and marking used for this integral.

## Returning wall, disk averages and adverse measures

The whole material disk \(|u|\le R\) is invariant. Its rim is outside the drive and new height support, where \(Xv=q'+\omega Ju\) has normal component \(q'\cdot(u/R)\), exactly the radial component of the translated wall velocity. Its section area on the actual folded face stays \(A=\pi R^2\) because \(dt=B'(G)dG\) and \(dv=du\) on a fixed section. Its transverse footprint is still \(q(s)+D_R\), with the same complete escape and reentry. Each traversal carries net area \(A\) across the old footprint. The shear can separate points on a section in physical \(t\) without changing its flux area.

Before the shear the translated height is \(\widetilde f(s,v)=f(s,v-q)+g-[q',v-q]\). Its section average is \(\fint_{D_R}f+g\), and on the wall with \(F_b=p_* -\mu R^2/\delta^2\) one finds
\[
 \frac1{2A}\oint_{\partial(q+D_R)}\widetilde f\,v\cdot n\,d\sigma
   =F_b+g+[q,q']/2 .
\]
Indeed \(v\cdot n=R+q\cdot n\) and \(\int n_in_j\,d\sigma=\pi R\delta_{ij}\). The linear determinant height times \(q\cdot n\) contributes \(A[q,q']\) before division by \(2A\). This gives the wall term in the average of \(\widetilde f-a-v\cdot\nabla_v\widetilde f/2\) by planar divergence at every material section. The new height has no wall term and has zero integral over each section, because its support is interior and
\[
 \int k\,dA=2\pi\int_{I_0-w}^{I_0+w} k(I)\,dI=0
\]
by oddness about \(I_0\). The shear changes the primitive by an exact term. In particular both the full scaled height average and the whole wall integral give the old signed numerator even though the pointwise rate and clock on the altered part of the disk change.

The probability \(D_k\,|ds\wedge dA|/(\ell A\langle D_k\rangle_R)\) pushed to the actual full disk suspension is physically invariant. Material area-time is preserved by \(X\), and the change to \(K\) multiplies the positive density by \(D_k\). For any primitive \(\beta\) of the full trace, its exact difference from the chart primitive integrates to zero. The old disk average of \(H\) is \(J_\zeta/4\), where \(J_\zeta=\int_1^{9/4}\zeta(v)(1-v)(1-3v)\,dv\in(0,225/64)\). The odd term in the drive and the inner radial integral both vanish. The exact mean is consequently
\[
 \frac{c+\delta^4J_\zeta/2}{\langle D_k\rangle_R}
  <\frac{2p_*-a}{\langle D_k\rangle_R}\le -\frac{63a}{64\langle D_k\rangle_R}<0 .
\]
The denominator is the new physical clock. The B15 noncircular disk, core disk, their invariant probabilities and the three displaced core characteristics are identically the R26 ones, including their clocks, because their entire domains miss the edit. The original B15 bound is at most \((c+5\delta^4/3)/\langle D_{\rm R26}\rangle_{\rm B15}<0\). The original tapered support is likewise disjoint from the edit. The entire old undriven annulus between \(3\delta/8\) and \(R\) retains its two invariant walls, though its internal trajectories can change in the support. Its area suspension retains numerator \(c\) by the same zero integral and wall argument. The constant-\(y\) orbits outside the new shell retain their R26 action \(C\) and physical clock. Within the shell a fixed \(y\) can be characteristic only at \(k'(I)=0\), with circulation \(C+\ell k(I)<0\) there.

The disk \(B(d,2h)\) is itself invariant in the rotating coordinates and has returning circular wall. For its area probability, both the centered angular primitive and the time-weighted density give numerator \(c\). In fact if \(I_b=2h^2\), then \(\int_0^{I_b}(k-I k')\,dI=2\int_0^{I_b}k\,dI-[I k]_0^{I_b}=0\). Its exact physical mean is \(c/\langle D_k\rangle_{B(d,2h)}<0\). More precisely, each positive radius has return angle \(\ell k'(I)\) in increasing material orientation. If \(\ell k'(I)/(2\pi)=m/j\) in lowest terms, its periodic trajectories close after \(j\) turns, with action \(j\ell(c+k-I k')\) and period obtained by integrating \(D_k\) over those \(j\) turns. An irrational angle gives an invariant circle suspension, whose probability in \((s,\theta)\) uses density \(D_k\) and has mean \((c+k-I k')/\langle D_k\rangle_I\). The same formula gives the sign of the angle-averaged probability at rational radii. At the center the characteristic is stationary in rotating coordinates. For the smooth transition the exact sign criterion is the sign of \(c+k-I k'\), with \(k'=-\nu(\chi(x)+x\chi'(x))\), \(x=(I-I_0)/w\).

The smaller invariant disk \(B(d,h)\) has the positive marked orbit on its returning wall. Its area probability has exact physical mean
\[
 \frac{c+\dfrac{2}{I_0}\displaystyle\int_0^{I_0} k(I)\,dI}{\langle D_k\rangle_{B(d,h)}}.
\]
The area element in the centered polar chart is \(dI\,d\theta\), and integration by parts gives this numerator because \(k(I_0)=0\). The bound \(|k|\le p_*/128\) puts the numerator at most \(c+p_*/64\le105p_*/64-a<0\). Its wall consists of positive one-turn orbits, each with the same closed action \(A_*\) and its own positive physical period.

There is a strictly adverse active radius, beyond the unchanged parts of this subdisk. On the outer transition \([I_0+w/2,I_0+w]\), the height rises from \(-\nu w/2\) to zero, so by the mean value theorem \(k'=\nu\) somewhere in its interior. At its first endpoint \(k'=-\nu\), and continuity yields another interior point with \(k'=2\pi/\ell>0\), since \(n\ge2\). There \(k<0\) and the simple one-turn physical orbit has action \(C+\ell k-2\pi I<C\). All radii in a neighborhood with \(k'>0\) have strictly negative suspension means, with numerator below \(c\). This includes rational and irrational return angles within the range from zero to \(\nu\). No uniqueness of a transition radius is needed or implied by the specified monotonicity of \(\chi\).

In particular, invariance of the full disk probability puts the minimum of every common physical-time action average at most its strictly negative mean, and the same bound applies to the minimum of every smooth real gauge. The positive marked return therefore cannot supply positive least boundary action on this ball. The final signs require the actual curvature of the marked strip and the physical time density in the changed trace. The native form-specific enclosing ball and compact exterior zero exclusion are outside this calculation.
