# QAF-E25 · Independent signed-volume and aperture replay

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The executing Codex helper has no independently exposed serving variant or effort. Geometry baseline **ec84b4dcc67409ec7c87fe634469855632310ce2**, POLE atlas Git blob **e50de55e90f573703d98c04bc701818e281ce936**, and B04 **69d0f72c93e249acd31f8c2919830e01b0a3bc03**. This exact non-author replay concerns the unchanged smooth oriented native minus Miller–Schupp carrier with the two original caps, framings, closing, and marked north pole. Reconstructed both calculations from their input marks and requests before comparing the frozen authors' arguments. [Replay request](REQUEST_E25_STOKES_REPLAY_20261201.md) · [R08 specification](REQUEST_R08_E23_E24_20261201.md) · [Native atlas](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md) · [B04](../../../../01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md)

## Physical pieces and a simultaneous exact exterior

Take \(V=M\setminus\{p,q\}\), \(q=((0,3),e_3)\), and \(x=(X,Y-3,N_1,N_2)\) near \(q\). At \(q_-=((0,-3),e_3)\) take \(z=(X,Y+3,N_1,N_2)\). On both closed coordinate balls of radius \(1/64\) the outward sphere area is \(dN_1\wedge dN_2/N_3\), so the marked coordinate volumes are positive. The lower clearances to the outer and hole circles are \(63/64\) and \(\sqrt{10}-1/64-1/4\). Both exceed the rounding width \(3/128\). The colatitude is at most \(\arcsin(1/64)<1/32\), below the first enlarged attaching band. The opposite \(Y\) ranges separate the balls, and \(|Y|\ge3-1/64\) puts both off the marked pole chart. Thus the remote closed ball \(D^-_a=\{|z|\le a\}\), \(a=1/128\), and its \(2a\) enlargement are physical product-face sets disjoint from the held end, cap neighborhoods and aperture ball. On the remote ball prescribe
\[
 A_-=\tfrac{k}{2}\iota_{E_z}\sigma_z,\qquad
 \sigma_z=dz^{12}+dz^{34},\qquad k=R_*^2/a^2,\quad R_*=2R.
\]
Here \(R\ge32\) is the original end radius and \(E_z\) is centered at \(q_-\).

At \(q\) keep \(s=1/128,\ c=1\) and the original disk \(\mathcal D=\{n\in S^3:d(n,e_1)<1/16\}\). The R07 thick angular piece has a smooth compact enlargement \(P_0\) with connected boundary lying between radii \(s/2\) and \(3s/2\) and avoiding the smaller disk of angular radius \(1/32\) at every radius. Keep the marked end and both prescribed original Cartesian cap germs. The held sets are disjoint and have connected boundaries: the end sphere, the two cap seams, the aperture enlargement boundary, and the remote ball boundary. Reroute a transverse path to \((|x|,n)=(7s/4,e_1)\) around every held excursion along the corresponding boundary pushed into its free-side collar. Small disjoint enlargements preserve this argument. The ray with \(n=e_1\) tending radially to \(q\) avoids all held regions. Thus the free complement is connected and its single component exits every compact subset of \(V\). [R07 aperture](RETURN_E20_APERTURE_20261201.md) · [Geometry and prior exit replay](RETURN_E21_APERTURE_REPLAY_20261201.md)

