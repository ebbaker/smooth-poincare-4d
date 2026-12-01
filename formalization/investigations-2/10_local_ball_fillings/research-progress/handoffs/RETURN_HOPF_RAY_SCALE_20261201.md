# QAF-F10-E04 · Smooth Cartesian Hopf ray scale

1 December 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. The research request selected GPT-6.2 Astra/ultra
for the lead and GPT-6.2 Sol/ultra for bounded execution. Actual serving
model and effort are unavailable. Starting checkout
`f9af8d1a577705756ef1bdc2444013d0d527b92c`. The input is
`prop:ball-hopf` in `4e1ddafcd42afe663e0061d00b050951caa66a63`, ball section
blob `4a3643f7b428e49e70e662b4ac0bc6f01343a342`.
[Manuscript section](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex) · [Owner 10 register](../02_REGISTER.md)

## Checked statement

`exists_hopfRayScale` takes $s>0$ and a smooth positive real function $h$
on the unit sphere `RoundLink`. It gives $k_0>0$ and a smooth real
function $a$ on the whole Euclidean Cartesian model `PoleModel` with
$a(x)\ge k_0$, $Da_x(x)\ge0$, $a(x)=k_0$ for $|x|<s/4$, and
$a(j_s(n))=\sqrt{h(n)}/s$ for every unit $n$. The stronger
`exists_hopfRayScale_with_outer_plateau` gives the same angular value at
every $j_r(n)$ with $r\ge s/2$. [Checked Lean module](../../../../SmoothPoincare/QAF/HopfRayScale.lean)

The proof takes half a positive lower bound for $\sqrt h/s$ on the
compact sphere and uses the manuscript interpolation
$a(x)=k_0+\chi(|x|)(\sqrt{h(x/|x|)}/s-k_0)$. The normalized dyadic cutoff
at scale $s/4$ is zero through $9s/32$ and one from $15s/32$ onward.
The construction is locally constant at zero and uses the existing smooth
Cartesian direction elsewhere. For $x\ne0$, near $t=1$ the function
$t\mapsto a(tx)$ agrees with the smooth monotone interpolation with
cutoff argument $t|x|$. Its derivative at one is $Da_x(x)$. At zero the
same evaluation vanishes by linearity. For $K(x)=a(x)x$ the scale and
directional derivative supply the two bounds used in the later Jacobian
calculation. The form and matching proofs are separate E04 dependencies.
[Cutoff](../../../../SmoothPoincare/QAF/DyadicCutoff.lean) · [Cartesian direction](../../../../SmoothPoincare/QAF/CartesianRadialPrimitive.lean)

## Public replay

`lake build SmoothPoincare.QAF.HopfRayScale` succeeded from
`formalization/` under Lean `v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. The checked module SHA-256
was `75ef306ee59d7290de281f9b640744e1bcca261e6124c25f20653765513512ac`.

`lake env lean /tmp/qaf-hopf-ray-scale.u9Q5Uz/PublicReplay.lean` succeeded
with this import-only replay. Both axiom audits returned
`[propext, Classical.choice, Quot.sound]`.

```lean
import SmoothPoincare.QAF.HopfRayScale

#check SmoothPoincare.QAF.exists_hopfRayScale
#print SmoothPoincare.QAF.exists_hopfRayScale
#print axioms SmoothPoincare.QAF.exists_hopfRayScale
#check SmoothPoincare.QAF.exists_hopfRayScale_with_outer_plateau
#print SmoothPoincare.QAF.exists_hopfRayScale_with_outer_plateau
#print axioms SmoothPoincare.QAF.exists_hopfRayScale_with_outer_plateau
```
