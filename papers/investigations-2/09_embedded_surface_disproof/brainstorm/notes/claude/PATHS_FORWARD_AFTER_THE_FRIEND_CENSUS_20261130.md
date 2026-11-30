# Paths forward after the friend census

Date: 30 November 2026. Prepared for Edward B. Baker III by Claude Fable 5.2 (`claude-fable-5-2`, effort max, Cowork session). Brainstorm note: proposals and assessments, not established results. It rests on `notes/claude/01`–`05` of this investigation (30 November) and replaces the ranking in my 29 November brainstorm where they differ.

## 1. What changed

1. **The target is the 3-manifold, not the knot.** Any slice knot with the 0-surgery of a Dunfield–Gong candidate gives an exotic sphere. The candidates now come with 7, 6 and 6 friends each, 15 of them outside the published tables.
2. **A classification of friends by their dual framed knot (m, k)** says which obstructions can see what (note 02): equal traces for (unknot, 0); forced vanishing of s_F for unknotted duals; an open gap only for knotted duals with small framing or for pairs that are not special.
3. **Two Dunfield–Gong knots have trace friends.** `18nh_00098198` and `17nh_0010647` are slice exactly when one specific other knot (87 and 72 crossings in the diagrams found) is slice.
4. **The published census was confined to the range where s is forced.** In all the data of this session (3 Dunfield–Gong knots and 16 ribbon knots, a few hundred friend geodesics), every friend at length below 3.5 has unknotted duals, where Nakamura's and Ren's theorems force s_F to vanish on friends of slice knots. Knotted duals first appear at length 3.55, and the first friend of a ribbon knot whose geodesic lift lies in the gap appears at length 4.80. The published cutoff is 3.
5. **The two-sided stabilization is too coarse to help the native route** (note 04): presentation spheres always dissolve after one S²×S². The definite question is the one that matters.

## 2. Ranked proposals

### P1. Settle the two trace friends (cheap, decisive either way)

*What.* For `17nh_0010647`#20 and `18nh_00098198`#11: (a) reduce the diagrams (hours of `exterior_to_link` with random restarts; target at most 50 crossings, girth at most 13); (b) run KnotJob for s over ℚ, F₂, F₃, both Sq¹ refinements, s^β, s^{β₁₅}, s̃_c; (c) run the ribbon search shipped with Spherogram 2.4.1 (the Dunfield–Gong band code, already installed with SnapPy) and the `bands.py` search of note 05 at larger scale.

*Why.* By Proposition B of note 02 any nonzero slice obstruction on the trace friend proves the Dunfield–Gong knot not slice, with no adjunction inequality needed, exactly as in Piccirillo's argument for the Conway knot. A ribbon disk for it proves the Dunfield–Gong knot slice and gives an exotic sphere. Either outcome is a theorem about a named open knot.

*Cost.* A day of machine time and a KnotJob installation. KnotJob needs your permission to download and run; I did not do so.

### P2. Replay the preprint value for `17nh_0010647`

KnotJob on the 45-crossing friend b (PD code in `numerics/claude/esd_friends/out/pipeline_17nh10647.json`, index 48). If the even Sq¹ refinement is (2, 2, 0, 0) as Niedbala Giraudin reports, the knot is not slice by Ren's Theorem 1 and Nakamura's lemmas, and its trace friend #20 is not slice either. This session confirmed the knot identification and s_{F₂} = s_{F₃} = 0 with independent software. One hour.

### P3. Aim the ribbon-knot census at the gap

*What.* For ribbon knots K, enumerate friends up to length 5 or 6, compute (m, k), and keep only friends whose dual lies in the gap: m knotted and (m, k) not bounding a disk of square −k in a definite manifold (note 02 §4). For those compute s over F₂ and F₃ with `fasts`. A nonzero value is an exotic sphere.

*Why this is not the published search again.* Dunfield–Gong computed invariants of friends at cutoff 3, where duals are unknotted and the answer is forced. The gap is where no theorem applies.

*Evidence from the pilot (note 05).* 16 ribbon knots with at most 10 crossings; seven friends occur only with knotted duals. Five have a trefoil dual with |k| ≥ 5, outside the gap. One, a friend of 10₈₇ at length 4.80, has dual the left-handed trefoil with k = −3: this lift is in the gap (other lifts of the same curve were not examined), and its Rasmussen invariants are, as far as I can tell, an undecided test of SPC4. The diagram found (72 crossings, girth 16) is beyond this machine. **Computing s over F₂, F₃ and ℚ for this one knot is the first thing I would run.** One more, a friend of 10₃₅ at length 4.97, has dual 7₂ with k = 4 and may be in the gap; there s_{F₂} = s_{F₃} = 0.

*Scale-up.* Seeds: the ribbon knots shipped as `snappy.RibbonLinks` and the ribbon knots through 12 crossings. About 15 minutes per knot at cutoff 5 on one core; s takes seconds when the girth is at most 12. A few hundred core-hours covers thousands of seeds. Add a filter that decides gap membership: knot type of m by isometry signature, τ and signature of m, and the list of definite classes allowed by adjunction.

