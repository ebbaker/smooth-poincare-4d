# Every winding at the second outside R passage on signed #75

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Checkout 54ac9cca2b03. The lead turn records gpt-6.2-astra/ultra. E49–E52 used three readers configured gpt-6.2-sol/ultra. Serving telemetry is unavailable. The input is the positive row-1 slide on signed #75, in its smooth oriented regular three-sphere. The result has a paper derivation and exact diagram replays. [Predictions and freeze](../research-progress/02_PROGRESS.md#r41--second-outside-m-quartet-on-r) · [Prior 1518-access theorem](M2C_INTEGER_R_WINDING_20261203.md)

**Theorem.** Let \(K_n\) be the attaching knot of the framed slide described below, with the second outside \(m\) passage low and \(n\in\mathbb Z\) turns at the physical-copy gate. Every oriented smooth embedded spanning disk for the printed \(U_1\), disjoint from \(R\) and transverse to \(K_n\), has at least two positive and one negative intersection with \(K_n\). Consequently the marked outgoing annulus is excluded even after omitting \(U_0\) and both stationary attachments.

Two marked affine characters suffice. The triples give the multipliers on positive meridians in the order \((U_1,R,K_n)\). Counts are of all representations with those fixed multipliers, including conjugate representations separately.

| \(n\bmod 3\) | Character over \(\mathbb F_7\) | Actual drilled link | Positive local-meridian model |
| ---: | --- | ---: | ---: |
| 0 | \((2,2,5)\) | 49 | 7 |
| 1 | \((2,2,5)\) | 7 | 49 |
| 2 | \((2,2,3)\) | 49 | 7 |

The selector uses \(n\bmod 3\). The verified period of each complete boundary operator in this table is **42**. The 42 independent diagram comparisons for each of the two characters include every residue above. A second proof combines the integral determinant on odd powers with one \(\mathbb F_5\) character on even powers. [All-character exterior calculation](../research-progress/handoffs/RETURN_M2C_E49_SECOND_R_AFFINE_20261203.md) · [Direct diagram replay](../research-progress/handoffs/RETURN_M2C_E52_SECOND_R_DIRECT_20261203.md)

## The two station products and the new lift

Orient the old \(m\) edge from 112.1 to 146.1. In the order of traversal its three sets of four arrivals are as follows. Heights in the last column describe the **station tracks relative to \(m\)**.

| Owner | Labels in edge order | Coordinates | Placement |
| --- | --- | --- | --- |
| First station | 153, 152, 151, 150 | \((1,2,3,4)/5\) | Original product |
| R, portal 1 of first whisker letter | 1521, 1520, 1519, 1518 | \((37,38,39,40)/45\) | High |
| R, portal 2 of first whisker letter | 1522, 1523, 1524, 1525 | \((41,42,43,44)/45\) | Low |

Construct from the common high projection. At the second quartet quarter-turn every incident dart once. Equivalently, from the R39 chart undo the first quartet's rotation, then apply the second quartet's rotation. The intervals \([147,161]/180\) and \([163,177]/180\) separate the two footprints from each other, the first station, and both end germs. Their interiors contain the corresponding four crossings. Narrow transverse rectangles about the regular \(m\) segments isolate the four ordered tracks at each portal. Taper a common height for the full width to the inherited ends. At the centers the four tracks have the prescribed over/under order. This is a choice of a different embedded band. Its construction requires no isotopy between the two choices in the complement.

Both station launches, four walks per station, two paired rails per station, and cap pairings \(3\to0,\ 1\to2\) are recorded in the six-component freeze. Writing a bar for reversal, the four outward walks give rails \(w_3\bar w_0\) and \(w_1\bar w_2\). The cap signs are \(+U_0,-R\). Filling the nondotted attaching strands recovers the two original conjugated meridian factors and their product. In the physical lift the outward R lane now reads a **negative** underpass at 1525, beneath the strand carrying the positive \(K\) meridian \(x_{1518}\), at \(44/45\). The old low visit was positive at 1521, at \(37/45\). The subsequent ordinary low visits read \(1593^-,1661^+,1697^+,1729^-,1769^+\). The positive cell adds \(1821^+\), the negative cell \(1817^-\), and the control adds no low copy visit. Each ends at \(1849^-\) in the original cap. The \(U_1,K\) marks are based after 17.0 and 10.0. Following these based edges through the signed diagram fixes the lifted meridians before any rank test. The freeze includes both rails, their crossings with one another, every outward parent underpass and the corresponding rational coordinates. Its file SHA-256 is b07620766095e6ec3b0af1fb19659fc0968b74f100b2dbf22c3fafe309aa8404. [Generator](../numerics/m2c_rim/second_r_freeze.py) · [Before-measurement freeze](../numerics/m2c_rim/second_r_freeze.json) · [Physical replay](../research-progress/handoffs/RETURN_M2C_E51_SECOND_R_MATERIAL_20261203.md)

