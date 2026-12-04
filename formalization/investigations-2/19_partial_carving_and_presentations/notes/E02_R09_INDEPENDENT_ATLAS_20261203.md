# 19-E02 R09 · An independent rim chart and its relative comparison

3 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Bounded E comparison at checkout
2bf2fe8f26d5a1c6f4f59510c01b0749fbb32194 with formal 03 R15 and
master B48/E85–E88 working returns. Astra/ultra and Sol 6.2/ultra are the
recorded lead and bounded-reader selections. Actual serving variant and realized
effort are unavailable. This is a paper calculation for a marked, oriented
smooth four-dimensional local model.
[R09 request](../research-progress/handoffs/REQUEST_19_R09_PHYSICAL_FOUR_20261203.md) · [R07 tests](E02_RIM_TRANSITION_20261203.md)

## Native source check

In the first positive zero-framed split Hopf pair take slot one carved and
slot two remaining. CRV B03 gives the split zero-framed attachment and
allows a boundary patch. E01 gives the attaching solid-torus enlargements
and inverse-carve rounding. E10 gives the rounded crossing products and
actual tube boundary. E54 follows a disjoint split patch through the
equatorial double and adjusts an enlarged coordinate puncture ball.
The R15, B48/E87–E88 and B49 inputs specify band and tube products in
the upper level. Their literal foot coordinates and time collars are
for the strip. Gabai's Operation 12.5 uses a three-ball containing the
whole split Hopf sublink to delete the pair. Definition 13.11 and
Theorem 13.13 use a stabilized comparison carrying cocore products.
[CRV B03](../../../../papers/investigations-2/08_last_circle_proof/03_smooth_handle_cancellation/03_carving_presentations/notes/B03_PARTIAL_EXTERIOR.md) · [E01](../../../../papers/investigations-2/08_last_circle_proof/03_smooth_handle_cancellation/03_carving_presentations/notes/E01_LOCAL.md) · [E10](../../../../papers/investigations-2/08_last_circle_proof/03_smooth_handle_cancellation/03_carving_presentations/notes/E10_NATIVE_PAIR.md) · [E54](../../../../papers/master-2/research-progress/handoffs/RETURN_M2C_E54_EQUATORIAL_DOUBLE_20261203.md#the-upper-end-ball-reverse-handles-and-carried-boundary) · [R15](../../reviews/M2FC_R15_SIGNED_MATERIAL_20261203.md) · [B49 freeze](../../../../papers/master-2/research-progress/handoffs/REQUEST_M2C_E89_E91_FOURTH_TWIST_20261203.md) · [Gabai, §§12–13](https://arxiv.org/html/2212.02004v2#S12)

The reviewed native files lack three data for the same fixed attachment.

1. On the puncture and \(X=S^2\times D^2\) sides, two specified embeddings
   of an enlarged boundary disk and positive inward interval, which restrict
   to the literal attaching disk labels.
2. A smooth chart crossing their common \(S^2\), with the two transitions
   from those embeddings and their inverses.
3. The transitions of those enlargements to the old complementary charts,
   with support avoiding the original interior sphere and its collar.

The local comparison below uses two prescribed normalized flat products and
their identity disk matching. Its rim chart is constructed from those flat
products before introducing the comparison with the physical shell.

## An atlas from the flat products

Use \(p=(h,s)\), \(s\ge0\), on each enlarged flat product, identifying
\((\xi,0)\) for \(|\xi|\le1\) across the two copies. The puncture side has
sign \(\epsilon=-1\) and the survivor side \(\epsilon=+1\). Near the rim
put
\[
 \omega=h/|h|,\qquad q=1-|h|,\qquad \tau=\epsilon s,\qquad
 \rho=\sqrt{q^2+\tau^2}.
\]
The transverse model is a plane slit along \(q<0,\tau=0\), with its two
banks retained separately. The positive \(q\)-axis is the glued disk.
Use the polar angle \(-\pi\le\phi\le\pi\) of \(q+i\tau\), retaining the
sign of the bank, and set
\[
 a=\rho\cos(\phi/2),\qquad b=\rho\sin(\phi/2).
\]
This gives a chart \((\omega,a,b)\) with \(a\ge0\). Its inverse is
\[
 \rho=\sqrt{a^2+b^2},\qquad
 q=(a^2-b^2)/\rho,\qquad \tau=2ab/\rho,\qquad h=(1-q)\omega ,
\]
with \(q=\tau=0\) at the origin. There \(a=b=0\) gives the common rim,
while \(a=0,\ b\ne0\) gives the respective old exterior walls.
On \(b=0,\ a>0\) the inverse gives \(h=(1-a)\omega\) and \(\tau=0\).
Product charts on \(S^2\) for \(\omega\), the common signed flat
product \((h,\tau)\) on the disk interior, and the original products
away from the seam finish the atlas. On each overlap the formulas are
smooth with smooth inverse, since \(\rho>0\) there, and radius-preserving
angle doubling has transverse Jacobian 2 relative to area.

On the independently presented physical shell use
\[
 u(\xi)=\frac{(2\xi,1-|\xi|^2)}{1+|\xi|^2},\qquad
 w=4e^b u((1-a)\omega).
\]
Here \(a=1-|\xi|\) for \(\xi=u^{-1}(w/|w|)\), and
\(b=\log(|w|/4)\). This is an ambient boundary chart through the rim.
The map \(\xi\mapsto u(\xi)\) extends across its unit sphere and scaling
gives the transverse radial parameter. The comparison and its inverse
are the identity in the displayed \((\omega,a,b)\) charts. In normalized
coordinates \(v=e^{|b|}u((1-a)\omega)\) on either side, the physical writes
are \(w=4v/|v|^2\) for \(b\le0\) and \(w=4v\) for \(b\ge0\). For the
puncture read use \(v=4w/|w|^2\) and \(b=-\log|v|\). For the survivor read
use \(v=w/4\) and \(b=\log|v|\). In both cases take
\(\xi=(v/|v|)_h/(1+(v/|v|)_4)\), followed by the inverse chart
formula for \((h,s)\) with \(s=|\tau|\). Both readings and writes
invert in their respective collar images and give the same
\(4u(\xi)\) at any common rim-near disk mark. The source chart uses
only the flat products. [R05 physical shell](E02_ONE_SURVIVOR_EXCHANGE_20261203.md#the-attaching-three-ball-and-the-unchanged-pieces)

## Two raw derivative tests

Keep the R07 coordinates and a unit horizontal \(\omega\). In the raw
retained exterior the wall, ray and attaching face have one-sided input
velocities \((\omega,0),(\omega,1),(0,1)\) at \((\omega,0)\).
For R07 the output flat heights have velocities \(0,1,0\).
The middle input vector is the sum of the other two, so a raw forward
derivative would violate linearity. The two opposite flat-wall
velocities in the raw inverse have height readings \(0,1\) and also
violate linearity. The sharp finite-list height fit errors are \(1/3\)
and \(1/2\), respectively.
[Public R07 implications](../../../SmoothPoincare/MasterTwo/CarveRimTransition.lean) · [Sharp finite fits](../../numerics/M2FC_RIM_TRANSITION_PUBLIC_20261203.lean)

The independent comparison has its own raw failures. Write \(d=|b|\).
Its forward height is \(s=2ad/\sqrt{a^2+d^2}\). The exterior wall
has \(a=0\) and the attaching face has \(d=0\). On the middle ray
\(v=((1+t)\omega,t)\), \((a,d)=(t,t)+O(t^2)\). Its forward height
velocities are \(0,\sqrt{2},0\). For the inverse take
\(h=(1\pm t)\omega,\ s=0\). Outward, \(a=0\) and the restored
height is zero. Inward, \(a=t,d=0\), the height is the last
coordinate of \(u((1-t)\omega)\), with derivative one. These
obstructions concern the individual raw charts. The two transitions
in the rim charts are smooth.

## Joining to the old overlap

Use the established R07 flattening \(F_L:Q\to H_+\) away from the rim,
with \(1<L<4/3\) inside both enlarged products.
Here \(Q=\{v_4\ge0,|v|\ge1\}\) and \(H_+=\{(h,s):s\ge0\}\).
\(F_L\) and its inverse fix every point of norm at least \(L\).
[Original map and inverse](../research-progress/handoffs/RETURN_19_E02_SPLIT_RIM_20261203.md#the-two-directions-of-the-supported-map)

On either half use \((a,d)=r(\cos\theta,\sin\theta)\),
\(0\le\theta\le\pi/2\). The independent flattening in \((q,s)\) is
\(r(\cos(2\theta),\sin(2\theta))\). Write the old \(F_L\) in those
coordinates as \(r\lambda(r,\theta)(\cos\Phi,\sin\Phi)\).
For small \(r\) both \(\lambda>0\) and \(\Phi\) are smooth up to
\(r=0\) in these polar variables, and \(\partial_\theta\Phi>0\).
Indeed, set \(x=v_h/(1+v_4)\), \(A=(1-|x|^2)/(1+|x|^2)\)
and \(t=v_4\). At the rim
\[
 1-|x|=a-d+O(r^2),\qquad A=a-d+O(r^2),\qquad t=a+O(r^2).
\]
The old cutoff argument is \(3T(t-A)/(A(T-A))\) for \(A>0\),
where \(T>0\) solves the original radius equation. Both \(A/r\) and
\((t-A)/r\) extend smoothly. Where \(A/r\) approaches zero,
\((t-A)/r\) stays bounded below and the cutoff vanishes near that
direction. Elsewhere the denominator is smooth after cancelling \(r\).
The homogeneous leading map is the composition
\((a,d)\mapsto(k,t)=(a-d,a)\),
\[
 s=t-k\eta(3(t-k)/k)\ \text{if }k>0,\qquad s=t\ \text{if }k\le0,
 \qquad (q,s)=(k-s,s),
\]
with the R07 cutoff \(\eta\). Each factor has positive determinant,
with middle determinant at least one. The leading map is nonzero on
unit inputs and takes the edges to the opposing flat-wall directions.
For its value \(H\) on the angular unit vector and its derivative \(H'\),
\(\det(H,H')>0\) by homogeneity and the positive determinant. Thus
\(\partial_\theta\Phi\) has a positive lower bound for small \(r\).

Choose \(r_{\rm out}\) so \(e^{r_{\rm out}}<L\). Use a smooth cutoff
\(\chi(r)\) that is zero for \(r\le r_{\rm in}\), one near
\(r_{\rm out}\), and satisfies a chosen small bound on \(r|\chi'(r)|\).
A smooth step on a long interval in \(\log r\) achieves this. Replace
the output radius and angle by
\[
 R=r\exp(\chi\log\lambda),\qquad
 \varphi=(1-\chi)2\theta+\chi\Phi .
\]
Keep \(\omega\) fixed. The Jacobian in \((\log r,\theta)\) with
output \((\log R,\varphi)\) is
\[
 (1+r\partial_r(\chi\log\lambda))\partial_\theta\varphi
 -\partial_\theta(\chi\log\lambda)\,r\partial_r\varphi .
\]
The angular derivative has a positive lower bound. The inputs and
first derivatives are bounded on the compact polar patch. Shrinking
\(r_{\rm out}\) and then the bound on \(r|\chi'|\) makes the
Jacobian positive. For each fixed output angle the input angle is
unique at each \(r>0\) and \(R\) strictly increases with \(r\), by
this Jacobian. The edges have output angles \(0,\pi\) and the outer
radial graph is that of \(F_L\). The old \(F_L\) likewise fills the
interior of that graph, by its positive angular derivative and
Jacobian. This defines a one-half homeomorphism \(F_1\) equal to \(F_L\)
past the graph and to the independent comparison near zero, smooth
with smooth inverse off the raw rim. Both maps fix the marked
\(q=a\) on \(d=0\), so the splice fixes it too.

For the signed interior seam, take \(0<\delta<r_{\rm in}/4\).
In a thin collar of \(d=0\) over the compact subdisk \(a\ge\delta\)
use a reference map \(J(\xi,d)\) in ordinary flat output \((h,s)\).
It equals the independent formula for \(a\le2\delta\) and
\((\xi,d)\) near the disk center, with a smooth cutoff in \(a\)
between them. Whenever the independent formula appears the cutoff
is supported away from the center. On the seam both choices equal
\((\xi,0)\) and have identity tangential derivative. Their inward
height derivatives are respectively 2 and 1. The horizontal
parts extend evenly in \(b\) and the height parts extend oddly
when interpreted as \(\epsilon s\). These statements give the
same properties for \(J\), with height derivative a convex
combination of 2 and 1.

Take \(\mu(a)=0\) for \(a\le\delta\), \(\mu(a)=1\) for
\(a\ge2\delta\), smooth between. Let \(\kappa(d)=1\) near zero
and vanish for \(d\ge d_0<\min(\delta,\log L)\), with \(d|\kappa'|\)
as small as needed using a smooth log cutoff. On this collar put
\[
 F_2=(1-\mu(a)\kappa(d))F_1+\mu(a)\kappa(d)J
\]
and use \(F_1\) elsewhere. On the taper
\(\delta<a<2\delta,\ d<d_0\), \(F_1=J\) because \(r<r_{\rm in}\).
At \(d=0\) the derivatives of \(F_1\) and \(J\) have identity
tangential block, zero tangential-to-height block and uniformly
positive inward height entry. Their convex combinations there
are uniformly invertible. Their difference in value is \(O(d)\)
on the compact subdisk. Thinning the collar and reducing the bound
on \(d|\kappa'|\) keep all derivatives invertible, including the
terms from the cutoff. Heights in the open collar are positive.
The map fixes the seam, has the required parity there, and equals
the independent formula on an open rim neighborhood. It is a
local homeomorphism on \(Q\), including the walls and the rim.
It is proper by agreement with the identity at infinity. Its
image is open and closed in \(H_+\), and the finite fiber size
is locally constant. Far outside the compact support there is
one preimage, so the map is a homeomorphism onto \(H_+\).
The inverse is smooth off the raw rim, and in the independent rim
chart and signed flat seam chart in the respective overlaps.

For the full two-side comparison, read \(F_2(4w/|w|^2)\) on the
puncture side and \(F_2(w/4)\) on the survivor side. Conversely
set \(v=F_2^{-1}(p)\) and write \(4v/|v|^2\) or \(4v\),
respectively. The full attaching disk retains \(4u(\xi)\), including
its boundary. Both changes to \(F_L\) occur where \(|v|<L\).
On the old overlap \(|v|\ge L\) both directions are exactly the
old coordinate maps and hence join the unchanged complementary
pieces. The comparison is oriented because it agrees there with
the oriented R05 map and is a diffeomorphism through the join.

The marked interior sphere is the image of the original radius-two
sphere under \(C(z)=(-2h,|z|^2-1)/|z+e|^2\), with \(z=(h,t)\)
and \(e=(0,1)\). For \(z=2\theta\) one has
\(|C(z)|^2=(5+2t)/(5-2t)\le9\). The puncture-side normalized radius
is \(4/|C(z)|\ge4/3>L\). The strict bound and compactness keep a
whole small signed collar away from the support. The comparison
keeps the actual map \(2\theta\mapsto C(2\theta)\) and collar
\((2+\sigma)\theta\mapsto C((2+\sigma)\theta)\) in their original labels.
[R05 sphere](E02_ONE_SURVIVOR_EXCHANGE_20261203.md#the-two-cuts-in-one-oriented-chart) · [R06 support at that sphere](../../../SmoothPoincare/MasterTwo/CarveRayPhysical.lean)

## Zero survivors and the cap

First compare the enlarged parametrized boundary three-balls and
their inward products, before adding \(X\). A local test uses a
flat collar of radius \(1+3\gamma\), \(0<\gamma<1/4\). Use the two
prescribed parametrizations \((h,s)\mapsto(h,s)\) and
\((h,s)\mapsto(R_0h,s)\) on \(|h|\le1+\gamma,\ 0\le s\le\gamma\),
where \(R_0\) is a nonidentity rotation about a fixed axis.
The full product lies in the norm ball of radius \(1+2\gamma\).
If \(R(t)\) rotates through \(t\alpha_0\) about that axis with
\(R(1)=R_0\), the change
\[
 (h,s)\longmapsto (R(\beta(|h|^2+s^2))h,s)
\]
uses a cutoff \(\beta=1\) on the norm ball of radius \(1+2\gamma\)
and \(\beta=0\) near radius \(1+3\gamma\). The inverse has the
opposite angle since the norm is preserved. This matches the literal
parametrizations on the enlarged disk and its whole collar and
fixes the old overlap.

For a supplied whole-exterior diffeomorphism at zero survivors,
one can choose the second fresh enlarged ball and collar as the
images of the first. Already prescribed products require an actual
adjustment giving equality on the enlargement and agreement on the
old overlap. In matched products attach the auxiliary \(S^2\times D^2\)
on both sides and extend by identity in its coordinates. For a
positive-survivor comparison use \((f|_{\partial E})\circ j\) for
the whole exterior map \(f\) and the original cap seam \(j\).
Laudenbach–Poénaru Theorem A applies to the two complementary
standard handlebodies with their full boundary map. A whole native
one-carve comparison remains required.
[CRV B03 cap and zero-survivor reduction](../../../../papers/investigations-2/08_last_circle_proof/03_smooth_handle_cancellation/03_carving_presentations/notes/B03_PARTIAL_EXTERIOR.md#partial-exterior-criterion) · [Laudenbach–Poénaru, Theorem A, p. 337](https://www.numdam.org/item/10.24033/bsmf.1741.pdf#page=2)

## Formula check

A Python double-precision spot check fixed one horizontal unit direction
and used the Cartesian grid of two sides, horizontal radii
\(0.95,0.97,0.99,1,1.01,1.03\) and heights \(0,0.01,0.02,0.04\).
For each of the 48 inputs it computed flat-to-physical-to-flat and
physical-to-flat-to-physical in the explicit angular formulas. The maximum
coordinate discrepancy was \(1.78\times10^{-15}\). A step of \(10^{-6}\)
gave forward middle-ray and inverse inward difference quotients
\(1.414212502\) and \(1.000000500\). The splice and smooth overlap checks
above are analytic. The new comparison has no Lean declaration in R09.