*Sub-question worth a bounded proof packet.* Does 7₂ (or 5₂) bound a disk in the class 2e in punctured −CP²? Equivalently, is it obtained from a slice knot by one full twist on two coherently oriented strands? The d-invariants of 4-surgery do not obstruct it.

### P4. Build pairs in the gap directly

A friend pair is the same thing as a two-component link K ∪ m with S³_{0,k}(K ∪ m) = S³, and that is the same as a 3-manifold N = S³_k(m) = S³_{k″}(J) with two surgery descriptions and a relative position of the two surgery cores (note 02 §2 and §5). The super-special class is N = L(k, 1) with both descriptions the unknot. Pairs in the gap need a different N. The first case: N = S³_{−1}(T(2,3)) = S³_{+1}(4₁) (both are surgeries on the Whitehead link), with m the trefoil and k = ∓1, which is inside the gap, while J is the figure-eight knot. The relative positions of the two cores are parametrised by band sums of one core with the framed longitude of the other; each choice with linking number ±1 and the right framing gives a pair (K, K″). Proposal: generate these pairs by machine (SnapPy: drill both cores, re-fill, `exterior_to_link`), test K for ribbonness with the band search, and compute s(K″) for every ribbon K. Other inputs: Σ(2,3,6n±1) from twist knots and torus knots; lens spaces with two different surgery descriptions (Berge knots).

Nothing here is proved or computed yet. The first step is a small proof packet: derive the framing and linking conditions for the Whitehead-link family and produce three explicit pairs. If K is never slice in such a family for a structural reason (for instance signatures: K ↦ K[J] changes the Levine–Tristram signatures when the pair arises by infecting an unknotted-dual pair), the packet should find that reason.

### P5. An H-slice inequality for the invariant that detects K′

*Question.* Let ς be one of the refinements that is nonzero on a Dunfield–Gong friend K′ (the components of s̃_c, or s^β, s^{β₁₅}). Is ς monotone under null-homologous cobordisms in CP² (or −CP²)? Ren's counterexamples to the full adjunction inequality use nonzero classes and do not answer this.

*Use.* For `16n68278`, a slice K makes K′ H-slice in CP² (note 02, Corollary C′). An H-slice inequality in CP² violated by the computed value of ς(K′) would prove `16n68278` not slice. An inequality in −CP² violated by K′ would show that a slice K yields an exotic −CP² (note 04 §1). So the signs of the published refined values on the four friends should be tabulated against both possible inequalities before any proof is attempted; that is a reading task on the Dunfield–Lipshitz–Schütz data plus four KnotJob runs.

*Assessment.* Real theory, uncertain, but it is the only route I see that could decide `16n68278` itself, and it states exactly what must be proved: Ren's three properties for the torus links T(n, n) with the null-homologous orientation only.

### P6. Ask the definite question of the native presentation before building more surfaces

Question Q of note 04: is Σ_P # CP² ≅ CP² for the Miller–Schupp presentation used in K6? (Equivalent to the −CP² version, since Σ_P is a double.) If yes, and if the three properties of the lasagna s-invariant listed in note 04 hold as I believe, the genus bound for D # D holds in the puncture of Σ_P exactly as in the ball, and the genus-one surface cannot exist. This is a filter on a line of work that has absorbed most of this investigation's effort; it deserves a bounded packet: (i) confirm the three properties against Ren–Willis; (ii) try to trivialise the presentation with one (±1)-framed curve available for slides; (iii) check whether the chosen sphere is a Gluck twist, which answers Q positively.

### P7. Extend the friend lists of the three candidates

Cutoff 6 (roughly eight times as many geodesics; about two hours per knot) and Kegel–Spreer edge drilling, then the band search on each new friend. Low prior for a ribbon disk on any single friend, but each friend is an independent chance and the search is mechanical. The friends at length below 3 that are not in the published tables were within reach of the published search and were presumably tried there; the ones above 3 are new.

### P8. The hand search for a disk movie for `16n68278`

My assessment is unchanged in direction and firmer in degree: under SPC4 this knot is not slice; machine searches by Dunfield–Gong and Kegel–Spreer at far larger scale found nothing; and the theorems now explain why the cheap invariants say nothing. The remaining value of the midpoint analysis is as constraints on a hypothetical disk. I would not spend further budget on constructing movies by hand, and I would redirect the reserved E09 budget to P1 and P3.

## 3. Things I would not do

- Compute s_F, τ or the even Sq¹ refinement on more friends with unknotted duals in the hope of an exotic sphere: the answer is forced. (They remain valid tests for "K is not slice".)
- Look for an adjunction inequality for the odd Sq¹ or Sq² refinements in nonzero classes: Ren shows it is false.
- Use connected sum with S²×S² or CP² # (−CP²) as a recognition test for the native sphere: Proposition F says the answer is always yes.

## 4. Suggested order

First the single computation named in P3 (s of the gap friend of 10₈₇). Then P2 and P1 (one to two days, each ends in a theorem or a retirement). P6 in parallel as a proof packet. Then P3 at scale with the gap filter, with P4 as the constructive companion. P5 when the sign table is in hand.
