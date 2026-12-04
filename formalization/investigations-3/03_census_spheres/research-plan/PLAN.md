# F3-CEN proof plan

All declaration names below are proposed in `SmoothPoincare.Master3`. The intended output in the [shared package](../../../README.md) is `SmoothPoincare/Master3/CensusSpheres.lean` unless a row names a second file. Labels in the plan refer to the [Master 3 manuscript](../../../../papers/master-3/manuscript/homotopy_four_spheres_by_cases.tex) and the [owning blueprint section](../../../blueprint-3/src/census_descent.tex).

| Task | Manuscript/branch source and blueprint label | Intended declaration, assumptions and test |
| --- | --- | --- |
| F3-CEN-B01 | `sec:formats`, paper C4 and CEN-E05, `m3:census-replay` | Specify labelled inputs, endpoint equality or isomorphism, the oriented PL relation and the local legality/soundness interface. Review the choice of moves against generalized triangulations whose distinct faces may be identified. Specify the independent data supplier for the two-pentachoron pilot. |
| F3-CEN-E01 | Same C4, `m3:census-replay` | `replay_preservesPLType`. For an input type T, oriented PL-type interpretation ρ, and relation R on T, assume every legal R edge preserves ρ. For any t,u,s in T, a finite composable R-path t → u and a terminal relabelling inducing ρ(u)=ρ(s) yield ρ(t)=ρ(s). In a model using maps, compose PL isomorphisms instead of type equalities. Check the empty path and the one-edge path. Label the local witness as an input. |
| F3-CEN-B02 | §2 triangulation format, CEN-E05 pilot, `m3:census-replay` | Freeze one named two-pentachoron source, the labelled standard endpoint and one exact finite log. Document the accepted moves, soundness lemmas, gluing and orientation checks and the checksum of the input. If a supplier is missing, record the first missing item. |
| F3-CEN-E02 | Same pilot, `m3:census-replay` | `twoPentachoronPilot_replay` checks just the input frozen by B02. Require independent replay from the face pairings, a final facet isomorphism and one rejected altered gluing or endpoint. A smooth or level-wide conclusion requires its own interpretation or coverage theorem. |

The two-pentachoron pilot is the finite stopping point. Failure to identify the supplied marked endpoint stops E02. Counts at four or six, paths found by search and the structural proof for Q are separate inputs. A bound for a least counterexample would belong to [descent](../../04_descent_and_bounds/README.md). [Paper pilot and closing rule](../../../../papers/investigations-3/03_census_spheres/research-plan/PLAN.md)

## Integration

Use the shared [Lake package](../../../README.md). The [toolchain](../../../lean-toolchain) is Lean `v4.35.0-rc3`. The [manifest](../../../lake-manifest.json) pins Mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. The [prior-results import](../../../SmoothPoincare/Master3/PriorResults.lean) exposes selected results of both earlier series. Extra prerequisites may be imported from their owning Lean modules.

For each released E packet, compare the elaborated type with the cited passage and its hypotheses. Run `lake build` in `formalization/`, then `#check` and `#print axioms` on each named declaration through its public import. Record the commands, actual axioms and actual run settings in the register. Return a changed statement or a missing supplier to the B owner. Acceptance requires closure without `sorryAx` or unreviewed project axioms. Update the [blueprint](../../../blueprint-3/README.md) after acceptance, tracking statement and proof separately.
