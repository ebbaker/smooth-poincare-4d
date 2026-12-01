# QAF-E28 · Independent replay of the signed flux range

1 December 2026, America/New_York. For Edward B. Baker III with
OpenAI Codex assistance. Bounded non-author replay under the selected
Codex lead. Exact serving variant and effort are unavailable.
Geometry baseline **ec84b4dcc674**. [Request](REQUEST_E28_FLUX_RANGE_REPLAY_20261201.md)
· [Frozen test](REQUEST_R09_E26_E27_20261201.md)
· [Signed flux synthesis](../../manuscript/signed_flux.tex)
· [Changed-cap synthesis](../../manuscript/marked_surgery.tex)

Both author-final identities were verified:

| Return | SHA-256 |
| --- | --- |
| [E26 relocation](RETURN_E26_VOLUME_RELOCATION_20261201.md) | 8b60b1b24083a6e915399b7adb3782afb8d33048b7e052fa58821b794a35230a |
| [E27 budget](RETURN_E27_NATIVE_BUDGET_20261201.md) | 0ef890708f853c68a24002cf239259b21019b0e2d0b4e5143d645bfbef56735b |

The synthesis was read at SHA-256 prefixes **4b8b471d62c3** for
signed flux and **002792942a2e** for marked surgery. The replay
finds no material correction to either construction or the stated
range. Signed flux is invariant under orientation-preserving
angular reparametrization, as already specified in the definition.
The first sentence of the synthesis could use that same qualifier.

## Physical cuts and the movable component

Let \(V=M\setminus\{p,q\}\). On the actual compact region \(K\)
between the marked outward end sphere \(H_{R_*}\) and the Cartesian
sphere \(S_s\) about \(q\), orient \(S_s\) outward from its
missing ball. Then
\[
 \partial K=H_{R_*}-S_s,\qquad
 \mathcal H(j_s^*dA)=\Phi_{R_*}-\int_K(dA)^2 .
\]
Here \(\mathcal H(b)=\int\gamma\wedge b\) with \(d\gamma=b\).
Existence and invariance under changing the primitive follow from
\(H^2(S^3)=H^1(S^3)=0\) and Stokes. For the native residue
\(\beta_1^2=-dx^{1234}\), positive in the physical end orientation,
\(\lambda_\infty\wedge\beta_1=\iota_E(\beta_1^2)/4\).
Thus \(\Phi_L=(2\pi^2)L^4/4=\pi^2L^4/2\). This evaluates the actual
end boundary integral in its flat model. The use of \(\int_K\)
requires only the marked smooth compact region with these boundaries.

