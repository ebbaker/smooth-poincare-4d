# M2C E17 · Both signed rim bands on the positive trefoil turn

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance, checkout `40e0744a5bc6` and its working tree. Runtime identifies the GPT-6 family. Exact serving model and realized effort are unavailable. The frozen input is R17 in the oriented smooth regular three-sphere of positive #75, with the printed arrows, original row-1 disk, marked sewing and the inherited ordinary-precision exterior identification. These checks construct the two framed slides on that marked level. [R17 and E17](../02_PROGRESS.md#r17--signed-75-rim-band-on-the-positive-trefoil-turn--before-constructing-the-charts) · [E142 input](../../../investigations-2/09_embedded_surface_disproof/notes/E142_TREFOIL_GATE.md) · [Signed source handoff](../../../investigations-2/09_embedded_surface_disproof/research-progress/handoffs/RETURN_E142_E148_TREFOIL_TURNS_20261201.md)

## Opening the joining band

Cut across both rails on the common strip between the original trefoil foot and the old winding. Use short, matched cuts in the interiors of `51.1→146.2` and `147.2→70.0`, keeping the old crossing germs. Their common face is `146.2 51.0 70.0 147.1`. Each rail has a distinct other face. The forward exterior face contains the portal dart `112.0`, and the return exterior face starts at `147.2`. Excising the subrectangle joins these two exterior faces to the common face through the two open rail intervals. Cutting the two sides opens these three faces to one disk with four stubs on its boundary. In a small chart at the two transverse ends, take their endpoint germs from the sides of the retained ribbon. The planar tracks leave through the vacated subrectangle and the exposed side. Thin collars of the tracks miss the retained ribbon outside its two transverse ends.

Starting at the portal and following the opened boundary, the four stubs have old germs `51.1, 70.0, 147.2, 146.2` in that order. Disjoint tracks in this face join them to slots on `112.0→116.2` in the opposite order. In increasing printed portal coordinate these slots are \(150,151,152,153\), at \((97,99,101,103)/200\). Slots 150 and 151 carry the transverse end toward the old winding. Slots 152 and 153 carry the other transverse end. This pairs the two edges of each of the two legs. Each leg crosses in a narrow lifted product at constant height strictly below \(U_1\), with height transitions off the portal, so both edges of each leg pass underneath. The uncut return rail lies on the other exterior face. Its two cut ends reach the portal through the joined face.

The other side of the portal is the disk face `77.2 85.3 116.2 112.3`. It follows the rim in the printed direction `77.2→85.0` and the portal in reverse. Disjoint tracks in this disk send the two slots \(150,151\) to the low end of the rim box and \(152,153\) to the high end. Take two side-by-side narrow collars around the paired tracks and round their turns into the two rim-box mouths. The forward rail enters at 153, travels from high to low rim coordinate and returns through 150. The return rail enters at 151, travels from low to high and returns through 152. The signed strip uses the original feet and carries the old positive trefoil winding in both cases.

## Rim box and signed charts

Let \(x\) increase along the printed rim, \(y>0\) point into the rim access face and \(z>0\) denote height above the projection. Flatten the rim in a small regular box along the middle third of the edge. With \(u\in[0,1]\) parametrizing that third and \(x(u)\) affine increasing, use the strip

\[
(x(u),\,r\cos\theta(u)+v,\,r\sin\theta(u)),\qquad
|v|\leq r\sin(\pi/60).
\]

