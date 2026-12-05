# CET-E08i · Compact holonomies on the signed knot bars

5 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. Bounded E reader configured `gpt-6.2-sol` / `ultra`. Independent serving telemetry is unavailable. Project baseline `909f3d2226d1af1aeb615a6ca3e47133a654603e`. The frozen working issue has Git blob `c79dcfe4c3205b517dae28a9ff88d54a24edbfd5`. Inspected the ordinary determinant-one lift in OpenAI's 4 December 2026 preprint, §§2.4–3.3, for the preferred longitude, based product and polygon trace assignments. [Frozen issue](41_COMPACT_SEAM_AND_YAMABE_GAUGE_FREEZE.md) · [Released preprint](https://github.com/openai/math/blob/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/Exotic-four-spheres-detected-by-Khovanov-homology-December-4-2026/paper.pdf)

**Result.** With the first knot character fixed, the signed first-bar equation admits a real family with \(d(x^2)\ne0\) somewhere exactly when \(\sin^2\phi>1/4\). The remaining two compact matching conditions agree with the frozen formulas and hold strictly in the peripheral fixture. The actual unknot longitude is trivial and forces the first signed trace to be constant.

## The signed first-bar calculation

The marked bar has the group \(F(a,b)*_{ab=\mu}\pi_1 E(K)\). In the prescribed zero framing, the external circle reads \([a,\lambda^{\pm1}]\) up to conjugation and reversal. Inversion of \(\lambda\) conjugates the commutator to the inverse commutator, which has the same determinant-one trace. The ordinary signed trace branch of (3.6) identifies \(x=\operatorname{tr}a\) with that exterior trace. This uses the specified basing and signed lift before passing to squared traces. [Preprint §2.4, equation (2.6)](https://www.alphaxiv.org/abs/2612.exotic-four-spheres-khovanov-homology.pdf#page=18) · [§3.3, polygon table and equations (3.6)–(3.7)](https://www.alphaxiv.org/abs/2612.exotic-four-spheres-khovanov-homology.pdf#page=24)

Fix a compact \(SU(2)\) representation of the knot group and a representative in which \(\mu=\cos\theta+n\sin\theta\) and \(\lambda=\cos\phi+n\sin\phi\), with \(n\) unit imaginary and \(\sin\theta\ne0\). Use \(\operatorname{tr}q=2\operatorname{Re}q\) for unit quaternions. Write \(a=r+v\), \(z=v\cdot n\), \(b=a^{-1}\mu\) and \(p=\operatorname{Re}b\). The product gives
\[
 p=r\cos\theta+z\sin\theta.
\]
For any two unit quaternions the norm of their commutator minus \(1\) equals the norm of their difference of products. Indeed \((a\lambda-\lambda a)a^{-1}\lambda^{-1}=[a,\lambda]-1\). Since \(a\lambda-\lambda a=2(v\times n)\sin\phi\), setting \(\kappa=\sin^2\phi\) gives
\[
 \tfrac12\operatorname{tr}[a,\lambda]
     =1-2\kappa(1-r^2-z^2).
\]
Equivalently the Fricke term \(x^2+y^2+c^2-cxy-4\), with \(y=2p\) and \(c=2\cos\theta\), equals \(-4\sin^2\theta(1-r^2-z^2)\). The coefficient \(h\) of (3.5) is \(\kappa/\sin^2\theta\), yielding the first relation of (3.6). [Preprint equations (3.5)–(3.6)](https://www.alphaxiv.org/abs/2612.exotic-four-spheres-khovanov-homology.pdf#page=23)

If \(\kappa=0\), the signed equation forces \(r=1\). For \(\kappa>0\) the equation is
\[
 z^2=(1-r)\left(1+r-\frac{1}{2\kappa}\right),\qquad
 |v-z n|^2=\frac{1-r}{2\kappa}.
\]
For \(r<1\) the admissible interval is \(1/(2\kappa)-1\le r<1\), with \(r\ge-1\). It has interior exactly when \(\kappa>1/4\). There one can vary \(r\), fix a sign of \(z\) and fix a perpendicular direction for \(v-z n\). This produces actual compact representations of the first amalgam under the assumed knot representation. At nonzero interior \(r\), \(d(x^2)=8r\,dr\) is nonzero along this family. The signed central case is \(a=1\), with \(b=\mu\). The central element \(-1\) has the opposite signed trace from its commutator. Traceless \(a\) requires \(\kappa\ge1/2\), and the differential of \(x^2\) vanishes at every such \(a\).

The knot representation and the marked peripheral elements stay fixed while the free pair changes. The outgoing trace \(p\) must participate in the other matches. If one also fixes \(p\), then \(z=(p-r\cos\theta)/\sin\theta\) and the displayed first-bar equation is a quadratic in \(r\) with leading coefficient \(1/\sin^2\theta\) when written as \(r^2+z^2=1-(1-r)/(2\kappa)\). Thus \(r\) has only finitely many possibilities. The first-bar threshold concerns this one signed equation. A variation on the complete three-bar trace system also needs the inequalities below.

## The other two bars and the control

On the second knot bar let \(A=s+v_A\), \(B=A^{-1}\mu'\), and fix commuting \(\mu'=\cos\Theta+n'\sin\Theta\) and \(\lambda'=\cos\Phi+n'\sin\Phi\). Write \(Z'=v_A\cdot n'\), \(Q=\operatorname{Re}B\), and \(\kappa'=\sin^2\Phi\). Polygon 1 matches \(\operatorname{tr}[A,\lambda']\) to \(2p\), so for \(\kappa'>0\),
\[
 Z'^2=1-s^2-\frac{1-p}{2\kappa'},\qquad
 Q=s\cos\Theta+Z'\sin\Theta.
\]
For \(|s|\le1\), existence is equivalent to \(0\le Z'^2\le1-s^2\), or \(1-2\kappa'(1-s^2)\le p\le1\). At \(\kappa'=0\) the equation instead forces \(p=1\).

The free pair in bar 45 has real parts \(s,r\) and commutator real part \(Q\). Their imaginary parts can make any angle, so their squared cross product ranges over \([0,(1-s^2)(1-r^2)]\). This gives the necessary and sufficient compact condition
\[
 1-2(1-s^2)(1-r^2)\le Q\le1 .
\]
In the preprint's discriminant variable \(Z=2\operatorname{tr}(UV)-Xx\), with \(U,V\) the bar-45 generators, \(Z\) is minus four times the dot product of their imaginary parts. The lower bound makes \(Z^2=16(1-s^2)(1-r^2)+8(Q-1)\) nonnegative, and the upper bound enforces the compact dot-product bound. The discriminant alone supplies only the lower bound. [Preprint §3.3, equation (3.7)](https://www.alphaxiv.org/abs/2612.exotic-four-spheres-khovanov-homology.pdf#page=24)

For the peripheral-only fixture, all four angles are \(\pi/2\) and \(r=s=1/2\). The positive branches give
\[
 z=p=\frac{1}{\sqrt2},\qquad
 Z'^2=\frac{1+\sqrt2}{4},\qquad
 Q=Z'=\frac{\sqrt{1+\sqrt2}}2.
\]
Here \(0<z^2<3/4\), \(0<Z'^2<3/4\), and the third-bar inequality is strict, \(-1/8<Q<1\). Keeping \(s\) fixed and varying \(r\) near \(1/2\) maintains the strict conditions and makes \(d(x^2)/dr=4\) at the fixture. This checks a local family of signed compact trace equations for abstract commuting peripheral matrices.

For the actual unknot the preferred longitude bounds a meridian disk in the exterior solid torus. Its image is \(1\) in any knot group representation, so the commutator is trivial, \(x=2\), and the first-bar family collapses. Giving both peripheral matrices angle \(\pi/2\) is a valid commuting torus assignment whose longitude cannot extend over that exterior. The fixture gives no existence claim for a compact knot character of either specified satellite, or for a gauge field realizing the full sewing.
