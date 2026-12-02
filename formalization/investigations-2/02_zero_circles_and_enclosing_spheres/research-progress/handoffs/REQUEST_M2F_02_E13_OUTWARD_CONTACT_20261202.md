# M2F-02-E13 · Relative filling at the given outward contact cut

Request revision 1, 2 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex assistance. Working checkout `44c0369197dd90aa55b7dd208a9f2394049eaf0e`. Selected lead GPT-6.2 Astra/ultra. Bounded execution routing is GPT-6.2 Sol/ultra. Actual serving telemetry is unavailable. This is an E packet under B02. The cut, normalized end interface, sphere quotient calculation, local filling theorem and output are fixed. [Owner register](../REGISTER.md) · [Owner plan](../../research-plan/PLAN.md)

Use Lean `v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a` as pinned in the package. The source target is Master-2 Theorem 1.5(2a), working text SHA-256 prefix `393dd5f412731d42`, and QAF §8.3, `thm:contact-cut`, prefix `55d7e97d74be37dc`. The independent TAM-E01 reading is `7b9f2571f378921c`. The checked blueprint nodes are `m2:second-contact-map` and `m2:second-contact-relative`. The unconditional geometric target `m2:second-contact` is open in Lean. [Dependency pins](../../../../lake-manifest.json) · [Master-2](../../../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex) · [QAF §8](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/rigidity_and_tameness.tex) · [TAM-E01](../../../../../papers/investigations-2/10_tame_structures_and_punctures/reviews/E01_SECTION_EIGHT_20261202.md) · [Blueprint](../../../../blueprint-2/src/second_puncture.tex)

## Public target

The public target is `SmoothPoincare.QAF.existsRelativeFilling_of_outwardContactCut`. Its source signature follows, with `SecondPuncture` open. [OrdinaryContactCut.lean](../../../../SmoothPoincare/QAF/OrdinaryContactCut.lean) · [Machine-readable frozen type](M2F_02_E13_TYPE_20261202.lean)

```lean
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M}

theorem existsRelativeFilling_of_outwardContactCut
    (T : MarkedEnd I p) (D : Set M) (hD : IsClosed D) (hDX : D ⊆ (poleOpen p : Set M))
    (hq : q ∈ interior D) (hclear : T.neighborhood ≤ exterior p D hD)
    (a : Fin 3 → ℝ) (A : DifferentialForm I (twicePunctured p q) 1)
    (hA : PositivePrimitive T A)
    (hcurv : restrictSmoothFormOfLE (hclear.trans (exterior_le_twice hD hq))
      A.exteriorDerivative = (radial T a).exteriorDerivative)
    (C : OutwardContactCut T D A) (F : OutwardCutFloerReadback C a)
    (adapt : CompatibleContactEnd T a)
    (extend : F.inner.contactClass ≠ 0 → Nonempty (ExtendedContactParametrization C adapt.model)) :
    ∃ B, ContactCutFilling T D hD hq A B ∧
      restrictSmoothFormOfLE (hclear.trans inf_le_left) B.exteriorDerivative =
        (radial T a).exteriorDerivative
```

Work on the given smooth oriented four-manifold, with ordered punctures $p,q$, original marked end $T$ at $p$, $X=M\setminus\{p\}$, $V=M\setminus\{p,q\}$, and the given smooth closed ball $D\subset X$ with $q\in\operatorname{int}D$. Write $W=X\setminus D$ for the open exterior. Fix the real smooth one-form $A$ on $V$ and the prescribed coefficient row $a$. The curvature is positive in the volume orientation and agrees with the radial curvature of that row on the actual marked end.

| Supplied input | Role in the target |
| --- | --- |
| `C : OutwardContactCut T D A` | The given ball chart has image exactly $D$. On the collar $D$ is the nonpositive side of the level, the frontier is its zero level, and the Liouville vector has strictly positive level derivative there. The collar one-form $\alpha$ is the contraction with $dA$ and satisfies $d\alpha=dA$ there. |
| `F : OutwardCutFloerReadback C a` | The two boundary germs and turned map are indexed by the given rim, marked radial sphere and intervening region. Supply the sphere coordinates, the rank-zero formula, surjective bar-to-contact maps with their common kernel, the commutative square, and naturality from the nonzero standard class. The geometric realization by the canonical Spin$^c$ maps over $\mathbb F_2$ from $-H_R$ to $-S$ belongs to the paper supplier. |
| `adapt` and `extend` | The model mark uses the same volume, its neighborhood and held tail are contained in the original ones, and its unit primitive is the restriction of the original radial primitive for $a$. The first unit row uses the original mark. Given the nonzero class, the extended parametrization has whole closed ball image $D$ in $X$ and $\varphi^*\alpha=h\alpha_0$ on the entire rim for smooth $h>0$. |
| `ContactCutFilling` and the end curvature | Construct $A'$ on $X$ with positive curvature square in the original volume. Return equality of smooth one-forms with $A$ on $W$ and on an open neighborhood of the full $\partial D$ in $V$. The curvature on the original marked end is $d(\operatorname{radial}(T,a))$. |

## Source replay and evidence boundary

