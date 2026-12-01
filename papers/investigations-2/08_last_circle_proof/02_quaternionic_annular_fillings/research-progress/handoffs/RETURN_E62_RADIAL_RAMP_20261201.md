# QAF-E62 · Signed radial ramp with an exact relative gauge test

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded non-author E62 under B23. The [R23 request](REQUEST_R23_E61_E63_20261201.md), blob **02b5e0ec84aa6**, designates GPT-6.2 Sol/ultra. Exact serving variant and effort are unavailable. Checkout **e44375e3bdc3**. Inputs are the fixed [E38 native exterior](RETURN_E38_MATCHED_COMPLEMENT_20261201.md), blob **472a0bb38806**, [E57](RETURN_E57_ONE_DISK_REPLAY_20261201.md), blob **12152287c43a**, [E58](RETURN_E58_DISK_REPAIR_REPLAY_20261201.md), blob **214bb4476133**, and the [disk-repair manuscript](../../manuscript/disk_repair.tex), blob **54e4a56bdc80**.

A radial comparison ordinary differential equation gives a necessary and sufficient scalar test for a prescribed gauge when the mixed product is positive throughout the band. Allowing the gauge to vary gives an exact signed test for the whole monotone scalar interpolation, including mixed products of either sign. The test takes a minimum over positive measures subject to a relative directional-derivative condition. There is an admissible smooth change of an actual E57 comparator for which the test fails for every scalar ramp and every such gauge.

## The actual E57 band and the signed inequality

