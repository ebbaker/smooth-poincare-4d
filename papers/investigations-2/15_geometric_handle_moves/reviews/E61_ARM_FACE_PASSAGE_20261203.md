# SP4-GHM-E61 · A saddle across the fixed arm face

3 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance in the GPT-6 family. Bounded E packet on the signed
native minus \(n=2\) trace at checkout
`ca6f0cb2c713ae3720c8c4272a6b0d7b8e0ae1c7`. Selected routing
was GPT-6.2 Astra/ultra for the lead and GPT-6.2 Sol/ultra for E work.
The bounded helper launch explicitly selected GPT-6.2 Sol/ultra. Actual service-side variant,
effort and tier were unavailable. The inspected SHA-256 prefixes were
`2e4824634268aa41` (E41), `c23c7a628bb882cf` (E48),
`8a803e3fc424a568` (E53), `a01ca87b5e8fe01f` (E42) and
`09feaafda31e5a04` (E28).
[Degree and sweep](E41_HORIZONTAL_ARM_20261203.md) ·
[Energy](E48_ENERGY_REPLAY_20261203.md) ·
[Fixed components](E53_ARM_COMPONENT_DEGREES_20261203.md) ·
[Pants](E42_PANTS_AND_CAPS_20261203.md) ·
[Native charts](E28_THREE_DISK_ENDPOINT_REPLAY_20261202.md)

An embedded return band can join two arm components across the fixed face.
The merged degree is their signed sum. A specified horizontal slice can
still meet both sheets after the merger. On the E41 sweep an explicit
saddle joins the \(+1\) and \(-1\) disks, and a subsequent projection
fold clears a specified slice. The corresponding return band and sheet
clearance have not been established on a transported disk in the native
stabilization fiber.

## Signed winding and Morse count

Use the smooth oriented E28 chart
\(Y=S_x^2\times S_y^2\), \(C=C_3=S_x^2\times\{y_0\}\),
\(A=\{x_0\}\times S_y^2\) and the rounded
\(P=(S_x^2\times D_y)\cup(D_x\times S_y^2)\). Keep the two enlarged
ball collars, original sewing and exterior of \(P\) fixed. Fix \(z\)
outside the arm foot and choose a compact smooth disk
\(O\Subset S_y^2\setminus D_y\) away from the rounding. Put
\(H=D_x\times O\), with \(F_x=\partial D_x\times O\) and
\(F_y=D_x\times\partial O\). Start with the actual
\(\Delta=d(D_z)\), \(D_z=\{z\}\times D_y\), for a given
localized \(d\) with \(\sigma[d]=\kappa\). Orient \(\Delta\)
by capping as \(A\). For the negative native fiber all degree and
intersection signs reverse. Let \(k_t:D_z\to P\) be a smooth family of
embeddings with the boundary collar fixed, missing \(F_x\). The face
\(F_y\) stays fixed as a test hypersurface. A motion preserving it setwise
would track the original pieces throughout and give the E53 constraint.
[E53 mixed-face comparison](E53_ARM_COMPONENT_DEGREES_20261203.md)

At a regular time the cut in the parameter disk is
\(S(t)=k_t^{-1}(H)\). For each component \(S_j\) put
\(b_j=\deg(\operatorname{pr}_y\circ k_t|_{S_j})\) as a map of
pairs to \((O,\partial O)\). Orient every loop \(L\subset\partial S_j\)
as the boundary of \(S_j\) and orient \(\partial O\) as the boundary
of \(O\). With \(w(L)=\deg(\operatorname{pr}_y\circ k_t|_L)\),
naturality of the boundary map gives

\[
 b_j=\sum_{L\subset\partial S_j} w(L),\qquad \sum_j b_j=0 .
\]

