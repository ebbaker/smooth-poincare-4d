# QAF-E50 · Relative comparison along actual crossing arcs and a direct clock test

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded non-author analytical replay, baseline d3fa7e63d60a. The [E50 request](REQUEST_E50_ARC_REPLAY_20261201.md), blob 76b24f091673, designates Sol/ultra. Exact serving variant and effort are unavailable to this writer. Inputs are the [E47 request](REQUEST_E47_NATIVE_ARC_COMPARATOR_20261201.md) a9431a068729, [E38 construction](RETURN_E38_MATCHED_COMPLEMENT_20261201.md) 472a0bb38806, [E42 passage](RETURN_E42_NATIVE_PASSAGE_20261201.md) c72af5d27a31, and [E43 clock](RETURN_E43_CLOCK_AND_EXIT_20261201.md) 17922ae18302.

The frozen native \(A'\) admits a positive filled comparison matching its full four-dimensional primitive near any finite set of its regular through arcs in \(D_0\), with literal agreement on E38's held sets and exact round Hopf flux. The comparison can follow knotted arcs and matches an open family of marked crossings near each chosen arc. Its construction depends on those arcs and the actual values of \(A'\) there. The direct clock inequality below would certify full passage on the same native member. Its pointwise margin has yet to be checked.

The [E47 return](RETURN_E47_NATIVE_ARC_COMPARATOR_20261201.md), Git blob
\(\texttt{d23e48b5d54e2e931e1013c4115d0fc65e8017f4}\), agrees with this
reconstruction. E47 uses a literal standard straight subsegment for its
helix and a compact radial diffeomorphism for the scalar retuning.
The replay uses adapted coordinates on an arbitrary interior
subsegment and checks an additive correction with the same signed
retuning coefficient. E47's inverse-Moser pullback has the correct
direction. No material discrepancy was found.

## Which native arc is available

In the frozen unitary Cartesian coordinates, the marked cut is at
\(I=I_0=s^2/2\) and the box is \(Q=[-T,T]\times\overline B_L\).
Set \(\eta=(x\,dy-y\,dx)/2\), \(\omega=dx\wedge dy\),
\(\nu=dt\wedge\omega\), \(a=j_s^*A'\), \(b=da\), and
\(\iota_X\nu=b\). On the physical prism \(\lambda=I\,dt+\eta\),
\(d\lambda=dI\wedge dt+\omega\), and wherever \(A'=\lambda\)
the field at the cut is \(\partial_t\). The filled comparator
\(\widehat A\) equals \(\lambda\) throughout the prism. The native
\(A'\) equals \(\widehat A\) near the thick complement of \(D_0\).
In particular there is one uniform two-sided standard collar of
\(\partial D_0\) at the cut.

On the physical cut the round gate is
\[
 \sqrt{1-|W|^2/s^2}\cos t>\cos\theta_0,\qquad W=x+iy .
\]
A vertical ray with \(|W|<\tfrac12 s\sin\theta_0\) hits the two angular boundary points
on strictly negative and strictly positive time branches. Its
reference point at \(t=0\) has angular distance less than
\(\theta_0/2\). The incoming actual trajectory follows the reference
in the literal collar. The motion after leaving that collar
requires the native field. At a true inward boundary hit \(t<0\);
at a true outward hit \(t>0\). Indeed \(\partial_t\) differentiates
the left-hand side of the gate inequality with the respective
positive and negative signs. An interior arc cannot hit a tangent
point with \(t=0,\ |W|=s\sin\theta_0\): the unique standard trajectory
there is a vertical ray grazing the disk from its exterior. Once
the trajectory exits the positive branch, it continues vertically
to the marked exit face. Thus a full \(Q\)-crossing with such an
entry gives one regular gate passage. E42 gives full area of finite
marked \(Q\)-exits, hence such entries exist in every positive-area
open subset of the central face labels.

The E38 protected rounded ball \(C\) meets the cut in the complement
of a smaller disk \(D_{\theta_C}\). At \(r=s\), its inequality reduces
to \(|z|\le L_+ c_0^{1/(2m)}\) where
\(|z|=\pi-d(n,n_c)\). The strict bounds on \(c_0\) give
\(\theta_0/2<\theta_C=\pi-L_+c_0^{1/(2m)}<\theta_0\).
The full primitive is standard throughout the exterior of this
smaller disk in the box, and on a collar of its boundary. The same
two-sheet argument applies there. To select central labels whose
reference ray enters the actual relocation gate \(G=D_{\theta_0/4}\),
take \(|W|<\tfrac12s\sin(\theta_0/4)\). These labels enter
\(D_{\theta_C}\) before the first possible uncontrolled motion.
Their subsequent passage through \(G\) depends on the native
field. A regular arc entering \(D_{\theta_C}\) can be trimmed
just inside its standard end collars. For an arc remaining in
the standard exterior of \(D_{\theta_C}\), the comparator
already gives the required local match. The
trimmed arcs are compact smoothly embedded intervals with short
extensions along the common tails, and are mutually
disjoint by uniqueness and the single entrance crossing. The
two-dimensional flow domains near the corresponding labels are
open by transverse hits. The existence argument does not evaluate
which label the nonconstructive \(A'\) sends to a particular exit.
[E42 maximal exit](RETURN_E42_NATIVE_PASSAGE_20261201.md#conservation-and-the-maximal-open-exit-map)

Below use the positive direction on each trimmed source arc \(\gamma\).
All changes can be made in disjoint arbitrarily thin open
neighborhoods of their trimmed interiors, with closure in the
free angular region of the physical prism and disjoint from \(C\).
The arc tails in the
common primitive germ require no change. Compactness, the open common
germ near the true boundary crossings, and the positive separation
between distinct finite arcs permit these choices. The support may
approach the source arc inside the gate as closely as needed.
In particular, all changes will leave open neighborhoods of both
\(Q\) end faces, the full side and the thick sector.

## Equal action by an isotopy supported near the same arc

The desired oriented target arc starts with the same curve \(\gamma\)
in the standard prism. For a small interior segment, take adapted
Darboux coordinates \((q,p,u,v)\) with \(\gamma(q)=(q,0,0,0)\) and
\[
 \sigma=dp\wedge dq+du\wedge dv,\qquad
 \lambda=p\,dq+\tfrac12(u\,dv-v\,du)+dG .
\]
For existence, choose a smooth symplectic frame along this segment
with first vector \(\gamma'\) and partner \(N\) satisfying
\(\sigma(N,\gamma')=1\), then use the three remaining vectors as
normal coordinates. The pullback of \(\sigma\) equals the constant
model as a full tensor along the axis. The difference has an exact
primitive vanishing on the axis by normal contraction, and
the convex forms stay symplectic on a smaller tube. Their local
Moser flow fixes the axis and puts the pullback in the displayed
form. The primitive difference is closed and hence exact on the
small coordinate product. The segment and its tube can be chosen
disjoint from the rest of the arc beyond longer end subsegments
and from all other trimmed arcs.

Replace this segment by
\((q,0,r(q)\cos(Kq),r(q)\sin(Kq))\) with a nonzero smooth
compactly supported bump \(r\) on its interior. Its action shift is
\[
 \Delta=\frac K2\int r(q)^2\,dq .
\]
The \(p\,dq\) term is zero on both curves and the exact term has the
same endpoints. The sign of \(K\) is free, and its magnitude can
be arbitrarily large at fixed small \(r\). Choosing this shift
equal to \(\int_\gamma(A'-\lambda)\) makes the target's full
standard action equal to the native arc action, with the original
endpoint primitives. Scaling \(r\) by an isotopy parameter makes
embedded graphs throughout, even at large finite \(K\), because
\(q\) remains a graph coordinate. An ambient velocity given by the
graph's normal velocity and a smooth cutoff equal to one at the
moving graph, supported in the interior adapted product, realizes
this family. The velocity vanishes near both arc ends and off the
chosen free neighborhood. The time-one ambient diffeomorphism
\(\Phi_0\) takes \(\gamma\) to the helical target in its oriented
parametrization. This construction makes a detour on the
original arc, so its knotting in the three-dimensional cut causes
no isotopy assumption.

## Relative derivative and primitive matching

Work along \(\gamma\) with \(\Omega_0=\Phi_0^*d\widehat A\) and
\(F=dA'\). Choose frames for these two positive symplectic forms
with first vector \(\tau=\gamma'\). A smooth partner \(N\)
satisfying the required pairing with \(\tau\) can be found
by a metric and patched through the affine constraint. Choose the
same partner near the ends where the forms agree. The two
symplectic complements have smooth symplectic
frames along the interval with the same prescribed end frames:
each bundle is trivial over the interval, and the group of
oriented unit-area plane frames is connected, by polar decomposition.
Thus the frame map \(L\) satisfies \(L\tau=\tau\),
\(L^*\Omega_0=F\), and \(L=\mathrm{id}\) near the ends. The forms
here are matched as full four-dimensional tensors.

In a moving frame along the arc with first vector \(\tau\), the
group fixing \(\tau\) in \(GL^+(4,\mathbb R)\) consists of
\(\left(\begin{smallmatrix}1&\ell\\0&M\end{smallmatrix}\right)\)
with \(M\in GL^+(3,\mathbb R)\). Killing the shear and using polar
decomposition retracts it onto \(SO(3)\). The relative path \(L\)
therefore has a parity in \(\mathbb Z/2\). In the frame for
\(\Omega_0\), fix \(\tau\) and its partner and rotate the
\(\Omega_0\)-symplectic normal plane through \(2\pi\), stationary
near both ends. This path \(R\) preserves \(\Omega_0\) and adds the
nontrivial parity to \(L\) by postcomposition. Indeed its normal
three-dimensional rotation lifts to unit quaternions from \(1\)
to \(-1\). Replacing \(L\) by \(RL\) if its parity was odd gives
a relative null homotopy through tangent-fixing positive linear
maps with the same terminal tensor equality. The homotopy need
not be symplectic. It can be chosen smooth with fixed end collars:
the shear and polar deformations are smooth, and the resulting
even rotation loop lifts to a closed smooth curve on \(S^3\)
starting and ending at \(1\). It misses some point of \(S^3\)
and contracts smoothly to \(1\) in a stereographic chart,
preserving its constant end germs.

A tubular chart \((q,z)\) along \(\gamma\) realizes this homotopy
of first derivatives by an ambient isotopy fixing \(\gamma\)
pointwise. For a homotopy \(L_v\) from the identity to the
selected map let \(M_{v,q}=\partial_v L_v L_v^{-1}\), expressed in
the coordinate frame along the tube. This matrix annihilates
\(\partial_q\). A velocity with components \(M_{v,q}(0,z)\)
times a compact smooth normal cutoff is zero on the axis and has
exact first derivative \(M_{v,q}\) there. The derivative of its
flow along the axis is \(L_v\) by the linear variational equation.
Use the fixed end collars to extend this field by zero there.
Consequently the endpoint map \(J\) fixes the source arc and
\(\Omega_1=(\Phi_0\circ J)^*d\widehat A\) agrees with \(F\) as
a tensor at each point of the arc, with equality on the original
standard end neighborhoods.

On a tubular product containing the entire trimmed interval,
let \(\Gamma=\Omega_1-F\). Normal contraction to the axis gives
a one-form \(\beta\) with \(d\beta=\Gamma\), zero on the axis and
on the common end neighborhoods. Here the homotopy identity
has zero residual pullback from the axis by degree, and
\(\beta=O(|z|^2)\) because \(\Gamma\) itself vanishes as a full tensor
there. The closed interpolation \(F+w\Gamma\) is symplectic on a
common smaller tube by compactness. Solve
\(\iota_{Y_w}(F+w\Gamma)=-\beta\) there and make a compactly supported
ambient field by cutting off away from a smaller tube. Since it
fixes the axis and the end collars, continuity of the finite-time
flow gives a yet smaller open tube on which the cutoff has no
effect on the Moser identity. Thus the time-one map \(M\)
satisfies \(M^*\Omega_1=F\) on that tube, and fixes the entire arc.
With \(\Phi=\Phi_0\circ J\circ M\), the background
\(B=\Phi^*\widehat A\) is a smooth positive exact primitive on the
whole ball and its collar. The construction is by identity off the
chosen physical supports, and does not move an angular germ in the
held complement.

On the last tube \(A'-B=df\) for a smooth real \(f\), since the
tube is contractible. The primitive difference is zero near the
two ends, so \(f\) is constant there. Their constant difference
is \(\int_\gamma(A'-B)=0\), by the adjusted helical action and the
two subsequent diffeomorphisms fixing the arc pointwise. Set
both constants to zero. The addition \(d(\chi f)\), for a spatial
cutoff \(\chi\) equal to one on a smaller open tube and extending
by zero beyond the supported region, gives literal primitive
equality with \(A'\) near the entire interval. It changes no
curvature. The vanishing potential on the end collars ensures
there is no modification there. Disjoint finite tubes allow the
same operations for the other arcs.

Each matched neighborhood is an open neighborhood in the actual
four-dimensional coordinate ball and its exterior collar. On the
cut it contains the whole corresponding characteristic segment.
Smooth continuation on a finite flight and the two transverse hits
keep nearby entrance labels inside this matched neighborhood,
together with the standard tails outside the trimmed segment.
The same argument applies on nearby \(I\)-cuts after shrinking
the label patch and the radial interval. The two fields therefore
have the same marked exit and physical flight action on an open
neighborhood of each selected face label.
This includes the fixed entry and exit markings and preserves the
common side germ. These agreements are local to the selected
families.

## Exact round flux with a disjoint local correction

Before choosing tube widths fix a small regular cut product away
from the finite union of arcs with closure in \(D_{\theta_C}\) and
in the literal standard comparator prism. Keep its slightly enlarged
four-dimensional product disjoint from the support of all arc
changes. Let \(U\) be the union of the physical neighborhoods
supporting all diffeomorphisms. Its \((d\widehat A)^2\)-volume can
be made arbitrarily small, since the arcs have four-dimensional
volume zero and the helical detours fit inside those same arbitrary
neighborhoods. Large helical derivatives do not affect this
volume estimate. Diffeomorphisms supported in \(U\) carry \(U\)
onto itself. Thus the symmetric difference of \(\Phi(B_s)\) and
\(B_s\) lies in \(U\), and the absolute change in
\(\int_{B_s}(d\widehat A)^2=\pi^2s^4\) is bounded by
\(\int_U(d\widehat A)^2\). Gauge corrections have no effect on this
integral. Stokes gives the same bound on the signed cut flux error.

In the fixed disjoint product add
\(\epsilon \rho(I)k(t,W)\,dt\), with \(\rho=1\) near \(I_0\),
\(\rho\) compactly supported in the product's radial interval, and
\(k\ge0\) a nonzero smooth compactly supported cut bump. With
standard background the curvature square there is
\[
 2\bigl(1+\epsilon\rho'(I)k(t,W)\bigr)\,dI\wedge dt\wedge\omega .
\]
Its sign stays positive for sufficiently small \(|\epsilon|\).
On the cut the primitive has acquired \(\epsilon k\,dt\); the
signed action flux changes by exactly
\(2\epsilon\int k\,dt\wedge\omega\). This follows by integrating
the cross terms of
\((I_0dt+\eta+\epsilon k\,dt)\wedge
(\omega+\epsilon\,d_Wk\wedge dt)\); the quadratic term is zero.
The cut flux error can be made small enough before constructing
the tubes that solving this scalar equation for \(\epsilon\)
ensures positivity. The disjoint support leaves the actual matched
tubes, standard face and side germs, held thick complement,
Cartesian center and original adverse tube untouched.

The resulting positive ball is in the original \(q\)-coordinate
marking. The actual outside \(A'\), its radial end and both native
attachment-cap prescriptions were never changed. The agreement
needed to glue to that exterior across the unmeasured part of
\(D_0\) still requires a whole-cut comparison. A finite set of
arcs, even with open adjacent crossing families, gives no
global covering or completion statement.

## Direct clock from the normal curvature coefficient

On the frozen prism decompose the actual curvature as
\(F=dI\wedge p(I,t,W)+b(I,t,W)\), with no \(dI\) in either
\(p\) or \(b\), and restrict the following expressions to \(I_0\).
Closedness gives \(\partial_I b=d_Qp\). At the fixed cut
\[
 F^2=2\,dI\wedge p\wedge b
     =2\kappa\,dI\wedge\nu,\qquad \kappa=p(X)>0 .
\]
Define \(C(t,W)=\int_{-T}^t p_t(u,W)\,du\), with derivatives and
integrals on that fixed cut. Its transverse residual is
\[
 p-d_Q C=
 \sum_{j=x,y}\left[
 p_j(-T,W)+\int_{-T}^t
       \left(\partial_t p_j-\partial_j p_t\right)(u,W)\,du
 \right]dw^j
 =\sum_{j=x,y}\left[\int_{-T}^t
          (\partial_I b)_{tj}(u,W)\,du\right]dw^j .
\]
The last equality uses \(p=dt\) on the literal entry collar.
There is no longitudinal component in \(p-d_Q C\). If
\[
 |(p-d_Q C)(X)|<\kappa
 \quad\text{on all of }Q,
\]
then \(XC=\kappa-(p-d_Q C)(X)\) has a positive minimum. Every
orbit segment in the compact box has elapsed time bounded by
\(\operatorname{osc}_Q C/\min_Q XC\), giving both finite hits
and full smooth relative passage by E43, regardless of the sign
of \(X(t)\). Near entry and side \(C=t+T\). Near exit it can be
\(t+T+D(W)\) for a smooth transverse offset, so the integral test
does not itself give a clock equal to \(t\) at both ends. E43's
relative flow coordinates yield such a clock after passage is
established. The required pointwise estimate involves the actual
normal derivative of the transported curvature and is not a
consequence of its positivity or exact signed helicity.
[E43 finite residence and relative normalization](RETURN_E43_CLOCK_AND_EXIT_20261201.md#traversal-trapping-and-a-relative-clock)
