# Quaternionic annular fillings and the last puncture of a homotopy four-sphere

[Manuscript source](quaternionic_annular_fillings.tex) · [Draft history](../DRAFT_HISTORY.md) · [Sole progress register](../research-progress/REGISTER.md) · [References and inspected passages](../references/README.md)

Working draft of 1 December 2026, prepared for Edward B. Baker III with OpenAI Codex assistance. The scientific inputs are the original marked atlas and QAF rounds R01–R09 on the working tree based on ec84b4dcc674 and R10–R13 based on 4e1ddafcd42a. Bounded derivations and non-author replays used the authorized gpt-6.2-sol/ultra assignments. The exact serving configuration of the lead was unavailable. These are analytical results. The construction on the original puncture covers an explicit open region, and the universal construction leaves one extra ordinary point.

| Scientific argument | Derivation and independent check |
| --- | --- |
| Marked symplectic recognition at the original pole, §1 | [POLE relative splitting and return to the pole](../../../01_chiral_transfer_and_pole_forms/references/A2_ORIGINAL.md), [master manuscript](../../../../master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex) and [parent manuscript](../../manuscript/last_circle_and_smooth_recognition.tex) |
| Relative framing and twice-punctured existence, §2 | [One-point derivation](../notes/ONE_REMAINING_POINT_20261201.md), [clutch replay](../research-progress/handoffs/RETURN_E13_FRAME_REPLAY_20261201.md) and [relative-theorem replay](../research-progress/handoffs/RETURN_E16_PUNCTURE_PINCH_REPLAY_20261201.md) |
| Dyadic shell, exact Hopf profile and tangential \(1/10\) test, §3 | [Shell replay](../research-progress/handoffs/RETURN_E16_PUNCTURE_PINCH_REPLAY_20261201.md) and [one-cut matching replay](../research-progress/handoffs/RETURN_E19_ONE_CUT_REPLAY_20261201.md) |
| The angular disk, quantifiers and distortion control, §4 | [Construction](../research-progress/handoffs/RETURN_E20_APERTURE_20261201.md) and [independent replay](../research-progress/handoffs/RETURN_E21_APERTURE_REPLAY_20261201.md) |
| Signed flux on the actual aperture and its attainable range, §4 | [Negative-volume test](../research-progress/handoffs/RETURN_E23_SIGNED_VOLUME_20261201.md), [signed disk bound](../research-progress/handoffs/RETURN_E24_DISK_FLUX_20261201.md), [volume relocation](../research-progress/handoffs/RETURN_E26_VOLUME_RELOCATION_20261201.md) and [native protected volume](../research-progress/handoffs/RETURN_E27_NATIVE_BUDGET_20261201.md), [signed Stokes replay](../research-progress/handoffs/RETURN_E25_STOKES_REPLAY_20261201.md) and [flux-range replay](../research-progress/handoffs/RETURN_E28_FLUX_RANGE_REPLAY_20261201.md) |
| Exact native flux with negative action on a positively oriented periodic orbit, §4 | [Native tube and inverse transport](../research-progress/handoffs/RETURN_E29_PERIODIC_TUBE_20261201.md), [disk lower bound](../research-progress/handoffs/RETURN_E22_NATIVE_ORBIT_20261201.md) and [replay](../research-progress/handoffs/RETURN_E33_PERIODIC_REPLAY_20261201.md) |
| Filling via full transverse area, the exit action and a bounded generator, §4 | [Transit comparison](../research-progress/handoffs/RETURN_E30_TRANSIT_COMPARISON_20261201.md), [graph](../research-progress/handoffs/RETURN_E31_TRANSVERSE_GRAPH_20261201.md), [exit interpolation](../research-progress/handoffs/RETURN_E32_EXIT_GENERATOR_20261201.md), [flow/graph replay](../research-progress/handoffs/RETURN_E34_TRANSIT_REPLAY_20261201.md) and [exit replay](../research-progress/handoffs/RETURN_E35_GENERATOR_REPLAY_20261201.md) |
| Smooth ball realizing the whole adverse tube and a changed native exterior matching its thick complement, §4 | [Filled comparator](../research-progress/handoffs/RETURN_E36_FILLED_TUBE_20261201.md), [framing and volume replay](../research-progress/handoffs/RETURN_E37_FILLED_REPLAY_20261201.md), [changed exterior](../research-progress/handoffs/RETURN_E38_MATCHED_COMPLEMENT_20261201.md) and [gate replay](../research-progress/handoffs/RETURN_E39_MATCHED_REPLAY_20261201.md) |
| Flat Fueter equation versus geometric transport, §§5–6 | [Originating annular calculation](../../brainstorm/notes/FUETER_FILL_FROM_THE_DISTANT_SPHERE_20261201.md), [north chart and box replay](../research-progress/handoffs/RETURN_E03_OPENING_REPLAY_20261201.md) and [seam and center replay](../research-progress/handoffs/RETURN_E07_CAP_REPLAY_20261201.md) |
| Positive boundary classes at the actual circle surgery and changed cap, §7 | [Native derivation](../notes/NATIVE_SECOND_CAP_20261201.md), [whole-cut obstruction replay](../research-progress/handoffs/RETURN_E07_CAP_REPLAY_20261201.md) and [changed-window replay](../research-progress/handoffs/RETURN_E11_WINDOW_REPLAY_20261201.md) |
| Remaining implications, §8 | [Research handoff on the matched opening](../continuation-notes/RESUME_MATCHED_OPENING_20261201.md) |

Build from the repository root with the following command.

```sh
python3 tools/build_manuscripts.py 08_last_circle_proof/02_quaternionic_annular_fillings
```

The build writes the PDF to `output/pdf/08_last_circle_proof/02_quaternionic_annular_fillings/quaternionic_annular_fillings.pdf`.
