# 02 — Friends beyond the published cutoff: dual framed knots and trace criteria

Date: 30 November 2026. Prepared for Edward B. Baker III by Claude Fable 5.2 (`claude-fable-5-2`, effort max, Cowork session), with Opus helpers at max effort for packets E01–E03. Task ID prefix `SP4-ESD-CL`.

Inputs: repository HEAD `75adc0e`; investigation 09 manuscript `a8fcb7df29dc2a86`, overview `8900999c69742e1c`, plan `8cacfeabdc35b851` (SHA-256 prefixes). Scripts and data: `numerics/claude/esd_friends/`.

Labels used below: **import** (published statement, with the reading level stated in note 01), **project theorem (working)** (proved here, not yet replayed in Lean), **certificate** (machine-checkable object on disk), **validated computation**, **heuristic**.

## 1. Summary

1. Every knot with the same 0-surgery as a Dunfield–Gong candidate is itself a candidate: if *any* of them is slice, the non-slice friend gives an exotic 4-sphere (§2). The published searches drilled geodesics of length at most 3 (Dunfield–Gong) or edges of small triangulations (Kegel–Spreer). Drilling all geodesics of length at most 5 gives 7, 6 and 6 friends for `16n68278`, `18nh_00098198` and `17nh_0010647`; 15 of the 19 are not in the published tables (§6).
2. Each friend comes with a *dual framed knot* (m, k) in the complement of K. Three elementary statements, proved in §3–§4, sort the friends:
   - k = 0 and m unknotted: the 0-traces are diffeomorphic, so K is slice if and only if the friend is (Proposition B).
   - m unknotted, any k: X₀(K) # |k|·(∓CP²) ≅ X₀(K″) # R with R a homotopy |k|·(∓CP²), and if K is slice then K″ bounds a null-homologous disk in a punctured #|k|(±CP²) (Proposition C and its corollary). When the second dual curve J is also unknotted (automatic for |k| ≤ 4), the published adjunction inequalities then give: K slice implies s_F(K″) = 0 and τ(K″) = 0.
   - Hence a Rasmussen-type invariant can only certify an exotic sphere through a friend whose dual knot is knotted. On a friend with unknotted duals a nonzero value proves instead that K is not slice.
3. `18nh_00098198` and `17nh_0010647` each have a friend with (m, k) = (unknot, 0): a knot with the same 0-trace. A ribbon disk for either trace friend would make the Dunfield–Gong knot slice; any slice obstruction on it would make the Dunfield–Gong knot non-slice. Both friends have τ = ν = ε = 0; their Rasmussen invariants could not be computed here (72 and 87 crossings, girth 16).
4. 18 of the 19 friends have unknotted dual. The exception (a friend of `18nh_00098198` at length 4.10) has trefoil duals with k = −6.
5. In a pilot on 16 ribbon knots with at most 10 crossings (note 05), every friend from a geodesic shorter than 3.5 has unknotted duals, so none of them can carry a nonzero s. Seven friends occur only with knotted duals; one of them (a friend of 10₈₇, dual the left-handed trefoil with k = −3) has its geodesic lift in the gap where no theorem constrains s. Its diagram was too large to compute here.

## 2. Setting; every friend is a candidate

Let K ⊂ S³ be a knot, Z = S³₀(K), and K* ⊂ Z the core of the surgery solid torus. A *friend through g* is a knot K″ ⊂ S³ together with a knot g ⊂ Z and an orientation-preserving identification Z ∖ N(g) ≅ E(K″). Then S³₀(K″) ≅ Z (the 0-framing of K″ is forced by H₁(Z) = ℤ).

**Remark 2.1 (transitivity).** All friends of K share Z. So if K′ is a friend that is not slice, and K″ is *any* friend that is slice, then (K″, K′) is a Manolescu–Piccirillo pair and the associated homotopy 4-sphere is exotic. The question attached to a Dunfield–Gong candidate is therefore a question about Z: *does some knot with 0-surgery Z bound a disk?* Showing that K itself is not slice does not close it; under SPC4 all friends of a slice knot are slice, so "no friend of Z is slice" is what SPC4 predicts for these four manifolds.

