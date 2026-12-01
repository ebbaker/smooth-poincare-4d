# The pushed disk return in the complement of the trefoil and rim

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex on input revision `6945e9e9c890`. Independent bounded packet SSR-E03cx, with `gpt-6.2-sol`/ultra specified. Exact serving telemetry was unavailable. The computation uses the normalized move-4 signed #75 chart in an oriented smooth regular three-sphere and the same carried disk on the nested corner-13 B lineage. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_PIERCED_GROUP_20261201.md) · [Chart](../row1_move4_face_replay/receipt.json) · [Disk and crossing model](../row1_cap2_upper_disk/independent/) · [Exact receipt](receipt.json)

The specified point-pushed loop is **not conjugate to a trefoil meridian** in the complement of the trefoil and the actual rim. It has a 5-cycle image under a representation that sends trefoil meridians to 3-cycles. Every representation to a symmetric group of smaller degree gives equal cycle types. A different return, pushed along the single based positive meridian at puncture 6, satisfies the meridian condition exactly in this two-component exterior.

## Reading the inward collar

Write $g_j$ for the positive meridian of the arc *after* undercrossing $j$ in the diagram reduced to $(I_1,m)$, with $I_1$ the later $U_2$. Our basing paths descend from above the projection. At a crossing of sign $s$, the outgoing under-arc label is $o^{-s} i o^s$, with incoming label $i$ and over-arc label $o$. A directed crossing under a projection strand contributes that over-arc label raised to the directed crossing sign. Products record the paths in travel order. [Wirtinger presentation, Przytycki, §3, Theorem 3.9](https://arxiv.org/pdf/math/0608172#page=17)

The intersections of $D$ with the two chosen material arcs have signs $2^-,3^+$ on $U_1$ and $6^+,5^-$ on $m$. The inner spoke at 2 follows the half-edge toward 11, and at 3 it follows the half-edge toward 4. Take the spokes from the punctures to a thin inward collar so they stop short of the rim, then round the junctions inside their lobes. The actual material arc from 2 to 3 goes under the rim at `11.0` and over it at `4.3`. These are distinct from the spoke junctions. The arc approaches the negative face at both endpoints. The trefoil arc $6\to5$ approaches the positive face at both endpoints. Its spoke junctions are near `3.3` and `46.1`. [Transverse disk heights and face check](../row1_dot_cut_check/)

At the half-twisted join the collar lies on the inner side of the strip. In the local strip model the inward parallel of the lower branch through `0.0` has $t=-1+\eta$ for sufficiently small positive $\eta$. At $s=0$ the collar crosses the projection of the original upper rim branch, near `0.1`, and lies strictly below it. The lower original rim branch lies below the collar there. A small generic perturbation separates the projected crossings while preserving the height orders. The reverse return runs against the printed rim direction there, contributing $g_{20}$. The forward stem to 6 runs with the printed rim direction, contributing $g_{20}^{-1}$. At an interior point of either flat lobe one can take a small loop in $D$ which circles the local trefoil strand and never reaches the rim. The strand sections at the two punctures precede their own rim underpasses `46.0` and `3.0`. Thus their local meridians are $g_{22}$ and $g_{12}$, respectively. The positive trefoil meridian has negative circle orientation in $D$ at 5 and positive at 6. Both spokes approach their puncture above the strand, since its height increases from $-1$ at the rim to zero at the puncture in that direction. [Half-twisted local model](../row1_cap2_upper_disk/independent/) · [Puncture approach heights](../row1_dot_push_check/README.md)

| Directed path | Visits that pass under the retained link | Word |
| --- | --- | --- |
| Material $2\to3$ | $11.0^-,18.0^-,17.0^+$ | $g_{20}^{-1}g_{46}^{-1}g_{48}$ |
| Reverse return $3\to2$ | $20.0^-,0.0^+,2.0^+$ | $g_{12}^{-1}g_{20}g_{22}$ |
| Stem of $X$ to 5, reverse from 11 toward 46 | None | $1$ |
| Stem of $Y$ to 6, forward from 11 toward 3 | $2.0^-,0.0^-$ | $g_{22}^{-1}g_{20}^{-1}$ |

Let $W$ be the material arc followed by the reverse return, and let $q=g_{20}g_{22}$. The based loops are $X=g_{22}$ and $Y=q^{-1}g_{12}q$. The specified path is $H=WY^2X^{-1}Y^{-1}X$. The based stem can start at puncture 2, since $U_1$ is deleted and the projection ray above the point misses the two retained components. Point-pushing just the return endpoint in the abstract disk along the specified track gives an embedded return with the relative path class used here. This keeps the physical punctures in place.

## Independent representation

The table includes every crossing relation and one full representation. In each row $(i,o,s)$ is the incoming generator, over generator and crossing sign. The image is in cycle notation and functions compose right to left.

| Outgoing generator | $(i,o,s)$ | Image |
| --- | --- | --- |
| $g_0$ | $2,20,-$ | $(24)$ |
| $g_2$ | $20,22,-$ | $(25)$ |
| $g_3$ | $12,0,+$ | $(154)$ |
| $g_{10}$ | $34,47,+$ | $(135)$ |
| $g_{12}$ | $16,20,-$ | $(152)$ |
| $g_{16}$ | $47,10,+$ | $(142)$ |
| $g_{20}$ | $0,12,+$ | $(45)$ |
| $g_{21}$ | $48,3,+$ | $(354)$ |
| $g_{22}$ | $45,2,-$ | $(234)$ |
| $g_{34}$ | $3,20,+$ | $(145)$ |
| $g_{45}$ | $21,20,+$ | $(345)$ |
| $g_{46}$ | $22,20,-$ | $(235)$ |
| $g_{47}$ | $46,20,+$ | $(234)$ |
| $g_{48}$ | $10,20,-$ | $(134)$ |

The image of $H$ is $(14235)$, of type $(5)$, whereas $X$ is of type $(1,1,3)$. Meridians of the same oriented component are conjugate, including those on the specified positive-face trefoil arc. If a disk spanning the pushed boundary misses the rim and meets the trefoil only once positively, deleting a small neighborhood of that point yields an annulus in this exterior. Its ends force the excluded conjugacy. This rules out the specified pushed return even after forgetting the other spectators.

The enumeration chooses $r=g_{20}$ and $x=g_{22}$. The relations at 2 and 0 give $g_0=(rx)r(rx)^{-1}$. The relation at 20 then forces $g_{12}=rx c$ for some $c$ commuting with $r$. After assigning these three generator images, the remaining eleven are forced by their crossing relations in the order $2,0,46,47,3,34,10,16,48,21,45$. The two unused relations at 12 and 22 are checked. This parametrizes each labeled homomorphism once.

| Degree | Homomorphisms | Distinct cycle types for $H$ and $X$ |
| --- | ---: | ---: |
| 1 | 1 | 0 |
| 2 | 4 | 0 |
| 3 | 30 | 0 |
| 4 | 336 | 0 |
| 5 | 4080 | 720 |

## The single-loop return

The negative crossing at 46 gives $g_{46}=g_{20}g_{22}g_{20}^{-1}$. Substituting in $W$ gives $W=q^{-1}g_{48}g_{12}^{-1}q$, hence

$$
WY=q^{-1}g_{48}q.
$$

The oriented material arc $6\to5$ includes the underpass at 48 and its following open edge. An endpoint push along $Y$ alone therefore satisfies the exact necessary meridian test with a positive meridian on that material arc. The calculation leaves open whether this other return admits a relative embedded bigon. In particular it leaves the remainder of the carried disk, the other dot, the rail and the upper and lower saddles to be checked. The fixed lower-strip transport maps punctures 2 and 3 to the old $U_1$ interval and preserves both marked trefoil punctures. [Postband material ledger](../row1_lower_strip/receipt.json)

Run `python3 -B replay.py | cmp - receipt.json` here. The script checks the signed entries and puncture edges, rebuilds the retained Wirtinger relations from the normalized diagram, and exhausts the representations using the standard library.
