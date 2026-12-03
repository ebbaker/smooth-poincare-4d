# SP4-IWP-E08 v1 · Deleting the translated support ball

2 December 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. The frozen request records worker launch
gpt-6.2-sol/ultra. Exact serving model, effort and tier are unavailable here.
Smooth oriented four-dimensional middle level of the native minus trace,
conditional on the frozen model of the pair. Inputs are the assessed
E14, E17, E24 and E25–E32 at baseline
`094e9818e098f44378a5c95bf6376a1caa0e4bf8` and the child source receipt.
[Frozen request](REQUEST_E08_deletion.md) ·
[Source receipt](../../references/README.md) ·
[Parent record](../../../research-progress/REGISTER.md) ·
[Common-torus source](../../../manuscript/common_torus.tex)

**Result.** The inclusion of the three-sheet exterior with the closed ball
deleted induces an isomorphism on fundamental groups. A relative ambient
isotopy of the original disk in that exterior moves it off the ball and
carries its framing, radial germ and positive singleton on \(L\). This
isotopy can create intersections with the fixed cap just outside the ball.
The required stronger clearance is a separate condition on the rerouting.

## The seam-to-ball map

Put \(M=X\setminus(B_1\cup C_3\cup F)\), \(M_0=M\setminus K\),
and \(Q=K\cap C_3\). Use the frozen unknotted proper disk in the smooth
sense, so there are coordinates for the pair
\((K,Q)=(\{(y,z)\in\mathbb R^2\times\mathbb R^2: |y|^2+|z|^2\le 1\},
\{z=0\}\cap K)\). Orient the normal \(z\)-plane by the ambient and
\(C_3\) orientations. The angular map \((y,z)\mapsto z/|z|\) on
\(K\setminus Q\) is a homotopy equivalence. Indeed, the homotopy
shrinking \(y\) to zero and interpolating \(|z|\) to one stays in the
ball, by convexity in \((y,|z|)\). On the seam
\(\partial K\setminus\partial Q\), the same angular map is the projection
of the product \(\operatorname{int}(D^2)\times S^1\), with
\(z=(1-|y|^2)^{1/2}\zeta\) at \((y,\zeta)\). With the same positive
normal meridian on each side,
\[
\pi_1(\partial K\setminus\partial Q)\longrightarrow \pi_1(K\setminus Q),
\qquad \mathbb Z\longrightarrow\mathbb Z,\quad 1\longmapsto 1.
\]
The meridian here is that of the retained \(C_3\) disk. The punctured
seam and the disk exterior have compatible inward and outward collars
from a collar of \(\partial K\) respecting \(C_3\). This collar is obtained
by extending a transverse outward vector field on \(\partial K\) which is
tangent to \(C_3\) along \(\partial Q\). The seam is connected and meets
the only component of the outer side that can attach to the connected
disk exterior. Since \(M\) is connected, this also gives connectivity of
the outer side. For van Kampen, extend the outer side and the ball side
slightly into one another using the collar. Their intersection retracts
to the seam. Including the boundary face on the outer side or omitting
it gives equivalent spaces by pushing a little way out in that collar.
The pushout along the displayed isomorphism therefore gives
\(\pi_1(M_0)\xrightarrow{\cong}\pi_1(M)\) by inclusion, with basepoint
outside the collar. The parent E27 calculation gives \(\pi_1(M)=\mathbb Z\)
and the trivial class of the specific pushed-off \(\lambda\). That very
loop lies away from \(K\) and is trivial in \(M_0\).
[Van Kampen, Hatcher §1.2, Theorem 1.20](https://pi.math.cornell.edu/~hatcher/AT/ATch1.pdf#page=23)

## Carrying the original disk

Use a collar of the ball as above to extend the round pair coordinates
through \(r=1+\eta\), where \(r=|(y,z)|\). Shrink the extension so its closure
misses \(B_1,F,L\), the radial annulus, the transport and both cap seams,
the puncture and the end collars. The compact image of the original
\(D\) in this closed chart misses \(\{z=0\}\). If this part of \(D\)
meets \(K\), choose \(d>0\) below the minimum of \(|z|\) on the chart
portion of the disk. Take an outward smooth vector field
\[
 V(y,z)=\rho(r^2)\chi(|z|^2)(y,z),
\]
with nonnegative cutoffs. Let \(\rho=1\) through radius \(1+\eta/3\)
and vanish near the outer chart boundary. Let \(\chi=0\) for
\(|z|\le d/2\) and \(\chi=1\) for \(|z|\ge d\). Extend by zero.
Along the flow both radii \(r\) and \(|z|\) are nondecreasing. Every
point of \(D\) starting in \(K\) has \(|z|\ge d\) and moves past
\(r=1\) within a uniform finite time since \(\dot r=r\) until it
passes that radius. Points starting outside \(K\) stay outside.
The field vanishes near \(C_3\) and the other listed data. If \(D\)
already misses \(K\), use the identity. Apply the resulting ambient
flow to \(D\) only, with the cap treated as a fixed reference.

The endpoint \(D'\) is the original parametrized immersion composed
with the time map, so its double-point preimages and signs are carried
with it. The differential carries the normal quotient bundle and its
framing, is the identity at the marked collar, and gives
\(e(\nu D',s)=e(\nu D,s)=0\) for the fixed \(F\)-conormal \(s\).
The radial annulus is pointwise fixed and the flow fixes \(L\) with its
neighborhood. Thus the \(L/D'\) point has the same location, sign and
transverse germ, and it is still the only one. One can equivalently
truncate at a push-off in the unchanged radial collar beyond the radius
of \(L\), perform the rerouting on the compact truncated disk and reattach
the very same annulus containing that point. A fresh nullhomotopy of a
push-off would require separate control of the fixed ray, the framed
collar and the rest of the disk relative to \(L\). The flow supplies
these controls for the original disk. If its image meets \(K\), the
replacement is relative to those markings and moves the disk inside the
chart.

## Incidences with the rest of the cap

Assume the original E31 clearance \(D\cap P=\varnothing\). For a cap move
supported in \(K\) and equal to the old cap outside it, write \(P'\) for
the endpoint. Then, as point sets,
\[
 D'\cap P'=D'\cap(P\setminus K).
\]
The same equality holds at every time of the cap move with \(D'\) fixed.
All such new points lie in the chosen outer collar of \(K\), since the
rerouting is the identity off the extended chart. For generic transverse
endpoints their total signed count is zero. The homotopy of \(D\) stays
off the boundary and seam collars of the fixed \(P\), and its own
boundary collar stays off \(P\), so the signed intersection with the
full fixed \(P\) is invariant. At the endpoint this count is supported
outside \(K\) and also equals the count against \(P'\). The signed count
permits new opposite-sign points. A sufficient geometric check for the
given rerouting is that the relevant outgoing disk tracks avoid the
unchanged cap in the outer collar. The exact endpoint condition is
\(D'\cap(P\setminus K)=\varnothing\).

Writing \(M_P=M_0\setminus(P\setminus K)\), the group computation above
shows only that the fixed push-off dies in \(M_0\). For a push-off in
\(M_P\), a filling there would require it to die in the relevant component
of \(M_P\), with the original germ, framing and singleton then supplied
by the filling construction. The seam-to-ball map checked above omits the
cap and gives no such inference about \(M_P\). The exact gap for B02 is a
rerouting that avoids the unchanged cap in the collar, or other specified
relative filling data in the stronger exterior. This calculation assumes
the frozen chart attaches to the actual pair with the stated exclusions.
