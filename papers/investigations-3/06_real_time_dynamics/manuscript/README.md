# Real-time geometric evolution and smooth recognition of the four-sphere

[Read the parent manuscript](../../../../output/pdf/06_real_time_dynamics/real_time_geometric_evolution.pdf) · [Editable LaTeX entry point](real_time_geometric_evolution.tex) · [Continuation at drafting](../continuation-notes/02_AFTER_THE_SYNTHESIS_20261204.md)

Working draft for Edward B. Baker III, 4 December 2026. Sections 1–2 give the orbit criterion, the fixed-point and compact-interval reformulations, the obstruction to a single attracting round pair, and linear attraction to the stationary subspace. Sections 3–8 derive the results of the six children. Sections 9–10 give the outstanding challenges and compare what each equation delivers.

Section 2 gives zero transverse spectral infimum at the specified round twistor with one simple zero. The smooth shell variations lie exactly perpendicular to the full closed kernel. Section 7 records a separate round orbit with a moving zero and the failure of the tested once-spatially-commuted differential bound on linearized initial jets. [Round transverse gap calculation](../notes/01_RTD_B04_ZERO_TRANSVERSE_GAP_20261204.md) · [Moving-zero calculation](../05_dirac_twistor_evolution/notes/02_RTS_B02_MOVING_SIMPLE_ZERO_20261204.md)

The [normalized metric–spinor analysis](../../07_normalized_metric_spinor/manuscript/README.md) is integrated into §§2 and 7 from revision `0290fe0d41f9`. The trace-free Ricci penalty detects the narrow cutoff, while the separating-neck construction defeats compactness at bounded cost. The sharp \(32\pi^2\) threshold applies to excess cost for inflation in one Euclidean chart with a fixed kernel-free background. Sections 2 and 7 specify compact-interval recognition for the original law and the conditional passage for a vanishing penalty.

## Scientific inputs

The following are the complete child manuscripts used at Git revision `c1480ff8cd4522533b7fd4dbedbbab78ec531409`. The parent [source index](../references/README.md) and child bibliographies record the primary theorems and geometric conventions. Reading links inside the parent PDF open the relevant sections of the sibling PDFs in the repository's output directory.

| Editable child manuscript | Principal analytical results | Input SHA-256 prefix |
| --- | --- | --- |
| [One marked pole](../01_punctured_hypercomplex_waves/manuscript/the_linearized_nijenhuis_wave.tex) | Exact transverse symbol (§3), damped profile and failure of compactified \(C^6\) convergence (§§5–6), smooth attachment (Appendix A). | `4026b4c1c306` |
| [Two marked punctures](../02_two_puncture_form_flows/manuscript/propagation_and_relative_repair.tex) | Flat heat criterion (§2), finite propagation (§3) and relative cutoff under full-form \(o(1)\) decay (§4). | `f9581657a087` |
| [Inertial Weyl metrics](../03_inertial_weyl_metrics/manuscript/inertial_chiral_weyl_energy.tex) | Principal Hessian on the fixed transverse space (§2), loss for fixed-round forcing (§3) and the frozen graph energy (§4). | `f1baccbe866f` |
| [Hyperbolic Yang–Mills](../04_hyperbolic_yang_mills/manuscript/hyperbolic_yang_mills_and_chiral_reconstruction.tex) | Recognition at a perfect connection (§2), signed mismatch (§§3–4), two-sided smooth crossing (§5) and conserved excess (§6). | `d741938dda52` |
| [Coupled Dirac–twistor evolution](../05_dirac_twistor_evolution/manuscript/inertial_twistor_energy.tex) | Classification of all smooth critical pairs (Theorem 3.1), nodal degeneration (Proposition 5.1) and compact-interval attainment (Theorem 6.2). | `8cddb6a89115` |
| [Expanding Einstein metrics](../06_expanding_einstein_metrics/manuscript/conformal_infinity_and_smooth_recognition.tex) | Prescribed compact conformal boundary (Theorem 2.2), de Sitter graph (Theorem 3.2), and global nonround example (Theorem 5.1). | `03bda0aa0657` |

The three editable section files are [punctured evolutions](punctured_evolution.tex), [metric and connection curvature](curvature_evolution.tex), and [spinors and conformal infinity](spinors_and_infinity.tex). The lead integrated the arguments and the four bounded readings in the [synthesis handoff](../research-progress/handoffs/13_RETURN_RTD_SYNTHESIS_20261204.md). Configuration recorded for this draft was gpt-6.2-astra at ultra effort for the lead and gpt-6.2-sol at ultra effort for the bounded readers.

From the repository root, build the parent reading copy with the following command. In a fresh checkout, the six child PDFs can be built using the same command with their branch directories appended to the parent branch name.

~~~sh
python3 -B tools/build_manuscripts.py 06_real_time_dynamics
~~~