The integer box still lies in \((5/8,3/4)\) on the oriented physical \(K\) parallel 145.3→142.0. The stationary lower runs along 139.3→138.0. The \(m\)-portal changes are outside this box. The local input and output stubs, in stacking order on the copy and outward on the four lanes, are \(145.3\to142.0\) and the four pairs 1810.1→1822.1, 1811.1→1823.1, 1812.1→1824.1, 1813.1→1825.1. \(K\) traverses lanes 0 and 2 backwards. Small disjoint longitudinal subboxes carry any finite stack. In a separated normal product of the copy, the guide is a graph over its length, with normal coordinate in the punctured disk. Choose its transverse section straight at both collars and taper the width below the minimum clearance along the compact graph. A cell and its reverse contract through such paths carrying the width. The solid stationary lower product, both feet and both cap pockets stay outside this support. This realizes all signed integers with the given framing. [Relative stacking proof](M2C_INTEGER_R_WINDING_20261203.md#the-framed-five-strand-tangle) · [Checks on the changed charts](../research-progress/handoffs/RETURN_M2C_E51_SECOND_R_MATERIAL_20261203.md)

## Reconstructing the exteriors and closing the five cuts

From the changed oriented cycles keep slots \((1,2,3)\) for \(U_1,R,K\), or \((2,3)\) for its own deletion. Erase crossings with only one retained visit. Cut at the five consecutive \(K\) runs of labels 1814–1821 and give the new arcs separate generators. Use the signed Wirtinger relation \(x_{\rm out}=o^{-s}x_{\rm in}o^s\) at an underpass of sign \(s\). The first exterior has 1,952 positive arc generators and 1,947 exterior crossing rows. The second has 1,846 and 1,841. In the after-undercrossing labeling the ordered input/output pairs are \((146,-10),(-11,1849),(2217,-12),(-13,1848),(2225,-14)\) on both. The negative labels denote cut arcs. The five outputs are identified with the transported inputs, with the two backwards lanes already accounted for. Both signed exterior presentations changed from R40. At zero winding, for example, the marked \((2,4,2)\) character over \(\mathbb F_7\) gives actual/model counts \(7/7\) here and \(49/7\) on the first access. [Reconstruction and controls](../research-progress/handoffs/RETURN_M2C_E49_SECOND_R_AFFINE_20261203.md) · [Earlier marked comparison](../notes/M2C_INTEGER_R_WINDING_20261203.md)

Write \(A,X_j\) for positive \(K\)-meridians on the copy and the lanes. The order and signs at the two mouths give \(L=X_0^{-1}X_1X_2^{-1}X_3\), \(A'=L^{-1}AL\), \(X'_j=(A')^{-1}X_j A'\). Traversing the negative cell gives the inverse. In the affine group \(z\mapsto tz+b\), all five local multipliers are \(t=t_K\). Put \(q=t^{-1}\), \(Q=q^n\), \(h=b_1-b_0+b_3-b_2\). The transport on offsets satisfies \(h'=qh\) and \(a'+h'=a+h\). Iterating, or substituting into the one-cell recurrence, gives
\[
 a_n=a+(1-Q)h,\qquad b_{j,n}=Qb_j+(1-Q)(a+h)-n(1-q)Qh .
\]
Over \(\mathbb F_7\), \(q^6=1\) and \(42=0\). This proves that the transported output in both exterior gluings depends only on \(n\bmod42\). Both signed matrices were recovered from the crossings and multiplied in each order. The positive matrix first returns at 42 for both multipliers 3 and 5. [Oriented crossing and power replay](../numerics/m2c_rim/second_r_direct.json)

A one-hit disk puts \(U_1\) in a ball as the positive Hopf meridian of a short \(K\)-arc, with the ball clear of \(R\). Splitting the link exterior along the joining meridional annulus presents its group as the deletion group with one generator \(y\) and relation \([y,\mu_K]=1\). A different choice of base path conjugates the meridian and yields an isomorphic marked extension. At the positive \(K\) mark the extra affine row is \((1-t_{U_1})b_{\mu_K}+(t_K-1)b_y=0\). The named-component multipliers are fixed, so a marked disk forces equal counts on the actual drilled group and this model. [Geometric implication and van Kampen proof](M2C_OUTGOING_ANNULUS_20261203.md#what-the-annulus-would-imply)

As controls, reconstruct the 2,276-crossing six-component rotations at \(0,+1,-1\). Removing the omitted components gives 1,955 drilled crossings and 1,849 in the deletion in each case. All 216 multiplier triples over \(\mathbb F_7\) reproduce their intact counts in both gluings, as do the six earlier named tests. To obtain the three-row table above, take the 42 computed nullity pairs for \((2,2,5)\), selecting residues \(0,1\bmod3\), and those for \((2,2,3)\), selecting \(2\bmod3\). They are respectively \((2,1),(1,2),(2,1)\), with 14 representatives per row. Counts are 7 to those powers. A separate reader rebuilt all 42 rotations at \(-20\le n\le21\), computed the affine counts directly on the resulting closed diagrams, and checked both triples at every representative, including their equal-count cases. The proved boundary period extends the separation to every integer. [Full residue calculation](../numerics/m2c_rim/second_r_affine.json) · [Independent diagram pairs](../research-progress/handoffs/RETURN_M2C_E52_SECOND_R_DIRECT_20261203.md)

## An alternative certificate using the determinant and one character

At all multipliers \(-1\) use integral Fox colors based to zero at the \(K\) mark. For a local Hopf meridian its extra color satisfies \(2b_y=0\), so the determinants must obey \(d=2e\). For the connected diagrams the absolute reduced Goeritz determinant agrees with the based Fox index. The intact diagrams, using both checkerboards, give \((d,e)=(16,8),(16,72),(16,72)\) at \(0,+1,-1\). On each parity the gluing matrix is a rank-one linear perturbation. After integral unit elimination the drilled matrix has size \(14\times13\), and the deletion \(13\times12\). For every maximal minor the bordered determinant giving its slope vanishes. The absolute constants are 16 for all drilled minors, 8 for every even deletion minor, and 72 for every odd deletion minor. Thus all four matrices have full column rank at every admissible integer. Taking their determinantal divisors excludes exactly the odd powers by this test. [All matrices, signed constants and slopes](../research-progress/handoffs/RETURN_M2C_E50_SECOND_R_FOX_20261203.md) · [Traldi, Theorem 15](https://arxiv.org/pdf/1701.04308v4#page=14)

On even powers use \((2,4,3)\) over \(\mathbb F_5\). Here \(q=2\) and the affine operator has period 20. The following are the two exterior row reductions \([D\mid E]\) over that field, with five inputs followed by five outputs. Each string contains the five successive scalar entries in the order \(A,X_0,X_1,X_2,X_3\). All other variables, including the model meridian, were removed by nonzero pivots. Substituting the output \(T^n\) leaves five inputs and matrix \(D+ET^n\).

| Drilled \(D\) | Drilled \(E\) | Model \(D\) | Model \(E\) |
| --- | --- | --- | --- |
| 10003 | 00321 | 10003 | 40133 |
| 01002 | 40431 | 01002 | 10330 |
| 00100 | 00211 | 00100 | 10413 |
| 00010 | 20133 | 00010 | 00243 |
| 00000 | 01441 | 00000 | 01441 |

| Even residues modulo 20 | Drilled / model nullity | Drilled / model count |
| --- | --- | --- |
| 0, 4, 8, 12, 16 | 2 / 1 | 25 / 5 |
| 2, 6, 10, 18 | 1 / 2 | 5 / 25 |
| 14 | 1 / 3 | 5 / 125 |

All ten pairs were also computed on explicit stacked diagrams. Together with the odd determinant obstruction this gives a second all-integer certificate. Finally, the frozen orientations give \(\operatorname{lk}(U_1,K_n)=+1\). The local stack has only \(K\)-self-crossings, and the outside quartet change also involves only \(K\). Thus for a transverse disk the signed counts satisfy \(p-m=1\). Excluding \((p,m)=(1,0)\) proves the stated lower bounds. The calculation does not determine whether a three-hit disk exists. [Exterior matrices and direct even representatives](../numerics/m2c_rim/second_r_even.json)

## Signed inverse and scope

The 21 material marks, four seam joins, 26 inherited rail pieces and the stationary lower product can all be retained. Disk-1 lies at \(79/154\) on 1766.3→35.0. Excise the **whole** joining band of the chosen power. Reclose the old trefoil at 51.1→70.0 and the detached parallel at 143.2→144.1 while holding the stationary lower foot 140.2→141.1. Every new local visit lies on the removable band or against it. Removing the oriented auxiliary copy then recovers the signed raw 128-crossing chart. Kirby's oriented slide formula gives \(3+0+2\operatorname{lk}(m,\gamma_\ell)=3\), with both stationary framings zero. This identifies the original proper disk for the signed 28-crossing \(J\) in its outward coordinate puncture, with the original collar and sewn dual \(-m\) at \(+3\). The owner’s sewing has three terminal maps and inverses and 182 marked moves. Its original smooth exterior identification retains its ordinary-precision provenance. [Material, inverse and sewing](../research-progress/handoffs/RETURN_M2C_E51_SECOND_R_MATERIAL_20261203.md) · [Marked sewing dossier](../../investigations-2/09_embedded_surface_disproof/03_marked_disk_witnesses/research-progress/handoffs/TO_ESD_MARKED_SEWING_20261202.md) · [Kirby, §1, Operation 2](https://math.berkeley.edu/~kirby/papers/Kirby%20-%20A%20calculus%20for%20framed%20links%20in%20S%5E3%20-%20MR0467753.pdf#page=2)

The two individually studied \(m\) accesses are now exhausted at every winding. A putative joint disk would persist upon deleting \(U_0\) and the stationary attachments, so there is no representative of either fixed R family to advance. Other exterior placements, the smooth type of closed #75, ordinary sliceness of \(J\), and SPC4 remain open. [Scoped owner return](../research-progress/handoffs/TO_ESD_SSR_MDW_FORMAL_M2C_SECOND_R_20261203.md)
