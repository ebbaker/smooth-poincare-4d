# SP4-GHM-E45 · The direct swept strip and its boundary tracks

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance in the GPT-6 family. The bounded helper inherited the parent launch configuration. Requested routing was GPT-6.2 Sol/ultra. Actual serving variant and effort were unavailable. Checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0` and the working [E45 request](../research-progress/handoffs/B09_B10_RELATIVE_BRAID_AND_COLLAR_20261203.md), [E43 transverse sweep](E43_DOUBLED_COLLAR_STRIP_20261203.md), [E33 inverse push](E33_COMPLETION_AND_PUSH_REPLAY_20261202.md) and [R07 anchored collar](../research-progress/REGISTER.md#r07--2-december-2026--where-the-two-anchored-disks-meet-the-physical-sheets). All comparisons use the oriented smooth native reciprocal level with the three physical sheets and protected charts. Write \(C=C_3\).

**Disposition.** Direct attachment gives a sheet-clean immersed primary with exactly \(N\) transverse body–strip double points and the same two opposite \(A\)-piercings. Here sheet clearance refers to \(C,T\) in its interior. The comparison to the embedded inverse push is a homotopy through immersions with the collar map fixed. At each original double point a moving branch passes through the fixed \(C\)-side boundary during that homotopy. Those passages contribute the missing boundary term in the relative self-pairing. The relative normal Euler degrees of the endpoint disks agree. For even degree \(e_0\), the separated framing correction gives \(N+\lvert e_0\rvert/2\) double points on the direct disk.

## Attach the strip through the literal taper

Keep the product coordinates of E43, with \(C=\{x=y=0\}\) and the actual side of the provisional disk \(W^+\) given by \((s,0,a(s)+r,0)\) for \(r\geq0\) in a sufficiently small uniform installed collar. Here \(s\) follows the positive disk boundary orientation on that side, \(a(s)\geq0\) is the sweep amplitude, and \(a=0\) in the stationary end pieces. Attach

\[
\Sigma=\{(s,0,x,0):0\leq x\leq a(s)\}
\]

at \(x=a(s)\), with its orientation continuing the orientation of \(W^+\) through that seam. The seam is a parameter division of the same smooth ribbon. At a taper where \(a(s)\) reaches zero the union still has the chart \(0\leq x\leq a(s)+r_0\) for a fixed small collar width \(r_0\). There is no separate degenerating parameter surface to smooth at \(a=0\). The two literal corner boxes already have their stationary quadrants, since the shift vanishes on neighborhoods of both. Hold a sufficiently small common germ at \(x=0\).

The added ribbon meets physical \(C\) only at its lower edge. Its support misses \(T,A\), the unused crossing, and the marked charts. The old body of \(W^+\) is embedded and physically clear of \(C,T\), with just the specified opposite \(A\)-piercings. In the E43 hypotheses the body meets the interior of \(\Sigma\) transversely at \(N\) distinct values \((s_j,0,x_j,0)\), with \(0<x_j<a(s_j)\). It misses the two ramp edges and the stationary corner pieces. The collar beyond \(x=a(s)\) supplies no double points with the new ribbon. Thus the only additional preimages are the paired body and strip preimages at these \(N\) values. Let \(D\) be their signed sum, using the orientation of the continued ribbon and the oriented old body. [E43, compatible profile and its transverse body points](E43_DOUBLED_COLLAR_STRIP_20261203.md#the-sweep-and-its-two-graph-sheets)

## The relative homotopy has boundary passages

Let \(F_t\) be the E43 supported translation with amplitude \(t a(s)\), including its fixed taper and stationary charts. At time \(t\) use \(F_t^{-1}(W^+)\) and attach the remaining strip from \(x=0\) to \(x=(1-t)a(s)\). To parametrize the union on one domain, take a smooth nondecreasing function \(\beta(r)\) equal to zero on a small collar at zero and equal to one near \(r_0\). Replace the entire side collar, for \(0\leq r\leq r_0\), by the ribbon parameter

\[
x=r+(1-t)a(s)\beta(r),\qquad v=y=0.
\]

Its inward derivative is at least one. It agrees near \(r_0\) with the inverse-translated collar, and near zero with the literal common \(C\)-side collar. The strip and its seam are inside a region where the ambient cutoff is one. The rest of the disk is parametrized by \(F_t^{-1}\) of the original body. These maps are smooth immersions for all \(t\), with the same parametrized collar and corner charts. The endpoints are the direct disk at \(t=0\) and the embedded full inverse-push disk at \(t=1\). All \(A,T\) data outside the strip stay fixed. This is a homotopy through immersion maps. Its interior is not required to avoid the fixed boundary at intermediate times.

Indeed, \(F_t\) takes the remaining strip to the original substrip \(ta(s)\leq x\leq a(s)\). Each double point with sign \(\epsilon_j\) persists while \(t<x_j/a(s_j)\) and reaches the fixed boundary at equality. It then leaves the domain of possible strip intersections. In the product chart its body trajectory has \(x=x_j-ta(s_j)\) near that passage. The normal speed is nonzero there. The two tangents in the body projecting onto \((v,y)\), the \(s\)-tangent of the boundary and the time direction give a transverse boundary passage. There are no such passages on the \(T\)-side or in the fixed corner pieces. The relative normal bundle over the disk times \(I\) is defined throughout, since these map coincidences have no rank drop. With the fixed reference Whitney frame on its boundary, this gives

\[
e_{\mathrm{strip}}=e_0.
\]

The homotopy retains the boundary pointwise and changes which interiors meet it. It is not a homotopy in the space of disks whose interiors avoid their boundaries throughout.

## The self-pairing and the framing consequence

Round the corners in the common fixed charts. For a generic endpoint disk \(V\), use \(I(V)\) for its signed intersection with a push-off using the fixed boundary normal section. The relative formula is \(I(V)=e(V)+2D(V)\), where \(D(V)\) is the signed double count. The formula holds at each endpoint, and the boundary term appears when comparing the two endpoints. At a strip–body passage, the two corresponding push-off intersections, between the original body and the pushed strip and between the original strip and the pushed body, leave the pair count with the same sign \(\epsilon_j\). A small generic push-off separates these two boundary events if necessary. Thus \(I_1-I_0=-2D\). Equivalently the signed boundary term in \(I_1-I_0+B=0\) is \(B=2D\). This also follows from the equality of normal Euler degrees and the loss of all \(N\) double points along the explicit, rank-preserving homotopy. Dropping this term would give the proposed \(e_0-2D\), which does not follow. [Kasprowski–Powell–Ray–Teichner, §2.7, relative pairing and cusp increments](https://www.maths.gla.ac.uk/~mpowell/surface-embedding-01-02-23.pdf#page=20)

One check on the possible signed term is local. At an interior point of the displaced arc where \(a>0\), a small two-sphere in the normal three-ball of that point hits the inward provisional collar once on the positive ray and the sweep once on the negative ray. Resolve its single intersection with the embedded provisional disk by a local oriented annular resolution at the positive point. In a box disjoint from the physical sheets, this gives another embedded provisional disk with the same smaller literal collar and old \(A\)-list, with one additional signed body–strip hit of either chosen sign. The resolution can miss the sweep. This control does not claim a new realization of the specified anchored transport. It shows that compatible side data and clearance alone do not make the signed count \(D\) vanish.

For the actual germ retained in R07, the framed E20/E23 representative with that same literal collar calibrates the relative Euler parity as even. The ambient spin structure fixes the parity for a common smoothed ambient frame loop consisting of the boundary tangent, inward direction and the two prescribed normal vectors. An arbitrary replacement of one of those prescribed germs would require its own parity check. Thus \(e_0\) is even for the chosen framed reference germ. Use \(\lvert e_0\rvert/2\) separated interior cusps on the direct disk, all in small regular-sheet boxes off \(A,C,T\), the boundary collars and the existing double values. Each cusp adds one transverse self-point and changes \(e\) by two of the required sign. The resulting Whitney-framed sheet-clean disk has unsigned self-count

\[
N+\lvert e_0\rvert/2.
\]

With the convention \(I=e+2D\), its signed self-count is \(D+e_0/2\). The kink boxes do not hit the boundary, so their relative self-pairing is fixed and fixes this sign. This gives a constructed immersed count, with no claim of optimality or of an embedded sheet-clean disk. [E22, spin and fixed-germ parity](E22_TRIPLE_EXTERIOR_20261202.md#framing-at-a-fixed-germ) · [Powell–Ray–Teichner, §4.1, one-point interior twists](https://people.mpim-bonn.mpg.de/teichner/Math/ewExternalFiles/DET-and-homotopic-transverse-spheres.pdf#page=10)
