# Cartesian curvature of the logarithmic radial cap

1 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. This bounded E05 packet uses the fixed product-rule
calculation in `thm:cut`. The assigned helper route was GPT-6.2 Sol/ultra.
The actual serving model and reasoning effort are unavailable in this
capture. Starting HEAD was `acbb589e2087e60efb77f88e87285572f99629ad`. The
versioned input was `4e1ddafcd42afe663e0061d00b050951caa66a63`, ball-filling
section blob `4a3643f7b428e49e70e662b4ac0bc6f01343a342` with SHA-256
`089ddc9541a3f53bdc51e43c071a80da7e3a2e41a159db921784aeb7ef478936`.
[Ball-filling section](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex) ·
[Two-sided matching](../../../reviews/02_QAF_TWO_SIDED_COLLAR_20261201.md) ·
[Owner register](../02_REGISTER.md) ·
[Lean module](../../../../SmoothPoincare/QAF/PinchRadialCap.lean)

## Punctured primitive and curvature

For smooth real one-forms $\alpha,\eta$ on the round unit sphere
`RoundLink` with model `𝓘₃`, real $c$, $s>0$, and a smooth
$\tau:\mathbb R\to\mathbb R$, `pinchPuncturedPrimitive` gives
the Cartesian coefficients of $c r^2\operatorname{dir}^*
(\alpha+\tau(\log(r/s))\eta)$ at $x\ne0$. The smoothness theorem uses
the open nonzero locus of Euclidean $\mathbb R^4$.
`pinchPuncturedPrimitive_curvature` evaluates the full Cartesian
exterior derivative on arbitrary $u,v\in\mathbb R^4$. Its first term
is $cr[dr(u)m(v)-dr(v)m(u)]$ with
$m=\operatorname{dir}^*(2\alpha+(2\tau+\dot\tau)\eta)$, and its second
term is $cr^2\operatorname{dir}^*(d\alpha+\tau d\eta)(u,v)$.

Set $j_r(n)=rn$ and $J_r=Dj_r(n)$ for $r>0$. The differential of the
actual Cartesian direction map composed with $J_r$ is the identity on
$T_nS^3$. It sends $n$ to zero, whereas $dr$ sends $n$ to one and
annihilates $J_r$. Thus the mixed curvature theorem evaluates on
$(n,J_r v)$ to give $cr\bigl(2\alpha(v)+(2\tau+\dot\tau)\eta(v)\bigr)$,
and the angular theorem evaluates on $(J_r u,J_r v)$ to give
$cr^2(d\alpha+\tau d\eta)(u,v)$. In both formulas $\tau$ and its ordinary
real derivative are evaluated at $\log(r/s)$. The derivative of the
logarithmic radius contributes $r^{-1}$, yielding the stated factor $cr$.
The outer primitive theorem uses $\tau(0)=1$ and gives the full pulled-back
alternating map $cs^2(\alpha+\eta)$ at every angular point.

## Global cap for a constant Euler primitive

For any `F : PoleTwoForm`, `pinchEulerTrace F` is $j_1^*\lambda_F$
with $\lambda_F(x)=\tfrac12F(x,\cdot)$. Its exterior derivative is
`shellSphereConstantTrace 1 F`. The Euler homogeneity identity
$r^2\operatorname{dir}^*j_1^*\lambda_F=\lambda_F$ follows by differentiating
$x=r\operatorname{dir}(x)$ and using $F(n,n)=0$.

The global construction sets
$A_c=c\lambda_F+cr^2\tau(\log(r/s))\operatorname{dir}^*\eta$.
Its smoothness is checked with the literal inner equality for
$\|x\|<s\exp(-5)$. The same open ball has curvature $cF$, including the
center. The mixed and angular formulas above apply to this global
construction for all $r>0$ with $\alpha=\texttt{pinchEulerTrace}\ F$.
The following are the principal public signatures and restrictions.

| Declaration | Input and returned equality |
| --- | --- |
| `pinchRadialCap F η τ hτ hs hinner c` | Here `hτ : ContDiff ℝ ∞ τ`, `hs : 0 < s`, `hinner : ∀ t ≤ -5, τ t = 0`. Returns a `DifferentialForm 𝓘₄ PoleModel 1`. |
| `pinchRadialCapCoefficients_smooth F η hτ hs hinner c` | `ContDiff ℝ ∞ (pinchRadialCapCoefficients F η τ c s)` on the entire model. |
| `pinchRadialCap_center` and `pinchRadialCapCoefficients_center` | At each $\|x\|<s\exp(-5)$, the cap and its coefficients equal `c • constantEulerPrimitive F x`. |
| `pinchRadialCap_curvature_coefficients` | At every Cartesian $x$, the manifold curvature equals `extDeriv (pinchRadialCapCoefficients F η τ c s) x`. |
| `pinchRadialCap_curvature_center` | At each $\|x\|<s\exp(-5)$, the curvature equals `c • F`. |
| `pinchRadialCap_curvature_mixed` and `pinchRadialCap_curvature_angular` | For each $r>0$ and $n$ and all listed tangent slots, the two polar formulas in the previous section. |
| `pinchRadialCap_primitive_trace` | Given `houter : τ 0 = 1`, the smooth pullback by `shellSphereParameter s` equals `(c * s ^ 2) • (pinchEulerTrace F + η)`. |
| `pinchRadialCap_curvature_trace` | Given the same outer value, the smooth curvature pullback equals `(c * s ^ 2) • (shellSphereConstantTrace 1 F + η.exteriorDerivative)`. |

