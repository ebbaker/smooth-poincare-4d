# QAF-F14 · Sparse shells and finite volume on one marked germ

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E reading for the owner's B03/B04 decisions. Serving variant and effective reasoning effort are unavailable to this helper. Checkout `fbe7858f6ab0ffae56e127fa352df0d6d0fecf6b`. Evidence comprises a comparison of the mathematical derivations and a pinned Lean check of the integration API and two measure consequences of signed Stokes. E05–E08 remain prospective owner tasks. [Owner 14 plan](../../research-plan/02_PLAN.md) · [Blueprint statements](../../../../blueprint-2/src/signed_disk_and_sparse_shells.tex)

Inputs by SHA-256 prefix are [TAM §12](../../../../../papers/investigations-2/10_tame_structures_and_punctures/manuscript/removal_of_a_puncture.tex) `931a9a64134e`, [E13](../../../../../papers/investigations-2/10_tame_structures_and_punctures/reviews/E13_RELATIVE_ACTION_20261202.md) `d6a647c31b18`, [E28](../../../../../papers/investigations-2/10_tame_structures_and_punctures/reviews/E28_GAP_GAUGE_CONTROL_20261202.md) `8d83ab146667`, [E29](../../../../../papers/investigations-2/10_tame_structures_and_punctures/reviews/E29_SPARSE_SHELL_ENERGY_20261202.md) `41301bf6935a`, [E30](../../../../../papers/investigations-2/10_tame_structures_and_punctures/reviews/E30_FINITE_ENERGY_ACTION_20261202.md) `2fe117db7c5a`, [master R04](../../../../../papers/master-2/notes/M2C_FINITE_VOLUME_AT_A_TAME_PUNCTURE_20261203.md) `0f371b2609f1`, [its E04 replay](../../../../../papers/master-2/research-progress/handoffs/RETURN_M2C_E04_TAME_VOLUME_20261203.md) `a89e9ce9f535` and the [2 December proof](../../../../../papers/master-2/brainstorm/notes/04_TAME_PUNCTURES_FINITE_VOLUME_AND_THE_NATIVE_GERM_20261202.md) `6e1634378285`.

## Fixed input and implications

Fix one positive smooth coordinate chart at \(q=0\), one smooth positive almost complex structure \(J\) over the whole ball and through its two-sided wall collar, and one smooth \(J\)-Hermitian metric \(g_J\), Euclidean at zero in coordinates adapted to \(J(0)\). Use Euclidean radii. The given smooth real primitive \(A\) on the punctured chart through the wall has \(F=dA\), with \(F_x(v,J_xv)>0\) at every \(x\ne0\) there and every \(v\ne0\). Both checks use the same \(A,F,J\) at every radius, on the original marked pole end at \(p\) and with both literal overlaps. Give \(S_r=\partial B_r\) its outward orientation and set \(h(r)=\int_{S_r}A\wedge F\) with no factor of \(1/2\).

Write \(F=H+B\) for the invariant and anti-invariant parts of \(J^*\). In a positive unitary coframe, \(H=\lambda_1e^{12}+\lambda_2e^{34}\) with \(\lambda_j>0\). Write \(\tau=\lambda_1+\lambda_2\), with fundamental form \(\Omega=e^{12}+e^{34}\). The real anti-invariant part is self-dual in this orientation and wedges to zero with every invariant two-form. Thus
\[
 |H|\le\tau,\qquad F\wedge\Omega=\tau\,dV,\qquad
 F\wedge F=(2\lambda_1\lambda_2+|B|^2)\,dV .
\]