The held sector is \(P=[3s/4,5s/4]\times(S^3\setminus D)\)
in polar coordinates in the \(q\)-chart. For protection on a
neighborhood use the smooth radial sublevels in
\((w,\zeta)=(r-s,\exp_{-n_0}^{-1}n)\) with increasing radial
term \(|w|^{2m}\). Their positive radial and angular excess
can tend to zero and each leaves a common smaller disk about
\(n_0\) free. For sufficiently small excess they all lie
inside \(s/2\le r\le3s/2\). A free point on the exterior side
can move outward at its current angle, since the radial term
is nondecreasing for \(w\ge0\). This joins it to the complement
of the closed \(q\)-ball of radius \(7s/4\). That complement
with the closed \(p\)-side and enlarged caps excised is path
connected. Starting with a transverse path in \(M\), detour
incursions along the connected \(S^3\) boundaries of the
two marked balls and the connected \(S^1\times S^2\) boundaries
of the caps, then push the detours into disjoint free collars.
This argument works for the original protected sizes as well.
The native radius \(2s=1/64\) at \(q=((0,3),e_3)\) remains
clear of the rounding, both attaching bands and the pole
neighborhood by the replayed aperture estimates.
[Aperture geometry](RETURN_E21_APERTURE_REPLAY_20261201.md#the-native-ball-and-the-common-exit)

Use an open cylinder over a smaller disk about \(n_0\) to join
the open movable exterior across \(S_s\) to a patch of
\(s-\epsilon<r<s\), for any sufficiently small \(\epsilon>0\).
The resulting connected open transport region \(W\) can meet
\(V\setminus K\) only in this thin collar, misses the held
sets, and stays away from the marked end. In particular its
crossings of the cut avoid the held sector.

## Packing and the inverse volume identity

Fix a positive exact relative output \(A\), and put
\(\mu=(dA)^2\). For any \(\delta>0\), choose \(\epsilon\)
so that the old \(\mu\)-volume of the thin inner collar is
less than \(\delta/2\). Its smooth Cartesian density is bounded
above on \(s/2\le r\le s\), and the Euclidean collar volume is
\(\tfrac{\pi^2}{2}(s^4-(s-\epsilon)^4)\).

The open movable part of \(K\) can be covered up to
\(\mu\)-volume \(\delta/2\) by finitely many disjoint smooth
closed coordinate balls with disjoint collars. For a direct
packing, put a metric with volume form \(\mu\) on the physical
region by scaling any metric by the square root of the ratio
of volume forms. In the remaining open set after any finite
packing choose a compact subset of at least half its volume.
On that compact set a uniform sufficiently small normal radius
\(3a\) is allowed and volumes at radii \(a,3a\) are between
\(\tfrac12\omega_4 r^4\) and \(2\omega_4 r^4\).
A maximal \(3a\)-separated set of centers is finite and its
\(3a\)-balls cover the compact subset. Its disjoint closed
\(a\)-balls remove at least \(1/(8\cdot3^4)=1/648\) of
the remaining volume. Iterate finitely. The manuscript's
alternative of dyadic cubes in finitely many relatively
compact charts, slightly shrinking and rounding each selected
cube before passing to the next chart, gives the same finite
packing by inner regularity and measure-zero cube boundaries.

Choose an equal number of disjoint small target balls in the
patch below the cut. At each stage the other originals and
the other targets are disjoint closed balls in \(W\). Paths
in \(W\) between the current centers can avoid these obstacles
by detouring along their connected sphere boundaries and
pushing into their exterior collars. The resulting smooth
compact path has a time-dependent velocity field extension
with compact support in the obstacle complement. Its flow
moves the center to the target center and is a diffeomorphism.
Before that flow, shrink the actual source ball concentrically
by a cutoff radial flow in its enlarged chart. By taking a
sufficiently small positive shrink factor, the transporting
flow sends its entire image into its target. This uses
continuity of the flow on the whole shrunk ball. Diffeomorphisms
at later stages fix the filled targets and all later sources.
Concatenate with stationary time joins to get a smooth isotopy
\(h_t\) with common compact support in \(W\). Its support
misses a neighborhood of all held sets and of \(q\).

Use \(A_t=(h_t^{-1})^*A\). Its curvature stays exact and positive,
and the fixed germs agree literally. The inverse is essential:
\[
 \int_K(dA_1)^2=\mu(h_1^{-1}K).
\]
The preimage misses the selected original balls, and its
additional portion outside \(K\) lies in the thin inner collar.
Thus its volume is less than held volume plus \(\delta\).
The imported volume is measured with the original form \(\mu\);
the transport Jacobian needs no bound for this estimate. Every
individual positive output contributes positive volume on the
nonempty free open subset, giving strictness at the lower volume
endpoint. If fixed smooth protecting neighborhoods were used
in the detour, their excess model volume can be made as small
as desired before the construction. The result agrees on open
neighborhoods of the original held sets, whose widths may
depend on the output.

## Sharp native budget and attained values

On an original cap, with positive disk--sphere orientation,
\[
 (dJ_-^*\lambda_\infty)^2=(2+a)^2\,da\wedge db\wedge dS,\qquad
 \int_{u\le L}(dJ_-^*\lambda_\infty)^2=\pi^2(16L^2+L^4).
\]
Indeed the odd \(a\) term integrates to zero and
\(\int_{u\le L}a^2\,da\,db=\pi L^4/4\). The raw volume
changes sign under \(J_-((a,b),n)=((2+a)n,-b)\), compensating
the raw negative square of the residue. Each cap therefore
costs \(17\pi^2\). For \(c=1\) on the sector the square density
is \(2r^3\,dr\,dS_{S^3}\). The angular disk of radius
\(\theta=1/16\) has area \(4\pi\int_0^\theta\sin^2 t\,dt
=2\pi\theta-\pi\sin(2\theta)\). With \(s=1/128\), the sector
contribution in \(K\) is exactly
\[
 V_P=\frac{369}{2^{37}}\left(2\pi^2-\frac{\pi}{8}
                               +\pi\sin\frac18\right)<\pi^2 .
\]
The held end contributes \(\Phi_{R_*}-\Phi_R\), measured
with its literal radial primitive. Thus
\[
 U=\Phi_R-34\pi^2-V_P
\]
is a strict upper bound on the flux on the fixed cut. It
exceeds \(\pi^2s^4\) for all \(R\ge32\).

For any \(h<U\), start below \(h\) by prescribing
\(k\lambda_\sigma\), \(k>0\), on the auxiliary ball of
radius \(a_{\mathrm{aux}}=1/128\) at \(((0,-3),e_3)\).
The cost there is \(\pi^2 k^2 a_{\mathrm{aux}}^4\).
The prescribed near-ball coframe can be joined to the old
coframe in a slightly enlarged ball by contracting its frame
ratio there. Its connected boundary permits the same detour
in the relative exit test. Thus the relative construction
produces a real primitive with the large local cost and
the held germs. Release the auxiliary prescription and
apply the relocation to that very primitive with loss
less than \(U-h\). The resulting flux exceeds \(h\), so
continuity along the isotopy realizes \(h\). This proves
the exact open range \((-\infty,U)\) with no endpoint
attainment. Fixed collar widths would enter the held budget
and change the stated upper bound.

Choose \(h=\pi^2s^4\), since the unit Hopf form satisfies
\(\alpha\wedge d\alpha=dS_{S^3}/2\). The unchanged primitive and
curvature off \(D\) then give
\(\int_D j_s^*(A\wedge dA)=s^4\int_D\alpha\wedge d\alpha\)
by subtracting the complementary integrals. Choose a starting
primitive with negative flux on \(S_s\). At any smaller sphere
the initial flux decreases by the positive intervening square
volume, by Stokes with the inner boundary sign above. The
isotopy fixes every sufficiently small sphere near \(q\) with
an open margin. Thus the output with exact Hopf disk flux on
\(S_s\) still has negative whole-sphere flux on every
sufficiently small concentric cut.

The universal scalar conclusion needs only an arbitrary smooth
oriented homotopy four-sphere, the prescribed marked end, and a
positive \(q\)-chart disjoint from a slightly enlarged held
tail. Hold the thick sector with \(c=1\) in that chart. For a
fixed angular disk, its exterior cost and the target
\(\pi^2s^4\) are both \(O(s^4)\), so their sum is below the
fixed \(\Phi_R>0\) for all sufficiently small \(s\). If a
different fixed positive constant end curvature is used, its
radial primitive gives a different strictly positive
\(\Phi_R\), which suffices for the same argument. The two
ordinary boundary spheres have connected detours on the
original manifold. An additional disjoint free coordinate
ball provides the arbitrarily negative starting endpoint
and can then be released. The sole free component has the
same exit for relative existence and the same passage for
relocation. The proof therefore realizes the signed Hopf
scalar with only the marked end and thick sector held.

## Optional changed native cap and the limit of the scalar

For the sector-matched second cap, on the entire closed R03
parameter ball, \(u\le74/64\) gives
\(|J_-|\le2+u<13/4\). Also the north logarithm there has
\(\rho\ge\phi>15/8\), so \(|G|<8/15\).
The straight image homotheties about the two fixed centers
therefore stay in \(B_{13/4}\). After shrinking by a common
positive factor \(\delta_0\), the derivative-preserving
contractions remain within
\(\delta_0\sup|De_i|\operatorname{diam}(P_{\rm R03})\)
of their centers. The affine join has centers on their line
segment and bounded unscaled derivative matrices in the negative
determinant component. Choose \(\delta_0\) to make all these
deviations less than \(1/4\). This puts all intermediate images
in \(B_{7/2}\). The signed velocity extension cut off in a
compact parameter sublevel gives \(H\) supported in \(B_{7/2}\)
and \(H\circ J_-=G\) on the full matched open window. It
preserves \(B_4\). The enlarged native cap \(u\le75/64\)
lies in the signed collar and its chart image under
\(H\circ J_-\) lies in \(B_4\). Its square-volume cost is at
most \(\operatorname{Vol}(B_4)=128\pi^2\) because the model
square has unit absolute density and the chart is injective.
Together with less than \(22\pi^2\) for the first cap through
\(u=9/8\) and less than \(\pi^2\) for the enlarged exterior
sector, this costs less than \(\Phi_{R-1}\) for \(R\ge32\).
The same free passage and interpolation attain the signed
Hopf scalar with that cap and window fixed. The connecting
route beyond those held data is free. The sharp \(U\) above
pertains to the two unchanged Cartesian prescriptions.

The scalar on the disk uses the actual primitive and its
curvature under the chosen end and sector prescriptions.
It provides no pointwise bound on the tangential curvature,
which is the first tangential derivative of the trace primitive.
Even uniform closeness of primitives can fail to bound this
derivative. As a control on the ordinary Hopf model, take an
angular chart in \(D\) with
\(z_1=\sqrt{1-x}\,e^{it}\), \(z_2=\sqrt{x}\,e^{i(t+y)}\) and
\(\alpha=(dt+x\,dy)/2\). Such a smaller chart exists inside
any open disk by choosing a point with \(0<x<1\).
For a cutoff \(\chi\) supported in that chart and equal to one
near a chosen point with \(t=t_0\), the shear
\[
  (t,x,y)\longmapsto
  (t,x+N^{-1/2}\sin(N(t-t_0))\chi(t,x,y),y)
\]
extends to an orientation-preserving diffeomorphism of the
sphere for large \(N\). Its \(x\)-derivative is positive and
it is the identity near the edge of the chart. It preserves
the disk and its signed scalar by change of variables.
The difference of its pulled-back primitive from \(\alpha\)
is uniformly \(O(N^{-1/2})\), while the curvature difference
at the chosen point is \(\sqrt N\,dt\wedge dy/2\).
Multiplying the shear displacement by a radial cutoff equal
to one near \(s\) extends it to the ordinary positive exact
ball, fixing the center and the prescribed angular complement.
This control separates the scalar and even \(C^0\) agreement
of primitives from the required first derivative estimate.
The filled status of this ordinary control is independent
of the unmeasured native trace on the free disk.
