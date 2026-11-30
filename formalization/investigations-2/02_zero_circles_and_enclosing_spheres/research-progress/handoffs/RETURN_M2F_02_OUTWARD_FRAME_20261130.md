# M2F-02-E04 · Outward Liouville sign

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Input `6f2dc19bfafd8acd4351a652b9194feb419c966d`. Selected lead Astra/ultra. Bounded E routing GPT-6.2 Sol/ultra. Actual serving model and effort unavailable. [Frozen request](REQUEST_M2F_02_OUTWARD_FRAME_20261130.md) · [Collar request](REQUEST_M2F_02_COLLAR_GAUGE_20261130.md) · [Lean module](../../../../SmoothPoincare/MasterTwo/EnclosingLiouvilleFrame.lean)

The calculation is pointwise over the reals in the four-dimensional covariant tangent representation, with an ordered outward frame $(n,Q,u,v)$. The actual wedge square evaluates on this frame to twice the Pfaffian. With $Q$ characteristic on the boundary and $\Omega(u,v)>0$, the Pfaffian is $\Omega(n,Q)\Omega(u,v)$, so its strict positivity implies $\Omega(n,Q)>0$. For a vector $L$ with first coordinate $L^0$, the characteristic evaluation is $\Omega(L,Q)=\Omega(n,Q)L^0$. An outward defining covector $\eta$ with $\eta(n)>0$ and zero on the other three vectors gives $\eta(L)=\eta(n)L^0$. Thus the primitive on $Q$ and the defining covector on $L$ have the same sign whenever $\Omega(L,Q)=\lambda(Q)$. [Master manuscript, Theorem `thm:enclosing`, opening of proof](../../../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex)

The clock identity is an equality of alternating forms after pullback by the given tangent map. Alternation gives the two characteristic zeroes, and the positive evaluation of the clock volume on $(Q,u,v)$ gives the positive area. Testing a vector in the kernel of contraction on $Q,u,v,n$ in that order shows that all its coordinates vanish. The tangent and its dual have equal finite dimension, so the contraction is surjective and every covector has a unique Liouville vector at that point.

## Type checks

An isolated import passed `#check` on all eight public declarations.

| Declaration | Scope checked |
| --- | --- |
| `enclosingFramePfaffian` | The Pfaffian in an ordered basis of the actual real four-dimensional model. |
| `enclosingFrame_wedge_square` | The wedge square evaluates to twice this Pfaffian. |
| `enclosingFramePfaffian_pos_iff_wedge_square` | The two strict orientation inequalities are equivalent. |
| `enclosingLiouville_firstCoordinate_pos_iff` | Positive primitive evaluation is equivalent to positive first coordinate. |
| `enclosingLiouville_definingCovector_sign` | Positive, negative and zero evaluations agree in sign for every supplied outward defining covector. |
| `enclosingLiouville_definingCovector_pos_iff` | The positive-sign equivalence for direct application. |
| `enclosingLiouville_existsUnique` | Each real covector has one vector whose contraction equals that covector on every input. |
| `enclosingClock_adaptedFrame` | The clock contraction and oriented volume produce the two zeroes and positive area. |

## Negative and tangent checks

Two isolated Lean examples passed. The first chooses the primitive $-b^1$, where $b^1$ is the characteristic coordinate covector, and obtains a Liouville vector with strictly negative outward coordinate. The second takes the nonzero vector $Q$ and checks zero characteristic evaluation and zero outward coordinate.

## Axiom checks

All eight `#print axioms` replies report exactly `propext`, `Classical.choice` and `Quot.sound`.

## Targeted build

`lake build SmoothPoincare.MasterTwo.EnclosingLiouvilleFrame` passed in the package pinned to Lean v4.35.0-rc3, Mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`.

## Geometric application

The collar application supplies the outward adapted frame, boundary clock identity and positive oriented wedge-square evaluation at each included point. The existence result here is pointwise. The geometric owner handles the smooth collar field and its relation to the specified compact inside.
