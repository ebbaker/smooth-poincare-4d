# QAF-E70 · A positive path with constant flux at the original cut

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded non-author E70 under B23. The [R27 request](REQUEST_R27_E70_20261201.md), blob **410c4c1448ff**, designates GPT-6.2 Sol/ultra. The lead also asked for an independent check of the flat-cut correction. Exact serving variant and effort are unavailable. Checkout **e44375e3bdc3**. Inputs are the actual [E38 exterior](RETURN_E38_MATCHED_COMPLEMENT_20261201.md), blob **472a0bb38806**, [E57 ball](RETURN_E57_ONE_DISK_REPLAY_20261201.md), blob **12152287c43a**, [E59 inlet clearance](RETURN_E59_INLET_FACTORIZATION_20261201.md), blob **80cc1450a497**, [E64 band path](RETURN_E64_BAND_PATH_20261201.md), blob **9df6b9b43784**, and [E67 transport](RETURN_E67_MOVING_CUT_20261201.md), blob **2b62d0b6fbf2**.

Both corrections give a smooth path of positive exact curvatures with flux \(\pi^2s^4\) at the original marked cut for every parameter. The flat-cut construction preserves the square pointwise and needs no displacement. The graph construction permits arbitrarily small displacement with a prescribed strict radial clearance. Both use a literal radial column strictly inside the declared disk and preserve the full endpoint primitives. The flux constraint alone leaves a relative characteristic transport obstruction.

## A literal column on the actual band

Keep the original \(q\)-Cartesian marking on the smooth oriented twice-punctured minus Miller–Schupp specimen and the auxiliary E57 comparison in the same marking. Write \(s=1/128\), \(I=r^2/2\), \(I_0=s^2/2\), and \(V_0=\pi^2s^4\). Choose the declared round disk \(U\) with closure in a fixed, strictly buffered E59 literal regular inlet patch. Take a closed two-sided band \(K_r=[a,b]\) with \(0<a<s<b\), with a larger open band inside the common native literal clearance and the E57 open agreement. The literal native primitive there is \(\lambda_{\rm std}=\tfrac12\iota_E(dx^{12}+dx^{34})\) on the whole angular patch. The widths can be fixed before shrinking disks about a point in that patch.

For each actual \(B=B_U\), the positive E57 comparison is literal near \(K_r\times(S^3\setminus U)\). Compactness and the same agreement on a slightly larger closed band provide a smaller concentric disk \(U_0\Subset U\) such that \(B=A'\) near the closed shell complement of \(U_0\) on that larger band. In detail, a compact angular rim times the larger closed band has an open equality neighborhood, so a positive angular distance into the disk can be included simultaneously at all those radii. This distance may depend on the comparator. E64, applied with \(U_0\) as the relative hole, supplies a jointly smooth genuine positive path \(A_v\) between \(B\) and \(A'\), \(0\le v\le1\), on an open neighborhood of \(K_r\times S^3\), fixed near that larger angular held complement. Take stationary parameter end germs as in E64. Choose an angular point \(n_*\) in the nonempty open rim \(U\setminus\overline U_0\). An angular neighborhood of \(n_*\) times the whole band is then literal for the full path, both radial components included. Alternatively one may start with an E57 comparison for \(U_0\) chosen before running E64.

