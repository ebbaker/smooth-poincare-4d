# A folded second face of the extended disk ball

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex. Selected lead retained, exact serving variant and effort unavailable. E50 and E53, at input revision 7c644bae2097. [Frozen geometry](../research-progress/handoffs/DLP_R26_SECOND_FACE_20261201.md) · [Frozen strip comparison](../research-progress/handoffs/DLP_R27_RIM_FLUX_20261201.md) · [Signed actions and moving wall](DLP_B17_SECOND_FACE_ACTION_20261201.md) · [Independent face replay](../reviews/DLP_B17_SECOND_FACE_REPLAY_20261201.md) · [Independent strip replay](../reviews/DLP_B17_RIM_FLUX_REPLAY_20261201.md).

## The compact side and the fold

Work on an oriented smooth Riemannian puncture with the exact B13 preparation, signed pole coefficient, fixed cap and end, positive primitive period \(P=\ell a\), embedded spanning disk and complete twisted zero circle \(Z\). Use the original [positive disk marking \(j_\delta\)](DLP_R13_EXTENDED_DISK_AND_MOMENTS_20261201.md) of the closed unit four-ball, extended across its boundary. The native reflected minus Miller–Schupp specimen still lacks this form-specific localization for its original \(Lu_1\). Its restored \(S^1\times S^2\) seam has positive integrated helicity; the compact zero set away from the corrected end is unresolved. [Native owner's ball intake](../01_named_spheres_and_variants/notes/LCP_B21_NATIVE_BALL_INTAKE_20261129.md) · [Latest owner comparison](../01_named_spheres_and_variants/continuation-notes/RESTORED_CRADLE_AND_AUXILIARY_CLEARANCE_20261129.md).

In the negative-axis tube write \(\Omega=ds\wedge dp+du_1\wedge du_2\), using the base length \(\ell\) and the deck identification \(u\mapsto-u\). The disk frame, its winding, \(\mu=p_*/4,\ b=1/4,\ \omega=-2\mu/\delta^2\), and the primitive period are those of B13. Here \(p_*=c^2/2\le a/128\). On the tracked section \(|u|\le R=\delta/2\),
\[
 F(s,u)=p_*-\mu |u|^2/\delta^2+\delta^4 H(Y),\qquad
 Y=R_{-\omega s}u/(b\delta).
\]
The same graph formula holds on a small enlargement, for example \(|u|\le 17\delta/32\), since the drive is already zero near its outer boundary. The old face uses \(p\le F\) as compact side and \(X=\partial_s+J\nabla_uF\) as the increasing-base characteristic. The physical orientation follows \(-X\). Choose one of the original admissible resonant thicknesses sufficiently small for the inequalities below. This is a comparison of the two images for the **same** \(\delta\), with no change of frame or base period. It applies to all sufficiently thin members of that preparation.

Use the fixed \(q,g,B\) in the E50 request. One choice of normalized step is the integral from 0 to \(x\) of \(\exp[-1/(v(1-v))]\) on \(0<v<1\), divided by its integral over the whole interval and extended by constants. Define \([b,d]=b_1d_2-b_2d_1\). On a neighborhood of the tracked face the new physical embedding has coordinates
\[
 v=u+q(s),\qquad G=F(s,u)+g(s)-[q'(s),u],\qquad t=s+B(G),\quad p=G.       \tag{1}
\]
The two semicircles of \(q\) lie in the stated disjoint intervals. Its farthest value is \(2\delta e_1\). It is constant there while the height rises and falls. Its antiperiodic extension and the periodic \(g,B(G)\) respect the original deck.

Here is one ambient extension specifying the previously unmeasured joining regions. Use the negative-axis Darboux coordinates on \(p\in[p_*/3,3p_*]\), \(|v|\le r_0\), for a sufficiently small fixed \(r_0>0\). On the axis these levels run along \(-\sqrt{2p}\) within the prepared product tube (\(4c\) already has clearance). Compactness and the inverse function theorem give a uniform transverse width on this interval, disjoint from the cap and the other sheets away from the outer disk collar. Reduce \(\delta\) in the resonant sequence so that \(6\delta<r_0\), \(\delta^4\|H\|_\infty\le p_*/32\), and \(5\delta\|q'\|_\infty<p_*/16\). Use smooth cutoffs equal to one on \(p\in[3p_*/4,9p_*/4],\ |v|\le4\delta\), supported in the interior of the preceding chart. For example, use the step above for the two height transitions and a radial step in \(|v|^2\) with support \(|v|<6\delta\). Denote their product by \(C\).

First take the time-one flow in an auxiliary isotopy parameter of \(C q(s)\cdot\partial_v\). Next take the time-one flow of
\(C\{g(s)-[q'(s),v-q(s)]\}\partial_p\).
On the tracked graph and its small enlargement, the full translation and the entire height path stay on the plateau. Indeed the original height differs from \(p_*\) by at most \(\mu(17/32)^2+\delta^4\|H\|_\infty\), and \(0\le g\le p_*\). Finally translate \(s\) by \(B(p)\) times a radial cutoff which equals one on \(|v|\le4\delta\) and vanishes from \(6\delta\). This last translation has an explicit inverse at fixed \((p,v)\). All three maps are smooth ambient orientation-preserving diffeomorphisms. Their composition \(\Psi\) gives the new positive marking \(j'=\Psi\circ j_\delta\) of the compact inside and of its two-sided collar. The same pole, end, line, cap and entire zero circle are retained since \(\Psi\) is supported in this zero-free tube. The preimage of \(Z\) is the old circle \(|z|=1/2,w=0\). The interior disk attachment and the parts of the round join in the support are included by the two cutoff flows, with the remaining parts given by \(j_\delta\). In particular the full marked trace and volume are \(j'^*\Omega|_{TS^3}\) and \(dV_{j'^*g_{\rm phys}|_{TS^3}}\). This construction makes no global symplecticity assumption on the cutoff flows.

At \(s=3\ell/8\), \(q=2\delta e_1,\ q'=g=0\). On the original tracked heights the final shear is off. An old point \((s,F(s,v),v)\), \(|v|\le R\), has inverse transverse coordinate \(v-2\delta e_1\) of norm at least \(3\delta/2\). This inverse path stays on the cutoff plateau. In the original collar the normal width is at most \(\delta\), and the chart is separated from the other sheets. Thus an entire segment of every old annular and displaced one-turn orbit is missing from the new boundary. The new closed orbits below are their images in material coordinates.

At the high section \(s=\ell/2\) all transported points have \(G>3p_*/2\) and \(|v|\ge3\delta/2\). The near and far sections are joined by smooth physical faces. To exhibit the fold, follow the E28 middle orbit \(u=b\delta R_{\omega s}(x_2,0)\), where \(x_2\in(0,1/8)\) is the middle root of \(12x^3-3x^2-8x+1=0\). Its old height \(F_i\) is constant. On the rising leg \(q'=0\), so \(dG/ds=g'\) along this orbit. At \(s_0=7\ell/16\) put \(p_0=F_i+p_*/2\). Take \(B(p)=-2(p-p_0)\chi_0(p)/g'(s_0)\) with a smooth bump equal to one near \(p_0\), supported in \((4p_*/3,8p_*/5)\) and narrow enough for \(\|B\|_\infty<\ell/128\). The height bounds and root interval put \(p_0\) inside this range. Then \(dt/ds=-1\) there and \(dt/ds=1\) on the unmodified leg. By continuity \(dt\) vanishes on the characteristic between the two. Here a fold refers to this reversal of the physical base projection. Its sign change suffices for the argument. This rules out a single smooth height graph over the physical \((t,v)\) coordinates along the whole passage. At the fold the material section \(s=\mathrm{const}\) stays transverse. Its symplectic area form is \(du_1\wedge du_2\). A clock obtained by dividing by the projected base speed would be singular.

## Area and signed action at the actual crossings

Set \(d=|q|=2\delta\sin(\theta/2)\) downstairs. At every material section the full transported area is \(A=\pi R^2\). Its part in the original transverse footprint \(|v|\le R\) has exact area
\[
 L(d)=
 \begin{cases}
 2R^2\arccos(d/(2R))-\tfrac d2\sqrt{4R^2-d^2},&0\le d\le2R,\\
 0,&d\ge2R.
 \end{cases}
\]
Indeed the two translated circular segments are sectors minus triangles. Their area derivative in the overlap region is \(-\sqrt{4R^2-d^2}\). Hence the net area crossing out is \(A\), and the net returning area is \(A\), with the outward physical traversal in decreasing \(s\). From \(\theta=\pi/3\) through \(5\pi/3\) the two footprints have zero area in common. This accounts for the entire section even if individual trajectories recross the cylinder. The endpoints of the actual outside subarcs satisfy \(|u(s)+q(s)|=R\); this is a physical transverse-coordinate test also at the folded levels. On the moving semicircles the shear is off. The transported area at fixed \(s\) throughout the fold is the flux area of that material section, which can have varying physical \(t\).

Let \(D'>0\) be the density of \(j'^*dV_{\partial}\) in absolute material coordinates \(|ds\,d^2u|\), calculated by the positive Gram determinant of (1) in the original physical metric. The signed outward form is \(-D'\,ds\wedge du_1\wedge du_2\). Equation (1) pulls \(\Omega\) back to the B13 trace: the added term \(ds\wedge d_u(-[q',u])\) cancels the term from \(d(v_1)\wedge d(v_2)\); \(dB(G)\wedge dG=0\). Thus \(K'=-X/D'\) in these coordinates. Elapsed time from \(s_2\) down to \(s_1\) is \(\int_{s_1}^{s_2}D'(s,u(s))\,ds\) on that characteristic, including the fold, exits and reentries.

In the physical chart gauge \(\beta=(a-p)dt+[v,dv]/2\), (1) gives
\[
 j_{\rm face}'{}^*\beta=(a-F)ds+[u,du]/2+
             \{-g+[q,q']/2\}ds+dE,\qquad
 E=[q,u]/2+C_B(G),\quad C_B'(p)=(a-p)B'(p).
\]
The difference between this gauge and the original primitive is exact on the chart, by its longitude period. Both the chart choice and removal of \(dE\) can be realized by cutoff exact changes on the full sphere. For the outward arc above the physical action is the integral from \(s_1\) to \(s_2\) of
\[
 N'=p_*-a+\delta^4(H-Y\cdot\nabla H/2)+g-[q,q']/2                     \tag{2}
\]
plus \(E(s_1,u(s_1))-E(s_2,u(s_2))\) in the displayed physical chart gauge. This formula also measures a single excursion cut at its **actual** entry and exit. In the gauge with \(dE\) removed, the endpoint term vanishes. Since \(-[q,q']/2=\delta^2(1-\cos\theta)\theta'/2\), the sufficiently thin condition
\(\delta^4\|H-Y\cdot\nabla H/2\|_{|Y|\le2}+\delta^2\|\theta'\|_\infty\le p_*/2\)
gives \(N'\le5p_*/2-a<0\) along each leg, including every crossing. Dividing its integral by the elapsed time gives the rate in the outward physical clock. Different primitive gauges change open-arc values by the actual endpoint differences. They give the same signed action on a closed orbit and the same invariant mean.

The height gain and the signed transverse area gain over a full outward turn total
\[
 \Gamma=\int_0^\ell g\,ds-\tfrac12\int_0^\ell[q,q']\,ds
        =\ell p_*/8+\pi\delta^2 .                                      \tag{3}
\]
Each half in material \(s\) contributes \(\Gamma/2\) before the endpoint terms. The first term uses the symmetry of the two smooth steps. The origin shift in the second integral is retained. The actual full-disk probability, its moving-wall integral and the actions of the displaced core and annulus are derived in [E51](DLP_B17_SECOND_FACE_ACTION_20261201.md). All regions of the sphere enter the definition of \(K'\). This probability is supported on a closed invariant subset, so arbitrary fields or primitive differences on the remaining attachments or rounding cannot change its integral. For any permitted common physical normalization and identification in the Appendix E transfer test, write its mean as \(-\gamma<0\). The target integral of each affine drift is zero. Integrating the positive control's trial rate against the target probability then gives
\[
 \|L'-L_+\|_\infty+|a_{\rm aff}|\|w'-w_+\|_\infty\ \ge\ \mu_1+\gamma .
\]
This tests transfer without fitting data away from the support. In the original round disk marking the two signed B16 coefficient circles retain their pulled-back two-forms: the inner fiber is untouched, and (1) preserves the ambient two-form near the full rim. The original signed-pairing exclusion therefore survives there. No new global Hopf moments are required for the sign decision.

## A flux constraint on attempts with larger swept area

Let \(\Delta'\) be the image under \(j'\) of the **whole** central parameter disk \(w=0\), with its original orientation. On its outer rim \(u=0\), \(s\) increases. Stokes gives its signed flux directly from that rim in the original primitive class,
\[
 \Phi'=\int_{\Delta'}\Omega=P-\ell(p_*+\delta^4)-\Gamma>0 .             \tag{4}
\]
For the inequality use \(\pi\delta^2/\ell=p_*/[2(2N_0+1)]\), \(p_*\le a/128\), and the thickness bound above. The inner disk up to \(s_{\rm ax}=c\), in the old axial coordinate, retains its original flux \(P-\ell p_*\).

Fix the actual annular orbit \(Y_*=(7/4,0)\), with radial strip \(u=b\delta R_{\omega s}\,rY_*\), \(0\le r\le1\). Give the strip orientation \(ds\wedge dr\). Its inner rim is oriented by increasing \(s\); its outer orbit is oriented by decreasing \(s\), the outward physical direction. In the pullback of \(\Omega\), the radial derivative of \(-\mu |u|^2/\delta^2\) cancels the rotation contribution from \(du_1\wedge du_2\). The remaining integrand is \(\delta^4\partial_r H(rY_*)\,ds\wedge dr\). Integrating across the driven part, the taper and the undriven collar gives \(\ell\delta^4[H(Y_*)-H(0)]=-\ell\delta^4\). Formula (1) preserves this integral on the folded strip. Its boundary and (4) give the exact signed action of the orbit \(\gamma'\):
\[
             \oint_{\gamma'}\alpha+\Phi'=-\ell\delta^4 .                 \tag{5}
\]

For another embedded marked ball let the image disk bound the same marked inner rim, and suppose the outer boundary of its comparison strip is a once-covered closed characteristic of the true trace in the indicated outward direction. If \(e\) is its oriented strip integral minus the original strip integral, Stokes now gives \(\oint_{\gamma'}\alpha=e-\ell\delta^4-\Phi'\) with the new disk flux \(\Phi'\). Consequently strict positivity requires \(e>\Phi'+\ell\delta^4\) on this marked pair. Exact preservation forces the disk flux below \(-\ell\delta^4\). A positive disk flux alone certifies failure if the strip is preserved; loss of the marked return requires its own dynamical test. This compares signed two-dimensional integrals on specified surfaces. It does not impose a sign on the disk flux of a general enclosing ball. [Independent strip integration](../reviews/DLP_B17_RIM_FLUX_REPLAY_20261201.md)