Keep the fixed smooth real primitive \(A'\) on the oriented twice-punctured minus Miller–Schupp specimen in its original \(q\)-marking. Choose an E57 ball \(B=B_U\) on the auxiliary positive Cartesian copy with its central germ at \(J\), its full rounded held set \(C\), and exact cut flux \(\pi^2s^4\), \(s=1/128\). Use the true inward band \([a,s]\), \(a=s-e\), and the angular lift of \(U\) in its free cone. The angular coordinate disk \(U=\{|u|<\epsilon\}\) has closure \(K\) with positive coordinate volume \(\nu=du^1\wedge du^2\wedge du^3\). The four-dimensional orientation is \(dr\wedge\nu\). The scalar \(e\) is a physical radial width. E57 matches the full primitives on an open neighborhood of the closed band off \(U\), so they agree near its rim uniformly on this fixed band. [E57 band and held volume](RETURN_E57_ONE_DISK_REPLAY_20261201.md#uniform-radial-width-from-the-held-volume-slack)

Write \(A_0=B,\ A_1=A'\), \(D=A_1-A_0=q\,dr+\alpha_r\) and \(dA_i=dr\wedge p_i+b_i\). For the affine interpolants in \(0\le v\le1\), set
\[
 \iota_{Y_v}\nu=b_v,\qquad
 h(r,u,v)=p_v(Y_v),\qquad g(r,u,v)=\alpha_r(Y_v).
\]
Use a smooth nondecreasing \(\chi:[a,s]\to[0,1]\), with plateaus \(0\) near \(a\) and \(1\) near \(s\). For a smooth angular gauge \(f(r,u)\) supported in a compact subset of \(U\) uniformly in \(r\), put
\[
 \widetilde A=B+\chi D+\chi' f\,dr .
\]
One can choose \(f\) as the restriction of a family depending smoothly on \(r,v\) to \(v=\chi(r)\). Only its angular derivative enters the curvature. Differentiating the last term contributes \(-\chi'\,dr\wedge d_u f\). Therefore the exact half-square, in the positive frame, is
\[
 \frac{(d\widetilde A)^2}{2\,dr\wedge\nu}
   =h(r,u,\chi)+\chi'\bigl(g(r,u,\chi)-Y_\chi f\bigr).
 \tag{1}
\]
For \(w=\chi'\ge0\) and \(c=g-Y_v f\), the constraints at fixed \(r,v\) are \(w<h/(-c)\) wherever \(c<0\), \(w>-h/c\) wherever \(c>0\), and \(h>0\) wherever \(c=0\). The inequalities apply at every \(u\in K\). A negative mixed product can require a positive minimum speed where \(c>0\). A zero of \(Y_v\) precludes positivity at that \(r,u,v\) for every \(w\) and \(f\).

Both endpoint products \(h_i=p_i(Y_i)\) have strictly positive minima on the compact band. The exact identity
\[
 h=(1-v)h_0+v h_1
       -v(1-v)(p_1-p_0)(Y_1-Y_0)
 \tag{2}
\]
gives positive neighborhoods of both endpoint values of \(v\) by smoothness. In particular slow transitions there are allowed for each fixed comparator and smooth gauge. The native endpoint supplies the \(v=1\) positivity. Equation (2) exposes the additional signed term in the middle. The displayed primitive fixes the full \(B\) germ on the lower plateau and the full \(A'\) germ near and across the cut, as well as the whole matched complement off \(U\) on the band. Its modification misses \(C\) by the free-cone property and misses \(J\) since \(a>s/4\). If \(U\) is placed as in E59, modifications inside this cone over \(U\) also preserve the prescribed later literal slot on the common E59 subband. The original exterior, compact carrier, marked end, attachments and cap germs are those of E38. [E59 disjoint slots and physical clearances](RETURN_E59_INLET_FACTORIZATION_20261201.md#placement-and-complete-closed-germs)

## The optimized scalar ramp for a prescribed gauge

Suppose \(h>0\) on \([a,s]\times K\times[0,1]\). A prescribed smooth gauge \(f(r,u,v)\), for example the same-disk gauge of E58, gives
\[
 k(r,v)=\max_{u\in K}\frac{[-c(r,u,v)]_+}{h(r,u,v)},\qquad
 \chi'(r)\,k(r,\chi(r))<1.
 \tag{3}
\]
Only the negative part of the signed gauge term spends radial width. The compact maximum is Lipschitz in \((r,v)\), since the denominator has a positive minimum and the smooth data have bounded derivatives. Extend \(k\) by clamping \(r\) to \([a,s]\). Solve
\[
 \rho'(v)=k(\rho(v),v),\qquad \rho(0)=a,\qquad 0\le v\le1.
 \tag{4}
\]
There is a smooth ramp with both plateaus satisfying (3) if and only if \(\rho(1)<s\). In particular a crossing at \(s\) with equality in (4) has insufficient width. The usual signed pointwise constant test comes from replacing \(k(r,v)\) by its supremum. A simpler sufficient variable-speed test is \(\int_0^1\max_{r\in[a,s]}k(r,v)\,dv<e\). Equation (4) also uses where the adverse correction occurs in the physical radius.

For necessity let \(D_\rho(r)=r-\rho(\chi(r))\). If \(L\) is the radial Lipschitz constant of \(k\), then
\[
 D_\rho'(r)\ \ge\
 1-\chi'k(r,\chi)-L\chi'|D_\rho(r)|.
\]
The first two terms have a positive minimum on the compact interval. Since \(D_\rho(a)=0\), the derivative is positive at any zero. On the region \(D_\rho\ge0\), integration with the factor \(\exp(L\chi(r))\) gives \(D_\rho(r)>0\) for \(r>a\). Hence \(D_\rho(s)=s-\rho(1)>0\). This accommodates flat subintervals or vanishing ramp derivative.

For sufficiency use the strict margin in \(\rho(1)<s\). Start a little to the right of \(a\) and replace \(k\) by a smooth strictly positive majorant uniformly close to it on the relevant rectangle. The solution \(R\) of that modified equation stays below \(s\) at \(v=1\) by the Lipschitz bound and continuous dependence. Its inverse on \([R(0),R(1)]\), extended by constants, is a nondecreasing Lipschitz ramp with bounded speed and a uniform strict gap in (3) almost everywhere. Convolving in \(r\) with a sufficiently small nonnegative smooth kernel preserves the endpoint plateaus. Its derivative is the local average of the old speed. The continuity of \(k\) and uniform convergence of the smoothed ramp make the error in using the new \(k(r,\chi)\) in this average arbitrarily small. The strict gap therefore persists.

## Exact angular gauge freedom

Closure of \(b_v\) under the angular differential gives \(\operatorname{div}_{\nu}Y_v=0\). For fixed \((r,v)\), define a compact set of probability measures
\[
 \mathcal M_{r,v}
   =\left\{\mu\in\mathcal P(K):
       \int_K Y_v\varphi\,d\mu=0
       \quad(\varphi\in C_c^\infty(U))\right\}.
\]
This set contains normalized angular volume by integration by parts. It also contains normalized travel-time measures of characteristic segments with both endpoints on the rim and of closed interior orbits. Those assertions follow by integrating \(Y_v\varphi\) along the segment or orbit and using the endpoints. A Dirac mass at a zero of \(Y_v\) belongs to it as well. The use of relative gauges allows chords crossing the disk, even when their distributions are not invariant in a larger ambient flow.

At a fixed speed \(w>0\), existence of \(f\in C_c^\infty(U)\) making (1) strictly positive on \(K\) is equivalent to
\[
 \min_{\mu\in\mathcal M_{r,v}}\int_K(h+w g)\,d\mu>0 .
 \tag{5}
\]
Necessity follows by integrating (1). For sufficiency work in \(C(K)\) with the uniform norm. If the affine space \(h+w g-wY_v C_c^\infty(U)\) misses the open cone of strictly positive functions, Hahn–Banach separation supplies a nonzero continuous linear functional which is at least as large on the positive cone as on that affine space. Translation in both directions along the affine space forces the functional to annihilate \(Y_v C_c^\infty(U)\). Positive rescaling in the cone forces the functional to be positive and to evaluate \(h+w g\) at most zero. By the Riesz representation theorem, normalization gives a probability measure in \(\mathcal M_{r,v}\), contradicting (5). The minimum exists since \(\mathcal M_{r,v}\) is weakly closed in the compact space of probabilities on \(K\). At \(w=0\) the requirement is \(h>0\) on \(K\).

A local successful gauge remains successful on an open set of nearby \((r,v,w)\) by compactness and strictness. Along any smooth candidate ramp satisfying the pointwise tests, a finite smooth partition of unity in the radial variable patches the local choices. Derivatives of partition weights do not contribute to \(Y_v f\), and the union of the finitely many angular supports stays compactly inside \(U\). This provides the smooth strictly disk-supported gauge used in (1).

In particular the following inverse-graph criterion is necessary and sufficient for the **existence** of a smooth nondecreasing scalar ramp with angular gauge and literal plateaus. There must be a smooth graph \(R:[0,1]\to(a,s)\) with \(R'>0\) and
\[
 \min_{\mu\in\mathcal M_{R(v),v}}\int_K
            \bigl(R'(v)\,h(R(v),u,v)+g(R(v),u,v)\bigr)\,d\mu(u)>0
       \quad\text{for every }v\in[0,1].
 \tag{6}
\]
When \(h>0\) on the band, this is precisely
\[
 R'(v)> k_{\mathrm{opt}}(R(v),v),\qquad
 k_{\mathrm{opt}}(r,v)=
  \max_{\mu\in\mathcal M_{r,v}}
   \frac{[-\int_K g\,d\mu]_+}{\int_K h\,d\mu}.
 \tag{7}
\]
The denominator is positive by the hypothesis. With indefinite \(h\), each measure in (6) gives an affine inequality in the inverse speed \(R'\), with its slope given by \(\int h\,d\mu\). Thus lower and upper restrictions can both occur. A one-sided differential comparison such as (4) applies only under a premise ensuring upper speed constraints alone.

For necessity in (6), start from a successful smooth ramp and choose \([r_0,r_1]\Subset(a,s)\) with endpoints inside its \(0\) and \(1\) plateaus. On this interval change the ramp to a convex combination with the affine ramp from \(0\) to \(1\), using a sufficiently small positive weight on the affine ramp. The perturbed strictly increasing ramp preserves the original strict margin in (1) on this compact interval with the original \(f(r,u)\). Its inverse is a smooth \(R\), and multiplying (5) by \(R'\) gives (6).

For sufficiency invert \(R\) and patch smooth gauges along \([R(0),R(1)]\) using (5) and the same local strict margins. The gauge extends smoothly to a slightly larger radial interval since the local successful functions and radial weights can be chosen on neighborhoods of the endpoints. Extend the inverse ramp by constants outside \([R(0),R(1)]\). On the plateaus, the half-square is positive by endpoint positivity. This Lipschitz ramp has a uniform strictly positive gap almost everywhere in (1) on the closed band, with bounded speed. Mollify in \(r\) as in (3), keeping the smooth gauge fixed. The first term and the coefficient of the speed in (1) are uniformly continuous in \(r,u,v\). Hence the smoothed expression differs uniformly by a quantity tending to zero from the convolution of the old expression, including at a join. The strict margin and literal plateaus persist. A radial cutoff of the gauge outside the strictly larger active interval is harmless on the plateaus.

There is one directly computable mean constraint from flux. Let \(H_i(r)=\int_{S_r} A_i\wedge dA_i\) with the outward orientation, and identify the sphere by radial coordinates. For \(d_u\alpha_r=b_1-b_0\), integration by parts on the closed sphere, using support in \(U\), gives
\[
 \int_U g(r,u,v)\,\nu
    =\frac{H_1(r)-H_0(r)}2
       +(v-\tfrac12)\int_U \alpha_r\wedge(b_1-b_0).
 \tag{8}
\]
Indeed \(H_1-H_0=\int_U\alpha_r\wedge(b_0+b_1)\). At \(r=s,\ v=1/2\), the first term vanishes by the E57 flux match and the second vanishes by its coefficient. Thus normalized angular volume sees zero gauge contribution there for every gauge. The intermediate radii of a ramp need the actual slice data, and (5) also tests measures other than angular volume.

## An adverse smooth comparator on the true band

Start with any E57 ball for the chosen \(U\). Fix \(u_*\in U\). At \((r,u_*)\), \(Y_0\) and \(Y_1\) are both nonzero for all \(r\in[a,s]\) by positivity. Since the radial parameter runs over an interval, choose smooth positively oriented orthonormal frames with first axes along \(Y_0\) and \(-Y_1\), respectively. In these frames the map sending the second frame to the first, with diagonal factors
\[
 \ell,\quad \ell^{-1/2},\quad \ell^{-1/2},
 \qquad \ell=|Y_0(r,u_*)|/|Y_1(r,u_*)|,
\]
defines a smooth \(L_r\in SL(3,\mathbb R)\) with \(L_r(-Y_1)=Y_0\). Realize \(L_r\) as the angular derivative at \(u_*\) of a compactly supported angular diffeomorphism at each \(r\). For this, choose a smooth path from the identity to \(L_{r_*}\) for one fixed base radius, then follow \(L_r\) by a contraction of the radial parameter from \(r_*\) to \(r\), using stationary joins. For the resulting path \(L_{r,\tau}\), cut off the linear angular field \((\partial_\tau L_{r,\tau})L_{r,\tau}^{-1}(u-u_*)\) inside \(U\), with cutoff one near \(u_*\). Include a smooth radial cutoff that is one on \([a,s]\), supported away from \(J\) and inside the radial chart. The radial endpoints admit this extension because the data are smooth in neighborhoods of both band faces. The time-one diffeomorphism \(\Phi\) preserves \(r\), fixes \(u_*\) on each slice, and has the required derivative there by the linearization of the flow.

The comparison primitive \(\Phi^*B\) has positive square and is an admissible E57 ball. The support misses \(C\) and \(J\) and stays inside the angular disk. The cut is mapped to itself orientation-preservingly, so the exact flux is unchanged. At \(u_*\) its tangential two-form on each slice is
\[
 L_r^*(\iota_{Y_0}\nu)=\iota_{L_r^{-1}Y_0}\nu=-b_1 .
\]
Consequently the interpolated \(b_{1/2}\) is zero there at **every** radius of the true band. Any continuous scalar ramp with the two prescribed plateaus takes the value \(1/2\), and the half-square (1) vanishes there for all gauges and speeds. This controls the full scalar interpolation mechanism on this chosen member. The native primitive and its geometry were fixed throughout the test.

E57 supplies one smooth completion and exact scalar flux for any chosen disk. It supplies neither the mixed product and characteristic measures for an effectively controlled choice nor a verification of (6) for one comparison. A verified admissible graph or numerical or analytical enclosures proving its inequalities on one actual band would advance this route. A different tangential path through positive data is a separate B23 mechanism. E40 and E41 retain their independent full-trace and gluing requirements. The [sole register](../REGISTER.md) owns release status.
