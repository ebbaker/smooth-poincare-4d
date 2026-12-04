# B50 · The knot torus for every integer twist at station four

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Checkout cdedd8e58a0addc51970a9662977857fe6cfced5, with the dated formal 19 R09 working returns. Local chat metadata records gpt-6.2-astra/ultra for the lead. E96–E101 were dispatched to bounded gpt-6.2-sol/ultra readers. These are configured settings. Independent serving and realized-effort telemetry are unavailable. The input is the smooth oriented outward minus index-two Miller–Schupp specimen. [Pre-search marking and bounds](../research-progress/handoffs/REQUEST_M2C_E96_E98_SEVEN_20261203.md) · [B49 proof](M2C_STATION_FOUR_TWIST_20261203.md) · [Owner's signed double twists](../research-progress/handoffs/FROM_M2FC_R16_ALL_FOURTH_TWISTS_20261203.md)

**Theorem.** Keep the other 28 bands of the untied B43 diagram fixed. Let \(K_n\) be the attaching knot in \(N=\#^2(S^1\times S^2)\) obtained by filling the fourth crossing circle at \(\mu_4+n\lambda_4\), and let \(E_n=N\setminus\operatorname{int}\nu K_n\). For every integer \(n\) there is a surjection \(\pi_1(E_n)\to A_5^2\) whose kernel on the **marked knot torus** is \(3\mathbb Z^2\). Every primitive knot slope survives. No sphere in \(N\) meets \(K_n\) transversely once. In particular this entire family of framed slides fails the original \(y\)-belt cancellation test. The compact three-dimensional knot exterior \(E_n\) and the native four-dimensional upper exterior \(E_B\) play different roles in this assertion.

## The actual seventh filling

Station four is the first positive slide onto donor 2. Put \(b=2^{-64}\), \(D=32768\). The arc on the surviving root and the arc on the donor parallel are respectively
\[
 (0,-2,8/256+u),\qquad(2052/D,2048/D,9/256-u),\qquad |u|\le b .
\]
Keep their rounded collars. The moving knot follows the \(u=-b\) rail \(A\) toward the positive donor and returns on \(B\). The center on the second of 183 edges is \((-H(z)/2,-1)\) at \(t=(8+(1+z)/183)/256\). The crossing disk is the positive radius-\(2^{-13}\) disk at \(t=977/31232\). Its radius-\(2^{-12}\) cylinder over \(31/64\le z\le33/64\) clears the fixed columns, feet and spectator tubes. The three initial crossings on this edge precede the cylinder. [B43 material](../numerics/m2c_b43_material.json) · [E89 abscissa and basing calculation](../research-progress/handoffs/RETURN_M2C_E89_FOURTH_TWIST_20261203.md)

Write \(s=H(64(z-1/2)+1/2)\) with the flat extensions. In the drilled collar the test-to-restoration map rotates the entire truncated disk by \(\theta=-14\pi s\). At the inner radial wall the positive linking meridian crosses in increasing \(t\), since \((e_\phi,e_t,e_r)\) is positive. Thus the map sends \((p,q)\) to \((p,q-7p)\) in the ordered drilling basis \((\mu_4,\lambda_4)\). It carries the actual test disk to the restoration meridian, so it extends over the filling. The width \(v=(\cos\theta,\sin\theta)\) and normal \(w=(-\sin\theta,\cos\theta)\) give the strip \(uv+\epsilon w\). Its relative width degree is \(-7\), and the ordered frames match at both ends. Keeping the framed parallels through this band gives \(f_4=0+0+2\cdot1=2\), since donor 2 links the incoming recipient by \(+1\). The remaining signed ledger gives \(f_{29}=0\). All later donor linkings are preserved by the cleared chart. The crossing disk meets the two oriented rails in opposite signs. Thus changing its filling also preserves the ordinary framing of the carried knot parallel: the total signed contribution of the rail and push-off pairs is proportional to the product of their algebraic intersection numbers with the disk, both zero here. Equivalently each full twist changes the blackboard degree by two and the correction to the framed longitude by minus two. [E91 collar and signed slide ledger](../research-progress/handoffs/RETURN_M2C_E91_FOURTH_TWIST_GEOMETRY_20261203.md) · [Kirby, Operation 2, pp. 35–36](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/kirbycal.pdf#page=2)

The fourteen new crossings occur at \(s=(2j+1)/28\) for \(j=0,\ldots,13\). Insert \((A,B,+1),(B,A,+1)\) seven times after \((B,R,-1),(A,L,-1),(B,L,-1)\). With \(a=g_{1348}, b'=g_{1349}\), \(W=b'a\), the outgoing pair is \(\operatorname{Ad}_{W^7}(a,b')\). For one repetition the first new label is \(b'a(b')^{-1}\), and the next is its conjugate of \(b'\). Their right-left product is still \(W\), proving the iteration formula. The seven repetitions occupy relation rows 1317–1330, inclusively. The outgoing labels are \(g_{1362},g_{1363}\). [E97 signed transfer](../research-progress/handoffs/RETURN_M2C_E97_SEVEN_20261203.md)

After closing the 31 tracks and killing the outer binding time, each stationary hole is filled on its own inverse product longitude. On the lower access stem this word reads the signed low meridians in reverse chronological order over the crossings where that hole is high. Following the entire oriented knot from the upward root across all cap, cup and seam identifications gives a blackboard word of length 14,547 and meridional degree \(-14\). Thus \(\mu_K=+g_{32}\) and \(\lambda_K=\mu_K^{14}L_{\rm bb}\). Killing \(\mu_K\) sends this longitude to the original 1,687-letter ambient tape, freely reducing to \(+y\). [E96 literal construction and independent port comparison](../research-progress/handoffs/RETURN_M2C_E96_SEVEN_20261203.md)

| Object at \(n=7\) | Size | SHA-256 prefix of compact JSON |
| --- | ---: | --- |
| Marked presentation | 16,295 generators | d6b785757382 |
| Planar diagram | 16,234 crossings | b2b41eb7b2dc |
| Physical \(x\) filling | 1,494 letters | c56348632596 |
| Physical \(y\) filling | 193 letters | 0d8ed197083d |
| Framed knot longitude | 14,561 letters | 6fa99cdabf1f |

There are 16,234 crossing, 30 cap, 31 seam and two hole relations. The following four assignments pass **all 16,297**. Ranks are zero-based among lexicographic even permutations of \(0,\ldots,4\), composition right-to-left. Here \(h=(2\,3\,4)\), of rank 1. Every row takes \(+g_{32}\) to \(h\), kills both physical hole words, and generates \(A_5\). The 61-rank vectors and their expanded hashes are in the literal receipt. [All four expanded checks](../numerics/m2c_e96_replay.json)

| Source on \(+7\) | Seed \((h,x,y)\) in ranks | \(\lambda_K\) | \(\lambda_4=W\) rank (order) | \(\mu_4=W^{-7}\) rank | Expanded SHA-256 prefix |
| --- | --- | --- | --- | ---: | --- |
| R09 \(+2\), re-expanded | (1,0,4) | \(h\) | 44 (5) | 25 | 3a31f121c4a1 |
| E97 | (1,0,4) | \(h\) | 11 (2) | 11 | e4a8735a87e9 |
| E98 | (1,4,0) | \(1\) | 34 (5) | 50 | 5168ad0d1fdd |
| E99 | (1,0,5) | \(h^{-1}\) | 53 (2) | 53 | 42edb116a734 |

E97 and E98 stopped at their first witnesses, after 588/3,720 and 461/4,440 endpoint rows respectively in their first seeds. E99 imposed fourth-disk order two before merging states. Of ten visited seeds, eight completed empty under that condition. The first witness at \((1,0,4)\) had longitude \(h\). The distinguishing \((1,0,5)\) witness appeared after 3,842/4,260 endpoint rows. Fourteen seeds remained unvisited. These counts establish the positive certificates and the specified empty sectors. The eight original restored and unit-sign compact assignments pass on their native movies and fail on the freshly indexed \(+7\) movie. Changing just \(g_{1350}\) from rank 10 to 11 in E97 breaks rows 1317 and 1319 while preserving both hole values, illustrating why each type of relation was tested. [E98 return](../research-progress/handoffs/RETURN_M2C_E98_SEVEN_20261203.md) · [E99 gate, bounds and exits](../research-progress/handoffs/RETURN_M2C_E99_ODD_PAIR_20261203.md) · [E96 controls](../research-progress/handoffs/RETURN_M2C_E96_SEVEN_20261203.md)

## Two characters on the knot torus for either parity

Let \(P=E_0\setminus\operatorname{int}\nu C_4\), with the based markings above. Van Kampen gives \(\pi_1(E_n)=\pi_1(P)/\langle\!\langle\mu_4\lambda_4^n\rangle\!\rangle\). A restriction coming from \(r\) with \(\rho(\lambda_4)=w\) sends \(\mu_4\) to \(w^{-r}\). On \(p\mu_4+q\lambda_4\) it takes the value \(w^{q-rp}\). The common knot marking is carried with its oriented product through the collar. Thus the same peripheral calculation applies throughout the descent class of that restriction. [Hatcher, Theorem 1.20](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf#page=52) · [E96 comparison of the native and carried peripheral pairs](../research-progress/handoffs/RETURN_M2C_E96_SEVEN_20261203.md)

For odd \(n\) take E97 and E99. Their \(w\)'s both have order two, so both descend exactly at odd indices. For even \(n\) take the E93 and formal R09 restored restrictions. Their \(w\)'s have ranks 3 and 53 and order two, their drilling meridians are trivial, and their knot longitudes are \(h^{-1}\) and \(1\). The two product maps on the knot torus are
\[
 \mu_K^u\lambda_K^v\longmapsto
 \begin{cases}
 (h^{u-v},h^u), & n\text{ even},\\
 (h^{u+v},h^{u-v}), & n\text{ odd}.
 \end{cases}
\]
The two exponent matrices are invertible modulo three. In either case the nine torus images give all of \(\langle h\rangle^2\), and the kernel is \(3\mathbb Z^2\). The full group image projects onto both \(A_5\) factors and contains \((h,1)\) and \((1,h)\) already on the torus. Conjugating each within the full image gives the entire corresponding simple factor. This proves the theorem's quotient assertion. In particular there is a detector for each of \(7,13,17,23\bmod30\). The concurrent formal double-twist return supplied an independent mod-five proof of *meridian* detection for all integers. The odd pair here proves the stronger peripheral statement. [Restored fiber and exact word](../../../formalization/investigations-2/19_partial_carving_and_presentations/research-progress/handoffs/RETURN_19_R09_EARLIER_FIBER_20261203.md) · [E93 restoration](../research-progress/handoffs/RETURN_M2C_E93_MARKED_FIBER_20261203.md) · [Odd pair](../research-progress/handoffs/RETURN_M2C_E99_ODD_PAIR_20261203.md)

## One quotient before filling

There is also a simultaneous certificate on \(P\). Take first the four maps in the preceding parity proof, in even-pair then odd-pair order. Their kernels are distinct. Across parities the drilling meridian distinguishes them. Within either pair some knot slope is killed by one map and survives in the other. Writing \(w_i\) for their four nontrivial involutions, the image of the drilling word of slope \((p,q)\) in their product is
\[
 (w_1^q,w_2^q,w_3^{q-p},w_4^{q-p}).
\]
Its kernel is \(2\mathbb Z^2\). Killing the integer slope in the product removes the other parity's two factors and leaves exactly the pair displayed above. [E100 algebra review](../research-progress/handoffs/RETURN_M2C_E100_DRILLED_PRODUCT_20261203.md)

Adjoin the following eight order-five coordinates from the same \(P\). The entries in the last column are knot-longitude exponents relative to the shared \(h\). Each coordinate has positive knot meridian \(h\).

| \(r\bmod5\) | Sources | Exponents of \(\lambda_K\) |
| --- | --- | --- |
| 0 | B46 original, second lift | \(0,1\) |
| 1 | B49 master, formal positive unit | \(1,0\) |
| 2 | formal positive double, E98 on seven | \(1,0\) |
| 3 | formal negative double | \(1\) |
| 4 | formal negative unit | \(0\) |

Order on \(\lambda_4\) distinguishes the kernels of the order-two and order-five coordinates. The word \(\mu_4\lambda_4^r\) distinguishes fifth-order coordinates at different residues. Within each doubled residue a knot slope distinguishes the characters. All twelve simple quotients therefore have distinct kernels. Their product map is onto \(Q=A_5^{12}\). To see the last implication, induct on the number of coordinates. The kernel of projection of a subdirect product onto its first factors maps to a normal subgroup of the last \(A_5\). If it is the full factor, the induction closes. Otherwise the last coordinate factors through the preceding product. The commuting normal images of its simple factors in \(A_5\) force exactly one factor to map isomorphically, contradicting distinct kernels.

On the fourth-circle torus the fifth-order coordinates vanish together precisely when \(5\mid p,q\), using residues zero and one. Combining this with the parity computation gives kernel \(10\mathbb Z^2\) and torus image \((\mathbb Z/10)^2\) in \(Q\). The knot-torus kernel in \(Q\) is \(3\mathbb Z^2\), since the parity calculation imposes both congruences and all twelve characters have exponent three. The normal closure of a tuple in a direct product of nonabelian simple groups consists of its nonidentity factors. Indeed, commute with one factor at a time and take the normal closure of the resulting nonidentity commutator there. It follows that the quotient of \(Q\) induced by the \(n\)-filling is **exactly** \(A_5^4\) for \(n\equiv0,1,2\bmod5\), and \(A_5^3\) for \(n\equiv3,4\bmod5\). This counts factors of this specified finite quotient. At \(+7\) the four surviving coordinates are exactly the four rows of the literal table. [E101 source vectors and product audit](../research-progress/handoffs/RETURN_M2C_E101_MOD_FIVE_PRODUCT_20261203.md)

## Original belt, higher handles and cap

Every compression disk on the knot torus would have a primitive boundary slope. Its finite image above is nonidentity, so the disk cannot exist. Conversely, the boundary-component Loop Theorem implies that the actual knot-torus inclusion into \(\pi_1(E_n)\) is injective for each integer. This concerns the full exterior group. The finite quotient just computed has the stated finite-index peripheral kernel. A sphere meeting the knot once would puncture in its normal fiber to a meridian disk. Pulling back the original \(y\)-belt by any ambient isotopy carrying the complete framed link gives this very test, even after forgetting the spectator tubes. Its signed intersection is \(+1\). The fixed original product belt misses the change ball and still realizes 97 positive and 96 negative intersections. Hence the minimum geometric count over transverse carried placements is odd and lies between 3 and 193. [Stallings, §1.B.2](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/stallings1.pdf#page=6) · [E59 actual belt](../research-progress/handoffs/RETURN_M2C_E59_PRODUCT_BELTS_20261203.md) · [E60 marked meridian criterion](../research-progress/handoffs/RETURN_M2C_E60_MERIDIAN_20261203.md)

The four spectator 2-attaching products are the two slowed planar-front tubes at offsets zero and \((1/16,1/16)\), with their ordered planar normals, and the two positive reverse page meridians of radius \(1/256\) at \(t=1/2\), with neighboring-page normal push-offs. Their embeddings miss the change cylinder. On the boundary after all five 2-handles, transport both reverse strip-belt \(S^2\times D^1\) products with their normal intervals by the outgoing 29-slide maps. Extend across both 3-handles and write \(D^{(n)}_{29}\) for the resulting identification from the native \(E_B\). The physical cap \(D_x^3\times S_y^1\) attaches by \((D^{(n)}_{29}|_{\partial E_B})\circ j_B\), with positive angle \(y\) and exterior boundary orientation \(-B\times S_y^1\). These are the maps for the performed slides. The obstruction rules out the proposed next singleton and its cancellation map. The handle counts are \((1,2,5,2,0)\).

**First missing map.** The whole-exterior alternative must supply an orientation-preserving diffeomorphism \(G:E_B\to E_A\cong_+ S^2\times D^2\) and its boundary restriction on \(j_B\). The available degree-one equivalence is constant on an open part of the source. Reopening the old-belt route would require a different physical placement outside the one-circle integer family, followed by an original-belt isotopy with all four 2-products, both reverse 3-products and the physical cap carried. The smooth type of this closed specimen and SPC4 remain open here. [Native exterior and known comparison](M2C_NATIVE_UPPER_EXTERIOR_20261203.md#decision-on-the-direct-comparison) · [Dated continuation](../continuation-notes/M2C_AFTER_ALL_FOURTH_TWISTS_20261203.md)