The raw derivative and trace conclusions use weaker hypotheses than the
manuscript ramp. Monotonicity and the derivative bound $0\le\dot\tau\le1/2$
enter the positive-square estimate. The manuscript outer plateau implies
the required value at zero. The signed density estimate and the marked
filling are downstream of this module.

## Pinned replay

Lean `v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and
DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a` were
verified against the checked-out dependencies. From `formalization/`,
both `lake env lean SmoothPoincare/QAF/PinchRadialCap.lean` and
`lake build +SmoothPoincare.QAF.PinchRadialCap` passed. The latter ran
9,595 jobs. A fresh file importing only the public module checked the
above declaration types, printed the two constructors and the mixed and
curvature trace proofs, and reported only
`propext`, `Classical.choice` and `Quot.sound` for the declarations.

## Independent density readback

The integrated signed formula takes the outward radial vector first. A
mixed slot loses one factor of $r$ when converted from $Dj_r$ to the
orthonormal frame, and the two tangential slots lose $r^2$. The oriented
square in that frame is $2c^2(2U+\dot\tau V)$, where
$U=(\alpha_\tau\wedge b_\tau)/\nu$ and $V=(\eta\wedge b_\tau)/\nu$.
The center uses $c\sigma$ and its square density $2c^2$.
[Density conversion](../../../../SmoothPoincare/QAF/PinchCapDensity.lean) ·
[Unit-sphere contact estimates](../../../../SmoothPoincare/QAF/HopfContactBounds.lean)

A separate Lean example proved the scalar step from the strict contact
bounds, including the degenerate ramp derivative $d=0$. The closed
derivative endpoint $d=1/2$ gives $dV\ge-121/700$, while the strict
$U>73/700$ gives $2U+dV>1/28$. Multiplication by $2c^2$ yields $c^2/14$
as the strict preliminary lower bound. The replay used the public
`SmoothPoincare.QAF.TangentialPinchFilling` import.

```lean
example {c U V d : ℝ} (hc : 0 < c) (hU : 73/700 < U) (hV : |V| < 121/350)
    (hd₀ : 0 ≤ d) (hd₁ : d ≤ 1/2) :
    c^2/14 < 2*c^2*(2*U + d*V) := by
  have hVlower : -(121/350 : ℝ) ≤ V := (abs_lt.mp hV).1.le
  have hmul : d * (-(121/350 : ℝ)) ≤ d*V :=
    mul_le_mul_of_nonneg_left hVlower hd₀
  have hconst : -(121/700 : ℝ) ≤ d * (-(121/350 : ℝ)) := by linarith
  have hsum : (1/28 : ℝ) < 2*U + d*V := by linarith [hconst.trans hmul]
  have hscale : 0 < 2*c^2 := mul_pos (by norm_num) (sq_pos_of_pos hc)
  linarith only [mul_lt_mul_of_pos_left hsum hscale]
```

## Independent preliminary cap and cut readback

The same public import replayed an explicit example with arbitrary
positive $s,c$, closed measured $b$, and the inclusive comass hypothesis
$\operatorname{comass}((cs^2)^{-1}b-d\alpha)\le1/10$. Its conclusion
quantified over every Cartesian point for the strict density bound,
recovered $A=c\lambda_\sigma$ on $\|x\|<s\exp(-5)$ and
$dA(0)=c\sigma$, and equated the entire smooth angular pullback to $b$.
A second example supplied the actual trace $b=d\alpha$ at $s=c=1$ and
proved the error zero, the lower bound $1/14$ throughout the model,
the origin curvature $\sigma$, and the exact cut pullback $d\alpha$.

A further example expanded the marked endpoint using only the closed
$s$-ball in the free chart. The returned cap chart is the original chart.
The pasted primitive has both literal open restrictions and agrees with
the same exterior $E$ outside the cut. The center germ is the pullback
of $c\lambda_\sigma$. Both public endpoint axiom reports contained exactly
`propext`, `Classical.choice` and `Quot.sound`.
[Integrated public endpoints](../../../../SmoothPoincare/QAF/TangentialPinchFilling.lean)
