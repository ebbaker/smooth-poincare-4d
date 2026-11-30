# E93 · Independent annulus-cover reconstruction

29 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Root lead, not the E91 producer; selected lead retained, actual serving variant and effort unavailable. Baseline `85c17134fcae03c981d31955dcdd28e75a893079`. Reconstructed from the [frozen E91/E93 model](../research-progress/handoffs/REQUEST_E90_E93_TRANSMISSION_AND_ANNULUS_20261129.md) before reading E91's note; the producer's interim scope message was available after this local-cover derivation. The original ordinary genus-two source and ESD's signed rank theorem are shared premises. The completed comparison with the frozen producer is recorded separately below. No Lean establishment.

## Local geometry and the measurable longitude

Use the original positive-positive K=D#D in the prescribed outward reflected S3, and its ordinary genus-two Seifert push-in G0. Choose a two-sided nonseparating interior curve and its annulus. Its oriented smooth normal product neighborhood is N=S1×B3, with branch annulus S1×I for a trivial proper arc I⊂B3. Keep the original end germs near ∂B3. Replacing I by a properly embedded knotted arc J° with those same germs replaces one annulus by another inside the same N; it gives a smooth embedded oriented genus-two surface in the same B4 and fixes the signed outer collar pointwise. No ambient cap is removed or reframed by this operation.

There is a direct even chart for G0. Arrange its inward radial push-in height to have maximum h on a strip about the chosen curve. A sufficiently small parallel longitude lying deeper than that strip lies strictly inside the minimum-radius sphere meeting G0. It bounds a two-chain in the deeper ball, disjoint from G0, so its meridian character is zero. In normal coordinates (x,y,z) with I the x-axis, precomposing the chart by (t,x,y+iz)↦(t,x,exp(2πikt)(y+iz)) fixes I and both endpoint traces. On the twice-punctured boundary sphere the pushed longitude changes by k meridians, so its character becomes k mod 2. The two local operations use explicitly different normal product charts, while the original outer signed chart and both native framings remain fixed.

Write σ for this local annulus-longitude bit. It is not the original inverse-seam bit alpha(ell). The latter is defined only after specifying an actual placement in the marked ordinary comparison ball with its inverse tube and auxiliary cap.

## Branched pieces and the integral Mayer–Vietoris map

Let M_J be the double cover of B3 branched along J°. Capping the removed trivial-arc ball identifies M_J with Sigma2(S3,J) minus an open ball; its boundary is S2. The deck map τ fixes both lifted endpoints on that boundary. The new tube cover is the mapping torus of τ^σ on M_J. In particular it is S1×M_J when σ=0. The covered seam is the analogous mapping torus of τ^σ on S2. The old trivial-arc tube cover has simply connected B3 fiber, and both its seam and tube H1 are Z, with the inclusion an isomorphism on the positive time generator. These mapping tori describe the covering map as well as the underlying spaces; the odd off-branch longitude has no closed one-turn lift.

