# Continue the third-master Lean formalization

## Current handoff after F3-M3

4 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex. The chosen geometric closing, its smooth belt, actual attaching frame map, unique spin label, fundamental-group quotient, and Euler increase have been checked through the public import. Both chosen marked returns use the reassembled pieces. [Owning register](../research-progress/REGISTER.md#f3-m3--closing-a-chosen-circle-tube) · [Geometric derivation](../notes/F3_E02_CHOSEN_CIRCLE_CLOSING.md)

> Continue F3-E02 from F3-M3. Start with the constructed oriented smooth simply connected closing of Euler characteristic two. Derive its integral homology, construct the homotopy equivalence to the standard four-sphere, and discharge the remaining input of `closingBeltPair`. In parallel pursue intrinsic positive-frame cover gluing, the smooth reverse host from sphere-pair data, and relative isotopy and extension for arbitrary representative and tube choices. Use the checked chosen returns to prove the two inverse laws on the existing marked quotients. Retain the specified cover over the derivative and the unparametrized belt. Audit each accepted declaration through `import SmoothPoincare` and update the master register and blueprint.

## Archived handoff after F3-M2

4 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex. The lead chat was configured as `gpt-6.2-astra` at ultra effort. The full turn in an oriented tube and the spin on the cap now have kernel proofs. [M2 derivation](../notes/F3_E02_NORMAL_TURN_AND_CAP.md) · [Public signatures and axiom checks](../research-progress/REGISTER.md#f3-m2--the-full-normal-turn-and-the-bounding-cap-spin)

> Continue F3-E02 from F3-M2. For a chosen smooth embedded representative of the marked weight orbit and an oriented tubular chart, construct its compact exterior with a parametrized collar. Give the actual boundary frame map of the attaching diffeomorphism, with its radial comparison to the core frame and the pullback of the specified host spin cover. Apply the checked cap criterion to the two framings. Construct the smooth closing with the image of the cap centre sphere as belt. Derive the fundamental-group quotient and Euler increase for that closing, then address independence of choices and the two marked inverse laws. Keep the cover isomorphism over the derivative and the belt unparametrized. Audit each accepted declaration through `import SmoothPoincare` and update the owning register and blueprint.

## Archived handoff after F3-M1

4 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex. [Owning register and audit](../research-progress/REGISTER.md) · [Approved spin types and conventions](../notes/F3_B01_SPIN_CASES.md) · [Vertical loop theorem](../../SmoothPoincare/Master3/VerticalMonodromy.lean)

| Task | Route | Next input and output |
| --- | --- | --- |
| F3-E02 · geometric framing | Selected lead for the geometric specification, then a bounded E proof | For a chosen smooth tube, realize the full normal rotation in its positive frame fibre. Identify its sheet exchange using the standard fibre cover, then calculate the spin structure that extends over D² × S². |
| F3-E02 · forward and inverse surgery | Depends on the geometric identification | Specify and build the marked smooth gluing, prove the actual group and Euler computations and the belt-preserving inverse laws. |
| F3-B03/E04 · matched invariant pole | Independent as suppliers become available | Inspect E06/E07 for the fixed metric, gauge solution, round comparator and uniform correction. |
| Child 02 | First finite control assessed | Consult its register before opening the separate odd-dihedral packet. |

> Continue from F3-M1. Use the checked spin-cover and marked-equivalence types. Start at the specified full normal rotation in an oriented smooth circle tube. Compare its induced positive-frame loop with the nontrivial fibre-cover class and identify the bounding spin on the cap. Preserve the unparametrized belt image and the spin cover over the derivative. Check each accepted result through the public import and update the owning register and blueprint.

## Opening handoff (completed)

4 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex. The lead chat was configured as `gpt-6.2-astra` at ultra effort. At checkout `d4c410dab8d6`, the formal register records setup milestone F3-M0 and places F3-B01 first on activation. The paper has since closed Stage B. Its current manuscript has SHA-256 prefix `078c0232dd509cd5`. The paper replays and finite certificates are inputs to Lean packets at their recorded scopes. [Formal register](../research-progress/REGISTER.md) · [Manuscript](../../../papers/master-3/manuscript/homotopy_four_spheres_by_cases.tex) · [Paper Stage B closing](../../../papers/master-3/continuation-notes/CLOSING_STAGE_B_20261204.md)

| Task | Route | Inputs and first output |
| --- | --- | --- |
| F3-B01 | Selected lead, recommended Astra/ultra · first after activation | Compare §3, `lem:spin-framing` and `thm:correspondence`, with the [existing Lean sphere and standardness predicate](../../SmoothPoincare/Variational/RecognitionFromAttainment.lean). The [E01 replay](../../../papers/master-3/research-progress/handoffs/RETURN_E01.md) and [E02 source crosswalk](../../../papers/master-3/research-progress/handoffs/RETURN_E02.md) give the smooth framing and extension hypotheses. |
| F3-E01 | Bounded Sol 6.2/ultra · after B01 | Implement the approved spin-case data in `SmoothPoincare/Master3/SpinHost.lean`. Escalate any change to either marked quotient. |
| Child packets | Dispatch from this master | Start from the owning [index](../README.md) and the child register. Select one finite arithmetic control if its inputs can be frozen while smooth foundations remain open. |

### Original activation prompt

> Activate Lean research in `formalization/investigations-3` for Edward B. Baker III. Use its live register to resume the master’s sequence. Read `AGENTS.md`, `AVOID.md`, `formalization/FORMALIZATION_SETUP_WORKFLOW.md`, the third-series overview, plan and `PRIOR_RESULTS.md`. For the opening task, read §3 of `papers/master-3/manuscript/homotopy_four_spheres_by_cases.tex` and `RETURN_E01.md` and `RETURN_E02.md` in `papers/master-3/research-progress/handoffs/`.
>
> Begin **F3-B01**. Specify the two objects in the proposed correspondence. On the host side, record the spin structure, the normally generating loop class up to conjugacy and inversion, and how the spin structure selects a normal framing. On the surgery side, retain the embedded belt two-sphere in the oriented smooth homotopy four-sphere. Write down what a diffeomorphism must preserve on each side. Test the circle factor in both products. In `S¹ × S³` it normally generates the fundamental group. In `S¹ × P`, with `P` the Poincaré homology three-sphere, killing that factor leaves the fundamental group of `P`. Identify where the Higman-group homology four-sphere fails the proposed output conditions.
>
> Save the type-and-premise table in the investigation’s `notes/`. Use `import SmoothPoincare.Master3.PriorResults` to elaborate the first proposed declaration type in the pinned project. Record which prerequisites Lean supplies and which smooth constructions still need proofs. Once the type and framing conventions are fixed, release **F3-E01** for `formalization/SmoothPoincare/Master3/SpinHost.lean`. If a prerequisite is missing, record it and continue with the strongest independently justified statement or the next ready formal task.
>
> Preserve my selected lead settings. You may dispatch up to two bounded `gpt-6.2-sol`/ultra E packets at once, each with a frozen statement and its own files. Continue through ready dependencies. For each accepted result, run `lake build` from `formalization/`, then `#check`, `#print` and `#print axioms` through the public import. Record the exact hypotheses and axioms, update the owning register and blueprint, and rebuild the blueprint after changes. Follow the repository’s public chat-capture workflow. At the next assessed milestone, report the checked declarations and the first remaining mathematical obligation.
