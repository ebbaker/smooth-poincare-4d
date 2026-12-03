# Joint late conjugators on the outgoing Miller–Schupp knot

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance, SP4-M2C-B45. Configured lead gpt-6.2-astra/ultra and bounded readers gpt-6.2-sol/ultra. Independent serving telemetry is unavailable. The input is checkout 67d962dafe80 and the B44 frozen working files, marked digest dddc5892c991181ae9f10e3dddde92c40ee00d38dab7c81d1999f7c9cc803a82. All groups and attachments below refer to the smooth oriented outward minus \(n=2\) material realization. [Marked exterior and signed movie](M2C_MARKED_OUTGOING_EXTERIOR_20261203.md) · [R45 freeze](../research-progress/02_PROGRESS.md#r45--joint-late-constraints-on-the-first-unrestricted-seed)

## A complete exclusion on the three E70 triples

Let \(E\) be the exterior of the actual attaching knot in \(N=\#^2(S^1\times S^2)\). The knot meridian is \(h=+g_{32}\). The two other initial colors \(x,y\) are the meridians of the auxiliary components whose *product longitudes* are killed. There is no homomorphism \(\pi_1(E)\to A_5\) having any of these ordered triples or any simultaneous \(S_5\)-conjugate of one. All 29 stations may change root color. The permutations are in one-line notation on \(0,\dots,4\), composing right to left.

| \(h,x,y\) | First-family prefixes, including the first guess | Prefix and endpoint-product pairs | Pairs passing the terminal multiplier | Filled solutions |
| --- | ---: | ---: | ---: | ---: |
| 01342, 01234, 12340 | 80 | 4,800 | 84 | 0 |
| 01342, 12340, 01234 | 95 | 5,700 | 96 | 0 |
| 02143, 01342, 12340 | 63 | 3,780 | 67 | 0 |

Conjugating every generator color by the same permutation preserves the equations and permutes the admissible root colors. Each stabilizer is trivial: a common centralizer lies in the order-five centralizer of the indicated five-cycle. Its nonidentity elements commute only with powers of that cycle, which excludes the indicated three-cycle or double transposition. The three orbits are disjoint by the root type or the position of the identity. This gives 360 distinct labeled triples. Other triples, other nonsolvable finite images and a nullhomotopy of \(h\) remain possible. [Numerical receipt and orbit sizes](../numerics/m2c_b45_replay.json)

## Recovering the absolute late data

Use \(q_0=q_{29}=h\) for the first and last upward root, \(x_i,y_i\) for the holes after station \(i\), and \(M_i,P_i\) for the cumulative earlier- and later-donor conjugators in B44. Write \(c_i,d_i\) for their increments, \(a_i\) for the cap's required entering color, \(b_i\) for the retained color and \(F_j\) for the accumulated early hole conjugator. Put \(M_0=P_0=1\). The initial section color is \(\mathrm{Ad}_{P_{i-1}^{-1}} a_i\). If family \(f\) has late conjugator \(T_f\), its sections must satisfy the seam with \(D_f=T_fM_{29}\). Equivalently the seam and update at one station within that family are
\[
 a_i=\mathrm{Ad}_{W_{i-1}c_i^{-1}} b_i,\qquad
 W_i=d_i W_{i-1}c_i^{-1},\qquad W_j=P_jD_fM_j^{-1}.
\]
At the family boundary restore the absolute \(P_3,M_3\) and insert the new guess. Reusing the previous family's \(W_3\) would give a different seam. Each verified station determines the initial section in the actual 31-track presentation. [E70 signed transfer](../research-progress/handoffs/RETURN_M2C_E70_UNRESTRICTED_ROOTS_20261203.md) · [E75 derivation](../research-progress/handoffs/RETURN_M2C_E75_GAUGE_TRANSFER_20261203.md)

Suppose the first three seams have passed at guess \(D_1\). Form \(U\) as the reverse-abscissa product of their reconstructed **initial** section colors. At a closing cut the second family has some product \(V\in A_5\). Reverse the 34 block crossings on \((x_0,y_0,U,V)\). This uniquely gives a pre-braid tuple and, by forwarding it, the four exact conjugators \(T_x,T_y,T_1,T_2\). Their words agree at every occupied original track with the 874 literal events. A row prescribes
\[
 M_*=T_1^{-1}D_1,\qquad D_2=T_2M_*,\qquad
 (F_x,F_y)=(T_x^{-1},T_y^{-1}).
\]
It also prescribes the two pre-braid hole colors and the two *ordered* donor products. All these equations must hold on the same row. A trivial hole color can still have a nontrivial longitude word. [E73 literal and free-word controls](../research-progress/handoffs/RETURN_M2C_E73_JOINT_FRONTIER_20261203.md) · [E64 physical slopes](../research-progress/handoffs/RETURN_M2C_E64_PERIPHERAL_20261203.md)

On E70's saved first-seed opening, \(U=01423\), and the guesses are palette indices \((0,40)\) with index 0 the identity. Precisely two rows give this pair. At \(V=58\) the target \(M_*\) is 37, and at \(V=59\) it is 39. Every one of the 400 remaining root triples on E70's saved 26-station prefix has \(M_{29}=1\) as a group element (palette index 0). Four survive the guessed donor seams. None of the 400 assignments satisfies all the original relators. The two independent replays also recovered the earlier leaf controls. Only after this test did the lead open the other prefixes. [E73 readbacks](../numerics/m2c_e73_joint_frontier.json) · [E75 reverse layers](../research-progress/handoffs/RETURN_M2C_E75_GAUGE_TRANSFER_20261203.md#exact-endpoint-rows-and-reverse-test)

## Why the finite searches cover the stated triples

For the first seed, the graph at a cut carries \((q_i,y_i,W_i)\); \(x_i\) is the identity there. Forward an edge with the seam above, multiplying the two cumulative hole factors on the left, updating \(M\) by \(c_i\), and updating the actual processed second-family product by \(Z'=b_i\,\mathrm{Ad}_{c_i} Z\). Each update is invertible at that edge. For instance \(Z=\mathrm{Ad}_{c_i^{-1}}(b_i^{-1}Z')\). The normalized first-family product is fixed at station 3, and its conjugate by \(M_*\) must be the pre-braid first product. Start a reverse search at the fixed final root, the prescribed pre-braid hole and product, absolute \(M_*\), and both required early hole factors. Allow all 60 terminal values of \(W_{29}\). At a common cut match the graph node, absolute \(M\), both factors and \(Z\). These data suffice to concatenate the paths. Conversely an actual representation gives such paths with its own \(D_1,V\), so it survives every comparison. At cut 19 the first-seed computation reached 98,560 forward cut path occurrences and 8,085,038 reverse occurrences without a match. Empty forward sets do not require reverse traversal. Repeating at cuts 16 and 22 gives the same exclusion. [Bidirectional join](../numerics/m2c_b45_join.cpp) · [Three-cut receipt](../numerics/m2c_b45_replay.json)

The independent reduction begins with the ordered product on the physical page. Set \(A_i=q_i h^{-1}x_i\), and let \(C,H\) be arbitrary products of earlier and later initial-to-this-station sections. No donor is read as a low strand. Varying either occupied side independently leaves the rail and hole reads unchanged. Preservation across the consecutive crossings and signed turns gives
\[
 y_{i-1} H\,a_i C A_{i-1}
   =y_i d_i H d_i^{-1}\,b_i c_i C c_i^{-1} A_i .
\]
Varying \(C\) with \(H=1\) puts \(c_i^{-1}A_i A_{i-1}^{-1}\) in the center for \(i\ge2\). Varying \(H\) with \(C=1\) puts \(y_{i-1}^{-1}y_i d_i\) there for \(i\le28\). Since \(Z(A_5)=1\), the multipliers are determined. The literal empty earlier side has \(c_1=1\) and the empty later side has \(d_{29}=1\). The products telescope to
\[
 M_i=A_i A_1^{-1}\ (i\ge1),\qquad P_i=y_i^{-1}y_0\ (i\le28),\qquad
 M_{29}=x_{29}A_1^{-1}.
\]
Here \(x_{29}\) is the *pre-braid* first-hole color. For the first seed this specializes to \(M_{29}=h q_1^{-1}\). Thus the entire original opening with the old guesses fails, independent of its last 26 stations. For its \(D_1=0\) there is exactly one row with the required index-zero \(M_*\), namely \(V=18,D_2=20\). It too is covered by the full-seed census. [E75 product argument](../research-progress/handoffs/RETURN_M2C_E75_GAUGE_TRANSFER_20261203.md#product-preservation-fixes-the-cumulative-multipliers)

For each triple we verified the two local formulas at every station on the full product of the two root-class copies and the two hole-color classes. The three checks used 139,200, 139,200 and 1,566,000 inputs. For each admissible prefix try every \(V\), filter by \(M_*\), then extend all 26 remaining roots with the last fixed to \(h\). Within one row and depth we merge only equal states comprising the current root, both holes, absolute \(M,P\), both hole multipliers and both normalized ordered products. For a given edge the next state depends only on these fields and that edge. A retained representative supplies all 30 roots and 31 original section colors. Induction on the remaining depth proves merging preserves **existence**. At a terminal state check the entire row. The per-seed five-million-transition limit was never reached. [Endpoint-first search](../numerics/m2c_b45_seed_rows.cpp) · [Separate E76 first-seed check](../research-progress/handoffs/RETURN_M2C_E76_FIRST_SEED_20261203.md)

## Reading the actual relations

The lead regenerated the marked exporter, rebuilt the two programs, ran the three join cuts and reconstructed the indexed assignment at *every terminal representative* of the direct search. Each root assigns its signed cup. Each crossing assigns the new generator by its defining relation. We then read all 16,281 original crossing, turn and seam relators and both inverse product longitudes of lengths 1,494 and 193. Counts include representative occurrences across different endpoint rows. They classify the indicated leaf lists, which are not a census of the unfilled link group.

| Seed | Terminal lifts read literally | Satisfy all 16,281 movie relations | Kill both slopes | Satisfy all 16,283 |
| --- | ---: | ---: | ---: | ---: |
| First | 3,738 | 391 | 2 | 0 |
| Second | 4,184 | 152 | 3 | 0 |
| Third | 12 | 0 | 0 | 0 |

A positive control prescribes the known *unfilled* longitude values \((0,2)\) at \((h,x,y)=(1,0,1)\) in palette indices. The same transfer recovers a 61-color assignment. All 16,281 movie relations vanish and the actual two longitude values are exactly \((0,2)\). For the physical first seed, an independent unmemoized direct traversal produced 4,574 terminal paths. Only one still met its row's pre-braid \(y\) color and both early hole factors, and that path failed the required second-family product. This is precisely where retaining mere slope or ratio information can give a false positive. For reproduction, run the B45 Python replay with NumPy and a C++17 compiler from the checkout. [Executable replay](../numerics/m2c_b45_replay.py) · [Full control and receipts](../numerics/m2c_b45_replay.json) · [E76 independent traversal](../research-progress/handoffs/RETURN_M2C_E76_FIRST_SEED_20261203.md)

The E77 reader separately inverted the two remaining seeds from their endpoints and joined paths at cut 17. The 96 and 67 eligible rows give zero joins. A control on the second seed satisfies all original movie relations, with nontrivial inverse-longitude values \((48,53)\) in the palette. Formal owner R12 also reproduced all three lead forward results on this specimen. These are computationally replayed finite claims. [E77 reverse comparison](../research-progress/handoffs/RETURN_M2C_E77_OTHER_E70_SEEDS_20261203.md) · [Formal R12 return](../../../formalization/investigations-2/reviews/M2FC_R12_MARKED_KNOT_RETURNS_20261203.md)

## Marked geometric comparison

Starting from the B44 decorated single-cusp signature, E74 reduced 3,451 ideal tetrahedra to 3,400. The saved log has 71,083 moves of type \(2\to3\), 69,174 of type \(3\to2\) and 980 of type \(2\to0\). Their net change is \(-51\). A final normalization represents the same two homology classes on the cusp. Playback chooses no random moves and reproduces the labeled face pairings and both signed cusp-curve arrays. The decorated output round-trips on its sole cusp with peripheral matrix \(I_2\). Thus the original meridional slope can be used on this smaller exterior. The move log does not encode a based whisker back to the original knot foot or the four ambient framed spectator tubes. Those markings enter separately via the B44 physical comparison if a disk is found. [Move certificate and signed transport](../research-progress/handoffs/RETURN_M2C_E74_MARKED_IDEAL_REDUCTION_20261203.md) · [Reduced marked exterior](../numerics/m2c_e74_k_cusp.isosig)

Truncation gives 95,200 tetrahedra and a single real boundary torus of 13,600 triangles. Among all 197,200 triangular faces, zero interior faces have all three edges on that torus. This excludes compressions realized by a single triangular face in this compact triangulation. Regina’s broader simple compression probe reached its 90-second limit without returning a value. A higher-complexity disk or an incompressibility certificate accounting for possible sphere summands remains open. [E74 disk scope](../research-progress/handoffs/RETURN_M2C_E74_MARKED_IDEAL_REDUCTION_20261203.md#compact-truncation-and-disk-test) · [Regina 7.4.1 compression hypotheses](https://regina-normal.github.io/engine-docs/classregina_1_1Triangulation_3_013_01_4.html)

## The original belt and the first missing map

The first missing positive map is a proper collared embedding \((D^2,\partial D^2)\to(E,\partial\nu K)\) taking its boundary to the physical knot meridian up to reversal. In the ambient filling a longitude represents \(y\) up to conjugation. A compressing slope \(p\mu+q\lambda\) therefore has \(q=0\) and primitivity forces \(|p|=1\). E60 shows how to cap a meridian disk, split the standard core pair and correct the pair diffeomorphism by tube-foot moves and core-preserving sphere twists. The resulting ambient isotopy puts \(K\) through the **original** \(y\)-belt once and carries the entire framed attaching link. A particular dual sphere with intersection number one does not by itself specify that isotope. [E60 original-belt and framed-link argument](../research-progress/handoffs/RETURN_M2C_E60_MERIDIAN_20261203.md#the-old-belt-and-the-permitted-transport)

The actual counts are \((1,2,5,2,0)\). The cap \(D_x^3\times S_y^1\) still attaches along the physical boundary by \(D_{29}|_{\partial E_B}\circ j_B\), where \(D_{29}\) includes the 29 slide traces and the extension across the two carried reverse products. If the disk is supplied, attach the isotoped \(K\)-handle first and cancel the \(y\) one-handle. The outgoing map must carry both planar-framed front attachments and both zero-framed reverse meridians. Extend it across those four two-handles, carry the two parametrized strip-belt three-handle attachments on the resulting boundary, and extend across them. Write \(C\) for that total conditional comparison. The cap then attaches by \((C\circ D_{29})|_{\partial E_B}\circ j_B\), in the native cap coordinates. This first cancellation would leave \((1,1,4,2,0)\). B45 constructs no such \(C\). A representation of the filled, marked group detecting \(+g_{32}\) would instead exclude this particular cancellation placement. Neither outcome follows from the finite exclusions. [Native handles](M2C_NATIVE_UPPER_EXTERIOR_20261203.md) · [B44 boundary parametrization](M2C_MARKED_OUTGOING_EXTERIOR_20261203.md#the-original-belt-all-later-attachments-and-the-first-missing-map)