In the independent paper replay, choose $H_R$ within the genuine standard tail and enclose $D$ on its compact side. The compact cobordism $K=M\setminus(\operatorname{int}D\cup\operatorname{int}B_p)$ has oriented boundary $-S\sqcup H_R$. A supplied outward Liouville field $Z$ gives $\alpha=\iota_ZdA$ and $\alpha\wedge d\alpha=\tfrac12\iota_Z(dA\wedge dA)$. The flow direction at $S$ points into $K$, and the radial field at $H_R$ points out. Excision on the integral homology four-sphere gives $H_*(K;\mathbb Z)\cong H_*(S^3;\mathbb Z)$, with each boundary inclusion an integral homology equivalence. In particular $H_1(K;\mathbb Z)=H^2(K;\mathbb Z)=0$, and the absolute grading shift of $K^\dagger\colon-H_R\to-S$ is zero. Turning the cobordism keeps its four-dimensional orientation and the canonical Spin$^c$ structure. [Independent outward-contact review](../../../reviews/02_QAF_OUTWARD_CONTACT_20261202.md) · [Echeverria, Theorem 1 and §6](https://arxiv.org/pdf/1808.06564)

Kronheimer–Mrowka §39.1 uses absolute coordinates with $1$ in degree zero and $\deg U_\dagger=-2$. The completed bar module is $\mathbb F_2((U_\dagger))$ in the mod-two application. The sphere calculation and exact sequence give a surjection to HM-to and the kernel $U_\dagger\mathbb F_2[[U_\dagger]]$ on both ends. Proposition 39.1.2 computes the characteristic-vector series under the source's integral-homology-sphere and intersection-form hypotheses. The rank-zero lattice has one characteristic vector, and the actual cobordism here has one Spin$^c$ structure. The individual count from the argument preceding Proposition 39.1.2 reduces to $1$ over $\mathbb F_2$, as in §39.2. Echeverria's diagram (4) gives the square with the bar-to-contact maps, Theorem 1 gives naturality, and Corollaries 2 and 4 give overtwisted vanishing and nonvanishing from the standard filling. [Kronheimer–Mrowka, Proposition 3.3.1, (3.9)–(3.10), and §§39.1–39.2](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/kronmrowka.pdf) · [Echeverria, Theorem 1, diagram (4), Corollaries 2 and 4](https://arxiv.org/pdf/1808.06564)

Eliashberg's tight-sphere classification and Gray stability give the coorientation-preserving boundary parametrization. Cerf's extension across the given smooth ball, a change supported in its interior to mark $q$, and collar extension give the chart used in the paper application. In Lean the extending chart with its full rim pullback is a premise. The exact Hopf theorem supplies the positive filling and matching through the rim on that chart. [Eliashberg, Theorems 2.1.1 and 2.4.1](https://www.numdam.org/item/10.5802/aif.1288.pdf) · [Cerf, Introduction and Chapter I](https://web.ma.utexas.edu/users/abhishek/files/cerf_theory/cerf_theorem.pdf) · [Contact chart](../../../../SmoothPoincare/QAF/ContactCutHopfChart.lean) · [Exact Hopf theorem](../../../../SmoothPoincare/QAF/HopfBallFilling.lean)

The checked Floer algebra takes the source statements as typed data and establishes transport of the common kernel, the quotient equivalence and inner nonvanishing. As a control, multiplication by $U_\dagger$ is a bar equivalence of degree $-2$ that descends and kills the degree-zero quotient class. The checked contact chart proves that its parametrized rim is exactly $\partial D$, differentiates the full contact pullback to the measured trace, and uses the marked local filling to obtain smooth-form agreement on $W$ and near the frontier. The final end-gauge restoration adds back the same exact differential on $X$, preserving the resulting curvature and recovering the original one-form on both agreement opens. [Sphere Floer algebra](../../../../SmoothPoincare/QAF/ContactSphereFloer.lean) · [Contact chart](../../../../SmoothPoincare/QAF/ContactCutHopfChart.lean) · [End-gauge adapter](../../../../SmoothPoincare/QAF/ContactCutEndRestore.lean)

## Acceptance and continuation

- Check that the inner sphere is concave for the physical outward normal. Check canonical Spin$^c$ grading and the common kernel before identifying the map in the contact flavor.
- Read back the positive chart as an exact image of the closed ball and the trace on the entire frontier. Check that the endpoint records equality of one-forms on both opens after restoration, with the same original row and marking at the level of curvature.
- Run the pinned package and blueprint builds. Check the exact conversion from the public theorem with `lake env lean investigations-2/02_zero_circles_and_enclosing_spheres/research-progress/handoffs/M2F_02_E13_TYPE_20261202.lean` from `formalization/`. Record `#check` and `#print axioms` for the public theorem and its main helpers, including the shift counterexample. The joined replay is recorded by the lead.

The first missing external Lean supplier is the geometric Floer readback for the actual strong cobordism, including its orientation, integral homology and canonical Spin$^c$ specialization, together with the naturality data for its genuine contact classes. The tightness-to-extension input and compatible end mark are also explicit. Owner 01 takes the resulting positive filled constant end through the compact cap, relative product splitting and smooth extension at the original pole under M2F-01-B04/E08. [Independent source replay](../../../reviews/02_QAF_OUTWARD_CONTACT_20261202.md) · [Owner 01 recognition plan](../../../01_pole_space_and_recognition/research-plan/PLAN.md#recognition-after-filling-at-the-second-puncture)