Here \(\theta(u)=-2\pi t\phi(u)\) for requested sign \(t=\pm1\), with \(\phi\) as in E142. The forward rail is the \(v=-r\sin(\pi/60)\) edge traversed at decreasing \(x\). At either box mouth that edge lies on the axis side of the planar bend. The other edge traverses at increasing \(x\). The width vector is transverse since \(x\) is strictly increasing. The strip misses the axis because \(r\sin(\pi/60)<r\). Choose the box and \(r\) sufficiently small to miss every other projected strand. The constant end sections glue to the narrow planar access collars and the portal products. They use the same side ordering at both ends and introduce zero full rotations of the width. Projected rim roots are at \((149,151,209,211)/360\) of the original edge. The outgoing rim dart borders the access face. A rail approaching from that face enters one slot below the incoming rim slot. The forward rail approaches from the other side at the first footprint and from the access side at the second footprint. The heights pick which footprint is under \(R\). The sign of the forward underpass is \(t\). [E142 strip, roots and sign convention](../../../investigations-2/09_embedded_surface_disproof/notes/E142_TREFOIL_GATE.md#access-and-strip)

| Insert immediately after outgoing dart | Positive rim turn | Negative rim turn |
| --- | --- | --- |
| Portal `112.0` | `150.1 151.1 152.1 153.1` | `150.1 151.1 152.1 153.1` |
| Rim `77.2` | `154.1 155.1 156.0 157.0` | `154.0 155.0 156.1 157.1` |
| Forward rail `51.1` | `153.0 157.3 154.2 150.2` | `153.0 157.0 154.1 150.2` |
| Return rail `147.2` | `151.0 155.0 156.1 152.2` | `151.0 155.3 156.2 152.2` |

The portal signs are \((+,-,+,-)\) in portal order. The rim signs are \((t,-t,-t,t)\) in printed rim order. The exact checker verifies every incoming visit, edge twin and sign, along with connectedness of the full projection and all 146 faces for each of 144 crossings. Thus \(V-E+F=2\) on each full rotation. Old signs and edge twins outside the four stated edges agree exactly. In the order \((U_0,U_1,R,K,\gamma_u,\gamma_\ell)\), both matrices equal the original six-component matrix

\[
\begin{pmatrix}
0&0&0&0&1&-1\\
0&0&0&1&0&1\\
0&0&0&0&-1&0\\
0&1&0&0&0&0\\
1&0&-1&0&0&0\\
-1&1&0&0&0&0
\end{pmatrix}.
\]

The writhe rows are \((1,0,0,3,0,0)\). The relative width framing is the planar strip width on both access tracks, with a constant planar width direction through each portal product and the constant \(y\)-width through the rim box. The old section and the same zero-framed lower parallel meet on their original collars. Kirby’s framed slide rule gives \(3+0+2\operatorname{lk}(m,\gamma_\ell)=3\), since the original linking with the lower attachment is zero. The two stationary attachments keep framing zero. [Kirby, `1, Operation 2, pp. 36–37](https://math.berkeley.edu/~kirby/papers/Kirby%20-%20A%20calculus%20for%20framed%20links%20in%20S%5E3%20-%20MR0467753.pdf#page=2)

## Marked inverse and rim-forgotten control

Use the very same embedded joining strip with its physical zero parallel for the inverse framed slide. Excise both complete joining edges at the old feet, reclose the trefoil at `51.1→70.0` and reclose the detached lower parallel at `143.2→144.1`. This removes visits 146–157 wherever the strip crossed a retained strand. The checker verifies that the detached oriented parallel is the E139 copy of the stationary lower component. Discard it, erasing copied crossings 142–145. The recovered oriented words, signs and edge twins are those of the literal 128-crossing raw chart. All 21 material names retain their old marked placements, including both seam centers. Their edge twins, all four seam junction edges and all old rail edges agree with E144 before and after. The construction takes place in the regular attaching level with the original row-1 disk and signed end identification carried from the input. The inverse uses their original feet and keeps the three dots, both stationary attachments and closing four-handle. [E144 marked and inverse audit](../../../investigations-2/09_embedded_surface_disproof/reviews/E144_MARKED_GATE.md#material-transfer-and-the-earlier-movie)

Omitting \(R\) leaves a 100-crossing five-component diagram. The two signed empty type-II bigons are `151.2 152.1` and then `150.2 153.1`. In each, the two slide crossings pass beneath \(U_1\). The two moves preserve framing, have checked inverses, and give the literal 96-crossing positive E142 chart with just \(R\) omitted. On the embedded strip after omitting \(R\), one may straighten the rim box relative to its ends by interpolating \((r\cos\theta,r\sin\theta)\) to \((r,0)\) in the transverse coordinates. Strict monotonicity of \(x\) and the constant width persist. The two portal bigons then remove the underpassing detour. Further omitting \(U_0,\gamma_u,\gamma_\ell\) gives the exact 41-crossing signed starting pair of E145. Its positive one-hit disk is a deletion control. The retained-rim conjugacy test belongs to E18. [E145 disk and inverse](../../../investigations-2/09_embedded_surface_disproof/notes/E145_POSITIVE_PAIR.md)

## Reproduction

From the repository root, run

```sh
python3 -B papers/master-2/numerics/m2c_rim/build_charts.py |
  cmp - papers/master-2/numerics/m2c_rim/charts.json
```

The builder pins the E142, E144 and E145 receipts. Full chart hashes in turn order \((-1,+1)\) are `09f84a982476` and `599d8659086f`. The combined JSON hash begins `a0bb3bfdab33`. The artifact contains both charts in the E142 incoming-dart format, the opened face and portal order, the linking and framing rows, and the two exact inverse comparisons. [Builder](../../numerics/m2c_rim/build_charts.py) · [Charts](../../numerics/m2c_rim/charts.json)
