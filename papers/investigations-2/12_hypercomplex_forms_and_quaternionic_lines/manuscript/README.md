# Manuscript

[Quaternionic lines, hypercomplex forms and the class of a puncture](quaternionic_lines_and_hypercomplex_forms.tex) began with the Claude R01/R02 draft for Edward B. Baker III. The current edition incorporates the independent R03 readings, corrected conventions, the quadratic counterexample and the developing-map energy criterion. The [register](../research-progress/REGISTER.md#r03-results-and-dispositions) records the evidence for each component. The table below describes the original rounds.

| Part | Content | Derivation and check |
| --- | --- | --- |
| §1 | The author's three questions and the answers in brief; what is new | [Placement evaluation](../brainstorm/notes/claude/PLACEMENT_EVALUATION_20261202.md) |
| §2 | The algebra bundles \(\mathbb H_\pm\); the tangent bundle as a line over each; the hypercomplex form of a one-form as a quotient of vectors (Propositions 2.2 and 2.4) | [Check script](../numerics/claude/check_quaternionic_lines.py), groups 1 and 2 |
| §3 | The two derivatives and the Beltrami form of positivity (Proposition 3.1); the plane function of a two-form on \(Z_+\times_MZ_-\) (Proposition 3.2); the relation to ambitwistors | Groups 3 and 4 |
| §4 | Unit spinors and the principal \(SU(2)\) bundle; a zero-free self-dual form as the square of a spinor (Lemma 4.1); closedness as the equation \(D_{b_\psi}\psi=0\) (Proposition 4.2); where the content is | Groups 5 and 6. The step to a general metric is not covered by the script |
| §5 | The class of a puncture: the sum formula (Proposition 5.3), the two punctures (Theorem 5.5), a surface that contains the line (Proposition 5.6), the twistor-section theorem of 10 without the theorem of McDuff (Corollary 5.7) | Group 7 evaluates degrees in examples. Imports: Shiffman's theorem through the proof in 10; the Pontryagin number of \(\Lambda^+\) |
| §6 | Flat models: the Maurer–Cartan coframe (Proposition 6.1); closed self-dual forms as q-holomorphic functions (Proposition 6.2); developing immersions (Proposition 6.4); the matrix \(E\) and the maximum principle (Proposition 6.5); Zorich's theorem and the Schoenflies problem (Proposition 6.6) | Groups 8, 10 and 11. Imports: the relative theorem for open invariant relations; Zorich's theorem, read in the abstract |
| §7 | The kernel-line map of the pole triple (Proposition 7.1) | Group 9. Handed to 01 and 02 |
| §8 | Round R02. What needs no spin structure; the sum formula on any closed oriented four-manifold (Proposition 8.1); frames and closed frames on the punctured manifold, the pole kernel, its polar decomposition and distortion, rigidity of the hyperkähler case (Proposition 8.3); the flat kernel as a square (Proposition 8.4); the two-point form of the ambitwistor picture (Remark 8.5); three versions of the q-holomorphic equation and what can be imported from Joyce and Widdows (Proposition 8.6, Remark 8.7); addendum: Lee forms and the connections of Widdows (Proposition 8.8) | Groups 14 and 15. [Record of R02](../notes/claude/SECOND_ROUND_LOCAL_SPINORS_CLOSED_FRAMES_20261202.md) |
| §9 | Round R02. Poles of higher order and the Laurent filtration (Proposition 9.1); explicit zeros and zero circles with their classes (Proposition 9.2); the classes of the zero set of a pole form add up to zero (Corollary 9.3); parity and a numerical observation (Remark 9.4); recognition with a pole of higher order (Proposition 9.5) | Groups 12 and 13; exploration script |
| §10 | Limits, controls, reading levels, and what would count as progress | Source receipts of the [first](../../../../references/claude/SOURCE_NOTES_HCX_FIRST_ROUND_20261202.md) and [second](../../../../references/claude/SOURCE_NOTES_HCX_SECOND_ROUND_20261202.md) round |

A build in the session's cloud workspace after round R02 gave 26 pages and 35 cited records (17 and 27 after round R01), with no warnings about references or citations. The repository's build tool has no entry for this manuscript and was not run. Corollary 5.7 is cited in Remark 7.9 of the [manuscript of 10](../../10_tame_structures_and_punctures/manuscript/removal_of_a_puncture.tex) and in the proof of Theorem 1.6 of the [master manuscript](../../../master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex).

After the addendum to round R02 (Remark 8.7 revised, Proposition 8.8 added, the text after Proposition 9.1 extended; written when the text of Widdows's thesis had been read) the build gave 28 pages and 35 cited records, again with no warnings about references or citations. No statement was renumbered.

## R03 checked reading copy

2 December 2026. The selected Codex lead built the revised TeX and canonical bibliography from clean copies in a fresh temporary directory with `latexmk -pdf -halt-on-error`. The manuscript and bibliography were compared byte-for-byte with the working sources again after the build. The PDF has 33 pages and 35 bibliography entries; the final TeX and BibTeX logs had no undefined references or citations, BibTeX warnings or overfull boxes. Ghostscript processed all pages successfully. No result is labelled established in Lean. The local reading copy was saved at `output/pdf/12_hypercomplex_forms_and_quaternionic_lines/quaternionic_lines_and_hypercomplex_forms.pdf`. [R03 manuscript source](quaternionic_lines_and_hypercomplex_forms.tex) · [Closing note](../continuation-notes/CLOSING_20261202.md)

| Input or output | SHA-256 |
| --- | --- |
| Manuscript TeX | `95238e1da370571c2d5814c2da60cba00c1c57a5a4d2ac46010aa15541dd0ef9` |
| Canonical bibliography | `e2e49ca581f98d8de92d72468426775d5d855c78574f4c3e24843c22f7a9401f` |
| Reading PDF | `6617105452f4d952173f99b91fc33a9f0f8c91a37419df675ce1b1c6c82f8c71` |
