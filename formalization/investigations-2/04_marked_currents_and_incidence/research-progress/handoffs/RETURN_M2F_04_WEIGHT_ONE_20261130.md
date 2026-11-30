# M2F-04-E02 · Chamber weight one · Checked return

30 November 2026 (America/New_York), prepared for Edward B. Baker III with
OpenAI Codex assistance. Selected lead Astra/ultra and bounded E routing
Sol 6.2/ultra. Actual serving configuration unavailable. This E packet fixes
the finite sum, positivity hypotheses and target in the [request](REQUEST_M2F_04_WEIGHT_ONE_20261130.md)
(blob `e9735190ad9244cf4b38f95abedc681b9fa296ec`) and the [B01/E02 plan](../../research-plan/PLAN.md)
(blob `fabe0c0a86d6bd16e3020a6ff89024cd34e5a349`). Input checkout
`6f2dc19bfafd8acd4351a652b9194feb419c966d`.

## Manuscript hypotheses and sign

On the chosen oriented smooth Riemannian homotopy four-sphere, the positive
cut of the marked straightened end gives (Y=M\#\mathbb{CP}^2) with the
actual square-one line (L), a cap-integrable adapted (J), and the one
transverse zero circle (Z). The master section `sec:twisted-current` fixes
a twisted circle and exact tube. The cap has (b_1=0, b^+=1), and the
positive chamber at determinant (3h_L) supplies a current with cap degree
zero and Taubes's meridional pairing (+1). The reverse chamber argument
uses the displaced line pairing (-3) and the dimension-zero wall jump.
Positivity against the displaced and actual lines gives support missing a
neighborhood of (L). [Marked cap construction](../../../../../papers/investigations-2/03_lines_and_broken_fibrations/notes/LINE_B01_MARKED_CAP.md) · [Chamber calculation](../../../../../papers/investigations-2/03_lines_and_broken_fibrations/notes/CAP_DEGREE_AND_CHAMBERS.md) · [Li–Liu, Proposition 1.1](https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806607521332752386-1806607521332752386-a942e2bffaa4f78bbe49747c2516806d.pdf#page=5) · [Taubes, Definition 1.1, Theorem 2.2 and §7(f)](https://msp.org/gt/1999/3-1/gt-v3-n1-p08-p.pdf)

Stretching the radial end identifies (V=Y\setminus L) with the original
punctured sphere, so (H^1(V;\mathbb R)=H^2(V;\mathbb R)=0). For
\(d\alpha=\bar\omega\) there is a common period \(P=\int_Z\alpha\). For
each proper nonconstant (J)-holomorphic component with finite area and
compact closure in (V), the cutoff Stokes calculation identifies its
unweighted area with (n_iP>0), where (n_i\) is the signed boundary
degree of the exterior truncation. In the LINE proposition “Area and
components for a single circle,” the orientation is arbitrary and the
weighted boundary degree is ±1. The master uses the exterior orientation
matching Taubes's meridian, with weighted degree (+1). Every (n_i\) is
nonzero. Each component therefore meets a fixed transverse compact
meridian, and properness of the normalization gives finiteness. The replay
also gives a finiteness argument using one compactly supported annular
Thom test. [LINE manuscript, blob `ef7a71b347f18bd5778b8c30d55ea134d86ba0e4`](../../../../../papers/investigations-2/03_lines_and_broken_fibrations/manuscript/marked_caps_and_the_last_zero_circle.tex) · [Master manuscript, blob `ee58cb05bfc72cff6b639be210ae45989e23f541`](../../../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex#L1075) · [Period replay](../../../../../papers/investigations-2/03_lines_and_broken_fibrations/reviews/LINE_E06_PERIOD_REPLAY.md)

## Checked consequence and remaining specialization

`chamberWeights_eq_one` takes a finite set of component labels and two
strictly positive integer factors on each label, the multiplicity and the
degree. It compares the component count with the weighted sum by bounding
each summand below by one. The empty decomposition has total zero, so the
count is one. For its single component each factor is at least one and at
most their product, which is one.

`chamberWeights_of_positive_component_area` keeps multiplicities strictly
positive integers and degrees signed integers. It uses positivity of both
real factors in each weighted area term, the cast multiplicity and the
unweighted area (n_iP). The weighted area is (tP>0), where the total
signed degree (t\) is (1\) or (-1\). For (t=1), (P>0) forces every
(n_i>0). For (t=-1), (P<0) forces every (-n_i>0), and the
weighted sum of the negated degrees is one. Thus the positive integer
argument applies in both orientations and gives one component, of
multiplicity one, signed degree (t), and area |(P)|. The labels index
components themselves, so equal degrees do not identify distinct components.
[Lean module, blob `ae798997381701c50aab8d24565adca90b891d62`](../../../../SmoothPoincare/MasterTwo/ChamberWeights.lean)

Specialization in Lean still requires B01's geometric interface for the
same marked cap and the actual current. E02 needs typed suppliers for its
chamber construction and relative class, cap avoidance and compact
meridian test, enumeration with the actual multiplicities, equality of
the weighted integer sum with the meridional pairing, and the component
Stokes formula with strict positive area. For components meeting the cap,
the separate Thom subtraction in `componentAreaOfDegrees` is needed to
obtain (ba+nP). The finite statement applies to an already supplied
cap-disjoint decomposition and also to a supplied cap-disjoint remainder
with unit meridional pairing. [B01/E02 plan](../../research-plan/PLAN.md)

## Pinned package check

Lean `4.35.0-rc3` reported commit
`470d5ce1400764999581fd26d5d72b00d990b0f4`. The local mathlib checkout was
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry was
`788efe97894474c032de6dfb1289d515f613d15a`. The toolchain and manifest
matched the input checkout. The module imports
`Mathlib.Algebra.BigOperators.Ring.Finset`,
`Mathlib.Algebra.Order.BigOperators.Group.Finset`, and
`Mathlib.Basic.Real.Basic`.

- From `formalization/`, `lake env lean SmoothPoincare/MasterTwo/ChamberWeights.lean` passed without warnings.
- `lake build +SmoothPoincare.MasterTwo.ChamberWeights` passed with 933 jobs.

## Public type check

A temporary file importing the module directly gave these elaborated types.

```text
@chamberWeights_eq_one : ∀ {ι : Type u_1} {components : Finset ι} {multiplicity degree : ι → ℤ},
  (∀ i ∈ components, 0 < multiplicity i) →
    (∀ i ∈ components, 0 < degree i) →
      ∑ i ∈ components, multiplicity i * degree i = 1 →
        components.card = 1 ∧ ∀ i ∈ components, multiplicity i = 1 ∧ degree i = 1
@chamberWeights_of_positive_component_area : ∀ {ι : Type u_1} {components : Finset ι} {multiplicity degree : ι → ℤ}
  {P : ℝ} {total : ℤ},
  (∀ i ∈ components, 0 < multiplicity i) →
    (∀ i ∈ components, 0 < ↑(degree i) * P) →
      ∑ i ∈ components, multiplicity i * degree i = total →
        total = 1 ∨ total = -1 →
          0 < ↑total * P ∧
            components.card = 1 ∧ ∀ i ∈ components, multiplicity i = 1 ∧ degree i = total ∧ ↑(degree i) * P = |P|
```

The same audit separately instantiated the signed theorem at total (+1)
and total (-1), checking respectively (P>0) with area (P) and
(P<0) with area (-P).

## Axiom check

`#print axioms` returned `[propext, Classical.choice, Quot.sound]` for
both declarations. The first elaboration identified a deprecated real
import and a proposed product-equality lemma requiring `MulLeftMono ℤ`.
The pinned import path and the nonnegative-factor inequalities resolved
both without changing either statement.