**Definition 2.2 (lift, framing).** A *lift* of g is a knot m ⊂ S³ ∖ K that is isotopic to g in Z. Let α ⊂ ∂N(m) be the slope with (Z ∖ N(g)) ∪_α (S¹×D²) ≅ S³; it is unique (Gordon–Luecke; K″ is nontrivial when K is, by Gabai's Property R) and meets μ_m once, so α = λ_m + k·μ_m with λ_m the Seifert longitude of m in S³. The pair (m, k) is a *dual framed knot* of the friend. Two lifts differ by band sums with the 0-framed longitude of K; such a slide changes k by ±2·lk(m, K) = ±2, and can change the knot type of m. So k mod 2 depends only on g. When Z is hyperbolic and g is a closed geodesic other than K*, the *geodesic lift* is g itself in Z ∖ K* = S³ ∖ K; this is the lift computed in §6.

Symmetrically, J := K* viewed in E(K″) ⊂ S³ is a knot in the complement of K″; it is the dual curve on the other side, and S³ ∖ (K ∪ m) ≅ S³ ∖ (K″ ∪ J).

**Lemma A (bookkeeping).** lk(K, m) = ±1. In E(K″) the curve μ_m is null-homologous, so the Seifert longitude of K″ is μ_m and its meridian is α. In the surgery diagram (K with coefficient 0, m with coefficient k) of S³, the knot K″ is the curve μ_m, and its Seifert framing is the 0-framing of μ_m in the diagram.

*Proof.* H₁(S³ ∖ (K ∪ m)) = ℤμ_K ⊕ ℤμ_m and λ_K = lk(K, m)·μ_m. Filling K along λ_K gives H₁(E(K″)) = ℤ² / ⟨lk·μ_m⟩, which must be ℤ, so lk = ±1 and μ_m = 0 there. K″ is the core of the α-filling, which is isotopic to any curve on ∂N(m) meeting α once, in particular to μ_m; the framing of the core determined by its Seifert longitude μ_m becomes the torus framing of that curve, and two parallel meridians of m have linking number 0. ∎

## 3. The case k = 0: equal traces

**Proposition B (project theorem, working).** If g has a lift m that is unknotted in S³ with k = 0, then X₀(K) ≅ X₀(K″) by an orientation-preserving diffeomorphism. In particular K is slice if and only if K″ is slice.

*Proof.* Write X = X₀(K) = B⁴ ∪ h_K. The curve m lies in S³ ∖ N(K) ⊂ ∂X. Push a spanning disk of m into the interior of B⁴; this gives a properly embedded disk Δ ⊂ X, disjoint from h_K, inducing the Seifert framing on m. Let W = X ∖ int N(Δ). Then ∂W is the result of surgery on ∂X = Z along g with slope λ_m = α, so ∂W ≅ S³, and X = W ∪ N(Δ), where N(Δ) is a 2-handle attached to W along the core of the surgery solid torus, which is K″ by definition. Its framing is 0, because the result has boundary Z with H₁ = ℤ. Orientations agree: ∂W contains Z ∖ N(g) with the orientation of Z = ∂X.

It remains to see W ≅ B⁴. The complement of the trivial disk Δ in B⁴ is S¹×B³, so W = S¹×B³ ∪ h_K, with attaching circle K ⊂ S¹×S² admitting a surgery to S³ = ∂W. By Gabai's Property R theorem, a knot in S¹×S² with an S³ surgery is isotopic to S¹×{pt}. So h_K cancels the 1-handle and W ≅ B⁴. Hence X ≅ B⁴ ∪ h(K″, 0) = X₀(K″). ∎

In RBG language this is Manolescu–Piccirillo's Lemma 4.3 (R unknotted and r = 0 gives property U); the proof above does not use RBG links. The consequence used in this investigation:

**Corollary B′.** Let K be one of the Dunfield–Gong candidates, K′ its non-slice friend, and K″ a friend with an unknotted lift of framing 0. If K″ is ribbon, then K is slice and the sphere of the pair (K, K′) is exotic. If any slice obstruction (not only one with an adjunction inequality) is nonzero on K″, then K is not slice.

## 4. Unknotted lifts with k ≠ 0: definite stabilization

**Proposition C (project theorem, working).** Let m be an unknotted lift with framing k ≥ 0. Then

X₀(K) # k·(−CP²) ≅ X₀(K″) # R,

where R is a closed, simply connected smooth 4-manifold with intersection form k⟨−1⟩ (so R is homeomorphic to k·(−CP²); for k = 0, R ≅ S⁴ by Proposition B). For k ≤ 0 the same holds with |k|·CP² and form |k|⟨+1⟩.

*Proof.* Let X′ = X₀(K) # k(−CP²) = (B⁴ # k(−CP²)) ∪ h_K, with exceptional spheres E₁, …, E_k of square −1. Tube the pushed-in spanning disk of m to E₁, …, E_k to get a properly embedded disk Δ_k, disjoint from h_K, with ∂Δ_k = m. The framing that a properly embedded disk induces on its boundary is minus its relative self-intersection number (measured against the Seifert framing); here that is −(−k) = k. Put W_k = X′ ∖ int N(Δ_k). As in Proposition B, ∂W_k = Z_α(g) ≅ S³ and X′ = W_k ∪ h(K″, 0). Let R = W_k ∪ B⁴. Then X′ ≅ R # X₀(K″).

π₁(W_k) = 1: for k ≥ 1 the meridian of Δ_k bounds a punctured parallel copy of E₁; for k = 0 see Proposition B. b₂(R) = (1 + k) − 1 = k, and ⟨0⟩ ⊕ k⟨−1⟩ ≅ ⟨0⟩ ⊕ Q_R gives Q_R ≅ k⟨−1⟩ after dividing by the radical. For k ≤ 0 tube instead into |k| lines of square +1 in B⁴ # |k|CP². ∎

Convention: "K″ bounds a disk in V ∖ B⁴" always means K″ ⊂ ∂(V ∖ B⁴) = S³ with its boundary orientation.

**Corollary C′ (one-sided test; project theorem, working).** Let m be an unknotted lift with framing k and suppose K is slice. If k ≥ 0, then K″ bounds a null-homologous smooth disk in (#ᵏCP²) ∖ B⁴. If k ≤ 0, then K″ bounds a null-homologous smooth disk in (#^{|k|}(−CP²)) ∖ B⁴.

*Proof (k ≥ 0).* K slice gives X₀(K) ⊂ S⁴, so X′ ⊂ k(−CP²). X₀(K″) embeds in X₀(K″) # R ≅ X′ (do the connected sum in a collar of the boundary). So X₀(K″) = B₀ ∪ h embeds in V = k(−CP²). The core of h is a disk in V ∖ int B₀ bounded by K″ ⊂ ∂B₀; its class has square 0 in a definite form, so it is null-homologous. Seen from V ∖ int B₀ the boundary sphere has the opposite orientation, so this says that the mirror of K″ is H-slice in k(−CP²), that is, K″ is H-slice in kCP². ∎

Sign check: the right-handed trefoil becomes an unknot after changing one positive crossing, and so is H-slice in CP²; it has s = +2 and τ = +1.

**Corollary C″ (obstruction form).** Under the hypotheses of C′: if k ≥ 0 then s_F(K″) ≥ 0 for every field F, τ(K″) ≥ 0, and the even Sq¹-refined invariant of Ren is ≥ 0 in the form he states; if k ≤ 0 the reverse inequalities hold. *Imports:* Manolescu–Marengon–Sarkar–Willis and Ren for s_F (H-slice in #CP² gives s ≥ 0), Ozsváth–Szabó for τ, Ren (2026) for the even Sq¹ refinement. This is Nakamura's Lemma 3.5 specialised to an unknotted dual; the proof of C′ above is independent of his.

**Unconditional companion.** If moreover the other dual curve J is unknotted (see §5; automatic for |k| ≤ 4) then, whether or not K is slice, k ≤ −1 gives s_F(K″) ≥ 0 and k ≥ 1 gives s_F(K″) ≤ 0. For |k| = 1 this is direct (project theorem, working): blowing down J (framing k = −1) turns K″ into a knot with a +1 surgery to S³, hence into the unknot, so K″ is the image of an unknot under blowing down a +1-framed circle that it links once; it therefore bounds a disk in the class of a line in CP² ∖ B⁴, and Ren's adjunction inequality gives s_F(K″) ≥ 0; the same disk gives τ(K″) ≥ 0 by Ozsváth–Szabó. (For k = +1 all signs reverse.) Check of the direction: T(2,3) bounds a disk in the class 2e in (−CP²) ∖ B⁴ and s = 2 = −[Σ]² − |[Σ]|. For |k| ≥ 2 it is Nakamura's Lemma 3.11 with Ren's inequality (import).

Together: **for a friend with unknotted dual curves, K slice forces s_F(K″) = 0, and τ(K″) = 0 at least for |k| ≤ 1.** (For |k| ≥ 2 the conditional half for τ is Corollary C″; the unconditional half for τ was not checked here.) This is the content of Dunfield–Gong's Theorem 5.9 in the present language, and it is why their four remaining candidates rest on refined invariants that have no adjunction inequality.

**Remark on τ.** For knot Floer invariants more is true and none of the above is needed: if K is slice, every friend K″ is slice in a homotopy 4-ball, and τ, ν, ε are invariants of concordance in homology cobordisms, so they vanish on every friend. A nonzero τ on a friend therefore proves K not slice, but it can never certify an exotic sphere. The knot Floer columns below are tests of the first kind only.

**Knotted lifts.** The proofs of Proposition C and Corollary C′ use the unknottedness of m only to produce a disk for m with relative square −k in B⁴ # k(−CP²). They hold verbatim for a knotted lift m whenever m bounds a proper disk of relative square −k in B⁴ # V with V a definite sum of projective planes; the conclusion is then that K″ is H-slice in −V. For example a right-handed trefoil bounds a null-homologous disk in punctured CP² and a disk of square −4 in punctured −CP², so the hypothesis holds for k ≤ 0 (V positive definite) and for k ≥ 4 (V negative definite), and fails for k = 1, 2, 3 by the τ-adjunction inequality. For framings in such a gap, and more generally for the links left open by Nakamura's Theorem 3.13, no sign constraint on s_F(K″) is known.

## 5. Dictionary with RBG links (working)

For a special RBG link (B and G each a meridian of R, linking number zero, framings (r, 0, 0)) with K = K_B and K″ = K_G, the dual of G in the slam-dunk S³ is a lift m of the corresponding curve g, and:

- m is isotopic in S³ to R. (The exterior of m is S³_r(R) ∖ N(G); since G is a meridian of R it is isotopic in S³_r(R) to the core of the surgery solid torus, so E(m) ≅ E(R) preserving orientation, and Gordon–Luecke gives m ≅ R. The S³ slope corresponds to λ_R + rμ_R, which gives k = r. The referee packet E03 confirmed both statements with SnapPy for R ∈ {5_2, 6_2, 7_4, 8_20} and −4 ≤ r ≤ 5.) The same holds for J. So *special implies m ≅ J ≅ R*, and *super-special (R unknotted) implies both dual curves unknotted*.
- k = r in the conventions of §6. Checked numerically on the five links of Dunfield–Gong's Table 11: the computed dual framed knot is (unknot, r) in every case (validated computation, `table11.py`, `friends.py`).
- Conversely, if m is unknotted, then K lies in the lens space S³_k(m) = L(k, 1) and has an S³ surgery; J is unknotted exactly when K is isotopic there to a core. For |k| ≤ 4 this is automatic: a nontrivial knot has no lens space surgery of order at most 4 (Gabai for 0, Gordon–Luecke for 1, Kronheimer–Mrowka–Ozsváth–Szabó and Greene's bound otherwise). In that case the pair comes from a super-special RBG link and the imports stated for such links apply (Dunfield–Gong Theorems 5.8 and 5.9).

Computed check: for all 18 unknotted-m friends of §6 the curve J is also unknotted; for the one knotted case both m and J have the trefoil group ⟨a, b | a³b²⟩ (validated computation, `dual_J.py`).

## 6. Search and results

**Method.** `friends.py` follows Dunfield–Obeidin–Rudd §9.3 and Dunfield–Gong §5.1 with a longer cutoff. For Z = E(K)(0,1): list closed geodesics up to length 5.0 with their words (SnapPy `length_spectrum`), keep those generating H₁(Z), drill each (`drill_word`), and test the slopes (n, 1), |n| ≤ 12, on the new cusp for trivial fundamental group. For each hit the script records the isometry signature of the exterior with its S³ slope, the two-cusped manifold S³ ∖ (K ∪ m) with peripheral data, whether S³ ∖ m has infinite cyclic group, and k. Diagrams come from `exterior_to_link` with an orientation check against the exterior (`pipeline.py`). The two low-crossing knots were identified as the smaller-volume side of their Table 11 link by finding 18- and 17-crossing diagrams (`check_side.py`); the 17-crossing exterior is isometric to the one built from the PD code in the ancillary files of Niedbala Giraudin's preprint.

**Scope.** 1251, 1217 and 1208 geodesics; 312, 384 and 299 generate H₁; no drilling failures.

**What is certified.** For each friend: the triangulation of its exterior and the slope whose filling has trivial fundamental group after simplification (certificate, modulo SnapPy's combinatorics); the identification with Z ∖ g is by construction. Distinctness of the friends rests on hyperbolic volume (numerical). Completeness of the list up to length 5 rests on SnapPy's numerical length spectrum (heuristic). Membership in the published tables was decided by volume against the rebuilt Table 11 pairs.

Columns: geodesic index; complex length; volume of the friend exterior; k; knot type of m and J; smallest diagram found (crossings / girth); s over F₂, F₃ (`fasts`, note 03); τ, ν, ε (SnapPy, validated computation); status.

### 16n68278 (vol Z = 15.5566; Table 11 framing r = +1)

| idx | length | volume | k | m, J | diagram | s_F₂, s_F₃ | τ ν ε | status |
|---|---|---|---|---|---|---|---|---|
| 22 | 2.7054 + 0.0262i | 19.553082 | +1 | U, U | 50 / 12 | 0, 0 | 0 0 0 | Dunfield–Gong friend (not slice) |
| 35 | 2.9195 + 0.4200i | 19.797260 | +1 | U, U | 64 / 14 | 0, — | 0 0 0 | new |
| 88 | 3.4157 + 0.9312i | 20.392101 | +3 | U, U | 84 / 14 | —, — | 0 0 0 | new |
| 104 | 3.5204 − 0.2319i | 20.555281 | −1 | U, U | 75 / 16 | —, — | 0 0 0 | new |
| 164 | 3.8271 − 0.4389i | 21.022486 | −1 | U, U | 138 / — | —, — | 0 0 0 | new |
| 166 | 3.8352 + 0.8375i | 20.964117 | +3 | U, U | 96 / — | —, — | 0 0 0 | new |
| 246 | 4.0457 + 0.6208i | 20.936564 | +3 | U, U | 70 / 12 | 0, 0 | 0 0 0 | new |

### 18nh_00098198 (K: 18 crossings, vol 18.722281; r = −1)

| idx | length | volume | k | m, J | diagram | s_F₂, s_F₃ | τ ν ε | status |
|---|---|---|---|---|---|---|---|---|
| 4 | 1.6041 − 0.2267i | 19.509923 | −1 | U, U | (Table 11) | — | — | Dunfield–Gong friend (not slice) |
| 11 | 2.2543 − 0.9884i | 20.649865 | **0** | U, U | 87 / 16 | —, — | 0 0 0 | **trace friend** |
| 22 | 2.6361 + 0.1062i | 20.896547 | +2 | U, U | 60 / 14 | 0, — | 0 0 0 | traces homeomorphic |
| 94 | 3.5000 − 1.5134i | 22.171495 | −3 | U, U | — | — | — | new |
| 268 | 4.0987 − 1.7378i | 22.789942 | −6 | trefoil, trefoil | — | — | — | new; knotted dual |
| 591 | 4.5628 − 1.2365i | 23.316079 | −2 | U, U | 152 / 18 | —, — | 0 0 0 | new; traces homeomorphic |

### 17nh_0010647 (K: 17 crossings, vol 15.955074; r = −1 for both published friends)

| idx | length | volume | k | m, J | diagram | s_F₂, s_F₃ | τ ν ε | status |
|---|---|---|---|---|---|---|---|---|
| 12 | 2.2113 + 0.3133i | 17.422621 | +2 | U, U | 35 / 10 | 0, 0 | 0 0 0 | traces homeomorphic |
| 13 | 2.2346 − 0.3275i | 17.525384 | −1 | U, U | 40 / 10 | 0, 0 | 0 0 0 | Dunfield–Gong friend a (not slice) |
| 20 | 2.5236 − 1.2287i | 18.083594 | **0** | U, U | 72 / 16 | —, — | 0 0 0 | **trace friend** |
| 48 | 2.9079 − 0.6447i | 18.349916 | −1 | U, U | 45 / 12 | 0, 0 | 0 0 0 | Dunfield–Gong friend b (not slice) |
| 1019 | 4.9168 − 0.1265i | 20.183453 | −1 | U, U | 71 / 14 | —, — | 0 0 0 | new |
| 1127 | 4.9665 − 1.2452i | 20.645376 | −2 | U, U | 98 / — | —, — | 0 0 0 | new; traces homeomorphic |

"Traces homeomorphic" is the import Dunfield–Gong Theorem 5.8 (Manolescu–Piccirillo Theorem 3.7) for even r. Friends at length below 3 other than the published ones were within reach of the published search; the tables in that paper list only pairs whose friend status was decided, so "new" for those rows means "not in the published tables", not "unseen".

## 7. Reading of the results

1. **Two trace friends.** `18nh_00098198`#11 and `17nh_0010647`#20 have the same 0-trace as the Dunfield–Gong knot (Proposition B; the hypothesis "m unknotted, k = 0" is a validated computation). They are the natural second targets for both sides of the question: ribbon search (note 05, nothing found) and every available slice obstruction, including the refined ones (KnotJob runs on the PD codes in `numerics/claude/esd_friends/data/`).
2. **On 18 of 19 friends s and τ cannot certify an exotic sphere, by theorem:** K slice forces them to vanish there. A nonzero value on one of them would instead prove that K is not slice. The computed zeros in the tables are consistent with K being slice or not. They do replay, over F₂ and with a different program, the vanishing of s for the 45-crossing friend b reported in Niedbala Giraudin's preprint.
3. **The knotted-dual friend** (`18nh_00098198`#268, trefoil, k = −6) is the first example in this investigation of a friend outside the super-special class. Whatever the handedness, a trefoil with framing −6 bounds a disk of square +6 in a positive definite manifold (class 2h₁ + h₂ + h₃ in B⁴ # 3CP² for the left-handed one; a null-homologous disk tubed to six lines for the right-handed one), so the one-sided test persists: K slice gives s_F(K″) ≤ 0. If the pair comes from a special RBG link (not checked; m ≅ J is consistent with it), Nakamura's Lemma 3.11 gives the opposite inequality unconditionally. No diagram was produced (the exterior check failed on presentation simplification).
4. **Where a Rasmussen-type obstruction can still work.** Only on friends none of whose lifts bounds a suitable disk in a definite manifold: a knotted dual with framing in the gap described in §4, or a pair that is not special. None of the Dunfield–Gong friends is of this kind. The ribbon-knot pilot of note 05 found one friend whose geodesic lift is (left-handed trefoil with k = −3, a friend of 10₈₇; other lifts were not examined) and one that may be (dual 7₂ with k = 4, a friend of 10₃₅, with s = 0 over F₂ and F₃). The brainstorm note proposes a census and a construction aimed at the gap.

## 8. Reproduction

```
python run_friends.py data/K0_16n68278_exterior.tri 5.0 out/friends_K0_L5.0.json
python run_friends.py data/18nh_00098198_R0_keep1.tri 5.0 out/friends_18nh98198_L5.0.json
python run_friends.py data/17nh_0010647a_R0_keep1.tri 5.0 out/friends_17nh10647_L5.0.json
python dual_J.py out/friends_*.json          # knot types of m and J
python pipeline.py <friends.json> <tag> 200 1500 <indices> 2,3   # diagrams, orientation check, s over F_2, F_3
```

Environment: Python 3 with SnapPy 3.x / Spherogram 2.4.1; no Sage.
