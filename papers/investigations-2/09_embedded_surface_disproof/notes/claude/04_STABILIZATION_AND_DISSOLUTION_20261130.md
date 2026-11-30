# 04 — When the candidate spheres dissolve: two stabilization statements

Date: 30 November 2026. Prepared for Edward B. Baker III by Claude Fable 5.2 (`claude-fable-5-2`, effort max, Cowork session). Task ID prefix `SP4-ESD-CL`. Inputs as in note 02. Labels as in note 02.

The purpose of this note is to say, for the two families of candidate spheres in this investigation, which connected sums are *known* to make the candidate standard. An invariant that is unchanged by such a connected sum cannot detect that candidate, so these statements tell us which obstructions are worth computing and which are not.

## 1. Spheres from friends with unknotted duals

Setting of note 02: K is slice with disk D ⊂ B⁴, K″ is a friend through g, (m, k) is a lift, J is the dual curve on the K″ side. Orient the Manolescu–Piccirillo sphere Σ so that the inclusion E(D) ⊂ B⁴ ⊂ Σ preserves orientation; with ∂E(D) = Z this means Σ = E(D) ∪_Z (−X₀(K″)). Since X₀(K″), read from its boundary, is a collar, a 2-handle along g with slope α, and a 4-ball, we have Σ ∖ B⁴ = Y := E(D) ∪ h(g, α), and K″ ⊂ ∂Y is slice in the homotopy ball Y. Write N_k for the D²-bundle over S² with Euler number k.

**Proposition E (project theorem, working).** If m and J are both unknotted, then Σ # N_k ≅ N_k. Consequently:

- k = 0: Σ ≅ S⁴;
- k = +1: Σ # CP² ≅ CP²;  k = −1: Σ # (−CP²) ≅ −CP².

*Proof.* Attach h(m, k) to the 4-ball containing D. Because m is unknotted this gives N_k, and it contains D as a properly embedded disk with boundary K ⊂ ∂N_k. Then Y = N_k ∖ int N(D), and N_k = Y ∪ N(D), where N(D) = D × D² is a 2-handle attached to Y along a meridian circle of D. That circle, as a knot in ∂Y = S³ ⊃ K″, is J. If J is unknotted, N_k = Y ∪ h(unknot, f) = Y ♮ N_f = Σ # N_f, and comparing intersection forms gives f = k. For k = ±1 cap off with a 4-ball (every diffeomorphism of S³ extends). For k = 0, glue S¹×B³ to both sides of S²×D² ≅ Σ # (S²×D²); every diffeomorphism of S¹×S² extends over S¹×B³ (Gluck), so both sides become S⁴ and the right side becomes Σ. ∎

By note 02 §5, J is unknotted whenever m is and |k| ≤ 4, and it is unknotted in all 18 computed cases.

**Reading for the four Dunfield–Gong candidates.** If `16n68278` were slice, its sphere would satisfy Σ # CP² ≅ CP² (k = +1); for the other three, Σ # (−CP²) ≅ −CP² (k = −1). So:

1. Any invariant of the pair (Σ, K′) that survives connected sum with that projective plane is useless for these candidates. This is the structural form of "s_F(K′) = 0".
2. What a refined invariant would have to satisfy. Let ς be an invariant that is nonzero on K′, for instance a component of s̃_c, and take `16n68278` (k = +1; exchange the planes for the other three knots).
   - If ς obeys an H-slice inequality in CP² and the value on K′ violates it, then K is not slice. This uses only Corollary C′ of note 02: a slice K makes K′ H-slice in the genuine CP².
   - If ς obeys an H-slice inequality in −CP² and K′ violates only that one, then a slice K would make Σ # (−CP²) an exotic −CP², since K′ is H-slice in Σ # (−CP²). Whether Σ # (−CP²) is standard is not known.
   Ren's counterexamples to the adjunction inequality for the odd Sq¹ and the Sq² refinements are disks in nonzero classes, so they do not exclude H-slice inequalities for those refinements (note 01 §2). Either statement would be a theorem about a named knot; the brainstorm note states the question precisely.

## 2. Presentation spheres dissolve after one S²×S²

Let P = ⟨x₁, …, x_n | r₁, …, r_n⟩ be a balanced presentation of the trivial group, W_P a 4-dimensional handlebody realising it (one 0-handle, n 1-handles, n 2-handles), and Σ_P = ∂(W_P × I) its double. The spheres of the "native route" (investigation 09, K6; Miller–Schupp presentations, n = 2) are of this kind.

