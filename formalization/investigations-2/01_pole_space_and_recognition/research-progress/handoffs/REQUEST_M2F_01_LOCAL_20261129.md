# M2F-01-B01 / E01-local / E06-local · frozen packet r1

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. Lead serving model and effort are unavailable;
the author's requested default is GPT-6.2 Astra/ultra, not execution metadata.
Baseline `11a908aed71c3aba96fe299eae1ff10991d3ddf7`. Master manuscript SHA-256
`f7692ec84c7ab20b70af01e1a35b4a90d25d9891bc0e40e00129c192dd9ffb05`.
The existing modification to the parent continuation is author input.

Read the [plan](../../research-plan/PLAN.md), the manuscript `eq:pole-space`,
`prop:pole`, `prop:recognition-pole`, the POLE A1/A2 notes, CERT import ledger,
and route 03's residual statement. Preserve Lean v4.35.0-rc3, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e`, DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`.

**B decision.** Use genuine covariant alternating forms and actual smooth
charts, not an abstract three-dimensional solution space. The first API gap
is the metric/orientation Hodge operation on smooth tangent-bundle two-form
sections, compatible with the exterior derivative and chart pullback. The
pinned exterior-power star does not provide this bridge. Full E01 and A1
remain open until it exists.

**Fixed local E scope.** Implement `PoleInversion.lean` and `PoleData.lean`:
(1) Euclidean unit inversion, its differential as a positive scalar times
hyperplane reflection and its negative determinant;
(2) conjugation of a nonzero similarity by inversion, with a genuine smooth
linear diffeomorphism at zero and smooth inverse;
(3) a marked smooth chart/puncture and derivative-indexed local remainder
predicate, explicitly distinguished from the global pole space;
(4) if feasible, smooth extension of a punctured equivalence agreeing with
an actual partial diffeomorphism on a full punctured neighborhood.
Real Riemannian four-dimensional Euclidean model, no new geometric import.

Root owns these modules, this request/return and B01 note. Helpers must not
edit them. No representation in this packet may assume A1 or A2 as a field.
Stop a local target at a precise missing library map rather than relabeling
an abstract consequence as recognition. Compile all candidates, then obtain
a non-author type/quantifier review and public-import axiom audit. A1
exhaustion, conformal invariance, the cap and its prescribed tail remain
separate obligations. Z retains ∀ smooth type, ∃ class/pole/one coefficient,
∀ puncture point.
