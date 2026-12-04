# F3-FTK proof plan

All declaration names below are proposed in `SmoothPoincare.Master3`. The intended output in the [shared package](../../../README.md) is `SmoothPoincare/Master3/FibredTwoKnotSpheres.lean` unless a row names a second file. Labels in the plan refer to the [Master 3 manuscript](../../../../papers/master-3/manuscript/homotopy_four_spheres_by_cases.tex) and the [owning blueprint section](../../../blueprint-3/src/fibred.tex).

| Task | Source and blueprint label | Intended declaration, assumptions and test |
| --- | --- | --- |
| F3-FTK-B01 | `thm:three`, `thm:spin-filling`, `m3:spin-parity` | Freeze the ordered integral basis, reduction to (𝔽₂)², its three nonzero labels, determinant ±1, boundary functional and meaning of an admissible label. Specify which statements concern only the lattice. |
| F3-FTK-E01 | `thm:spin-filling`(iii), `m3:spin-parity` | `admissibleLabel_iff`. For α a linear functional and w ≠ 0, a basis (u,v) of (𝔽₂)² with u+v=w and α(u)=α(v)=1 exists iff α ≠ 0 and α(w)=0. Check all three nonzero functionals and the zero functional. Verify the exchange, signs and even shears of §4 on the marked labels. |
| F3-FTK-B02 | `lem:dihedral`, `prop:twin`, `m3:odd-dihedral` | Fix the normal form trˣ in Cₚ ⋊ ℤ with action −1 and degree one. Record the central-extension and orbit/slice hypotheses separately. |
| F3-FTK-E02 | `lem:dihedral`(i), `m3:odd-dihedral` | `degreeOne_conjugate`. For odd positive p and x,z mod p find y with rʸ(trˣ)r⁻ʸ = trᶻ in the frozen model. Calibrate p=1,3,5 and verify the sign x−2y. The abstract deduction of this semidirect model from an arbitrary central extension is a further obligation. |
| F3-FTK-B03 | `sec:status`, paragraph “A model section for the coprime prisms”, `m3:prism-section` | Separate the signed group presentations with their two involutions, the marked corner attachment, the host weight and the closure recognition. Read both B02 records and the native controls at 11 and 17 before fixing an E statement. |
| F3-FTK-E03 | Same §8 paragraph, `m3:prism-section` | `chosenPrism_terminalOrders`. Given the two identified presentations ⟨b,c ∣ b²=c²=(bc)ᵖ=1⟩ with p=abs(k) or abs(k+8) and the signed parameter above, prove the two group orders and check the pair at n=23. The identification with the two marked fillings stays a premise until realized on the chosen section. |

### Further algebraic and geometric obligations

| Source → blueprint | Proposed statement and release condition |
| --- | --- |
| `lem:dihedral` → `m3:odd-dihedral` | `degreeOne_conjugate_of_centralQuotient` assumes an abelianization identified with ℤ and a quotient by a central cyclic subgroup identified with D₂ₚ for odd positive p. Derive the inversion semidirect model before using the E02 identity. In the cyclic-quotient case prove the total group is infinite cyclic. |
| `thm:rotation`, `thm:three`, `thm:fillings` → `m3:change-of-host` | `spinClosing_changeHost` identifies the original spin surgery with the spin surgery on the new core for each admissible primitive κ. Require explicit marked attaching maps, the relative exterior identification, preserved orientation and the extension of the specified spin structure. |
| `thm:recognition` → `m3:orbit-recognition` | `orbitClosing_standard` applies to both spin surgeries when the weight class is represented by an orbit of a smooth effective circle action. Require the equivariant surgery and the four-dimensional smooth classification in its exact scope. |
| `thm:fixed` → `m3:fixed-type` | `fixedType_bothClosings` assumes a spherical case, a closed one-parameter centralizer and a finite-order element z on it such that gz fixes a point of S³. Build the effective action carrying the weight orbit, then apply recognition. |
| `thm:classification`, `prop:prism` → `m3:spherical-models` | `listedModel_weightClasses` concerns the explicit (K,g) model and ranges assigned in B review. Consume [01's finite rows](../../01_case_atlas/research-plan/PLAN.md) only on their frozen inputs. Uniform counts and classification of marked embeddings have additional hypotheses or require proofs. |

A change of basis, group isomorphism or computation that loses the spin label, the orientation or the required exterior marking stops the affected geometric task. Route it to B review with the lost datum identified.

## Integration

Use the shared [Lake package](../../../README.md). The [toolchain](../../../lean-toolchain) is Lean `v4.35.0-rc3`. The [manifest](../../../lake-manifest.json) pins Mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. The [prior-results import](../../../SmoothPoincare/Master3/PriorResults.lean) exposes selected results of both earlier series. Extra prerequisites may be imported from their owning Lean modules.

For each released E packet, compare the elaborated type with the cited passage and its hypotheses. Run `lake build` in `formalization/`, then `#check` and `#print axioms` on each named declaration through its public import. Record the commands, actual axioms and actual run settings in the register. Return a changed statement or a missing supplier to the B owner. Acceptance requires closure without `sorryAx` or unreviewed project axioms. Update the [blueprint](../../../blueprint-3/README.md) after acceptance, tracking statement and proof separately.