In particular inner boundaries use their induced orientation. The last
identity follows because the capped pairing is \(+1\) and the fixed
coordinate cap already gives one positive point. The lower bound for
any transverse horizontal generator of \(H\), including a bent disk
with boundary on \(F_x\), is \(M(t)=\sum_j|b_j|\).
[E41 closed pairing](E41_HORIZONTAL_ARM_20261203.md#signed-intersection-and-the-area-test) ·
[E53 separate mixed-face intersections](E53_ARM_COMPONENT_DEGREES_20261203.md#any-horizontal-generator-pairs-separately-with-every-component)

Take isolated ordinary contacts with the face, which in a collar has
signed normal coordinate \(r\ge 0\) on the \(O\) side. For an
adding saddle the local model of \(r\circ\operatorname{pr}_y\circ k_t\)
is \(t+u^2-v^2\) after choosing the orientation of time and regular
coordinates. The two positive lobes at negative time acquire a band.
Reversing time removes the band. The regular boundary loops trace an
oriented pair of pants at the saddle, with map to \(\partial O\).
Thus the outgoing total winding equals the incoming total winding. This
also follows by cutting and rejoining the loops in a small arc of
\(\partial O\), where all new joining segments have zero net winding.
The small loop at an extremum projects into a contractible arc, so its
winding is zero.

| Change to \(S(t)\) | Change in number of components | Change in boundary circles | Change in Euler characteristic |
| --- | ---: | ---: | ---: |
| Add a band between two components | \(-1\) | \(-1\) | \(-1\) |
| Add a band within one component | \(0\) | \(+1\) | \(-1\) |
| Birth of a disk component | \(+1\) | \(+1\) | \(+1\) |
| Fill a hole | \(0\) | \(-1\) | \(+1\) |

Each reverse event negates the entries. The cut is planar because it is
a subsurface of the parameter disk, so \(\chi=2\#\pi_0-\#\partial\)
and the first two rows exhaust an adding band. For a merger of components
with degrees \(b_1,b_2\), the new degree is \(b_1+b_2\), including all
untouched inner loops. The reduction in \(M\) is

\[
 |b_1|+|b_2|-|b_1+b_2|
 =
 \begin{cases}
  2\min(|b_1|,|b_2|),& b_1b_2<0,\\
  0,& b_1b_2\ge0 .
 \end{cases}
\]

A reverse splitting increases \(M\) by the same expression for its two
outgoing degrees. An intracomponent change of boundary circles preserves
that component's degree, and extrema preserve \(M\). If there are
initially \(m\) nonzero components, getting all components to degree
zero takes at least \(\lceil m/2\rceil\) opposite-sign mergers, since a
merger removes at most two nonzero components and no other event decreases
their number.

For a merger the two incoming lobes must be incident to the same outside
region at the saddle. The negative part of \(t+u^2-v^2\) for \(t<0\)
is connected between the feet of the attaching band, giving a return arc
on the parameter disk. Its image must have an embedded strip that can
move through \(F_y\) with the specified feet and with support clear of
the fixed pieces. A vanishing sum of degrees supplies neither this strip
nor its motion. If the movie meets only the face near the saddle, the
transverse points on a fixed interior horizontal slice away from that
support persist. Even a verified merger to degree zero leaves their
geometric removal to an additional motion of the opposite sheets.

## The E41 disk with its actual return wall

In the control the swept disk has the two opposite vertical faces of
\(I_x\times Q_y\), where \(Q_y=S_y^2\setminus\operatorname{int}D_0\)
and \(D_0\Subset\operatorname{int}D_y\). Its return wall is the
rounded part of \(I_x\times\partial Q_y\). The joining tube to
\(D_z\) stays near its original small attachment patch over
\(\operatorname{int}D_y\). Choose \(p\in\partial O\) near the
desired test slice and use collar coordinates \((r,v)\) centered at
\(p\), with \(O\) on the \(r\ge0\) side. Choose this collar off
the projected ball collars for a literal marked-clear horizontal sphere.
Move a short arc of \(\partial D_0\) out toward \(p\) by extending a
thin finger of the deleted base disk. Take its route outside \(O\) up
to the chosen contact, keeping the wall patch carrying the joining tube
fixed. This is a base disk isotopy relative to that patch. Its product
with \(I_x\), with rounded product edges, moves the ball boundary
inside the arm, away from the physical \(A\). The route and tube can
avoid \(y_0\), the other two fibers, and the two enlarged balls as in E41.
[E41 sweep placement](E41_HORIZONTAL_ARM_20261203.md#smooth-sharp-control) ·
[E28 positions of the two marked balls](E28_THREE_DISK_ENDPOINT_REPLAY_20261202.md#fit-the-plumbing-and-its-caps-to-the-actual-intersections)

At the tip take the new boundary of \(Q_y\) to be
\(r=t-v^2\) in a smaller collar, with \(Q_y\) on the high side.
Round the side in the \((x_1,r)\) plane by a smooth arc, equal to the
graph of \(u^2\) at its middle and monotone in \(|u|\) out to the
two vertical sides. The resulting middle of the return wall is the
embedded patch

\[
 (u,v)\longmapsto
 \bigl((x_1,x_2)=(u,0),\ (r,v)=(t+u^2-v^2,v)\bigr)
\]

in centered \(x\) coordinates along \(I_x\). Use a smaller
\(v\)-interval for this formula and taper the movement to the rest
of the finger where the center of the wall stays strictly outside
\(O\). Near the two edges the rounded wall joins the original vertical
faces, each with a monotone branch in the \(r\) direction. This
rounding realizes the same boundary sweep as E41 with a choice of
profile on the return wall. The patch stays embedded throughout
because \((u,v)\) are read off from \((x_1,v)\). The rounded
wall and the tube give a smooth disk isotopy fixed near the fiber
boundary. The disk velocity extends as a compactly supported
time-dependent vector field in a thin tube off the fixed sets, giving
the corresponding ambient isotopy.

Before \(t=0\) the cut consists of two disks of degrees \(+1,-1\).
At \(t=0\) the Hessian of the normal coordinate is
\(\operatorname{diag}(2,-2)\), and its time derivative is \(1\).
This is a single ordinary saddle. The cut just after it is one disk of
degree zero. Fix \(q=(r,v)=(\eta,0)\) with \(\eta>0\) small enough
that both branches for \(t\) near \([0,\eta]\) are in the displayed
patch. Across the saddle the two points on \(H_q=D_x\times\{q\}\)
are still \(u=\pm\sqrt{\eta-t}\). Orient the patch and collar in
the order \((u,v)\) and \((r,v)\) for the determinant calculation
\(J=2u\). Either global orientation convention gives opposite
signs. At \(t=\eta\) they meet in a projection fold, with the
surface still embedded. For \(t>\eta\) the slice is empty in the
arm. The deleted base disk now contains \(q\), and the two monotone
branches, the unchanged tube and the original patch provide no other
preimages of it. The model also clears an open set with
\(r+v^2<t\) inside \(O\). Over the rest of \(O\) the two monotone
branches have multiplicity at most one per sign. This gives a strict
E41 negative-multiplicity budget at the end of the control. The
calculation gives no vertical energy upper bound on a native family.

## The held exterior and the missing native passage

Throughout the localized movie the original \(E_z\), the prescribed
cap germs and the full exterior pants \(\Pi=T\cap W\) stay fixed,
where \(W=\overline{Y\setminus P}\). The E41 control can use one of
the three standard feet and avoid the other two disks. Its counted
\(C_3\)-intersections remain the three original ones since the sweep
and return motion miss \(C_3\). The horizontal sphere
\(S_x^2\times\{q\}\) after the fold meets the capped control disk
in exactly its one exterior cap point and meets \(A\) once. Its
possible intersections with \(\Pi\) are independent of this capped
test. For a comparison against \(C_3\) that moves the exterior, retain
E42's full pants count and the cap excess, which consists of equal
excess in each sign. [E42 cap and pants ledger](E42_PANTS_AND_CAPS_20261203.md#the-relative-orientations-and-exact-ledger)

If the corresponding clearance were obtained on an eligible native
disk by a relative ambient isotopy supported inside \(P\),
postcomposition would retain \(\sigma[d]=\kappa\). The unchanged cap
and \(S_x^2\times\{q\}\) would then give a common square-zero
transverse sphere for the embedded capped disk (reoriented if needed)
and \(A\). These spheres are homotopic in the orientable simply
connected old level with the two balls deleted. Gabai's Theorem 1.2
applies with no \(2\)-torsion and gives the comparison used in E28
for a same-fiber three-point representative. The E41 sweep is an
identity-component construction and supplies no such eligible native
passage. The frozen native inputs do not specify an actual pair of
opposite-degree pieces with a return band, or a strip placement and
opposite-sheet motion that clear a slice of one transported disk.
[Gabai, Theorem 1.2, p. 609](https://web.math.princeton.edu/facultypapers/Gabai/Light.Bulb.pdf#page=1) ·
[E28 marked converse](E28_THREE_DISK_ENDPOINT_REPLAY_20261202.md#converse-and-the-precise-support-conclusion)
