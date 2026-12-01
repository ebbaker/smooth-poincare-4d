# Independent check of the capped-dot and upper obstruction

1 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex on revision 6945e9e9c890. SSR-E03dh independently checks the
bounded SSR-E03dg comparison under the gpt-6.2-sol/ultra request. Exact
serving telemetry is unavailable. Work is in the oriented smooth
regular three-sphere, using the inherited link arrows and the positive
face defined by the disk orientation from its rim \(R=U_2\).
[Request](../../../../research-progress/handoffs/REQUEST_SSR_E03_DRILLED_DOT_UPPER_20261201.md) ·
[Move-4 diagram](../row1_move4_face_replay/) · [Carried disk](../row1_cap2_upper_disk/) ·
[Shared diagram with the upper curve omitted](../row1_drilled_y_dot/)

**The single-turn loop \(K\) cannot be carried by the prescribed
embedded cut-side annulus to the positive meridian at 17 while
clearing both the old positive-face \(U_0\) arc and \(\gamma_u\).**
The two five-component links have different meridional dihedral
representation counts. The comparison retains the rim and trefoil.

## The cap and the restored upper visits

Read the old dotted arc from \(4^+\) at parameter \(1/3\) on
\(33.0\to6.3\) to \(1^-\) at parameter \(2/3\) on \(40.0\to39.3\).
The arc uses the underpass at 40 and terminates before 39.
Cutting off those two points in the collar of the disk gives a
proper arc in the cut ball \(Q\). Cap it at the positive side of
the product neighborhood removed in defining \(Q\). Call the
closure \(C\). The cap uses the same reverse-rim parallel and
twist choices as the reduced capped-dot diagram.

The local anchor quadrilateral in the negative-normal lobe has
face word \(44.2,43.3,40.1,39.3\). Its opposite sides
\(44.3\leftrightarrow43.3\) and \(40.2\leftrightarrow39.3\)
belong respectively to the rim and the old dotted material.
The remaining sides are upper-curve arcs
\(43.0\leftrightarrow40.1\) and \(39.0\leftrightarrow44.2\).
The return from \(1^-\) reaches the rim parallel through the
interior of this quadrilateral, with no extra crossing of its
upper-curve sides. It enters the return toward \(44\) between
43 and 44. From the original disk height witness, \(\gamma_u\)
has height \(-1\) at 39, 40, 43 and 44, and the old dot is
at height \(-2\) at 40. Choose small normal offsets for \(K\)
and \(C\) on their respective disk faces. Their absolute
vertical displacements near these crossings can be less
than \(1/4\). Both collar copies therefore pass over \(\gamma_u\)
and the old dot still passes below it at 40.

On the route \(40\to43\), the upper curve leaves the lobe and
meets \(K\) before the rim. Along \(44\to39\) it enters the
lobe and meets the rim, \(K\), then the more inset \(C\) cap.
Near 44 all three parallels stay away from the cap joining
site and the half-twisted strip. The upper puncture on the
edge \(42.1\to41.0\) lies on the opposite lobe, away from the
capped arc. The signs at 243, 244 and 144 are the negatives
of the rim signs at 43, 44 and 44, respectively, because
both collar paths are oriented opposite to the rim.
Crossing 39 has no retained partner. Along the printed
upper arrow, the restored cyclic order is as follows.

| Crossing | Upper visit | Other strand | Sign |
| --- | --- | --- | --- |
| 40 | over | old \(C\) | \(+\) |
| 243 | under | \(K\) | \(-\) |
| 43 | under | \(R\) | \(+\) |
| 42 | over | \(R\) | \(-\) |
| 41 | under | \(R\) | \(-\) |
| 44 | under | \(R\) | \(-\) |
| 244 | under | \(K\) | \(+\) |
| 144 | under | cap of \(C\) | \(+\) |

The trial retains all these visits. The control replaces \(K\)
by the small positive meridian at 17 on \(P\). It omits only
243 and 244 from this restored upper list. The cap, the old
dot arc, and the full upper curve are the same in both links.
The [receipt](receipt.json) records all signed cycles. The replay recovers
the quadrilateral from the original planar diagram and
checks its disk normal, the old arc intervals, the fixed
upper heights and both new rotations. It shares the frozen
diagram with the upper curve omitted from SSR-E03db and
reconstructs the additions independently of SSR-E03dg.

## Dihedral representation counts

Map each arc meridian to the reflection \(x\mapsto -x+c\)
over \(\mathbb F_p\). Either sign of a Wirtinger crossing
then gives \(c_{\mathrm{in}}+c_{\mathrm{out}}=2c_{\mathrm{over}}\).
An isotopy of links carries the conjugacy classes of the
meridians and hence preserves this number of representations.
The replay constructs the arc relations from the cycles
and eliminates the matrices over the two prime fields.
It also verifies a nonconstant color vector in each of
the two cases with nullity two.
[Przytycki, Theorem 3.9 and Lemma 3.10](https://arxiv.org/pdf/math/0608172#page=18)

| Link | Crossings | Faces | Rank mod 3 | Colors mod 3 | Rank mod 5 | Colors mod 5 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| \(C,R,m,K,\gamma_u\) | 59 | 61 | 58 | 3 | 57 | 25 |
| \(C,R,m,\mu_{17},\gamma_u\) | 39 | 41 | 37 | 9 | 38 | 5 |

The necessary isotopy is relative to all four common curves.
Join the annulus on the drilled exterior to the prescribed
untwisted radial collar in the tube of \(K\). The result is
an embedded annulus between \(K\) and \(\mu_{17}\).
Sliding a parametrized circle across the annulus gives an
isotopy, and extending its velocity field in a thin
neighborhood gives an ambient isotopy fixing the spectators.
The required cut-side support lies in \(Q\) while the cap
of \(C\) is inside the positive disk collar removed from
\(Q\). Thus clearance of the old arc and the full upper
curve in the physical move supplies clearance of the closed
spectators in this comparison. This also applies after the
specified common ambient transport of the old material,
irrespective of the omitted portions of the dots and the
lower saddle. The resulting distinct color counts exclude
this prescribed return. The test gives no conclusion about
other disk boundaries or returns.

Replay with Python 3.10 or later and the standard library.

    python3 -B replay.py | cmp - receipt.json
