# E87 · Independent reconstruction of the signed one-belt transfer

29 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Root lead, not the E85 producer; selected lead retained, actual serving variant and effort unavailable. Checkout `11a908aed71c`; [canonical allocation](../research-progress/handoffs/CROSSWALK_OUTER_GENUS_E84_E87_20261129.md), [original freeze](../research-progress/handoffs/REQUEST_E80_E83_OUTER_AND_GENUS_20261129.md), and [auxiliary quotient addendum](../research-progress/handoffs/REQUEST_E81_AUXILIARY_QUOTIENT_COUNTS_20261129.md). The derivation below was reconstructed from ESD E53/E56/E67/E69/E70 before reading E85. Final comparison with E85 is recorded at the end.

**Shared hypotheses.** The original outward-oriented minus sphere, reflected north coordinate ball of radius 1/16, both original ordered sphere-oriented belts and their actual cap framings are fixed. The boundary knot is the positive-positive K=D_+(T_{2,3},2)#D_+(T_{2,3},2). In the genus-one native double branched cover V, the inherited signed character theorem gives finite odd T=H1(V;Z), r=dim_F3(T/3T)>=3, and the image of precisely one of the two separately marked boundary summands is <d> of order three. The other summand maps to zero. Those are hypotheses imported from the replayed ESD argument, not a new verification of its character-signature theorem. Which boundary axis survives is independent of which native belt is inverted. [ESD E53](../../../09_embedded_surface_disproof/notes/E53_NATIVE_CHARACTER.md) · [ESD E56](../../../09_embedded_surface_disproof/reviews/E56_NATIVE_COMPRESSION_REPLAY.md)

Invert one belt with exactly two opposite transverse intersections. The other belt stays capped with no restriction on its intersection count. Removing two branch disks and inserting the genuine product annulus raises the genus from one to two. The cover of the common seam is S1xS2; the original cap kills its longitude lambda, while the inverse S1xD3 preserves it. Projection to the primitive surviving ambient generator splits H1 of the inverse branched filling as T direct-sum Z lambda, with the entire marked boundary image in T. The deck involution is negative on T and fixes lambda. This uses the actual sleeve maps and product longitude, rather than merely an abstract surgery word. [ESD E67](../../../09_embedded_surface_disproof/notes/E67_TWO_BELT_EXTERIOR.md) · [ESD E69](../../../09_embedded_surface_disproof/notes/E69_ONE_BELT_CRITICAL_POINTS.md)

For an even auxiliary loop in the specified ambient free-homotopy class with carried framing and the same marked ordinary-ball recognition, its two lifted classes are (b,s lambda) and (-b,s lambda), s=+/-1. The quotient is

\[
 (T\oplus\mathbb Z\lambda)/\langle(b,s\lambda),(-b,s\lambda)\rangle
 \cong T/\langle2b\rangle=T/\langle b\rangle=:\bar T. \tag{1}
\]

The final equality uses odd order of T. The original boundary map is followed by this quotient. In particular **even monodromy and primitive projection do not by themselves preserve T**. Nor does primitive abelianization alone supply the marked ordinary-ball identification. For the normalized auxiliary loop, the lifted commutator changes b to (1-2n)b; choose 2n=1 modulo exp(T) to obtain b=0 without changing its ambient class. This recovers the stronger normalized conclusion.

Tensoring (1) with F3 gives the exact rank formulas

\[
 \bar r=r-\mathbf1_{b\notin3T}\ge2,
 \qquad\bar\epsilon=\mathbf1_{d\notin3T+\langle b\rangle}\in\{0,1\}.
\]

The integral boundary image is zero precisely when d lies in <b>; vanishing modulo three is a weaker condition. For the ordinary genus-two branched filling Z, chi(Z)=2-chi(surface)=5. Its connected pair sequence and duality give b3(Z;F3)=rbar-epsbar, and Euler characteristic gives b2=4+2rbar-epsbar. Thus its absolute Betti vector is (1,rbar,4+2rbar-epsbar,rbar-epsbar,0).

For every radial Morse realization of this transferred pair, two initial sheet balls and the lifted branch handles give absolute handle counts (2,m0,m1,m2,0). Connectivity requires one of the m0 one-handles to connect these balls. Therefore

\[
 (m_0,m_1,m_2)\ge
 (\bar r+1,4+2\bar r-\bar\epsilon,\bar r-\bar\epsilon). \tag{2}
\]

The saddle bound also follows from m0-m1+m2=-3 and the other two inequalities. At a smooth branch point the local normal map z maps to z²; the nonzero normal differential of the radial function pulls back to a quadratic form with one negative direction, giving the branch-index shift by one. If the center lies on the branch, start from the single covered disk ball and omit that one branch minimum; the same connectivity inequality results. I inspected Owens–Strle's 18 November 2022 text, Section 7, Theorem 7.1 (pp. 22–23) and Section 7.2 (pp. 26–27): the hypotheses are a smooth proper codimension-two branch submanifold in an ordinary ball with radial Morse data, and the lifted handle has index k+1 and its carried framing. The unbranched two starting balls are explicitly retained there. [Primary text](https://www.maths.gla.ac.uk/~bowens/papers/GLslice.pdf#page=22)