| Check | Quantifier on the fixed data |
| --- | --- |
| B03 | \(L=\liminf_{r\downarrow0}G(r)<\infty\) for \(G(r)=r\inf_{u\in C^\infty(U_r,\mathbb R)}\lVert A-du\rVert_{L^\infty(U_r)}\), \(U_r=\{r<\lvert x\rvert<2r\}\). Equivalently, some \(M<\infty\) gives, for each \(\delta>0\), a radius \(0<r<\delta\) with \(2r<R\) and a smooth annular gauge of scaled norm at most \(M\). Use Euclidean norms, uniformly equivalent to \(g_J\) on the fixed wall ball. |
| B04 | Finite \(\int_{B_R\setminus\{0\}}F\wedge F\) on a small fixed wall ball. Equivalently, \(h\) is bounded below near zero, or bounded below along radii tending to zero. |
| Repair | For each sufficiently small prescribed neighborhood of zero, a smooth primitive \(A'\) over zero has \(dA'\) strictly taming the same \(J\) and agrees literally with \(A\) on its exterior and on an open gluing collar. The repair may depend on the neighborhood. |

B03 implies B04. B04 is equivalent to repair on these tame data. For all \(0<t<r\le R\),
\[
 h(r)-h(t)=\int_{t<|x|<r}F\wedge F>0.
\]
Here \(d(A\wedge F)=F\wedge F\) and the shell takes the negative of the inner sphere's outward orientation. A gauge contributes \(\int_{S_r}d(uF)=0\). The nonnegative density exhausts the full punctured ball, and monotonicity carries a lower bound on a sequence to all test radii. Conversely, for each radius choose a repair supported strictly inside \(B_r\). Then \(h(r)=\int_{B_r}(dA')^2>0\) and \(h_0=\lim_{r\downarrow0}h(r)\ge0\). A nonpositive \(h(r)\) anywhere in the fixed tame ball therefore forces \(h(t)\to-\infty\) as \(t\downarrow0\). A positive value at a single outer radius leaves the limit undecided. In the flat smooth model \(F=\omega_0\), \(A=\iota_x\omega_0/2\), the reference value is \(h(r)=\pi^2r^4\). [R04 and E04](../../../../../papers/master-2/research-progress/handoffs/RETURN_M2C_E04_TAME_VOLUME_20261203.md)

## Coefficients through B03 and B04

**B03/E05.** Choose \(r_i\downarrow0\) with \(G(r_i)\to L\) and smooth approximate infimizers \(P_i=A-du_i\) of scaled norm \(\le G(r_i)+\varepsilon_i\) with \(\varepsilon_i\downarrow0\). A uniform bound \(M\) suffices for energy. Choose increasing \(\chi_i\) zero through \(r_i\) and one from \(2r_i\), with derivative supported strictly inside \(U_{r_i}\), and choose a bump \(\eta_i\) there equal to one on this support. Compact Stokes gives \(\int\eta_i\tau\,dV=\int P_i\wedge d(\eta_i\Omega)=O(r_i^2)\), including the term with \(d\Omega\). On the entire ball,
\[
 E_i:=\int\chi_i^2F\wedge F
   =h(R)-2\int\chi_i\,d\chi_i\wedge P_i\wedge F .
\]
The gauge change in the transition integral is compactly supported exact. The \(H\)-term is bounded by \(CMr_i^{-2}\int\eta_i\tau\,dV\). Young's inequality gives \(\tfrac12E_i+CM^2\) for the \(B\)-term using shell volume \(O(r_i^4)\). Exhaustion gives finite volume and \(B\in L^2\) through all gaps, with arbitrary ratios of consecutive good radii. A second cutoff Stokes bound with the constant closed form \(\omega_*=\Omega(0)\) gives uniform control of \(\int\chi_iF\wedge\omega_*\). Use \(H\wedge\omega_*\ge c\tau\,dV\) and \(|B\wedge\omega_*|\le C|x||B|\,dV\) to get \(\tau\in L^1\). The derivative error \(\|d\chi_i\wedge F\|_1\le Cr_i(1+\|B\|_2)\) tends to zero, giving distributional closure of the \(L^1\) coefficient extension. [E29](../../../../../papers/investigations-2/10_tame_structures_and_punctures/reviews/E29_SPARSE_SHELL_ENERGY_20261202.md)