**Proposition F (project theorem, working; probably classical, no source located in this session).** Σ_P # (n−1)(S²×S²) ≅ #(n−1)(S²×S²). In particular, for n = 2, Σ_P # (S²×S²) ≅ S²×S², and likewise Σ_P # CP² # (−CP²) ≅ CP² # (−CP²).

*Proof.* V₀ = W_P × I is a 5-dimensional handlebody: ♮ⁿ(S¹×B⁴) with 2-handles along circles c₁, …, c_n ⊂ #ⁿ(S¹×S³) in the classes r₁, …, r_n ∈ F_n. In a 4-manifold homotopic embedded circles are isotopic, so only the classes (and a framing in ℤ/2) matter. Let V = V₀ ♮ (n−1)(S²×B³): add n−1 2-handles along trivial circles a₁, …, a_{n−1}; then ∂V = Σ_P # (n−1)(S²×S²).

Since P presents the trivial group, the normal closure of r₁, …, r_n in the free group F_n is all of F_n; so x₁ = ∏ g_j r_{i_j}^{±1} g_j⁻¹ in F_n. Slide a₁ over the handles c_{i_j} along bands following the g_j: the new attaching circle is in the class x₁, hence isotopic to the core circle of the first S¹×S³ summand, and the handle cancels the 1-handle x₁. The remaining circles now represent the images of the r_i under x₁ ↦ 1, which normally generate the free group on x₂, …, x_n. Repeat with a₂, …, a_{n−1}. What is left is one 1-handle y and n 2-handles in classes y^{p₁}, …, y^{p_n} with gcd(p_i) = 1. Handle slides realise the Euclidean algorithm and bring the classes to (y^{±1}, 1, …, 1); the first cancels y. So V is a 5-ball with n−1 2-handles along null-homotopic, hence unlinked and unknotted, circles in S⁴: a boundary sum of D³-bundles over S². V is spin (it is a boundary sum of the contractible manifold V₀ with copies of S²×B³), so the bundles are trivial and ∂V = #(n−1)(S²×S²). For the last assertion start instead with one twisted bundle. ∎

Since Σ_P is a double, it has an orientation-reversing diffeomorphism; so for these spheres the two projective planes are equivalent: Σ_P # (−CP²) ≅ −CP² if and only if Σ_P # CP² ≅ CP². (Remark from the referee packet E03.)

No statement of this kind is available for a *single* projective plane: −CP² does not bound, so there is no 5-dimensional handlebody to slide in, and in the 4-dimensional diagram the extra (−1)-framed curve has no dual with which to change its own crossings.

**Question Q (open as far as this session could determine).** For the minus Miller–Schupp sphere Σ_P used in K6, is Σ_P # (−CP²) ≅ −CP²?

**Why Q is a filter for the native route (heuristic; depends on imports to be checked).** Here D = D₊(T₂,₃, 2) as in the 09 manuscript. The native route seeks a genus-one surface for D # D in Σ_P ∖ B⁴ and contradicts it with a genus bound of Rasmussen type that holds in B⁴. Ren–Willis's lasagna s-invariants give such bounds in a general 4-manifold X in terms of an invariant of X, and they are compatible with connected sum with −CP² (their computation for −CP² and their sum formula; the exact statements are the ones already cited in the 09 manuscript and should be re-read against this use). If Q has a positive answer, then the invariant of Σ_P at the zero class equals that of S⁴, the genus bound for D # D holds in Σ_P ∖ B⁴ exactly as in B⁴, and the surface sought by the native route cannot exist. So a positive answer to Q closes K6, and a proof that the lasagna invariant of Σ_P differs from that of S⁴ would require Q to fail. The reasoning needs three properties of the lasagna s-invariant, to be confirmed against the source before this paragraph is used: (a) additivity under connected sum as an equality; (b) a finite value for the relevant projective plane at the zero class (the invariant is degenerate for one of the two orientations); (c) the genus bound in X ∖ B⁴ being governed by the invariant of X at the class of the surface together with s(K). Proposition F shows that the two-sided stabilization CP² # (−CP²) is too coarse to decide this.

A practical test of Q: in the Kirby diagram of Σ_P # (−CP²), look for a sequence of slides over the (−1)-curve that trivialises the presentation up to Andrews–Curtis moves. Gluck twists dissolve after one projective plane of either sign, so any identification of the chosen Σ_P with a Gluck twist answers Q positively.

## 3. What this note changes

- For friends with unknotted duals the sphere is standard (k = 0) or dissolves in one projective plane of known sign (|k| = 1): compute nothing that is stable under that sum.
- For presentation spheres, one S²×S² always suffices, and the definite question Q is the one that matters for K6. It should be asked of the specific presentation before more surface searches are run.