Let X be the cover of the unchanged exterior B4\int N, branched along G0\int N. This exterior cover is connected since a branch meridian occurs in the connected remaining surface. The original cover Z0 has H1(Z0;Z)=0: a connected disk-and-four-band Seifert push-in gives a double cover with one zero-handle and four two-handles. This is the exact smooth push-in case of [Akbulut–Kirby, §2, pp. 113–114](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/akbukirb.pdf#page=3), checked in the primary source during this replay. It imports no recognition theorem for a native puncture.

For Z0=X∪Ñ0, the connected seam has H1=Z and its component in H1(Ñ0)=Z is an isomorphism. The map on H0 is injective. Thus the Mayer–Vietoris quotient is naturally H1(X), implying H1(X)=0. For the replacement, the mapping-torus sequence and a fixed endpoint section give
\[
 H_1(\widetilde N_J;\mathbb Z)
 =\mathbb Z\lambda\oplus H_1(M_J;\mathbb Z)/(\tau_*^\sigma-1)H_1(M_J;\mathbb Z).
\]
The seam generator is represented by the same fixed endpoint section. Its image is exactly (lambda,0). Hence the glued new cover has
\[
 H_1(Z_J^\sigma;\mathbb Z)
 \cong H_1(M_J;\mathbb Z)/(\tau_*^\sigma-1)H_1(M_J;\mathbb Z). \tag{1}
\]
The actual marked outer boundary lies in X, whose H1 is zero. Therefore its integral map into (1) is zero; this conclusion does not identify a selected native order-three axis with anything in the new cover.

For J the connected sum of two right-handed trefoils, use one Seifert block V=[[-1,1],[0,-1]], up to the simultaneous sign convention. Its symmetrization has diagonal entries −2 and off-diagonal entries 1, with Smith form diag(1,3). The two-block direct sum gives H1(M_J)=(Z/3)^2. The precise block and its positive-positive connected-sum case are checked in the primary [Kegel et al., proof of Proposition 4.1, p. 9, a=b=0](https://journals.sns.it/index.php/annaliscienze/article/download/6475/1873/3091#page=9); no classification theorem about other trefoil plumbings is imported. In the cut-double presentation the deck map interchanges the two copies of the cut Seifert exterior. In their linking-coordinate groups the relations are the image vectors (Vx,−V^T x) and (V^T x,−Vx). Their difference is ((V−V^T)x,(V−V^T)x), which generates the diagonal subgroup because V−V^T is unimodular. Taking the difference of the two exterior coordinates identifies the quotient by that diagonal with one copy of the lattice, and the remaining image is (V+V^T)x. Swapping the exterior coordinates negates that difference, so the deck action on H1 is −1. This also follows by transfer: the invariant part after inverting 2 equals H1(S3)=0, and the odd group has no 2-torsion. Thus (1) is (Z/3)^2 in the even case and zero in the odd case, since multiplication by two is invertible. The sign convention on V does not affect these integral groups or the deck conclusion.

## Movie bounds and the unresolved reverse geometry

The common signed boundary cover is a rational homology sphere. For any ordinary genus-two pair, let h=b1(Z;F3) and epsilon be the rank of its actual boundary map. Duality and the pair sequence give b3=h−epsilon; the branch Euler characteristic is 5 and hence b2=4+2h−epsilon. Here epsilon=0. The even output has Betti vector (1,2,8,2,0) and radial Morse necessities (m0,m1,m2)≥(3,8,2). The odd output has (1,0,4,0,0) and necessities (1,4,0). These are lower bounds, not constructed movies. The smooth branch-handle correspondence and radial-center cases are the inherited [E70 replay](../../../09_embedded_surface_disproof/reviews/E70_MOVIE_REPLAY.md).

The [E74 rotated-cap comparison](../../../09_embedded_surface_disproof/reviews/E74_TWISTED_CAP_REPLAY.md) requires ordinary h≥2 for every actual reverse-ready placement, in either original seam sector, under its stated clean-annulus, connected-exterior, auxiliary-belt clearance and signed collar hypotheses. Consequently the odd local annulus output cannot furnish such a placement. The even output passes this one numerical gate. If it did admit a reverse placement, its ordinary group would equal the actual sector quotient T_s/<b_s>. Since its h is exactly two, r_s≥3 forces r_s=3 and b_s not in 3T_s. Since its marked integral map is zero, the order-three image d_s must lie in <b_s>. These are necessary conditions; a primitive b_s can have an order-three multiple d_s, so they do not alone contradict the native theorem.

If the entire annulus replacement neighborhood misses both actual reverse-surgery regions, restoring the old annulus preserves auxiliary clearance and the clean original annulus. The exterior remains connected: cutting along either replacement annulus has the same abstract attachment pattern, and the other surgery annulus is disjoint. It would therefore give the forbidden bare G0 reverse placement. This excludes that support-disjoint situation in both local parity choices without identifying alpha(ell) with σ. An overlapping support needs its actual chart and intersection data; overlap is not a proof of viability. No original reverse placement, value of alpha(ell), or native genus-one surface has been constructed.

## Comparison with the frozen producer

The inspected [E91 construction](../notes/E91_ANNULUS_KNOTTING.md) agrees with this reconstruction. Its explicit plateau chart makes the unturned annulus bit zero and a full normal turn changes that bit by one meridian. Its fixed endpoint section confirms the integral seam generator has zero torsion coordinate; eliminating the old tube before using H1(Z0)=0 agrees. The zero outer map, two trefoil blocks, deck coinvariants, both ordinary Betti vectors and radial necessities agree. The producer also keeps the knotted local arc distinct from the clean trivial arc required at an original inverse tube. The rank/axis and support-disjoint restrictions have the same scope. No discrepancy remains. The even surface is an actual ordinary signed genus-two example passing the numerical rank gate, not a constructed native reverse.

## Inspected identities

- `notes/E91_ANNULUS_KNOTTING.md` SHA-256 `0b86c2b050bf4be1867aee9468a35978a285ecf0a4ee75d54b2b246ec0fcd75a`
- `research-progress/handoffs/RETURN_E91_20261129.md` SHA-256 `d4eebbb2a78e2bd116a992eaf99ae934c048a93db6273fffb4a008b4bcd5d95a`
- `research-progress/handoffs/REQUEST_E90_E93_TRANSMISSION_AND_ANNULUS_20261129.md` SHA-256 `3bc9a1dc4e2e2bee2516696bd47a480e7ab638e1f32e2d06d23f9ae13f181721`
- `reviews/E89_REVERSE_CHARACTER_REPLAY.md` SHA-256 `b99190ef45e7041a144e2716bb83872d1f7e6cf65525a1d9a2781543f475aa86`
