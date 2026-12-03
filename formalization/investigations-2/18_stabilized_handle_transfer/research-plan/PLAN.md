# Proof plan for stabilized handle transfer

Proposed declarations use `SmoothPoincare.MasterTwo`. Module names below are relative to `formalization/SmoothPoincare/MasterTwo/`. Each row gives the public type to freeze and its release or failure test.

| Task | Source → blueprint | Proposed output and check |
| --- | --- | --- |
| M2F-18-B01 | `eq:m2-handle-minimum` → `m2:stable-counts` | Freeze the group relative to the protected ball, its action on oriented spheres with the prescribed germ, and the transverse eligible subset for counting. Use one actual endpoint \(f_0\). Compare group-action cosets with the pinned Mathlib group-action API. |
| M2F-18-E01 | `eq:m2-handle-minimum` → `m2:stable-counts` | `StabilizedHandleEndpoints.lean`, `eligibleEndpoints_eq_stabilizerCoset`, then `attainableCounts_eq_min_add_even`. Prove the coset identity for all eligible endpoints. Take the minimum on the nonempty transverse subset. The full spectrum needs the signed-sum-one and supported finger-pair suppliers. |
| M2F-18-B02 | `thm:m2-handle-transfer`, `cor:m2-handle-singleton` → `m2:stable-transfer`, `m2:stable-singleton` | With 17’s trace, specify the framed clearing slides, actual survivor bijection and the common square-zero dual in the protected \(C\)-exterior. Distinguish an endpoint preserving \(U\) setwise from a path in its stabilizer. |
| M2F-18-E02 | `thm:m2-handle-transfer` → `m2:stable-transfer` | `StabilizedHandleTransfer.lean`, `cancelOldPair_signedSurvivors`. Transport the whole upper system, clear \(A\cap f(V)\) off \(U\) by slides, and cancel the old pair. Return the signed list and the smooth trace identification relative to collars. |
| M2F-18-E03 | `cor:m2-handle-singleton` → `m2:stable-singleton` | `StabilizedHandleTransfer.lean`, `oneBirthSingleton_iff_beltPreserving`. Check both directions under simple connectivity of \(Y\) and the common-dual hypotheses established in the exterior. Use Milnor for the second cancellation. Test against the distinct-surgery family. |
| M2F-18-E04 | `prop:m2-old-count` → `m2:old-count` | `OldFiberCount.lean`, `oneBirthMinimum_le_oldDualCount`. Construct both eligible endpoints in the prescribed fiber and the donor count \(r_++r_-+\lvert r_+-r_-\rvert=2\max(r_+,r_-)\). Record the signed list on \(F=d(B)\) and the final protected isotopy; the finite estimate alone may be issued separately. |
| M2F-18-E05 | §8 “Three intersections on the original cut” → `m2:native-three` | `NativeThreeIntersections.lean`, `nativeOnceT_min_eq_three`. First replay the displayed spelling of \(y\) and exclude one factor by cyclic HNN length; then require the native band construction, square correction, common dual and chart-relative framed isotopy. The geometric minimum requires both steps. |

[GHM transfer proof](../../../../papers/investigations-2/15_geometric_handle_moves/manuscript/stable_transfer.tex) · [Singleton and control](../../../../papers/investigations-2/15_geometric_handle_moves/manuscript/singleton.tex)

Use the [edition’s pins and acceptance checks](../../research-plan/03_PLAN.md#parent-tasks-and-acceptance). The child lead records the actual elaborated type, correct geometric inputs, public-import build, `#print axioms` and independent replay in the [sole register](../research-progress/REGISTER.md) before updating the blueprint.

[Versioned master inputs](../../research-overview/03_OVERVIEW.md#source-versions) · [Blueprint statements](../../../blueprint-2/src/handle_recognition.tex) · 3 December 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance (GPT-6 family, exact serving variant and effort unavailable).
