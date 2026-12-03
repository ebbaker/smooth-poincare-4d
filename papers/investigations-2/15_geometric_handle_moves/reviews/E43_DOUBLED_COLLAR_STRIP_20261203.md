# SP4-GHM-E43 · The doubled sweep of the completion collar

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance in the GPT-6 family. The bounded helper inherited the parent launch configuration. Requested routing was GPT-6.2 Sol/ultra. Actual serving variant and effort were unavailable. Checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0` and the working [B09/B10 request](../research-progress/handoffs/B09_B10_RELATIVE_BRAID_AND_COLLAR_20261203.md), [E25 pushed-off disk](E25_ARC_TRACK_LEDGER_20261202.md) and [E33 completion](E33_COMPLETION_AND_PUSH_REPLAY_20261202.md). Here \(C=C_3\). The physical \(A,T\) and the protected charts stay fixed.

**Disposition.** A sufficiently thin two-flank profile gives exactly two opposite \(C\)-hits per transverse remote disk–sweep hit, before any Euler correction. This requires the compatible actual side collar and the stated body–strip transversality. The taper and stationary corner charts contribute zero. Profile changes that agree near the side collar preserve its framed germ and the relative Whitney Euler degree. If the inward ray instead twists \(k\) times relative to a fixed sweep, the signed completion count in the product collar is \(k\). A real boundary twist changes the germ and carries its actual intersection cost.

## The sweep and its two graph sheets

For either E25 guide, take its clean pushed-off disk \(D^+\) after installing the desired E33 terminal collar. In the supported strip write \((s,v,x,y)\), with \(C=\{x=y=0\}\), \(\alpha=(s,0,0,0)\), and the displaced arc \((s,0,a(s),0)\). The \(x\)-axis is the originally selected \(C\)-normal sweep direction in the oriented normal plane \((x,y)\). It can vary smoothly with \(s\) as a choice of coordinates. Here \(a(s)\geq0\), and \(a=0\) on the fixed corner pieces. Compatibility says that on an inward collar of \(D^+\) the literal coordinates are \((s,0,a(s)+r,0)\) for \(r\geq0\). The sweep is

\[
\Sigma=\{v=y=0,\ 0\le x\le a(s)\}.
\]

Use a smooth profile \(\rho\) equal to one near zero, zero outside \((-1,1)\), strictly increasing on its negative flank and strictly decreasing on its positive flank wherever \(0<\rho<1\). Take the supported time-one translation \(F_\delta\) so

\[
F_\delta(C)=\{x=a(s)\rho(v/\delta),\ y=0\}
\]

in the strip. A cutoff in the normal plane can be identically one over the swept interval and the small required collar. Thus it does not change this graph. Choose the strip support off the physical \(A,T\) data and both marked ball collars. Near \(v=0\) the plateau gives the same literal translation for every width, retaining the chosen side collar and its ambient derivative. The compatible disk collar lies strictly beyond the graph for \(r>0\), including through a taper with small or zero \(a(s)\).

Trim off smaller installed boundary collars and the fixed corner pieces and use a compact disk body \(D_b\). Take \(D_b\) transverse to the interior of \(\Sigma\); this can be arranged by relative interior perturbation off the actual collars and the two \(A\)-fiber charts. It already misses the outer edge \(x=0\) by physical \(C\) clearance, and the other edge \(x=a(s)\) because \(D^+\) is embedded and the body is disjoint from its boundary arc. Hence its body intersections with the strip are finite, in the open moving portion, away from the taper endpoints. The removed \(T\)-collar and the two corner pieces have their E25 stationary products, and the strip is supported away from them except for the compatible side comparison just counted.

At a body intersection \(p\), transversality to \(\Sigma\) makes \((v,y)\) local coordinates on \(D_b\). On \(y=0\) the intersection equation, after \(v=\delta t\), is

\[
\frac{x(\delta t,0)}{a\bigl(s(\delta t,0)\bigr)}=\rho(t).
\]

The left hand side converges in \(C^1\) on the bounded profile interval to a constant strictly between zero and one. The two regular roots of the limiting equation persist, one on each flank, and no other roots appear in the local box. At a root the \(v\)-derivative of \(x-a\rho\) is dominated by \(-a\rho'(t)/\delta\), which changes sign between the flanks. The \(y\)-coordinate and the disk chart orientation are common. Therefore the two \(D^+\pitchfork F_\delta(C)\) signs are opposite. These are the \(C\)-signs on \(F_\delta^{-1}(D^+)\), by the oriented E33 comparison.

For the complement of small boxes about those finitely many hits, any sequence of putative additional body intersections as \(\delta\to0\) has a limit in the body on \(C\) or \(\Sigma\). Compactness and the excluded edges rule this out. The compatible side collar, the taper where it shrinks to the unshifted product, and the stationary corner charts contribute zero independently of this body argument. Thus the unsigned preframing count is \(2N\), where \(N=\#(D_b\pitchfork\Sigma)\), and the signed sum is zero. The hypotheses concern this chosen disk and sweep. For example the local body \((t,\eta)\mapsto(s_0,t^2,x_0+t,\eta)\), with \(0<x_0<a(s_0)\), has one tangential strip hit and no transverse ones there. The graph equation is \(x_0+t=a(s_0)\rho(t^2/\delta)\) at \(\eta=0\). For small \(\delta\) it has two roots on the positive flank, seen by setting \(t=\sqrt{\delta}\,u\). The hypothesis on all body hits is necessary for this doubling formula. The result does not control \(N\) or force the body to miss the sweep. [E33, full signed intersection comparison](E33_COMPLETION_AND_PUSH_REPLAY_20261202.md#exact-signed-list-before-framing)

## Winding relative to a fixed sweep

For comparison keep the sweep fixed and allow the actual installed inward ray to be \(u(s)=(\cos\theta(s),\sin\theta(s))\) in the positive normal plane, with the original endpoint germs. Do this variation on a compact subinterval where \(a(s)>0\) and retain the compatible taper and corner products. In the product collar the terminal coordinates on a small trim edge \(r=r_0>0\) are

\[
(x,y)=\bigl(a(s)+r_0\cos\theta(s),\ r_0\sin\theta(s)\bigr).
\]

Use \(r_0<\min a(s)\) on the varying subinterval. Both end disks have no intersections in the portion of side collar trimmed off. Move the sheet from \(C\) to \(F_\delta(C)\) by increasing the translation parameter \(t\) from zero to one. Equivalently, pull the disk back by the inverse translation at each time. Along the trim edge the normal difference is

\[
\bigl(a(s)(1-t)+r_0\cos\theta(s),\ r_0\sin\theta(s)\bigr).
\]

Its side zeros occur at the backward ray \(\theta=\pi\bmod 2\pi\). At a simple zero the determinant in the ordered side coordinates \((s,t)\) is \(-a(s)r_0\theta'(s)\). The positive orientation of \(s\) is the disk boundary orientation, so the signed side trace is minus the relative winding \(k\) of \(u\) about the fixed sweep direction. The oriented boundary of the one-dimensional intersection trace then gives signed completion count \(k\), starting from the clean provisional disk. The equality extends to nongeneric angle paths by the degree computation. Thus any resulting transverse unsigned count has parity \(k\bmod 2\) and is at least \(\lvert k\rvert\). A mismatch in a taper with vanishing \(a\) requires an additional clearance test. Also \(k=0\) alone does not imply the geometric doubling statement for a mismatched side ray. [E25, orientation of the signed trace](E25_ARC_TRACK_LEDGER_20261202.md#the-signed-transport-identity)

The winding in this comparison is relative to the sweep. An installed ray can wind in a fixed normal chart, and a new sweep chosen along that very ray is still compatible. Taking a fresh provisional disk for this sweep does not reproduce the body of a disk obtained by physically boundary-twisting the original completion. In the ordinary single boundary twist into \(C\), the side ray gains one full turn, the geometric side germ changes, and the existing disk acquires one transverse \(C\)-point. With the old sweep kept, this is the unit signed change above. The normal Euler change is a degree in the oriented normal plane of the disk and is recorded in its own framing convention. A sequence of separate supported unit twists contributes one actual point per twist. [Singh, §2.2.1, interior and boundary twists](https://arxiv.org/pdf/2111.15658#page=9)

## Which framing data survive the thin-profile choice

Fix \(D^+\), the sweep and the orbit of the small collar under its specified translation. Changing the width or monotone profile off a common plateau leaves that translation, its normal derivative and the fixed corners identical on a common smaller framed germ. The resulting disks are compared by the corresponding ambient diffeomorphism, which is the identity on that germ. Consequently the relative Whitney Euler degree is the same for these completions. If one disk already has an extending frame, the profile comparison transports it with the installed germ. A previously specified positive-width four-dimensional chart would have to fit inside the common plateau before it could be held literally through an arbitrary further narrowing. The integer degree is not corrected by varying the transverse profile.

The E33 even-degree radial correction has a separate local count. In an isolated flat \(C\)-side box let \(e_1\) be the inward collar direction and \(e_2\) the transverse tangent to \(C\) in the three-space normal to the arc. Let \(e\) be the even relative Euler correction. Take the radial \(SO(3)\) interpolation \(B(s,r)\), rotation about \(e_1\) through \(e\) turns on the inner boundary and identity at the remaining outer boundary. Then \(B(s,r)e_1\) collapses the rectangle boundary to \(e_1\) and defines a map to \(S^2\) of degree \(\pm e/2\). The connecting map of the unit tangent circle bundle of \(S^2\) is multiplication by two up to orientation, so the boundary rotation fixes this degree. The moving collar meets \(C\) at the preimages of \(+e_2\) and \(-e_2\). In the positive \(C\)-normal coordinates their degree signs are opposite, so the signed total is zero and the unsigned count in this radial model is at least \(\lvert e\rvert\).

This local bound is attained by a sphere-direction map with \(\lvert e/2\rvert\) disjoint degree-one patches of the desired sign and one regular preimage of each pole per patch. A lift to \(SO(3)\) exists over the rectangle. Its boundary values can be matched to the specified rotations by an \(SO(2)\)-valued correction, since their difference has winding zero. The radius-preserving ambient map is then the E33 correction on the isolated collar box. It keeps the smaller literal geometric collar and fixes the specified boundary frame as the reference datum, while rotating the transported ambient normal derivative. The final disk therefore frames against that reference even though this operation changes the transport, unlike a thin-profile change. This gives one separated construction with \(\lvert e\rvert\) extra hits, half of each sign, for even \(e\). It gives no lower bound on unrelated global corrections. [Davis–Kirk, §4, Euler-two circle bundle over \(S^2\)](https://www.maths.gla.ac.uk/~mpowell/Davis_Kirk_Lecture%20notes%20in%20algebraic%20topology.pdf#page=97) · [E33, fixed geometric collar correction](E33_COMPLETION_AND_PUSH_REPLAY_20261202.md#framing-and-the-width-of-the-held-germ)

For the compatible framed output obtained by this even correction, the two \(A\)-piercings are untouched and the \(C\)-count on the disk is \(2N+\lvert e\rvert\). The E33 supported move of \(T\) then has \(1+2(2N+\lvert e\rvert)\) points on \(C\), with four on \(A\). This is a count for the specified completion and correction. Neither \(N\) nor the extending-frame comparison for an unspecified provisional disk follows from the seam word.
