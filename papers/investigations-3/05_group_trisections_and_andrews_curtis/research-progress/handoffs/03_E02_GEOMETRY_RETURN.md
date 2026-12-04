# 03 · GTA-E02 r1 · Framed slide and upper attaching spheres

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI
Codex assistance. Bounded independent reader configured `gpt-6.2-sol/ultra`.
Independently served variant and realized effort unavailable. Checkout
`0903a26a6b0e7270d7cc511ba0aae1714cec3503`. Frozen request SHA-256 prefix
`94854c210707`, published AGK PDF `29127c0147eb`, E08 `81bda434e194`,
GHM-E05 `ee43b8a2a638`, and ACM-E02 `c6608851edb7`. The source images,
band, and lower bases were shared premises. I independently reconstructed the
curves, based sides, geometric dual adjustment, relative surgery comparison,
and inverse. [Frozen request](01_B01_FREEZE_E01_E02.md) · [Source receipt](../../references/README.md)

## Extract the surface-framed link

Use the oriented, smooth, balanced \((6,2)\) control with red \(A\), blue
\(B\), and green \(C\). Figure 2 shows one once-punctured torus for each
column below. The parallel same-slope curves in a column have a common
representative. The other slope crosses that representative once. In the sum,
use the disjoint copies of these torus charts and the frozen planar tree.
[Abrams–Gay–Kirby, p. 1539, Figures 1–2 and Definition 2](https://msp.org/gt/2018/22-3/gt-v22-n3-p06-p.pdf#page=3)

| Disk boundaries in each block | Torus 1 | Torus 2 | Torus 3 |
| --- | --- | --- | --- |
| \(A\) | \(b_1\) | \(a_2\) | \(a_3\) |
| \(B\) | \(a_1\) | \(b_2\) | \(a_3\) |
| \(C\) | \(a_1\) | \(a_2\) | \(b_3\) |

The lower boundary \(A\cup_\Sigma B\) has the common meridian \(a_3\) in
each active torus and a dual splitting on each other torus. Hence it is
\(\#^2(S^1\times S^2)\), with block generators \(U=b_{3,I}\) and
\(V=b_{3,II}\), based as frozen. Write \(S_i=a_{2,i}\). Push the four
ordered green components \((V,U,S_I,S_{II})\) into a collar on the \(B\)
side and carry their surface push-offs into that collar. Their four geometric
duals in \(B\), in order, are \(a_{3,II},a_{3,I},b_{2,I},b_{2,II}\). The
two remaining blue disks have boundaries \(a_{1,I},a_{1,II}\) and miss the
link. This is the surface-framed extraction of the four 2-handles. The
embedded common-meridian spheres on the lower boundary give the same two
1-handle cocores throughout. [Gay–Kirby, Lemmas 13–14](https://msp.org/gt/2016/20-6/gt-v20-n6-p02-p.pdf#page=25) · [Romary–Zupan, arXiv v1, Lemma 2.8](https://arxiv.org/pdf/2304.03196v1#page=6)

## Follow the band and its blue disks

At each active torus, a small regular neighbourhood of the meridian and
longitude is a once-punctured torus with an annular collar to the puncture.
Use a short radial path through this complement to each specified side of the
longitude, away from the meridian crossing. The frozen Y and these tracks give
an embedded seam from \(q_V\in V\) to \(q_U\in U\), disjoint from all six
blue meridian boundaries. A narrow untwisted strip along the seam joins two
annuli to form a pair of pants. Use the boundary copies on the far sides of
the two annuli as the old cuffs, identifying them with \(V\) and \(U\) by
the annular collars. The outside cuff is \(W\). Its traverse starts at the
marked \(V\)-side foot and uses positive \(V\) followed by positive \(U\),
with the sides fixed in the request. The strip and the donor parallel give
the framed band sum, with the push-off of \(W\) lying on the surface ribbon.
The same band sum of green disks replaces the \(V\) disk in \(C\) by a
disk with boundary \(W\). The donor and other green disks remain in the
cut system. [Gay–Kirby, proof of Theorem 11, p. 3127](https://msp.org/gt/2016/20-6/gt-v20-n6-p02-p.pdf#page=31)

For the based computation write \(p\) for the tree basepoint and \(t_V,t_U\)
for its tracks to the two feet. The oriented seam \(d\) is homotopic
relative to its ends to \(t_V^{-1}t_U\). Collapse the strip and the annular
collars with the marked start of \(W\) taken to \(q_V\). Its circuit becomes
\(v\,d\,u\,d^{-1}\), where \(v,u\) are the positive circuits at their
feet. The whisker to \(W\) collapses to \(t_V\). Thus the based word is
\((t_Vvt_V^{-1})(t_Uut_U^{-1})=VU\) already before passing to the lower
boundary. The other based words are held. This computes the based product
from the seam and its two sides. [Romary–Zupan, arXiv v1, §§2.1–2.2 on the choice of bases and orientations](https://arxiv.org/pdf/2304.03196v1#page=3)

Let \(D_V,D_U\) be the original active blue disks with their boundary
orientations chosen to give positive dual intersections. In row order
\((W,U)\) and column order \((D_V,D_U)\), both the signed matrix and the
geometric count matrix are
\[
\begin{pmatrix}1&1\\0&1\end{pmatrix}.
\]
The extra incidence is \(W\cap\partial D_U\). Place the inverse green seam
from \(W\) to \(U\) beside the forward strip, with its \(W\) foot near
\(q_V\) and away from both disk crossings. Start with the arc of \(W\)
between the two crossings that avoids this foot. Take the parallel disk
\(D_V^+\) on the side of \(D_V\) that places its crossing inside that arc.
Run a thin rectangle from the \(\partial D_U\) crossing along the arc to
the \(\partial D_V^+\) crossing. This misses \(\partial D_V\) itself, the
inverse seam and all spectator disk boundaries. Replace
the two transverse foot intervals by the two sides of the rectangle, one
on each side of \(W\). This yields the boundary of the disk slide \(D'_U\)
over \(D_V^+\) in \(B\). It removes both meetings with \(W\) and retains
the original single meeting with \(U\). In signed boundary homology the
change is \([\partial D'_U]=[\partial D_U]-[\partial D_V]\). This is an
embedded strip cancellation, so the active geometric count matrix is the
identity too. The spectator pairs and the unused blue disks are disjoint from
the strip. The slide preserves completeness of the blue disk system and
changes its active donor dual. The old common-meridian disk still exists in
the same \(B\) and can still represent the frozen lower cocore.
[Gay–Kirby, Lemma 14 and p. 3127](https://msp.org/gt/2016/20-6/gt-v20-n6-p02-p.pdf#page=27)

## Compare the two upper attachments and reverse the slide

Before the slide, the surgery in each link torus chart on the \(B\) side
can be seen by pushing the primitive green longitude to the core of the
solid torus. The complement of a core neighbourhood is a product of the
torus and an interval. The surface-framed replacement solid torus has the
green longitude for its meridian. Using the product collar to the surface
gives the green disk in each chart. The untouched torus 1 in each block has
blue and green meridian \(a_1\) already. This identifies the surgered side
with \(C\) relative to \(\Sigma\). In each torus 2, take the doubled disk
\[
Q_i=D_A(a_{2,i})\cup_{a_{2,i}}D_C(a_{2,i}),\qquad i=I,II.
\]
Round the seam in the product neighbourhood. Here the upper splitting is
a sum of standard dual tori and these two same-meridian tori. Each \(Q_i\)
is the cross-sectional sphere of its \(S^1\times S^2\) summand. Cutting on
both and capping the resulting four boundary spheres gives \(S^3\). Thus
the two indicated product neighbourhoods are a complete ordered pair of
3-handle attaching regions on the old surgery boundary.

For the boundary comparison perform the donor surgery on \(U\) first. Push
the pants ribbon towards the interior of \(B\) and truncate its \(U\) cuff
on the boundary of the removed donor tube. The truncated cuff is the
surface longitude. It bounds a meridian disk of the replacement solid
torus. Cap the truncated pants along that disk and smooth to obtain an
embedded annulus with boundaries \(V\) and \(W\) in the donor-surgered
boundary. The surface push-offs at the two cuffs extend as the framing along
the annulus. A product neighbourhood of the annulus thus gives a framed
isotopy from \(V\) to \(W\). Extend it within a small neighbourhood on the
\(B\) side and across recipient surgery using the transported framing.
Surgery on the two spectator components may be performed independently of
this neighbourhood. The resulting identification is relative to \(A\), the
surface collar after an interior push-in, and both entire spectator surgery
charts. In particular it fixes \(Q_I,Q_{II}\) and their chosen attaching
product neighbourhoods pointwise under the spectator-chart identifications.
This constructs the comparison of the actual upper spheres separately.

For the geometric inverse take the \(W\)-to-\(U\) seam in the same pants
beside the original seam. Its whisker followed by the seam collapses to
\(t_U\). Taking the negative donor parallel on that seam gives the old
\(V\) cuff with its original orientation and whisker. The inverse product
is \((VU)U^{-1}=V\) at the fixed basepoint. Use the reverse meridian disk
slide. Its band comes from the other side of the neighbourhood of the forward
blue strip and the two disk boundaries, and the two parallel pieces of
\(D_V\) cancel, recovering \(D_U\) by a supported collar isotopy. Reverse
the framed annulus isotopy to get the inverse surgery comparison with the
same fixed upper attaching regions.

## Readback and scope

In the block basis the ordered link reads
\((V,U,1,1)\to(VU,U,1,1)\). The last two loops bound disks in \(A\).
In the once-fixed basis \(x=U,y=VU\), the same framed slide and inverse give
\((yx^{-1},x,1,1)\rightleftarrows(y,x,1,1)\), with the donor held in its
slot. The cut-system moves take
place inside fixed \(B\) and \(C\), leaving each based surface inclusion
into \(A,B,C\) identical with fixed target coordinates. The surface and
target identifications are the identities, hence each based square and
its induced maps on the three pushouts commute. The surviving torus loops
in \(AB,BC,AC\) are respectively \(b_3,b_1,b_2\), one in each block. In the
two-handlebody pushouts they generate free groups of rank two. The final
quotient is trivial. [Abrams–Gay–Kirby, Definition 1 and Figure 1](https://msp.org/gt/2018/22-3/gt-v22-n3-p06-p.pdf#page=2) · [E08](../../../../master-3/research-progress/handoffs/RETURN_E08.md)

This verifies one ordered slide and its inverse with both upper 3-handle
attachments on the specified standard control. The band, its blue disk
adjustment, and the surgery comparison use zero extra stabilizations.
The counts stay \((1,2,4,2,1)\) and \(k\) stays two. The prism's native
chart and any strictly decreasing step remain open.