Use a unitary change of the auxiliary Cartesian coordinates taking \(n_*\) to the direction \((1,0)\) in \(\mathbb C^2\), as a coordinate description of this small column only. It preserves \(\lambda_{\rm std}\), the physical radius and the orientation. This leaves the original boundary marking in place. Use the corresponding regular chart
\[
 (I,t,W)\longmapsto e^{it}(\sqrt{2I-|W|^2},W),\qquad
 W=x+iy,\quad
 \eta=(x\,dy-y\,dx)/2,\quad \omega=dx\wedge dy.
\]
Here \(\lambda_{\rm std}=I\,dt+\eta\), with positive volume \(dI\wedge dt\wedge\omega\). The ray of \(n_*\) has \(t=0,W=0\) for every radius. A sufficiently small physical product \(P=(t_-,t_+)\times D\), where \(D\) is a round transverse disk about zero, has the closure of its whole lift over \(K_r\) strictly inside the literal angular neighborhood. Indeed, over all \(r\in[a,b]\) its angular coordinates are \(t,\widehat W=W/r\), and \(r\ge a>0\) gives the same small upper bound for \(|\widehat W|\) at every radius. The open band for the path can retain this column by the same strict margins. For shrinking \(U\), the temporal and transverse widths of the column may shrink, but its radial width in this construction is the preselected common width. If the comparator or disk is fixed without literal inlet clearance, that clearance is a required geometric premise. [E59 literal patch and angular lifts](RETURN_E59_INLET_FACTORIZATION_20261201.md#placement-and-complete-closed-germs)

## Flat-cut flux correction

Choose \(\beta\in C_c^\infty(P)\), \(\beta\ge0\), with \(J_\beta=\int_P\beta\,dt\wedge\omega>0\). Define \(H_v=\int_{S_s} A_v\wedge dA_v\) with the outward cut orientation. It is smooth and equals \(V_0\) on both parameter end germs. On the whole common band use the primitive
\[
 \widetilde A_v=A_v+c(v)\,\beta(t,W)\,dt,\qquad
 c(v)=\frac{V_0-H_v}{2J_\beta},
 \tag{1}
\]
extending the added term by zero outside the physical column. Within the column the only curvature change is \(c(v)\,d_W\beta\wedge dt\). Since \(dA_v=dI\wedge dt+\omega\) there, the square stays
\[
 (d\widetilde A_v)^2=2\,dI\wedge dt\wedge\omega
\]
throughout the support for every real amplitude \(c(v)\). Two \(dt\) factors kill the mixed contribution against \(dI\wedge dt\), and \(\omega\wedge d_W\beta=0\) in the two transverse dimensions. Support is angularly strict throughout the band and permits zero extension across the physical sides. The correction is defined throughout the radial band, whose two radial ends are free at intermediate parameters.

On the closed physical cut let \(\delta=c(v)\beta\,dt\) be the added tangential primitive. Stokes gives \(\int A_v\wedge d\delta=\int\delta\wedge dA_v\), and \(\delta\wedge d\delta=0\) pointwise. Consequently
\[
 \int_{S_s}\widetilde A_v\wedge d\widetilde A_v
       =H_v+2\int_{S_s}\delta\wedge dA_v=H_v+2c(v)J_\beta=V_0 .
\]
The coefficient is identically zero on the stationary parameter end germs. The full primitives \(B,A'\) are therefore retained there through the band, and the full band outside \(U\) stays literal. Supports miss \(C\) and \(J\). They also miss the later E59 slot if it was prescribed disjointly from \(U\). The original native marked end, attachments and cap germs are those of the fixed exterior. The amplitudes and curvature coefficients need no uniform bound as \(U\) shrinks. The construction prescribes flux on \(S_s\) and imposes no flux condition at any other radius.

## Flux correction using a small graph

In the same fixed physical column take a nonnegative \(\beta\) as above. Choose a nonzero smooth angular function \(0\le\theta(n)\le1\) compactly supported in a portion of the column where all radial lifts over \(K_r\) have \(\beta(t,W)\ge\beta_*>0\). Such a subcolumn exists by first choosing \(\beta\) positive on a smaller physical product about \(t=0,W=0\), then taking \((t,\widehat W)\) small enough that \((t,r\widehat W)\) lies in that product for every \(r\in K_r\). Set
\[
 \bar A_v=A_v+k(v)(I-I_0)\,\beta(t,W)\,dt
\]
on the band, with zero extension outside the physical column and \(k\ge0\). The curvature in the changed region is
\[
 (1+k\beta)\,dI\wedge dt+\omega
       +k(I-I_0)d_W\beta\wedge dt,\qquad
 (d\bar A_v)^2=2(1+k\beta)\,dI\wedge dt\wedge\omega.
 \tag{2}
\]
In particular the sign holds above and below \(I_0\), with the cut primitive and tangential curvature both unchanged before moving the cut.

For a real displacement \(z\) use the oriented graph \(S(z)\) of \(r=s+z\theta(n)\). Take \(0<\delta<\min(s-a,b-s)\) and \(|z|\le\delta\), small enough for the preferred strict clearance. The swept support of the graph lies in the literal column. Use \(\widehat W=W/r\) there. Since \(dI\wedge dt\wedge dx\wedge dy=r^3\,dr\wedge dt\wedge d\widehat x\wedge d\widehat y\), Stokes and (2) give
\[
 \int_{S(z)}\bar A_v\wedge d\bar A_v
       =H_v+P_0(z)+k(v)P_\beta(z),
\]
where
\[
 P_j(z)=\int \int_s^{s+z\theta(n)}2r^3\,q_j(r,n)\,dr\,
                         dt\,d\widehat x\,d\widehat y,\qquad
 q_0=1,\quad q_\beta=\beta(t,r\widehat W).
 \tag{3}
\]
The outer integral can be taken over the common angular chart. For \(z<0\) the signed inner integral runs inward with its negative sign. Both functions vanish at zero and are strictly increasing. In particular \(P_\beta'(z)\ge m_\beta>0\) for \(|z|\le\delta\), by the positive lower bound for \(\beta\), the positive minimum radius, and the integral of \(\theta\). This argument applies to graphs with nonconstant \(\theta\). Angular derivatives of the graph do not appear in the swept-volume integral.

Let \(\Delta(v)=V_0-H_v\). Take a smooth nonnegative cutoff \(\kappa(v)\) equal to one on the compact support of \(\Delta\) and identically zero near \(v=0,1\). Set \(k(v)=K\kappa(v)\) for a constant with \(K m_\beta\delta>\|\Delta\|_\infty\). Where \(\Delta\ne0\), the map \(z\mapsto P_0(z)+k(v)P_\beta(z)\) brackets \(\Delta(v)\) strictly on \([-\delta,\delta]\). Where \(\Delta=0\), its unique solution is \(z=0\) even if \(k=0\). The implicit function theorem applies everywhere because \(P_0'(z)+k(v)P_\beta'(z)>0\). It gives one smooth solution \(z(v)\) with \(|z(v)|<\delta\) and zero on both parameter end germs. Any fixed positive clearance less than the available collar can thus be retained, and the maximum displacement can be made arbitrarily small by increasing \(K\). This small displacement does not itself bound the change of trace created by the amplified mixed coefficient in (2).

Take a smooth radial cutoff \(\rho\), equal to one near \(s\) and supported strictly inside \((a,b)\). Upon also requiring \(\delta\|\rho'\|_\infty<1\), the map
\[
 \Gamma_v(r,n)=(r+z(v)\rho(r)\theta(n),\,n)
\]
is a smooth orientation-preserving diffeomorphism of the band. Indeed its radial derivative is positive and it fixes both radial end collars. It is identity near the held angular complement, near \(C\) and \(J\) after extension by identity, and at the two parameter end germs. The family \(\Gamma_v^*\bar A_v\) has positive exact curvature and its cut flux equals the graph flux \(V_0\). Its two parameter end germs and its full agreement off \(U\) are literal. This checks the graph construction in a physically buffered column, including the two distinct signs of radial displacement.

## Characteristic data and the remaining transport test

For the flat correction on the isolated literal box, the characteristic with volume \(dt\wedge\omega\) is \(Y=\partial_t+Z\), with \(\iota_Z\omega=d_W(c\beta)\). Its local passage is complete, with longitudinal speed one and the side and both ordered face germs literal. If \(c\ne0\), its absolute local exit map is nontrivial. To see this, denote \(G=c\beta\) at the fixed parameter and let \(S(w)\) be the local trajectory action after subtracting \(I_0(t_+-t_-)\), with the side normalization zero. Variation of trajectories, whose tangents are in the curvature kernel, gives \(dS=\psi^*\eta-\eta\) for the local exit \(\psi\). The transverse flow preserves \(\omega\), so changing variables along it and using support of \(G\) yields
\[
 \int_D S\,\omega
   =\int_{t_-}^{t_+}\!\!\int_D (G+\eta(Z))\,\omega\,dt
   =2cJ_\beta .
\]
Here \(\int_D\eta(Z)\omega=\int_D\eta\wedge d_W G=\int_D G\omega\). Identity exit would give \(dS=0\) and hence \(S=0\) on the connected disk by its side value, contradicting \(2cJ_\beta\ne0\). This concerns the chosen literal local box. The full marked entry and exit through the unresolved portion of \(U_0\), trapped orbits there, the full characteristic action and the mixed derivatives used by E67 are still undetermined. In the graph method, the pre-move perturbation preserves the cut characteristic exactly, while the pullback from the moved graph can change the cut trace.

Constant scalar flux cannot force zero E67 radial speed at the original cut. As a relative control in the actual literal column, append a based loop at \(A'\) of the form \(A'+c(v)\zeta(t)\varphi(W)dt\), where \(\zeta,\varphi\) are smooth compactly supported in the product, \(\int\zeta\ne0,\ \int\varphi\,\omega=0\), and \(\varphi\ne0\). Let \(c\) vanish near the parameter endpoints and have an interior zero crossing with \(c'\ne0\). The same square computation and Stokes give positive curvature and constant flux for the loop. At the crossing the form is literally \(A'\). A straight native characteristic through the positive or negative part of \(\varphi\), extended to endpoints outside \(U\) in the E59 inlet, sees a nonzero integral of \((\partial_v a_v)(Y)\) along that chord. Every compactly supported relative angular gauge has zero integral of \(Yf_v\) on it by its zero endpoint values. The E67 numerator therefore cannot vanish everywhere on the cut for this path at the crossing. This control tests tangency of the Moser vector to the fixed cut; it allows motion with possible clearance.

Since each slice flux of a positive path is strictly increasing with \(r\), the constant cut flux gives \(H_v(a)<V_0<H_v(b)\) for any two band radii \(a<s<b\), satisfying the necessary Stokes inequalities of E67 at all \(v\). A verified backward transport or an alternative full-primitive gluing across the physical cut remains the next input. The [sole register](../REGISTER.md) owns E40/E41 release and compact native reconstruction.