**B04/E07.** The square-volume identity gives \(B\in L^2\subset L^1\). Set \(s=|x|^2\), \(d^c_Js=-ds\circ J\), and \(D=dd^c_Js\). Since \(D(0)=4\omega_*\), its invariant part is uniformly positive on a fixed small ball \(B_a\). For smooth nondecreasing \(u_\varepsilon(s)\) zero through \(\varepsilon^2\) and one from \(4\varepsilon^2\), test with \(u_\varepsilon d^c_Js\). The derivative term \(u'_\varepsilon ds\wedge d^c_Js\) wedges nonnegatively with \(H\) and to zero with \(B\), since \(ds\wedge d^c_Js\) is invariant and its evaluation on \((v,Jv)\) is \(ds(v)^2+ds(Jv)^2\). Stokes gives
\[
 c\int_{B_a\setminus B_{2\varepsilon}}\tau\,dV
 \le\int_{S_a}F\wedge d^c_Js+C\int_{B_a\setminus\{0\}}|B|\,dV.
\]
The trace is integrable. For each compactly supported smooth test one-form \(\alpha\), choose a compactly supported scalar \(f\) with \(df(0)=\alpha(0)\), and put \(\beta=\alpha-df\). Then \(\beta=O(|x|)\), \(d\beta=d\alpha\). Testing off zero with \(d(\chi_\varepsilon\beta)\) leaves error at most \(C_\alpha\int_{U_\varepsilon}|F|\to0\). Thus \(\int\overline F\wedge d\alpha=0\) by dominated convergence. Once \(F\in L^1\) and \(dF=0\) off zero are known, this point test applies independently of the source of the coefficient estimate. [R04](../../../../../papers/master-2/notes/M2C_FINITE_VOLUME_AT_A_TAME_PUNCTURE_20261203.md) · [E04](../../../../../papers/master-2/research-progress/handoffs/RETURN_M2C_E04_TAME_VOLUME_20261203.md)

## Shared repair supplier and all-radius action

TAM E30 uses the same coefficient hypotheses in both branches of owner E06. Test with every normalized positive \(J\)-plane current \(T\) on \(K=\overline B_R\) that is closed against compact interior variations, with \(T(\omega_*)=1\). Include wall mass. E13's affine space is \(dA_b+d\Omega_c^1(\operatorname{int}K)\) for a smooth extension \(A_b\) of the prescribed wall primitive. The E13 radial estimate at an interior centre \(y\), with its frozen metric, gives uniform \(\mu_T(\overline B_e(y))\le Ce^2\). Completing the Hermitian square bounds the negative changed-plane evaluation by \(Ce^2\tau\), and anti-invariance bounds its other term by \(Ce|B|\). After smoothing at scale \(e<\delta\), the total inner loss on \(\overline B_\delta\) is bounded by
\[
 C\int_{B_{2\delta}}\tau\,dV+C\delta\|B\|_{L^2(B_{2\delta})}.
\]
It tends to zero uniformly in \(T,e\). On a fixed compact punctured region at least half the normalized mass sees the strict positive minimum, including the wall. Patch the closed convolution using a translation homotopy on a fixed matching annulus. Take a ball primitive and subtract a collar gauge using \(H^1(S^3;\mathbb R)=0\), to recover \(A\) literally there. These patched forms give uniformly positive wall action and E13 then gives the tame primitive. [E30](../../../../../papers/investigations-2/10_tame_structures_and_punctures/reviews/E30_FINITE_ENERGY_ACTION_20261202.md) · [E13](../../../../../papers/investigations-2/10_tame_structures_and_punctures/reviews/E13_RELATIVE_ACTION_20261202.md) · [Owner 10 pasting](../../../../SmoothPoincare/QAF/FillingApplication.lean)

For the same \(T,A\), let \(\tau_T\) be the radial pushforward of the positive punctured plane evaluation of \(F\), including wall mass, and \(\mathcal I_T=\tau_T((0,R])\). Put \(D_T(r)=T(d\chi_r\wedge A)=T(dA_b)-\int\chi_r\,d\tau_T\). The repair supported in \(B_r\) makes \(D_T(r)\ge0\) through the variation \((1-\chi_r)A'\). For \(2u\le r\), \(D_T(r)-D_T(u)\) integrates the two transition terms and the closed gap \([2u,r]\), including its atoms. Hence \(D_T^0=T(dA_b)-\mathcal I_T\ge0\) and \(0\le D_T(r)-D_T^0\le\tau_T((0,2r])\to0\) at all radii. The latter bound holds for varying profiles with the same inner and outer values and range in \([0,1]\).

B03 also supplies \(D_T^0\le2\Theta_T L\), where \(\Theta_T=\lim_{s\downarrow0}\mu_T(\overline B_s)/s^2\). With \(f=\chi'\), integration by parts in the radial mass function gives \(r^{-2}\int f(|x|/r)\,d\mu_T\to2\Theta_T\int_1^2u f(u)\,du\). The comass estimate bounds \(|D_T(r)|\) by \(G(r)(1+Cr^2)\) times this scaled integral. Exact annular gauges preserve the test because \(d\chi_r\wedge du=-d(u\,d\chi_r)\). Use the sequence approximating \(L\) and then nonnegative, unit-mass \(f\) supported near 1. The flat disk gives \(L=2,\Theta_T=1/R^2,D_T^0=4/R^2\). E28 keeps these values while the gauge limsup and scaled cubic curvature limsup diverge between the good shells. The 2 December anisotropic logarithm \(\log(|z_1|^2+|z_2|^4)\) has finite volume and \(G(r)\to\infty\) at every small radius by short-circle periods, even with the stated nonintegrable smoothly extending perturbation of \(J_0\). That example makes B04 strictly broader. [TAM §12](../../../../../papers/investigations-2/10_tame_structures_and_punctures/manuscript/removal_of_a_puncture.tex) · [E28](../../../../../papers/investigations-2/10_tame_structures_and_punctures/reviews/E28_GAP_GAUGE_CONTROL_20261202.md) · [Anisotropic example](../../../../../papers/master-2/brainstorm/notes/04_TAME_PUNCTURES_FINITE_VOLUME_AND_THE_NATIVE_GERM_20261202.md#a-case-outside-the-earlier-growth-bounds)

## Signed member and group controls

On the selected signed \(n=2\) minus member, \(A_{\rm sel}\) denotes the uncompressed primitive called \(B\) in the residual note. Keep the original pole, positive chart, outer overlap and two-sided inner overlap at \(S_a\setminus j_a(U)\). The note gives \(h_{A_{\rm sel}}(a)=h_*=\pi^2a^4\). The transported compact auxiliary ball \(J_*\) lies below \(S_b\), has \(r_-:=\min_{J_*}|x|>0\), and
\[
 \int_{J_*\cap B_a}(dA_{\rm sel})^2\ge m_J-\Phi_b+h_*>h_* .
\]
For every \(0<r<r_-\) this measured subregion lies in the shell between \(S_r\) and \(S_a\). Stokes forces \(h_{A_{\rm sel}}(r)\le\Phi_b-m_J<0\). That precludes positive-square repair with arbitrarily small support on this member. If it tames an extending \(J\), its volume diverges. If it has finite volume, it admits no such \(J\). A cap occupying the larger cut \(S_a\) still requires a separate test. Its residual Hopf or pinching criterion needs tangential data across the missing disk. [Residual volume bound](../../../../../papers/master-2/notes/SIGNED_N2_RESIDUAL_DISK_20261202.md#what-the-first-crossing-forces-for-this-b) `7255350b50e8` · [Construction and overlaps](../../../../../papers/master-2/notes/SIGNED_N2_INNER_HELICITY_AND_NATIVE_DISKS_20261202.md#a-changed-native-primitive-and-its-two-overlaps) `f9c3255cbd59`

The radial compression \(\Psi(rn)=\rho(r)n\), \(\rho(0+)=a\), \(\rho=r\) near \(b\), instead gives the pair \((\Psi^*A_{\rm sel},\Psi^*dA_{\rm sel})\) with finite volume, positive limiting helicity \(h_*\), and primitive \(O(r^{-1})\) from the bounded smooth source coefficients on the closed annulus and the derivative of \(\Psi\). The identity near \(b\) supplies the exterior match. Literal equality on the original two-sided inner overlap would require a separate comparison. Extending tame \(J\) for this compressed member requires one positive centre value \(I\) with \(\ell_n=\mathbb R P_n I n\) for every \(n\). This condition remains unverified for it. For the earlier E38 primitive \(A'\), compression at a cleared radius has negative limiting helicity and fails extending taming. The angular conjugation control preserves all radial helicities and annular masses yet can fail the antipodal characteristic-line test. [Signed compression and direction test](../../../../../papers/master-2/notes/SIGNED_N2_INNER_HELICITY_AND_NATIVE_DISKS_20261202.md) · [Angular control](../../../../../papers/master-2/brainstorm/notes/03_SIGNED_MINUS_N2_CONTINUATION_20261202.md#a-test-that-can-decide-this-construction)

The local arguments apply on the Poincaré spin and the Higman-group homology four-sphere. The spin retains the binary icosahedral group after van Kampen kills the spin circle. The balanced Higman presentation with trivial abelianization supplies the second example by Kervaire's dimension-four construction. Their groups survive puncturing. A qualifying globally marked member would paste to a positive exact filling with the original marked standard pole at \(p\). In the inherited recognition, the gluing has two transverse symplectic factor spheres meeting once positively, trivial normal bundles, a prescribed product germ and integral multiples of the common sphere area as spherical periods. Relative splitting gives smooth recognition, contradicting the nontrivial group on either control. A qualifying member on a type of unknown standardness remains an existence question. [E09 marked recognition](../../../../../papers/investigations-2/10_tame_structures_and_punctures/reviews/E09_REMOVAL_20261202.md) · [Gromov, §§2.4.A₁–A₂, p. 337](https://www.ihes.fr/~gromov/wp-content/uploads/2018/08/945.pdf#page=31) · [Kervaire, p. 68](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/kervsmoo.pdf#page=3)

## Pinned Lean check and first geometry obligation

The probe ran with `lake env lean` in `formalization/`, Lean `4.35.0-rc3` (`470d5ce14007`), mathlib `c55e6e786f49` and DifferentialGeometry `788efe978944`. It resolved `openCartesianForm_exteriorDerivative` for actual coefficient forms, `dyadicCutoff_abs_deriv_le` with bound \(2/r\) on the radial profile, `Distribution.ofFun_apply`, `Distribution.lineDerivOp_apply_apply`, `ContDiffBump.convolution_tendsto_right_of_continuous` and `LocalBallReplacement.paste`. The last takes a collar replacement with retained exterior coverage as input. `exteriorDerivative_helicity` proves \(d(A\wedge dA)=dA\wedge dA\). `helicity_eq_outerFlux_sub_volume_of_signedStokes` takes three integral operators and the signed Stokes identity as hypotheses. Both helicity declarations use `propext`, `Classical.choice` and `Quot.sound`. [Coordinate forms](../../../../SmoothPoincare/QAF/DyadicAnnulusForms.lean) · [Cutoff](../../../../SmoothPoincare/QAF/DyadicCutoff.lean) · [Helicity](../../../../SmoothPoincare/QAF/SignedHelicity.lean) · [Pasting](../../../../SmoothPoincare/QAF/FillingApplication.lean)

The first analytic integration obligation is a geometric statement for an actual smooth Cartesian three-form \(\beta\) on a neighborhood of the closed shell with \(0<t<r\le R\),
\[
 \int_{t<|x|<r}d\beta=\int_{S_r}\beta-\int_{S_t}\beta .
\]
Use actual coordinate top-degree integration and the outward sphere restrictions. The companion ball statement for forms smooth across zero gives E05's fixed-wall cutoff formula, E07's trace formula and E08's necessity with \(\beta=A'\wedge dA'\). The pinned module `DifferentialGeometry.Analysis.Integration.DivergenceTheorem.RegularSublevel` defines `DifferentialGeometry.Topology.Morse.integral_sublevel_divergence_eq_levelSet_flux_of_isCompact` for smooth vector fields on compact regular sublevels with metric surface flux. Its compiled module and `WeightedStokes` were absent from the cache, so this was a source-level check. A candidate bridge contracts the oriented coordinate volume by the vector field dual to \(\beta\), applies regular-sublevel divergence for \(|x|^2\) on the two ball sublevels after cutoff extension inside \(B_t\), and subtracts. It needs identification of \(d\beta\) with coordinate divergence and of normal flux with outward oriented tangential restriction on each sphere. The existing compact-support divergence proof gives a pattern for the first identification. [Compact-support conversion](../../../../SmoothPoincare/MasterTwo/WeightedFullGreen.lean)

The rest of E07 requires the local Hermitian decomposition, trace sign and distributional point estimate. The shared E06 obligation is relative current separation with the uniform moving-centre mass bound, integrated convolution loss and exact primitive gauge at the wall. E13 supplies the boundary-sensitive separation proof on paper, with Sullivan's Theorem I.7 as its absolute precedent. [E13](../../../../../papers/investigations-2/10_tame_structures_and_punctures/reviews/E13_RELATIVE_ACTION_20261202.md) · [E30](../../../../../papers/investigations-2/10_tame_structures_and_punctures/reviews/E30_FINITE_ENERGY_ACTION_20261202.md)

### Checked measure consequences of supplied shell Stokes

Take \(\mu\) to be the measure with density \(F\wedge F\) relative to the positive coordinate volume, using `Measure.withDensity` for the nonnegative coefficient. The first declaration covers exhaustion of the nested shells from a cofinal sequence once signed Stokes supplies their masses. The second gives the strict signed obstruction by comparison with a measured subregion. Checked both with `lake env lean` and `#print axioms` on the excerpt below. Each uses only `propext`, `Classical.choice` and `Quot.sound`.

```lean
import Mathlib.MeasureTheory.Measure.Continuity
import Mathlib.Tactic.Linarith

open MeasureTheory

/-- Exhaustion of the signed flux budget once Stokes supplies the shell masses. -/
theorem finite_measure_iUnion_iff_lowerBound_of_shellMass {X : Type*} [MeasurableSpace X]
    (μ : Measure X) (shell : ℕ → Set X) (h : ℕ → ℝ) (outer : ℝ)
    (h_mono : Monotone shell)
    (h_stokes : ∀ i, μ (shell i) = ENNReal.ofReal (outer - h i)) :
    μ (⋃ i, shell i) < ⊤ ↔ ∃ lower : ℝ, ∀ i, lower ≤ h i := by
  constructor
  · intro finite
    refine ⟨outer - (μ (⋃ i, shell i)).toReal, fun i => ?_⟩
    by_cases h_nonnegative : 0 ≤ outer - h i
    · have bound := ENNReal.toReal_mono finite.ne (measure_mono (Set.subset_iUnion shell i))
      rw [h_stokes, ENNReal.toReal_ofReal h_nonnegative] at bound
      exact sub_le_comm.mp bound
    · exact (sub_le_self _ ENNReal.toReal_nonneg).trans (by linarith)
  · rintro ⟨lower, h_lower⟩
    rw [h_mono.measure_iUnion]
    have bound : (⨆ i, μ (shell i)) ≤ ENNReal.ofReal (outer - lower) := by
      refine iSup_le fun i => ?_
      rw [h_stokes]
      exact ENNReal.ofReal_le_ofReal (sub_le_sub_left (h_lower i) outer)
    exact bound.trans_lt ENNReal.ofReal_lt_top

/-- A subregion with square mass exceeding the outward flux forces negative inner flux. -/
theorem innerFlux_neg_of_measuredExcess {X : Type*} [MeasurableSpace X]
    (μ : Measure X) {witness shell : Set X} {inner outer : ℝ}
    (h_subset : witness ⊆ shell)
    (h_stokes : μ shell = ENNReal.ofReal (outer - inner))
    (h_excess : ENNReal.ofReal outer < μ witness) : inner < 0 := by
  by_contra! h_inner
  have bound := h_excess.trans_le (measure_mono h_subset)
  rw [h_stokes] at bound
  exact bound.not_ge (ENNReal.ofReal_le_ofReal (sub_le_self _ h_inner))

#print axioms finite_measure_iUnion_iff_lowerBound_of_shellMass
#print axioms innerFlux_neg_of_measuredExcess
```
