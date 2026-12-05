# Twistor defect and trace-free Ricci curvature on smooth homotopy four-spheres

Working manuscript drafted for Edward B. Baker III, 4 December 2026. Read the [paper (PDF)](../../../../output/pdf/07_normalized_metric_spinor/normalized_metric_spinor.pdf) or its [LaTeX source](normalized_metric_spinor.tex). The opening question is whether a near-minimizing sequence can retain a smooth metric and a unit positive twistor on the four-manifold where it began.

| Passage | Argument |
| --- | --- |
| [§§1–2](normalized_metric_spinor.tex) | The normalized conformal quotient, the compulsory spinor zero and smooth recognition. |
| [§§3–4](concentration.tex) | The narrow and wide transitions, separating volumes, the sharp nonradial inflation threshold on a flat ball, and the equality budget. |
| [§§5–7](selection.tex) | The slope of the unrestricted infimum, the fixed-parameter conformal force, its removal, and an equivalent compact selection criterion on the original manifold. |
| [Appendix A](round_variation.tex) | The second variation at the round pair and its value on the specified transverse shear sequence. The [bounded shear return](../research-progress/handoffs/06_RETURN_E02_ROUND_SHEAR.md) gives its input and normalization. |

The scientific input is NMS-M1 at `0290fe0d41f9`. The [register](../research-progress/REGISTER.md) records the independent profile, force, threshold and marked replays at their individual scopes. The [reference map](../references/README.md) gives the source of the parallel Ricci observation and the primary passages used in the proofs. OpenAI Codex assisted with the manuscript using the recorded gpt-6.2-astra/ultra lead configuration and bounded gpt-6.2-sol/ultra assignments. The [continuation note](../../../master-3/continuation-notes/08_AFTER_CURVATURE_COST_AND_SELECTION_20261204.md) begins with unrestricted selection.

Build from the repository root with the shared bibliography.

```sh
python3 tools/build_manuscripts.py 07_normalized_metric_spinor
```
