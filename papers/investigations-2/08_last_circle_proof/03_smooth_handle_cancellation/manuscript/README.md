# Smooth handle cancellation on homotopy four-spheres

[Read the manuscript (PDF)](../../../../../output/pdf/08_last_circle_proof/03_smooth_handle_cancellation/smooth_handle_cancellation.pdf) · [Edit the main LaTeX source](smooth_handle_cancellation.tex)

Working draft for Edward B. Baker III, revised 3 December 2026. Sections 1–2 introduce signed versus geometric intersection, the universal filling criterion, and relative recognition on a parametrized puncture. Sections 3–5 derive the named cancellation, the two meridian bounds, and the remaining compression problem. Figure 1 shows the prescribed disk collar. Section 6 derives the parallel integrability criterion. The appendix collects the local framing calculation, the two group controls, and the finite search bounds.

## Derivations and sources

| Manuscript | Investigation record |
| --- | --- |
| [Filling and recognition](recognition.tex) | [Middle-level complement](../notes/E08_COMPLEMENT.md) · [Marked puncture](../notes/E09_PUNCTURE.md) |
| [The signed trace](native_trace.tex) | [First cancellation](../notes/E14_COLUMN.md) · [Second-column test](../notes/E16_SECOND_COLUMN.md) · [Drilled pair](../notes/E17_FINAL_DUAL.md) |
| [Peripheral spheres](peripheral_surfaces.tex) | [Sharp three-point construction](../research-progress/handoffs/RETURN_E21_RELAXED_REPLAY.md) · [Nine-term certificate](../research-progress/handoffs/RETURN_E22_RECIPROCAL.md) · [Attaching isotopy and independent reading](../research-progress/handoffs/RETURN_E24_LAST_REVIEW.md) |
| [Common torus and its compression](common_torus.tex) | [E25–E32 derivations and non-author readings](../research-progress/REGISTER.md#b14-reopened-on-a-simultaneous-construction-2-december-2026) |
| [Integrability on the puncture](hypercomplex_comparison.tex) | [Companion investigation](../../../12_hypercomplex_forms_and_quaternionic_lines/01_punctured_hypercomplex_integrability/README.md) · [Native seam](../research-progress/handoffs/RETURN_E04_SEAM.md) · [Replacement flat cap](../research-progress/handoffs/RETURN_E07_CAP.md) |
| [Supporting evidence](supporting_geometry.tex) | [Whitney chart](../notes/E05_WHITNEY.md) · [Published cancellation check](../research-progress/handoffs/RETURN_E13_GNS_SOURCE.md) · [Source audit](../reviews/SETUP_SOURCE_AUDIT_20261202.md) |

The [parent investigation](../../README.md), [certificate construction](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md), [based contractions](../../../../master-2/notes/SIGNED_N2_INNER_HELICITY_AND_NATIVE_DISKS_20261202.md), [named-sphere study](../../01_named_spheres_and_variants/README.md) and [embedded-surfaces study](../../../09_embedded_surface_disproof/README.md) supply the neighboring results cited in the text. The shared [project bibliography](../../../../../references/references.bib), [series bibliography](../../../reviews/NEW_ROUTE_SOURCES_20261202.bib) and [draft bibliography](shc_sources.bib) give the primary references.

The source baseline is `116de6f9c81dbc47cefe2097cef5842a14e3ef58` plus the subsequent [SHC register](../research-progress/REGISTER.md) through E32. Its pre-manuscript SHA-256 is `b1af908c34ec3eef8f36bafcda165d23f5698dae96a2eba3bc6a0f7e391d4868`. The series records working proofs, independent readings and requests for formalization in that register.

## Companion manuscripts

On the original level the sharp reciprocal spelling now gives an upper attachment with three belt intersections and one positive auxiliary intersection. Both constrained three-point minima are attained. Allowing the auxiliary count to change leaves the smooth singleton open. [Relative handle proof](../../../14_andrews_curtis_and_handle_presentations/03_relative_handle_moves_and_word_lifts/manuscript/README.md)

- [Inherited Whitney pairs and the disk exterior](../01_inherited_whitney_pairs/manuscript/README.md)
- [Signed relator paths and partial fillings](../02_signed_presentation_bridge/manuscript/README.md)
- [Partial carves and smooth recognition](../03_carving_presentations/manuscript/README.md)

## Build the reading copy

From the repository root, run `python3 tools/build_manuscripts.py 08_last_circle_proof/03_smooth_handle_cancellation`.
