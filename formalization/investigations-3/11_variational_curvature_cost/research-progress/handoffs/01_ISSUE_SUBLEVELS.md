# F3-VCC-E01 · Positive defect sublevels

Issued 4 December 2026 (America/New_York) for Edward B. Baker III by the selected Codex lead. Source checkout d47e08f55576, implementation starts from 288c32d8244f. Bounded E work, assigned to Sol 6.2 at ultra. The lead owns all registers, blueprint and public imports.

The helper owns only `SmoothPoincare/Master3/VariationalCurvatureCost.lean` in the pinned formalization package. Implement E01 in the [plan](../../research-plan/PLAN.md), including all four real infima/supremum and the two named conclusions. For a nonempty type, nonnegative real costs and finite real \(D\ge0\), assume for **every** competitor \(a\) and **every** \(s,\eta>0\) there is \(q\) with (F\(q\)\le s) and (C\(q\)\le C\(a\)+D+\eta). Verify nonemptiness, finite bounds, antitonicity on positive thresholds, the positive right limit and the two bounds. Report exact types, axioms and local check. Return a stronger required premise to the lead. Stop after E01.