For a normalized auxiliary loop (2) gives at least (4,9,2), or (4,10,3) if the marked boundary image vanishes modulo three. For **every** auxiliary loop in the specified even geometric class it gives at least (3,7,1), or (3,8,2) if that quotient boundary image vanishes modulo three. The elementary rank loss is sharp as algebra: T=(Z/3)^3 permits killing one generator, whether it is d or independent of d. This is not a realization of either algebraic control by a native surface.

The actual collar push-in of the two Seifert surfaces has a branched cover with one 0-handle and four 2-handles, hence H1=0, and movie (1,4,0). It fails (1)–(2) even for an unnormalized auxiliary loop, so it cannot possess all the required geometric reverse data in this marked model. Interior point-local two-knot sums can add first homology in closed summands but leave the boundary map zero; they cannot be normalized forward outputs. If their support is disjoint from the reverse surgery regions, removing those local additions commutes with the reverse moves and would give a reverse of the excluded bare push-in. If their support enters those regions, that commutation is not established; no broader exclusion is claimed merely from the zero boundary map.

The reverse still needs an oriented placement preserving the original signed collar, avoidance of the auxiliary belt, exactly one clean annulus in the original inverse tube with connected surface exterior, and the original retained cap and framing. Recovering the normalized homology further needs the zero torsion coordinate of the auxiliary lifts. Numerical ranks, a minimum-genus ordinary surface or a free-group null word do not construct these embedded data. [ESD reverse-ready hypotheses](../../../09_embedded_surface_disproof/notes/E69_ONE_BELT_CRITICAL_POINTS.md#reverse-construction-in-the-marked-ball)

The inherited comparison remains 1<=g_W(K)<=2 and g4(K)=2. Genus one would be a strict signed saving; none is constructed here. The two opposite prism framings and all pole data are unaffected by this independent comparison. This is a non-author proof reconstruction at the listed premises, not a Lean establishment or independent specialist review.

## Parity challenge after the initial comparison

The subsequent [DEC receipt](../research-progress/handoffs/FROM_DEC_ROUTING_AND_PARITY_20261129.md) identifies a missing premise in the attempted passage from arbitrary geometric reverse placement to the even-native-loop quotient. Auxiliary-belt clearance fixes the ordinary branching character on the auxiliary longitude; the native cap fixes a possibly different character on the original seam. The broad bare-push-in and support-disjoint local-replacement reverse exclusions above are therefore **suspended without an explicit character-compatibility condition**. The forward normalized theorem and quotient/count formula for loops even in the native character remain intact. [Frozen correction and separate replay](../research-progress/handoffs/REQUEST_E88_E89_REVERSE_PARITY_20261129.md). The following paragraph records the earlier comparison, not a resolution of this new challenge.

## Comparison with the producer

Compared the frozen [E85 derivation](../notes/E85_SIGNED_ONE_BELT_INTAKE.md) and [return](../research-progress/handoffs/RETURN_E85_20261129.md) after completing the reconstruction above. The signed seam maps, odd torsion quotient, normalized and general movie bounds, original collar control and point-local support distinction agree. No mathematical discrepancy remains at this scope. The exact retained-belt count in E68 is correctly restricted to its two-belt subcase; E85's one-belt argument does not import it. The full ESD signed character theorem and standard-ball recognition at the specified ambient class are shared inputs. **Verdict: replayed conditional comparison**, with the new general auxiliary quotient/count consequence and the explicit geometric reverse gap. No strict saving or smooth recognition is established.

## Inspected input identities

| Repository path | SHA-256 |
| --- | --- |
| `papers/investigations-2/08_last_circle_proof/01_named_spheres_and_variants/notes/E85_SIGNED_ONE_BELT_INTAKE.md` | `40db610e0dab54a328365c94322be36e51ec5e743709294f698f11573a81d591` |
| `papers/investigations-2/08_last_circle_proof/01_named_spheres_and_variants/research-progress/handoffs/RETURN_E85_20261129.md` | `e7681289a782d02dfbe83df4cb5214ed4e022145c8fedd9564f32dcdf90e1f23` |
| `papers/investigations-2/09_embedded_surface_disproof/notes/E53_NATIVE_CHARACTER.md` | `8351037c3524a15b26caacdc02460b16dd8874ecc600c61c9691932b7d4f60ce` |
| `papers/investigations-2/09_embedded_surface_disproof/reviews/E56_NATIVE_COMPRESSION_REPLAY.md` | `d3943a5f807e04de732bba0d0e19f0c157d02004373af5ebfbc37a9436018dcb` |
| `papers/investigations-2/09_embedded_surface_disproof/notes/E67_TWO_BELT_EXTERIOR.md` | `ec133e5aac77e88fda09d4d3cf276ca0d1ac8949bbef81195d9e60387b5c0b50` |
| `papers/investigations-2/09_embedded_surface_disproof/notes/E69_ONE_BELT_CRITICAL_POINTS.md` | `89fe3624635a8817094f332994455671c356f39cbf06fa8a2bfb278a17772c3e` |
| `papers/investigations-2/09_embedded_surface_disproof/reviews/E70_MOVIE_REPLAY.md` | `e232dc6497941e58b4abc52e0a0592b8c952ae3f46dcc7c69029a4dcc2061c97` |
| `papers/investigations-2/07_counterexample_tests/notes/ONE_BELT_TRANSFER.md` | `46bf46d6b09a223cafd13f0b5b1cf651e5766f1431c33d6279b842bd7fe62e1c` |
