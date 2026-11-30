# 01 — The published record and the obstruction window

Date: 30 November 2026. Prepared for Edward B. Baker III by Claude Fable 5.2 (`claude-fable-5-2`, effort max, Cowork session). Task ID prefix `SP4-ESD-CL`. Inputs as in note 02.

Reading level. Every source below was read in full text in this session (arXiv PDF through the in-app browser), except where marked. Statements are **imports**: they are quoted in the form needed here and have not been replayed in Lean. Source receipt: `references/claude/SOURCE_NOTES_FRIENDS_AND_ADJUNCTION_20261130.md`.

## 1. The strategy and the four candidates

Manolescu–Piccirillo: if S³₀(K) ≅ S³₀(K′), K is slice and K′ is not, then gluing the slice disk exterior of K to the trace of K′ gives a homotopy 4-sphere in which K′ is slice, hence an exotic one. Dunfield–Gong (arXiv:2512.21825v1, Theorem 5.14 and Table 11) list the surviving instances among prime knots with at most 19 crossings: `16n68278` (r = +1), `17nh_0010647` (two friends, r = −1), `18nh_00098198` (r = −1), each with a friend that is not slice only by the Dunfield–Lipshitz–Schütz invariant s̃_c, and `18nh_00000601`, whose friend is ribbon and whose sphere Oliveira-Smith showed standard (so that knot is slice).

## 2. What the sources establish

**Dunfield–Gong.** Friends are found by drilling closed geodesics of length at most 3 that generate H₁ of the 0-surgery (method of Dunfield–Obeidin–Rudd §9.3). At least one friend for 546,717 knots; friend diagrams average 225.7 crossings; slice status decided for 78,507 friends (82% ribbon, 18% not slice). 36 exceptional knots; 28 resolved, of which 25 are shown not slice through Theorem 5.9; 8 remain, among them the knots above. Theorem 5.8 (from Manolescu–Piccirillo): for a super-special RBG link, r even gives homeomorphic traces and r = 0 diffeomorphic traces. Theorem 5.9 (from Nakamura and Ren): for a super-special link, s_F(K_G) ≠ 0 for some field F implies that neither knot is slice. They remark that raising the length cutoff to 4 or 5 is feasible. Invariants were computed with KnotJob (s over ℚ, F₂, F₃; Sq¹ refinements; s̃_c; sl₃ for 15,355 knots; Sq² for about 2700).

**Manolescu–Piccirillo (arXiv:2102.04391).** Theorem 3.7: the 0-surgery homeomorphism of an RBG link extends to a homeomorphism of traces if and only if the link is even. Definition 3.12 and Theorem 3.13: property U implies a trace diffeomorphism. Lemma 4.2: a special RBG link is even exactly when r is. Lemma 4.3: R unknotted and r = 0 implies property U.

**Nakamura (arXiv:2203.14270).** "k-slice in W" means bounding a disk D in W minus a ball with k = −[D]². Lemma 3.1 and Corollary 3.2: if (R, r) is slice in W then the two traces become diffeomorphic after connected sum with W (respectively −W). Lemma 3.5: for a general 0-surgery homeomorphism φ with (m, k) = φ⁻¹(μ_{K′}, 0), if (m, k) is slice in W and K is H-slice in X, then K′ is H-slice in X # −W. Lemma 3.11: if (R, r+1) is slice in W then both knots are (−1)-slice in W # CP². Theorem 3.13 collects the consequences; with Ren's later inequality it gives: K slice implies s(K′) = 0 whenever R is biprojectively H-slice, or r lies outside [PF₋(R), PF₊(R)]. Not covered: R not biprojectively H-slice with PF₋(R) ≤ r ≤ PF₊(R); his examples are L_i[J] with τ(J) ≥ 1.

**Ren (arXiv:2502.20728; Pacific J. Math. 2026).** For a cobordism Σ in k(−CP²) from L₀ to L₁: s(L₁) ≤ s(L₀) − χ(Σ) − [Σ]² − |[Σ]|. This holds for s_F over every field (his earlier Corollary 1.4) and for the even Sq¹-refined invariant (Theorem 1). It *fails* for the odd Sq¹ refinement, for one of Schütz's odd Sq² refinements and for the even Sq² refinement: Manolescu's example is a disk for 9₄₂ in the class of a line meeting CP¹ in three points, and the torus link T(3,3) with orientation (2,1) violates one of the three properties the proof needs. The properties that survive are stated for T(n,n) with orientation (p,p).

