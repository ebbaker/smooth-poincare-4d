# QAF-E35 · Replay of the exit generator and its support

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance.
Bounded analytical E packet, dispatched as `gpt-6.2-sol`/ultra under the
selected lead. Exact backend telemetry is unavailable. Starting commit
`4e1ddafcd42a`, checkout `d3a456c74437`, request blob `cc51f175409b` and
E32 request blob `232ecd516a2c`. The completed reconstruction was
compared with author-final E32 blob
`9efb743bc7fc393641e840a819567d6ddeae306d`. The two calculations
agree on the endpoint equations, constants and conditional conclusion.
[E35 request](REQUEST_E35_GENERATOR_REPLAY_20261201.md) ·
[E32 request](REQUEST_E32_EXIT_GENERATOR_20261201.md) ·
[E32 return](RETURN_E32_EXIT_GENERATOR_20261201.md)

## From the marked exit to a Hamiltonian

In the positive physical Cartesian chart write
\(z_1=\sqrt{2I-|W|^2}e^{it}\), \(z_2=e^{it}W\), \(I=r^2/2\) and
\(W=x+iy\). The primitive is \(\lambda=I\,dt+\eta\), with
\(\eta=(x\,dy-y\,dx)/2\). Thus \(d\lambda=dI\wedge dt+\omega\),
\(\omega=dx\wedge dy\), and \(d^4x=dI\wedge dt\wedge\omega\).
The marked cut \(I=I_0=s^2/2\) has outward orientation
\(dt\wedge\omega\) and standard trace \(\omega\). For a fixed common
positive scale \(c\), divide the measured trace by \(c\) in the flow
test and restore \(c\lambda\) when constructing the cap.

Let the normalized actual trace on the box \([-T,T]\times\overline B_L\)
be \(\omega_t+dt\wedge\beta_t\), standard off the box and near its
faces. Under the positive transverse hypothesis the kernel with
\(dt=1\) is \(\partial_t+Z_t\), \(\iota_{Z_t}\omega_t=-\beta_t\).
The disk field vanishes near the side. It is smooth and complete for
the time interval. Its flow \(A_t\) from entry satisfies
\(A_t^*\omega_t=\omega\), by \(\partial_t\omega_t=d_W\beta_t\) and
Cartan's formula. The exit \(F=A_T\) is therefore an area-preserving
map in the original physical disk labels. If the original trace is
standard off an angular disk of radius \(\theta_\star\) at \(e_1\),
its mixed terms can be supported only where \(|W|\le s\sin\theta_\star\).
The field vanishes over every other label throughout. This gives the
strict support margin inside \(l=s\theta_\star\) in both cases under
review.

Suppose \(F(x,y)=(Q,P)\) has \(P_y>0\) and is the identity off \(B_l\).
Extend it by the identity to the plane. At fixed \(x\), the function
\(y\mapsto P\) is a strictly increasing onto diffeomorphism and so
\((x,P)\) uniquely labels the graph. For \(|x|<l\) the two ordinates
\(\pm\sqrt{l^2-x^2}\) are fixed. The mixed change sends the source
disk \(B_l\) onto the same disk. The endpoint diffeomorphism also
sends \(B_l\) onto itself, since it fixes its complement. Thus the
source \((x,y)\), mixed point \((x,P)\), and endpoint \((Q,P)\) all
belong to \(B_l\) when any of them does. This argument applies to a
smaller radius containing the support, giving a fixed margin.

At fixed mixed variables, \(dx\wedge dy=dQ\wedge dP\) says
\(y_P=Q_x>0\). The one-form \(y\,dx+Q\,dP\) is therefore closed.
The mixed potential is \(S=xP+f\), with
\(f_x=y-P\), \(f_P=Q-x\) and \(f=0\) outside the mixed disk. The
last condition uses the connected complement and fixes the additive
constant. For fixed \(P\) the two horizontal endpoints are fixed,
and integrating \(|f_x|\le2l\) from the nearer one gives
\(|f|\le2l^2\). At interpolation parameter \(u\), the generating
function \(xP+uf\) gives
\[
 y=P+u f_x(x,P),\qquad Q=x+u f_P(x,P),\qquad
 \partial_P y=\partial_xQ=1+u f_{xP}=(1-u)+u y_P^{\rm end}>0.
\]
Both inverses exist globally and smoothly by monotonicity and the
identity near infinity. These equations give an area-preserving
path \(F_u\) from the identity to \(F\). The interpolated input and
output lie on vertical and horizontal segments from the mixed point
to the original source and target. Convexity of the disk and identity
off it prove support for the entire path, in physical input and
output coordinates, with the same strict margin.

