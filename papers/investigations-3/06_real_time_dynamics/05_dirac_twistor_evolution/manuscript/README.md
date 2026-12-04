# The chiral twistor energy on homotopy four-spheres

*Stationary pairs and inertial evolution*. Working draft for Edward B. Baker III, 4 December 2026. [Editable LaTeX](inertial_twistor_energy.tex) · [Compiled reading copy](../../../../../output/pdf/06_real_time_dynamics/05_dirac_twistor_evolution/inertial_twistor_energy.pdf)

Theorem 3.1 characterizes smooth constrained critical pairs by conformal variation at a compulsory spinor zero. Corollary 4.2 derives strict initial decrease at every nonzero-defect release, conditional on local existence. Proposition 5.1 computes the loss of metric coercivity. Theorem 6.2 uses the weak damped equation and compactness on unit time intervals to obtain a recognizing limit. Appendix A evaluates both forces on a known round sphere.

The lead was configured as gpt-6.2-astra/ultra with bounded gpt-6.2-sol/ultra checks. The draft uses checkout 515d7317ac2f and the working-tree [force derivation](../notes/01_ROUND_ACCELERATION_20261204.md) (Git blob 009d365c91c3), [symbol calculation](../research-progress/handoffs/06_RETURN_RTS_E02_20261204.md) (10e8ac20830a) and [endpoint assessment](../reviews/01_CAUCHY_AND_RECOGNITION_20261204.md) (9209f887a2cf). The [series-1 manuscript](../../../../investigations-1/03_first_order_twistor/02_dirac_and_twistor_spinors/manuscript/dirac_twistor_and_yamabe_rigidity.tex) (1dbbdc5038e4) supplies the spatial recognition and concentration arguments. The stationarity theorem and the compact-interval proof were worked out during drafting. All are written analytic results. Existence for the coupled Cauchy problem remains open.

Run the branch build from the repository root.

```sh
python3 -B tools/build_manuscripts.py 06_real_time_dynamics/05_dirac_twistor_evolution
```

The 11-page PDF was also built in a fresh temporary directory from the manuscript source and the bibliography at checkout 515d7317ac2f. Its extracted page text matched the reading copy. All references resolved. The final LaTeX and BibTeX logs had no warnings, and all pages were rendered and inspected.