**Dunfield–Lipshitz–Schütz (arXiv:2312.09114v3).** Proposition 6.28: s̃_c dominates s_{F₂} and the Bockstein-type refinements s^β, s^{β_n}. KnotJob's names: "BLS-odd" is s^{β₁₅}, "Sq¹-sum" is s^β, "complete LS-Inv" is s̃_c. §7: 890 of 17,991 knots of unknown status are obstructed; from the Dunfield–Gong data, a pair (K with 17 crossings, K′ with 40) has s^β(K′) ≠ 0 while s over F₂, F₃, ℚ, the integral s, and both Sq¹ refinements vanish; analogous pairs for s^{β₁₅} have K′ with 50 crossings.

**Kegel–Spreer (arXiv:2603.22438v2).** Friends by drilling edges of one-vertex triangulations of the 0-surgery (Algorithm 1); friends for at least 1867 of the 2977 knots with at most 12 crossings. §6.4: from the Conway knot and three Dunfield–Gong knots, 13 friends, 5196 concordant diagrams, 1950 knots, 201 friend exteriors, 184 diagrams with 79 to 1620 crossings, 30,000 bands each, a second round with 78 diagrams: no ribbon disk. No s-invariants of the additional friends are reported.

**Niedbala Giraudin (Hexagon preprint 2611.00989v1, 24 November 2026; marked as primarily AI-generated; no third-party verification).** For the 45-crossing second friend of `17nh_0010647`, KnotJob output s_ℚ = s_{F₂} = 0, even Sq¹ refinement (2, 2, 0, 0), odd Sq¹ refinement (0, 0). Its Proposition 2.5 (super-special, K_B slice implies the even Sq¹ refinements of K_G are squeezed to 0) follows from Nakamura's Corollary 3.2 and Lemma 3.11 with Ren's Theorem 1; I checked that deduction. If the KnotJob value stands, `17nh_0010647` is not slice. Status here: *unreplayed certificate*. This session replayed only s over F₂ and F₃ for that friend (both 0, note 03) and confirmed that the preprint's 17-crossing PD code is the Dunfield–Gong knot (note 02 §6). The value does not conflict with Dunfield–Lipshitz–Schütz §7.2, which concerns the 40-crossing first friend.

## 3. The obstruction window

Combining §2 with notes 02 and 04, for a slice knot K and a friend K″ with dual framed knot (m, k):

| dual data | traces | sphere Σ | what can still obstruct K″ |
|---|---|---|---|
| m unknotted, k = 0 | diffeomorphic | standard | nothing: K″ is slice |
| m, J unknotted, k = ±1 | — | Σ # (±CP²) standard | only invariants with no H-slice inequality in ±CP²; s_F, τ and the even Sq¹ refinement vanish |
| m, J unknotted, k even ≠ 0 | homeomorphic | Σ # N_k ≅ N_k | as above |
| m knotted, (m, k) slice in a definite manifold | — | dissolves on one side (Nakamura) | s_F constrained in sign only on one side |
| m knotted, in Nakamura's open range | — | no dissolution known | s_F itself is not excluded |

All four Dunfield–Gong candidates sit in the second row. The computations of note 02 put 18 of 19 friends of the three open candidates in rows one to three.

## 4. Corrections to my review and brainstorm of 29 November

1. I wrote that Nakamura's method reaches only r = ±1 for an unknotted red component. That is wrong: for R unknotted it covers every r (Theorem 3.13 as used in Dunfield–Gong's Theorem 5.9). Even-r super-special links are therefore not an escape route for s_F.
2. Idea E10 ("prove an adjunction inequality for the refined invariant that detects K′") cannot work as stated: Ren shows the inequality is false for the odd Sq¹ and both Sq² refinements. What remains conceivable is a *null-homologous* (H-slice) inequality in one projective plane, and then the sign of the refined invariant on K′ matters (note 04 §1, brainstorm note).
3. I treated "K not slice" as closing a candidate. By Remark 2.1 of note 02 the candidate is the 3-manifold: any slice friend would do.
