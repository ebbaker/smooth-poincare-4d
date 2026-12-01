# QAF-F10-E02 · Radial primitive in the actual marked Cartesian chart

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded E assignment specifies `gpt-6.2-sol` at ultra effort. Exact serving settings are unavailable. Baseline `d3a456c74437608f191a2c637e851ba4aa91aa0f`. The ball-filling section's 1 December Git blob is `4a3643f7b428e49e70e662b4ac0bc6f01343a342`. [Manuscript, one dyadic shell](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex) · [Owner register](../02_REGISTER.md)

## Cartesian realization

Fix the given `OrdinaryCut C`, its marked exterior `E` on the twice-punctured carrier, a constant real Cartesian two-form $F_0$, and $s>0$ with the closed $2s$ ball contained in `C.freeChart`. Write $B=\mathrm{exteriorCoordinateCurvature}(E)-F_0$. The unit-direction map $n(x)$ is the actual sphere-valued quaternionic direction transported by the Cartesian linear isometry. On $x\ne0$, its Cartesian value is $x/\lVert x\rVert$. The polar map is $P(x,r)=r n(x)$, and the section is $q(x)=(x,\lVert x\rVert)$. The theorem `fderiv_polarCartesian_apply` gives the differential on a vector $(v,w)$ as $w n(x)+r\,d(n.\mathrm{val})_x(v)$, with the angular term computed by the sphere inclusion composed with the manifold derivative of $n$. The section's differential has first component $v$. [Lean implementation](../../../../SmoothPoincare/QAF/CartesianRadialPrimitive.lean)

The coefficient `cartesianPolarError C E F₀` is the two-form $\eta=P^*B$ on the model cylinder $\{0\}^c\times(0,2s)$. Its polar image lies in the actual punctured chart by closed-ball containment and the formula $\lVert P(x,r)\rVert=r$. It is smooth and closed there by the chart curvature germ and naturality of the exterior derivative. The coefficient `cartesianInnerLift inner` is $a_0=n^*\mathrm{inner}$. The supplied equality `inner.exteriorDerivative = C.shellSphereError hs hball E F₀` identifies $d a_0$ with the horizontal restriction of $\eta$ at $s$. This comparison evaluates both tangent slots of the very same exterior chart curvature and inserts their two radius factors. [Polar pullback](../../../../SmoothPoincare/QAF/DyadicPolarTrace.lean) · [Inner restriction](../../../../SmoothPoincare/QAF/ShellSphereTrace.lean)

The coefficient `OrdinaryCut.cartesianRadialPrimitive C E F₀ s inner` is the actual pullback of the cylinder primitive by $q$. It is smooth on the open annulus $s<\lVert x\rVert<2s$. The theorem `OrdinaryCut.extDeriv_cartesianRadialPrimitive` gives, pointwise throughout that annulus,
\[
d\bigl(\mathrm{cartesianRadialPrimitive}(C,E,F_0,s,\mathrm{inner})\bigr)(x)
=\mathrm{exteriorCoordinateCurvature}(C,E)(x)-F_0.
\]
The proof invokes the full model-cylinder derivative, then differentiates $P\circ q=\mathrm{id}$ in the neighborhood of each nonzero point. The coefficient theorem feeds the ambient form bundling and quantitative norm estimate. The cutoff plateaus, gauge and positive replacement are subsequent uses of that assembled form. [Lean implementation](../../../../SmoothPoincare/QAF/CartesianRadialPrimitive.lean) · [Model-cylinder return](RETURN_DYADIC_RADIAL_PRIMITIVE_20261201.md)

## Pinned verification

Lean `v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`, and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. From `formalization/`, `lake build SmoothPoincare.QAF.CartesianRadialPrimitive` passed with 9,594 jobs. A temporary import replay ran `#check`, `#print`, and `#print axioms` on all 21 public declarations. Each axiom report is `[propext, Classical.choice, Quot.sound]`. The source SHA-256 is `87ea14e975014ca878d691e282c285efd101c5d8cdb0c8e8bb3d99cf9d0c48aa`.
