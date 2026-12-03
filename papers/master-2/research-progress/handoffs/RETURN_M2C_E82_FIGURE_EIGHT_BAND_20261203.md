# SP4-M2C-E82 · Literal replay of the figure-eight band

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. This is a fixed E packet on checkout `8d67e66849945eb23583deec471f8a60f05f5563`, dispatched at `gpt-6.2-sol` with `ultra` reasoning effort and `fork_turns: none`. Independent inspection of the serving variant and realized effort was unavailable. The B47 freeze, B43 chart and B46 two-lift file have SHA-256 prefixes `38dbe870b903`, `124f44695686` and `3e1eb0a161cb`. The setting is the smooth oriented outward minus \(n=2\) level \(N=\partial(F\times D^2)\) and the exterior of its one specified outgoing band-sum knot. [Request](REQUEST_M2C_E82_E84_FIGURE_EIGHT_BAND_20261203.md) · [Freeze](../../numerics/m2c_b47_freeze.json) · [B43 material](../../numerics/m2c_b43_material.json) · [B46 lifts](../../numerics/m2c_b46_two_lifts.json)

Both B46 assignments extend to surjections onto \(A_5\) on the modified exterior. Each satisfies all 16,303 literal relators, including both actual hole fillings, and sends the positive physical knot meridian \(+g_{32}\) to \((2\;3\;4)\) on letters numbered from zero. The explicit local substitution induces a meridian-preserving epimorphism from the modified filled presentation to the old one.

## Placement and doubled crossings

