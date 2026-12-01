# E87b · The old return after filling its tube

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex
on base `7c644bae2097`. The bounded dispatch request was
`gpt-6.2-sol`/ultra. Actual serving model and effort are unavailable.
The comparison uses the signed positive #75 row-1 nested corner-13 B
regular three-sphere, the inherited printed arrows and the orientation
of the same disk from its rim $R=U_2$. The original exterior
identification retains its ordinary-precision qualification.
[Frozen request](../research-progress/handoffs/REQUEST_E87_E88_FIXED_ACCESS_20261201.md)

The old rounded single-turn loop has image $(1\,2\,4\,3)$ in a
degree-four permutation representation of the exterior retaining
only $C,R,m,\gamma_u$, with the trial tube filled. Its positive
meridian control at 17 has image $(1\,4)$. The distinct cycle
types obstruct free homotopy for this specified connector, including
when the joining path to the meridian is allowed to vary.

## The filled presentation and physical access

Let $C$ be the positive-face closure of the old $4^+\to1^-$
arc, $m$ the trefoil and $G=\gamma_u$ the upper saddle.
Use the old rounded $K=\alpha bY$ as an oriented test path in
the four-spectator exterior. Keep the crossings where $K$ passes
under as read locations along the path. When building the
Wirtinger presentation, delete the entire $K$ cycle and remove
each remaining crossing visit whose partner was on $K$.
Thus an under-arc of a spectator that was split by a crossing
under $K$ becomes one continuous meridian arc. The two archived
trial reconstructions agree on all signed cycles. There are 37
remaining crossings. Removing the local meridian component from
the independent control leaves the same ordered spectator cycles
as deleting $K$ from the trial. [E03dg signed joint receipt,
SHA-256 `efee8d9c851d`](../02_standard_sphere_recognition/numerics/codex/row1_drilled_y_joint_dot/receipt.json) ·
[E03dh separate reconstruction,
SHA-256 `26cee806e11b`](../02_standard_sphere_recognition/numerics/codex/row1_drilled_y_joint_check/receipt.json)

Write $g_j$ for the positive generator after the retained
undercrossing $j$. In travel order from the base just before
11, the complete filled path $L$ reads as follows.

| Underpass | Sign | Over-meridian in the filled exterior |
| --- | --- | --- |
| 11 | Negative | $g_{42}$ |
| 18 | Negative | $g_{46}$ |
| 17 | Positive | $g_{48}$ |
| 220 | Negative | $g_{12}$ |
| 203 | Positive | $g_{12}$ |
| 161 | Positive | $g_{20}$ |
| 162 | Positive | $g_{60}$ |
| 202 | Positive | $g_{22}$ |
| 201 | Negative | $g_{26}$ |

The fixed access follows the initial old $\alpha$ material up
to the crossing-17 ball. Its prefix is $q=g_{42}^{-1}g_{46}^{-1}$.
The short connector to the positive normal section of the over-arc
has no spectator underpass. The $m$ over-visit at 17 lies between
the under-visits at 48 and 54. The control inserts its two positive
Hopf visits in that same gap. The target based along the physical
access therefore reads $M=qg_{48}q^{-1}$. Its circle bounds the
small normal disk in the ball at 17. The preferred trial longitude
has degree one around $K$ and maps to $L$ after filling the
trial tube. Filling kills the trial meridian, so any added
trial-meridian coefficient would leave this comparison unchanged.
On the actual marked annulus such an added coefficient must be
zero by linking with $K$, since the small normal disk at 17
misses $K$. [Original access and slope](../02_standard_sphere_recognition/numerics/codex/row1_drilled_y_rim_check/README.md) ·
[Physical retained material and cap](../research-progress/handoffs/RETURN_SSR_E03_DRILLED_Y_20261201.md)

Cancellation of the 220 and 203 factors gives
\[
 L=qg_{48}g_{20}g_{60}g_{22}g_{26}^{-1},\qquad
 M=qg_{48}g_{46}g_{42}.
\]
At a crossing of sign $s$ the relation is
$g_{\rm out}=g_{\rm over}^{-s}g_{\rm in}g_{\rm over}^{s}$.
The relations at 102, 101, 26 and 9 give
\[
 g_{60}g_{22}g_{26}^{-1}
 =g_{22}g_{26}^{-1}g_{101}
 =g_{101}^{-1}g_{22}g_{101}=g_9.
\]
The relation at 46 is $g_{46}=g_{42}g_9g_{42}^{-1}$.
Consequently equality with the displayed access is equivalent to
$g_{20}=g_{42}$ in the filled group. The free comparison
below evaluates both complete words.

## The permutation check

The verifier derives 37 relations from the pinned signed
cycles. It extends the following assignments by the indicated
Wirtinger conjugations and then checks every relation. Each
one-line string lists the images of $1,2,3,4$ in order.
The degree-three comparison uses the affine reflections
$x\mapsto c-x$ of $\mathbf F_3$.

| Generator | $c$ in the degree-three check | Degree-four permutation |
| --- | ---: | --- |
| $g_{48}$ | 0 | `1243` |
| $g_{28}$ | 1 | `1324` |
| $g_3$ | 2 | `2134` |
| $g_0$ | 1 | `1342` |
| $g_{41}$ | 1 | `2143` |

| Representation | Filled $L$ | Actual based $M$ | Cycle types |
| --- | --- | --- | --- |
| $D_3=S_3$ | $x\mapsto1-x$ | $x\mapsto2-x$ | Both reflections |
| $S_4$ | `2413` | `4231` | $(4)$ and $(2,1,1)$ |

The dihedral witness separates the based elements and has
conjugate images. The degree-four witness separates both the
based elements and the free classes. The target image and each
of its conjugates is a transposition, and the old filled circle
has order four. The distinction holds upon inverting either
orientation. The old $25/5$ coloring comparison concerned
drilled links. Here the representations have no $K$-meridian.
[Executable certificate](../numerics/codex/e87_filled_control.py)

A cut-side once-pierced bigon clearing the old dotted arc and
upper saddle would yield a homotopy to a positive meridian in
the filled exterior. The positive cap of $C$ lies in the
removed collar of the cut ball, so the hypothesized bigon also
misses that cap. The carried disk, old selected interval and
normal section give the stated comparison after the common
ambient transport to the 128-crossing level. The lower addition
is omitted in this necessary projection. This witness excludes
the old $bY$ and any connector already proved to have its
free class in this same four-spectator exterior. The result for
arbitrary returns with fixed meridian access additionally needs
the marked face implication in E87a. Other free classes require
their own comparisons.
