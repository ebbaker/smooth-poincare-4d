# M2F-01-E03-R · Smooth values and weighted primal nulls

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen E03-R request specifies GPT-6.2 Sol/ultra. The actual serving model and effort are unavailable. Input checkout `2369602547e459b0f671792466ac364995da1868`. [Frozen request](REQUEST_M2F_01_SOBOLEV_ADJOINT_20261130.md) · [Reviewed atlas and Green identity](../../notes/B02_ATLAS_JETS_AND_GREEN_20261130.md)

## Result

Work on the original smooth boundaryless puncture with the reviewed smooth Riemannian metric, marked radius, physical volume and negative chirality. The results hold for each real weight $\delta$ and use the original global compact source and target tests. Let $(V,J)$ represent a completed potential $z$, with $V=a^{\sharp_h}$ almost everywhere for a supplied smooth one-form $a$. [Lean module](../../../../SmoothPoincare/MasterTwo/WeightedNullRegularity.lean)

- `RepresentsMarkedCovariantJet.smooth_covariant_eq_of_smooth_value` proves $J=\nabla^h a^{\sharp_h}$ almost everywhere. A localized compact smooth form agrees with $a$ and its covariant derivative on an open neighborhood. Weak covariant Green identities on a compactly supported direction compare these two fields against every smoothly multiplied test section. The scalar distributional fundamental lemma gives almost-everywhere equality of each frame pairing. A countable subcover gives equality of the derivative tensors on the puncture.
- `smooth_energy_and_error`, `smooth_energy` and `representsMarkedPotential_of_smooth_jet` give the squared physical error, the exact diagonal energy $\|z\|^2$, and the original mixed Sobolev pairings. `hasFinitePoleGaugeSobolevNorm_of_integrable_energy` gives both weighted $L^2$ slots of `HasFinitePoleGaugeSobolevNorm`. The proof uses the actual cylindrical density $r^{-4}dV_h$ and positivity of both radial factors.
- `exists_smooth_approximation` gives a single sequence of original compact smooth forms converging to $z$ in the completion and to $a$ in the squared weighted physical value/derivative error. Its terms have integrable error.
- `smooth_operator_eq_zero` derives the pointwise classical equation from completed kernel membership. On an open neighborhood where the compact localization has the same jet, its target energy is bounded by twice the target energy of an approximation plus sixteen times its jet error. The global integrals of both terms tend to zero. The continuously varying target energy and positivity of volume on open sets then give the claimed local vanishing.
- `smooth_primalNull_of_fullTranspose` uses the existing full Green identity to derive completed kernel membership from the exact compact transpose tests. It gives `RepresentsMarkedPotential` and `IsMarkedSmoothPrimalNull` for the same $a$. `markedGauge_regular_of_smooth_distributional_value` packages this as the regularity input in the marked inverse criterion.

## E03-R2 · Zero represented value

For any joint representative at any real weight, `RepresentsMarkedCovariantJet.eq_zero_iff_value_ae_zero` identifies $z=0$ with $V=0$ almost everywhere for the original physical volume. The forward implication compares with the compact zero test. The reverse identifies the derivative of the zero smooth form and applies the exact energy equality. The equivalence has no kernel premise and supplies the zero test for a distribution carried between weights.

## Remaining analytic input

The final supplier assumes that every represented physical value in the full compact transpose null equation agrees almost everywhere with a smooth one-form on this same puncture. Its premise is an interior elliptic regularity assertion in the geometric representation. A chart proof applies local regularity for a smooth square first-order elliptic system to the original distributional tests and identifies the smooth local representatives on overlaps. The Lean implication above requires the resulting smooth value alone. The weighted approximation, covariant derivative identification, finite weighted energy and classical null equation then follow. Uniform scaled annular estimates and the adjoint regularity on either manifold are separate. [Manuscript A1, §2](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md) · [Lockhart–McOwen, estimate (2.4) and parametrix discussion](https://www.numdam.org/article/ASNSP_1985_4_12_3_409_0.pdf#page=13)

## Verification

The pinned `lake build +SmoothPoincare.MasterTwo.WeightedNullRegularity` passed on Lean `v4.35.0-rc3` with E03-R2 included. All ten public declarations print only `propext`, `Classical.choice` and `Quot.sound`. The module and this return are the two files owned by the packet.