The selected interval is on the edge from \((0,-1)\) to \((-1/2,-1)\), with normalized edge coordinate \(z\in[31/64,33/64]\). The B43 interpolation satisfies \(1/3<H(z)<2/3\) on this interval, since the exponent \(1/z-1/(1-z)\) has absolute value at most \(128/1023<1/2\). Thus the center has \(-1/3<p_X(t)<-1/6\). Adding the chart radius \(2^{-12}\) leaves every point of the new diagram in the open abscissa gap between the hole at \(X=-1\) and the split return \(L\) at \(X=-1/16\). Every donor section has positive abscissa. The time interval is \([20447,20449]/2605056\). In the old B44 crossing order the three earlier events are \((B,R,-1),(A,L,-1),(B,L,-1)\), in high-track, low-track, exponent order. They have \(H(z)<1/3\) on this edge. The next two old events, on the following edge, are \((0,A,+1),(0,B,+1)\) at the \(x\)-hole. The splice consumes no old crossing and starts with \(a=g_{35}\) on \(A\) and \(b=g_{36}\) on \(B\). [B43 interpolation](REQUEST_M2C_E58_E60_MATERIAL_BANDS_20261203.md#material-choices) · [B44 signed tape replay](RETURN_M2C_E63_RAIL_MOVIE_20261203.md#exact-crossing-order)

Use \(A_i,B_i\) for the two ascending rails of the block born in active slot \(i\), with \(A=A_1\) and \(B=B_1\). A prime denotes the returned rail of the bottom lane at that slot. The oriented blackboard normal puts the pair in order \(A_i,B_i\) on an ascending branch and \(B_i',A_i'\) on a descending branch. At each bottom turn \(A_i\) is the outer offset, hence starts earlier than \(B_i\). The slot-2 turn surrounds the slot-3 turn. The cups are \((A_2,A'_2),(B_2,B'_2),(A_3,A'_3),(B_3,B'_3)\), giving bottom order

\[
A,B,A_2,B_2,A_3,B_3,B'_3,A'_3,B'_2,A'_2.
\]

In a linear crossing chart for adjacent blocks \([a_0,b_0][c_0,d_0]\), the projected pair exchanges are \((b_0,c_0),(a_0,c_0),(b_0,d_0),(a_0,d_0)\). The middle two have disjoint support and are ordered by increasing projected abscissa. The matching high track is the first member for a positive exchange and the second for a negative exchange. The moving-chart translation preserves both the relative abscissas and the height comparison in each time slice. In the table each pair lists the high track first.

| Braid step | Signed exponent for its four rows | Ordered high/low pairs | Active blocks afterwards |
| --- | ---: | --- | --- |
| \(\sigma_1\) | \(+1\) | \((B,A_2),(A,A_2),(B,B_2),(A,B_2)\) | 2, 1, 3 |
| \(\sigma_2^{-1}\) | \(-1\) | \((A_3,B),(A_3,A),(B_3,B),(B_3,A)\) | 2, 3, 1 |
| \(\sigma_1\) | \(+1\) | \((B_2,A_3),(A_2,A_3),(B_2,B_3),(A_2,B_3)\) | 3, 2, 1 |
| \(\sigma_2^{-1}\) | \(-1\) | \((A,B_2),(A,A_2),(B,B_2),(B,A_2)\) | 3, 1, 2 |

The top position of block 2 is slot 3. It caps to return 3 before block 1 caps to return 2. Within each cap pair the inner parallel ends first. Therefore the four cap pairs in order are \((B_2,B'_3),(A_2,A'_3),(B,B'_2),(A,A'_2)\). Rename the open \((A_3,B_3)\) to \((A,B)\). All cup and cap ends are adjacent at their actual birth or death. From the open bottom slot, the core traverses active blocks 1, 2, 3 in that order, via downward returns 2 and 3, then leaves through the open top slot. This uses each core segment once and leaves exactly two open rails after doubling. The four core crossings have zero writhe. The table's signs are the B44 page-movie signs, with the positive page convention applied to both rails.

## All relators and the map to the untied exterior

In a slit product of punctured pages use the old low-\(Y\) access paths and positive page meridians. A cup at two adjacent ends adds one generator with page labels \((-g,g)\). A cap kills the product of its incoming labels. At a crossing of high label \(u\) over low label \(v\) with exponent \(s\), a new high generator \(w\) has signed relator \((-w,sv,u,-sv)\), since moving the high access stem around the low puncture conjugates \(u\) by \(v^s\). This keeps the right-to-left boundary product of puncture meridians fixed. The outer product cap kills the basepoint time path, giving 31 same-track seam words. The two original inner product caps kill the inverses of the actual angular longitudes. In each hole word the conjugating letters from the hole's high-track events appear in reverse time order. The local stages have no hole crossings, but change generator indices used by the later hole events. [E64 peripheral reconstruction](RETURN_M2C_E64_PERIPHERAL_20261203.md) · [Hatcher, §1.2, Theorem 1.20, p. 43](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf#page=52) · [Artin, §§14–15, equations (11), (13)–(15), pp. 112–113](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/artinbraids.pdf#page=13)

Let \(P=ba\) in the free group of the incoming two-puncture page. Give the two new ascending blocks the page pairs \((a,b)\) and \((PaP^{-1},PbP^{-1})\), respectively. Each pair has right-to-left product \(P\). For a positive macro crossing each high block label is successively conjugated by the low block's left and right labels, for net conjugation by \(P\). For a negative macro crossing each high block label is successively conjugated by the inverses of the low block's right and left labels, for net conjugation by \(P^{-1}\). Thus the four exchanges change the block shifts in chronological order by \(+1\) on block 1, \(-1\) on block 3, \(+1\) on block 2, and \(-1\) on block 1. At the top, the shifts for the order \((3,1,2)\) are \((0,0,1)\). The four cap words vanish and the two outgoing images are \((a,b)\). This is a retraction from the local tangle group onto the incoming free group, with the same output labels as the untied tangle.

In the expanded presentation the four cups are \(g_{37},\dots,g_{40}\) and the 16 crossing generators are \(g_{41},\dots,g_{56}\). They give output labels \(g_{46},g_{48}\) on the two open rails. All later old generators are indexed 20 higher. The next two hole rows change from \((-37,35,1,-35),(-38,36,37,-36)\) to \((-57,46,1,-46),(-58,48,57,-48)\). The final two letters of the inverse \(x\)-hole longitude accordingly change from \((36,35)\) to \((48,46)\). All outside crossing words, caps, seam words and both hole words freely reduce to their old counterparts under the indexed substitution. Every old generator has a preimage, including \(+g_{32}\) from the original cup. These checks give the global epimorphism on the filled exterior presentations. The oriented ambient longitude still reads the exact same 1,687-letter hole tape and reduces to \(y\).

| Quantity | Zero-tangle control | Figure-eight splice |
| --- | ---: | ---: |
| Crossings | 16,220 | 16,236 |
| Cups and caps | 30 each | 34 each |
| Seam relations | 31 | 31 |
| Generators | 16,281 | 16,301 |
| Relators including the two hole words | 16,283 | 16,303 |
| Hole-word lengths | 1,494 and 193 | 1,494 and 193 |
| Marked SHA-256 prefix | `dddc5892c991` | `20aa1409760f` |
| Auxiliary diagram SHA-256 prefix | `d8aa2a3fa7b8` | `195caca321c8` |

## Replay of the two saved assignments

The script rebuilds the untouched movie independently at the presentation level and checks exact agreement with the frozen B44 export. It computes the new elementary movie without a precomputed cable tape. On the new movie the E64 evaluator independently checks the relators, both fillings, the meridian and meridional refilling. Its knot traversal reads the same ambient word on the zero and tied inputs. Each of the two saved assignments is then propagated through both movies and checked on every indexed signed relator. The tied chronological values also agree at every generator with the pullback through the explicit substitution. In both lifts, \((g_{32},g_4)\) generates all 60 even permutations, and \(g_{36}g_{35}\) has palette index 9, one-line `04132`. The latter is the right-to-left page product for the encircling disk, up to reversing its orientation. [Replay script](../../numerics/m2c_e82_band_replay.py) · [Receipt with complete local rows and hashes](../../numerics/m2c_e82_band_replay.json)

| B46 assignment | Zero lift SHA-256 prefix | Tied lift SHA-256 prefix | Both hole values |
| --- | --- | --- | --- |
| First | `1992da64250e` | `623d1e18d399` | Identity |
| Independent | `f4da5cf09492` | `e5bbac84c71c` | Identity |

From the repository root run `python3 -B papers/master-2/numerics/m2c_e82_band_replay.py` to reproduce the compact receipt. Add `--export` to obtain both complete presentations, including all signed relators and the two separate surgery words for each. The geometric distinction between the unmarked exteriors and the changed four-dimensional attachment maps are the separate E83 and E84 questions. The earlier Lean replay was for the old marked presentation. [B46 kernel replay](../../../../formalization/investigations-2/19_partial_carving_and_presentations/research-progress/handoffs/RETURN_19_B46_MERIDIAN_REPLAY_20261203.md)