Define \(K_u(Q,P)=f(\xi_u(Q,P),P)\) where \(\xi_u\) solves
\(Q=x+u f_P(x,P)\) for \(x\). Differentiating the equations at fixed
source and writing \(a=1+u f_{xP}\) gives
\[
 \dot P=-f_x/a,\qquad \dot Q=f_P-u f_{PP}f_x/a.
\]
Differentiating \(K_u\) at fixed output gives \((K_u)_Q=f_x/a\) and
\((K_u)_P=f_P-u f_{PP}f_x/a\). Thus \(\iota_{\dot F_u\circ F_u^{-1}}\omega
=dK_u\), with a positive sign on \(f\) for the convention in the
request. The output support check gives \(\|K_u\|_\infty\le2l^2\)
uniformly. Ramping in physical \(t\) with \(u=\tau(t)\) gives
\(H(t,W)=\tau'(t)K_{\tau(t)}(W)\). A normalized smooth nonnegative
bump equal to its maximum on the central half of \([-T,T]\) gives
\(0\le\tau'\le1/T\), with constant plateaus near both end faces.
On the graph \(I=I_0+H\) the trace is \(\omega+d_WH\wedge dt\).
Contraction shows its kernel with \(dt=1\) has disk part
\(\iota_{V_H}\omega=d_WH\). Its entire characteristic evolution
from entry is \(C_t=F_{\tau(t)}\), with exit exactly \(F\) and the
standard full trace near every face.

Using the request's relaxed ramp bounds of \(2\) and \(64\), the
wide box \((T,L,l)=(1,s/4,s/16)\) gives
\(\|H\|_\infty/s^2\le1/64\) and
\((I_0+H-|W|^2/2)/s^2\ge1/2-1/32-1/64=29/64\).
The localized box \((1/32,s/32,s/128)\) gives \(1/128\) and
\(1/2-1/2048-1/128=1007/2048\), respectively.
For the E32 radial cutoff map \(\mathcal K(I,t,W)=(I+\chi(I)H,t,W)\),
the interval from \(3s^2/8\) to \(I_0\) has length \(s^2/8\).
A bump on its central half gives the stated bound \(16/s^2\) on
\(\chi'\), so the Jacobian \(1+\chi'H\) is at least \(3/4\) in the
wide box and \(7/8\) in the localized box. The changed radii in the
image satisfy \(I'\ge23s^2/64\) and \(I'\ge47s^2/128\),
respectively. On each fixed \((t,W)\) line the map increases in \(I\).
It patches smoothly by the identity at the chart edges and is
standard near the center. These facts check the whole Cartesian
embedding and positivity of the curvature square
\(\big[d(c\mathcal K^*\lambda)\big]^2\).

## Relative comparison and the physical marking

Both full characteristic flow maps pull their respective normalized
traces back to the same entry form \(\omega\). In model-to-actual
direction use \(G(t,W)=(t,A_t C_t^{-1}(W))\). It identifies the disk
areas and maps the positively oriented kernel fields with \(dt=1\)
to one another. Together these equations give \(G^*(b/c)=b_H\)
on the entire box. The end germs yield \(A_t=C_t=\mathrm{id}\) near
entry and \(A_t=C_t=F\) near exit. Both are the identity on a
common side neighborhood. The map \(G\) therefore extends by the
identity, as a smooth orientation-preserving reparametrization
supported strictly inside the box. Matching only the endpoint
area totals would not give the pullback equation.

Here is a relative isotopy in the strictly forward case. Each
disk map \(A_t C_t^{-1}\) is the identity outside \(B_l\). Since
\(L/l=4\), choose a fixed closed square that contains \(B_l\) in
its interior and lies strictly inside \(B_L\). The disk maps are
diffeomorphisms of that square with identity on a neighborhood of
its boundary. Smale's Theorem B contracts this group in the
\(C^\infty\) topology. Compose the contraction by the inverse of
its value on the identity if necessary, so that it fixes the
identity throughout. This contracts the family relative to both
time faces. Extending each member by the identity past the square
is continuous in the spatial \(C^\infty\) topology and has support
in that fixed square. Make plateaus at the isotopy endpoints and
smooth in the two parameters, keeping their plateau and face germs
by a cutoff. Convolution of the displacement from identity in the
parameters preserves the fixed square support. By compactness the
approximation can be made uniformly small in spatial \(C^1\), so
every approximating map has positive determinant, is the identity
off the square, and is a proper local diffeomorphism of the plane.
It is therefore a diffeomorphism. This gives a smooth angular isotopy
supported strictly inside the box, without a first-derivative bound
on \(A_t C_t^{-1}\). [Smale, 1959, Theorem B, p. 621](https://doi.org/10.1090/S0002-9939-1959-0112149-8) ·
[Checked transcription of the primary text](https://doczz.net/doc/8562804/diffeomorphisms-of-the-2)

Extend the angular isotopy with a radial cutoff equal to one near
the cut and zero near the center to get \(\Gamma\), a
radius-preserving diffeomorphism with boundary value \(G\).
In the original marking the preliminary primitive is
\((\Gamma^{-1})^*(c\mathcal K^*\lambda)\), with trace \(b\) and
positive square. The common tangential trace allows the thin
two-sided collar curvature interpolation, since positivity is a
convex half-space condition on the normal coefficient at the cut.
The relative collar flow fixes the cut and matches the full
exterior curvature on a thinner collar. The closed difference of
primitives is exact there, by \(H^1(S^3)=0\), and its cutoff gauge
gives the original one-form on an open neighborhood of the entire
cut and throughout the retained exterior. [Ball collar lemma](../../manuscript/ball_filling.tex)

The wide box contains the original free disk \(D\) of angular
radius \(1/16\). The isotopy's box support may extend outside
\(D\). The return to the original marking preserves the original
exterior primitive. Support exclusively inside \(D\) and equality
along the entire filled-side thick complement need the localized
choice or separate control.

For the localized choice the angular disk \(D'\) of radius \(1/128\)
lies strictly inside \(|t|\le1/32, |W|\le s/32\), with projection
in \(|W|\le s\sin(1/128)<s/128\). The entire localized box lies
strictly inside \(D\). Indeed writing \(\theta\) for the angle to
\(e_1\), one has \(n_1=\sqrt{1-|W|^2/s^2}\cos t>0\), hence
\(\sin^2\theta\le (1/32)^2+(1/32)^2\). The sine of \(1/16\) is
greater than \(3/64>\sqrt2/32\) by the elementary cubic sine bound.
Thus the radial extension of the angular isotopy has physical
angular support in \(D\). The cutoff graph map also has that
support on its physical inputs. Its nonidentity region has
\(|t|\le1/32\), \(|W|\le s/128\) and \(r>3s/4\), giving
\(|W|/r<1/96\), so the same sine bound applies. It is standard
near the entire thick angular complement on the filled side.
The author-final E32 also bounds the angle for the entire larger
localized box at \(r\ge3s/4\). Its simultaneous phase and meridional
path has squared speed \(t^2+(\arcsin(|W|/r))^2\), since the two
velocity pieces are orthogonal in the real spherical metric. With
\(|W|/r\le1/24\), the derivative bound for \(\arcsin\) gives
\(\arcsin(|W|/r)\le1/\sqrt{575}<1/23\), and
\(1/256-1/1024-1/529=563/541696>0\). Both angle tests give the
same required physical clearance.

Use an actual relative exterior whose full primitive is \(c\lambda\)
near the thick complement of \(D'\), as in the aperture prescription.
The preliminary cap and actual exterior then agree with \(c\lambda\)
on the two-sided matching collar outside a common compact subdisk
of \(D\). The normal-integral curvature primitive and the collar
field vanish there. On a connected angular complement of a slightly
larger closed subdisk in \(D\), the gauge potential is constant,
since its derivative vanishes. Subtract that constant before
cutoff. This preserves the original full primitive on the whole
thick complement, including \(3s/4\le r\le s\), as well as on
the entire retained exterior. [Aperture with full primitive](../../manuscript/aperture.tex)

The through-going requirement can be expressed using measured
nonmonotone flow coordinates. Smooth global entry-to-exit trajectory
coordinates, the same entry area and exit map, and the relative face
and side germs give a supported comparison by composing the actual
and model product maps. Then an isotopy in a smooth three-ball
strictly inside the box suffices. If the coordinate comparison mixes
\(t\), the square contraction above does not apply to it. The
three-ball relative isotopy follows from Hatcher's contractibility
of \(\mathrm{Diff}(D^3\operatorname{ rel}\partial D^3)\). For a
boundary-pointwise convention the isotopy can be made the identity
on a common smaller collar. In inward collar distance \(v\), use a
logarithmically slow cutoff that is zero near \(v=0\) and one
beyond the thin collar. Interpolate the tangential displacement
using the sphere exponential and the inward distance using the same
cutoff. The original tangential displacement and normal difference
from \(v\) are \(O(v)\), and the normal derivative is uniformly
positive on a common thin collar. Small \(v|\chi'(v)|\) preserves
this positivity. The tangential derivative is identity plus
\(O(v)\) and its cross-term in the Jacobian is \(O(v)\) there.
Thus the modified path stays in diffeomorphisms, fixes the common
collar, and leaves the endpoints unchanged. The same parameter
smoothing argument gives a smooth extension by identity. A rounded
sublevel inside the product can enclose the compact comparison
support and provide this three-ball. A periodic orbit contained in
the interior prevents any measured through-going coordinates.
[E30 relative flow maps](RETURN_E30_TRANSIT_COMPARISON_20261201.md) ·
[Hatcher, 1983, Appendix (1), p. 604](https://pi.math.cornell.edu/~hatcher/Papers/SmaleConjecture.pdf#page=52)

In the author-final E32's variable travel-time construction, put
\(A=\int_{-T}^T\zeta(t)\,dt<\min(2T,\min_w L(w))\). Its elapsed-time
derivative \(\zeta+(L(w)-A)(1-\zeta)/(2T-A)\) is strictly positive
and integrates to the measured duration \(L(w)\). It is one near
both end faces, and it is one throughout a side neighborhood where
\(L(w)=2T\). Derivatives of the elapsed time in the entry labels
contribute only kernel vectors. The full two-form pullback is the
entry area, including when the comparison mixes physical time slices.

Two negative controls delimit the test. A compactly supported
Hamiltonian equal to \(\pi|W|^2/2\) near the origin rotates that core
by \(-\pi\) over a full unit ramp, giving \(P_y=-1\) while the
characteristic still has \(dt=1\). The fixed mixed generating
projection fails this derivative test. Separately, the trace of
\(\lambda+Hdt\) with \(H=-M\zeta_0\) for a nonnegative compact bump
still has positive slice area and a full traversal, while its
helicity excess is \(2\int H\,dt\wedge\omega\). For large \(M\)
the helicity is negative. Turning off \(H\) in the exterior by a
nonincreasing radial factor \(\chi_{\mathrm{out}}(I)\) leaves the
coefficient \(1+\chi_{\mathrm{out}}'H\ge1\) in the curvature-square
density relative to the standard model. This gives an actual
positive exterior control at unrestricted flux. Its negative
helicity excludes a positive ball and leaves open the separate
case of exact Hopf flux.

The nested prescription gives actual exteriors with the correct
held primitive. For the native Cartesian caps at \(c=1\), the
protected exterior sector plus the Hopf target costs at most
\(\pi^2(5s/4)^4<\pi^2\) at \(s=1/128\), while
\(\Phi_R-34\pi^2>\pi^2\) for \(R\ge32\). Thus the nested aperture
also fits the scalar budget. A successful native member still requires a single
exterior with whole-box traversal or full measured substitute flow
coordinates, and the marked derivative \(P_y>0\) everywhere. A
fold in the fixed mixed projection blocks the stated generator.
A trapped orbit in the box blocks the comparison before there is
any whole-box exit map. The verified bound is conditional on
these actual measurements. [Native flux budget](../../manuscript/signed_flux.tex)