Use the R07 positive coframe matching the two cap coframes, end, and aperture, with the frame corrections supported in their separately enlarged neighborhoods. On the enlarged remote ball the ratio to the prescribed coframe \(\sqrt{k}\,dz\) is a map to \(GL^+(4,\mathbb R)\). Since the ball contracts and \(GL^+\) is connected, use a smooth nullhomotopy of that ratio with a cutoff on the enlargement. This sets the model \(\Omega=k\sigma_z\) near \(D^-_a\) and preserves the other prescriptions. Cut off the five prescribed primitives to obtain a global \(a_0\). For a torsion-free connection use the derivative symbol \(\operatorname{Sym}(\nabla a_0)+\Omega/2\), whose alternating difference equals \(\Omega\). On neighborhoods of the held sets this is the actual jet of each full primitive. Nondegeneracy of the exterior-derivative symbol is an open invariant first-order relation for real one-forms, with its starting orientation preserved along a homotopy inside the full relation. The relative theorem of Eliashberg–Mishachev applies with the exit just checked. Its holonomic output is one smooth real primitive with positive exact curvature \(F=dA\) on \(V\), and literally agrees with the five primitives on held neighborhoods. In particular both caps and their actual signed seams are on the original carrier. The relative theorem provides exterior existence. [Theorem 7.2.4 and jet verification](RETURN_E14_SECOND_POINT_20261201.md#formal-jet-and-relative-theorem) · [Primary text, §7.2, p. 64](https://www.nzdr.ru/data/media/biblio/kolxoz/M/MD/MDdg/Eliashberg%20Y.%2C%20Mishachev%20N.%20Introduction%20to%20the%20h-Principle%20%28AMS%2C%20Graduate%20Studies%20in%20Math.%2C%20vol.%2048%2C%202002%29%28216s%29_MDdg_.pdf#page=78)

## Signed cut identity and strict deficit

Use \(r_\infty=|x_p|\) for the raw inverted coordinate at the marked pole. Inversion reverses the raw orientation and \(\beta_1=(dx_p^{12}-dx_p^{34})/\sqrt 2\) has \(\beta_1^2=-d^4x_p\), positive physically. The end sphere \(T_{R_*}=\{r_\infty=R_*\}\) is oriented by the increasing-\(r_\infty\) normal of the compact side. In the constant model \(\lambda_\infty\wedge\beta_1=(\iota_{E_{x_p}}\beta_1^2)/4\). Stokes on the radius-\(R_*\) model ball with orientation \(-d^4x_p\) gives the positive flux
\[
 C_*=\int_{T_{R_*}}\lambda_\infty\wedge\beta_1
     =\frac{\pi^2}{2}R_*^4.
\]
At the ordinary cut take \(S_\tau=\{|x|=\tau\}\) oriented outward from its removed ball. The compact region \(K_\tau\subset V\) between these two cuts has boundary \(T_{R_*}-S_\tau\). Both genuine cap seams lie in its interior and contribute no boundary terms. Writing \(H_\tau=\int_{S_\tau}A\wedge F\), Stokes gives
\[
 H_\tau=C_*-\int_{K_\tau}F^2 .
\]
For every \(0<\tau\le s\) the whole remote ball lies in \(K_\tau\) and its prescribed volume is
\[
 \int_{D^-_a}F^2=\int_{D^-_a}2k^2\,d^4z
    =\pi^2 k^2a^4=\pi^2R_*^4=2C_*.
\]
The remainder contains an open annulus \(R<r_\infty<R_*\) with positive square. Hence for every exterior with the indicated fixed end and remote ball, \(H_\tau<-C_*\) throughout \(0<\tau\le s\). Consistently, \(H_{\tau_2}-H_{\tau_1}=\int_{\{\tau_1\le |x|\le\tau_2\}}F^2>0\) for \(0<\tau_1<\tau_2\le s\). These signs use the orientation of each ordinary sphere as the boundary of the sought ball.

Any two primitives of the same tangential curvature on \(S^3\) differ by an exact one-form, so helicity is independent of that choice by Stokes. An orientation-preserving angular diffeomorphism preserves it by pulling back the form and its primitive together and integrating by change of variables. A radial extension of the angular diffeomorphism that returns to the physical cut thus preserves the signed constraint. A positive closed curvature on an ordinary filling ball would be exact and would give positive helicity at its outward boundary, even if only the tangential curvature is matched. It follows that the actual exteriors with the above deficit cannot be filled by a smooth positive closed curvature at any tested cut, including after an orientation-preserving angular reparametrization. The obstruction persists for a particular returned exterior with this trace if its extra-ball prescription is later dropped.

## Localized helicity estimate

On the outward unit angular sphere let \(\mu=cs^2\), \(\alpha=(\iota_E\sigma/2)|_{S^3}\), \(b_0=d\alpha\), \(b=j_s^*F\), and \(\nu\) its round volume form. At the first coordinate unit vector the positively ordered tangent frame gives \(\alpha=dx^2/2\), \(b_0=dx^{34}\). The unitary symmetry gives \(\alpha\wedge b_0=\nu/2,\ |\alpha|=1/2,\ |b_0|=1\) everywhere. The literal hold off \(\mathcal D\) makes \(D=b/\mu-b_0\) closed, supported in the disk up to its measure-zero boundary. In the exact R07 germ, the support lies inside the disk. Set \(\delta=\|D\|_\infty\) and \(v=\operatorname{Vol}(\mathcal D)\).

Average the rotation homotopies in Cartan's identity for \(D\): the average of \(g^* D\) over \(SO(4)\) is zero by isotropy \(SO(3)\), while a principal skew logarithm away from the Haar-null eigenvalue-\(-1\) set has norm at most \(\pi\). The homotopy vectors have length at most \(\pi\) in the unit sphere. The negative average of their contraction homotopies is a smooth \(\eta\) with \(d\eta=D\) and \(\|\eta\|_\infty\le \pi\delta\), with differentiation under the integral justified by the uniform rotation and logarithm bounds. By primitive independence compute with \(\mu(\alpha+\eta)\). Integration of \(d(\alpha\wedge\eta)=b_0\wedge\eta-\alpha\wedge D\) shows that the two linear terms have the same integral. Therefore
\[
 \frac{H(b)}{\mu^2}=\pi^2+2\int_{\mathcal D}\alpha\wedge D+\int_{\mathcal D}\eta\wedge D,
 \qquad
 \left|\frac{H(b)}{\mu^2}-\pi^2\right|\le v(\delta+\pi\delta^2).
\]
The cross and quadratic terms are controlled using the support of \(D\); the averaged primitive itself can have full support. This uses the round metric norm on the unit \(S^3\), where two-form norm and comass agree. Under \(H(b)<-L\) with \(L>0\) this gives the strict bound
\[
 \delta>\frac{\sqrt{1+4\pi(\pi^2+L/\mu^2)/v}-1}{2\pi}.
\]
Here \(v=4\pi\int_0^\theta\sin^2 t\,dt=\pi(2\theta-\sin2\theta)<4\pi\theta^3/3\). For \(\theta=1/16,\ c=1,\ s=1/128\) we have \(v<\pi/3072,\ \mu^2=2^{-28}\), and \(L=C_*\ge\pi^2 2^{23}\) since \(R_*\ge64\). Then \((\pi^2+L/\mu^2)/v>3\pi\,2^{61}\). At \(\delta=2^{31}\) the expression \(\delta+\pi\delta^2\) is smaller, verifying the frozen numerical bound. Even at \(\delta_0=2{,}600{,}000{,}000\), \(\delta_0^2+\delta_0/3<3\cdot2^{61}\), so \(\delta>\delta_0\) follows from the same strict inequalities. [Averaged primitive](RETURN_E15_SHELL_20261201.md#tangential-primitive-at-the-inner-rim)

A disk-supported angular isotopy keeps the error disk-supported at the fixed scale. For arbitrary orientation-preserving angular pullback \(\varphi\) and any comparison scale \(\widetilde\mu>0\), take the full sphere volume in the same estimate. The error \(\widetilde\delta=\|\varphi^*b/\widetilde\mu-b_0\|_\infty\) then satisfies \(\widetilde\delta+\pi\widetilde\delta^2>1/2+L/(2\pi^2\widetilde\mu^2)\). This exceeds the value at \(\widetilde\delta=1/10\). The exact Hopf candidate \(b=d(h\alpha)\), \(h>0\), has helicity \(\frac12\int h^2\nu>0\), so the invariant excludes that profile as well as the \(1/10\) test and any positive closed filling at the same cut. [Exact Hopf and quantitative one-cut tests](RETURN_E19_ONE_CUT_REPLAY_20261201.md)

## Positive budget for a different exterior and comparison

For a prospective exterior with the original mark, caps and aperture, Stokes at the same \(q\)-cut reads
\[
 H_s=\frac{\pi^2}{2}R^4-\int_{K(R,s)}F^2.
\]
One can put the outer sphere farther into the held tail to apply Stokes and subtract the intervening explicit annulus volume, obtaining this same identity at \(R\) by continuity. The known held part \(s\le |x|\le5s/4,\ n\notin\mathcal D\) contributes \(V_{\mathcal P}=\frac{c^2}{2}(2\pi^2-v)((5s/4)^4-s^4)\). Count the held cap neighborhoods and any other held portions with disjoint interiors. If the residual region is covered by finitely many compact pieces with volume upper bounds \(U_j\), and the sum of the fixed contributions and \(\sum_j U_j\) is at most \(\pi^2R^4/2-\varepsilon\) for \(\varepsilon>0\), then \(H_s\ge\varepsilon\). Overlaps of the free pieces give an upper estimate because \(F^2\) is positive. The high-volume ball prescription alone exceeds this budget. For a different exterior satisfying the budget, the full tangential form still has to pass a measured comparison or be realized by a positive cap with a matching collar. Raising the held outer radius alone does not enlarge the net budget.

In ordinary positive stereographic coordinates \(y\) take \(A_0=\iota_E(dy^{12}+dy^{34})/2\). It fills its own \(q=0\) ball with \(H_\tau=\pi^2\tau^4>0\). The reflected similarity \(y=2^{-1/4}\operatorname{diag}(1,1,1,-1)x_p\) pulls this ordinary end curvature back to \(\beta_1\), and its Euler primitive back to \(\lambda_\infty\), since linear maps intertwine the Euler vector fields. This comparison uses its own standard carrier and the unscaled ordinary positive interior.

## Frozen identity and disposition

| Frozen input | Verified SHA-256 |
| --- | --- |
| [E25 request](REQUEST_E25_STOKES_REPLAY_20261201.md) | 3474c467b46d98b79217c92d52ebcbfb626d8f948528bbaa676042bbec278403 |
| [R08 request](REQUEST_R08_E23_E24_20261201.md) | de3fbcc610339bffb8aad0fd87f17ea11d10498fe06f71a2648f4d294399ce41 |
| [E20 aperture](RETURN_E20_APERTURE_20261201.md) | addb99da2437e5e5b752a3d42dfabbf56f05443b4c626536dd78707fcc996c57 |
| [E21 replay](RETURN_E21_APERTURE_REPLAY_20261201.md) | bfd4255b43e427c5e287bee1cdc2fe1a7cc56fa2da4ecd98588ba9507e98e1de |
| [E23 signed volume](RETURN_E23_SIGNED_VOLUME_20261201.md) | 4f879b63c8e910122b46e24681937f5c27978a10436778ba13245e8eaae91b76 |
| [E24 disk flux](RETURN_E24_DISK_FLUX_20261201.md) | 3c97071d40ca507eb0972f3d8162a0dc299442401e51dce8f4a02dd1fcc6ba2d |

E23 agrees on the end and inner orientation, the \(2C_*\) remote volume, the retained cap germs and single free exit, the strict deficit for all smaller concentric cuts, and the ordinary comparison. E24 agrees on the cross terms, support, scale and strict sample, helicity invariance, and conditional positive budget. No material correction was found. This replay supports a counterexample to selecting useful trace data from arbitrary relative outputs, including any estimate based only on aperture size and positivity. It leaves open a different exterior with a fillable trace on the same native carrier. The results constrain this choice of data and give no obstruction to the closed smooth type.
