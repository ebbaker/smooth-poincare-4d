# CERT E59 · Dual-number trace counts for the two residual splits

2 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The freeze records Astra/ultra leadership and GPT-6.2 Sol/ultra bounded execution. Actual runtime identifies Codex based on GPT-6. The served variant and effort are unavailable. Input checkout `cf64966eb4d2a835fc98a1dacf6ff0387a61a717` plus the exact E51/E53 mounts and E55/E56 finite-field returns. [Request](../research-progress/handoffs/REQUEST_CERT_E59_DUAL_TRACE_COUNTS_20261202.md) · [B19 decision](../../08_last_circle_proof/03_smooth_handle_cancellation/02_signed_presentation_bridge/brainstorm/notes/B19_INFINITESIMAL_CHARACTER_COUNTS_20261202.md)

**The full weighted dual-number trace histograms agree for both splits at all seven prescribed primes. Changed-source E40 local tag 81 separates in a single dual-number representation over $\mathbb F_{11}[\epsilon]/(\epsilon^2)$.** The latter excludes a marked block holding the actual common word $H$ in tag 81. The E53/E54 signed outer stabilizer for this $H$ is trivial, so it also excludes every relative free-basis change that preserves the signed held class in this actual mount. Native tag 182 retains its earlier marked finite-field obstruction. Arbitrary automorphisms of the two mounted partial-piece groups remain unresolved by these histograms. [Native mounted inputs](../numerics/e51_held_mount_receipt.json) · [Changed-source mounted inputs](E53_PREFIX_MOUNTS_20261202.md) · [Prior full finite-field spectra](E55_PARTIAL_GROUP_SPECTRA_20261202.md)

## Counting every lift

Let $k=\mathbb F_p$, $R=k[\epsilon]/(\epsilon^2)$, and $Q_H=F(x,y)/\langle\!\langle H\rangle\!\rangle$. For each base pair $X_0,Y_0\in\mathrm{SL}_2(k)$ with $H(X_0,Y_0)=I$, every determinant-one lift is uniquely

$$
X=X_0(I+\epsilon A),\qquad Y=Y_0(I+\epsilon B),\qquad \operatorname{tr}A=\operatorname{tr}B=0.
$$

Indeed $\det(I+\epsilon A)=1+\epsilon\operatorname{tr}A$. Use the three independent directions $\mathrm{diag}(1,-1),E_{12},E_{21}$ for each of $A,B$. In characteristic two the diagonal direction is $I$, which still has trace zero and is independent of the other two. The program verified the $p^3$ distinct trace-zero matrices in these coordinates for every prescribed prime.

Split the derivative of a word into prefix, differentiated letter and suffix. Generator derivatives in the six coordinates are $X_0 A,Y_0 B$, and the inverse-generator derivatives are $-A X_0^{-1},-B Y_0^{-1}$. Summing these insertions gives the four entry rows of $D_H$ and the trace functional for each companion. Modular elimination computes the full nullspace $N=\ker D_H$ by using the free columns of the four-entry system. Exactly the directions in $N$ lift the equation $H=I$ over $R$. At a base pair, a companion's trace has fixed constant coefficient and linear infinitesimal coefficient on $N$. A zero functional puts $p^{\dim N}$ lifts in the zero infinitesimal bin. A nonzero functional takes every value in $k$ with multiplicity $p^{\dim N-1}$.

Enumerate one representative for each $\mathrm{GL}_2(k)$ orbit of $X_0$ in $\mathrm{SL}_2(k)$ and every $Y_0\in\mathrm{SL}_2(k)$. The orbit census separates scalars from non-scalars, including in characteristic two. A constant matrix in $\mathrm{GL}_2(k)$ gives an invertible conjugation over $R$ and a bijection of the lifts of a simultaneously conjugated pair, preserving all traces. Weighting by the orbit size of $X_0$ therefore counts every base pair and all its lifts. In every field the constant-coefficient base histograms recomputed by E59 agree with the frozen E55 counts. [Weights and orbit census](E55_PARTIAL_GROUP_SPECTRA_20261202.md)

For any automorphism of $Q_H$, precomposition permutes the whole finite set $\operatorname{Hom}(Q_H,\mathrm{SL}_2(R))$. Conjugation leaves trace invariant, and determinant one gives $\operatorname{tr}(M^{-1})=\operatorname{tr}M$ over the commutative dual ring by the adjugate formula. Unequal histograms would therefore obstruct an abstract automorphism sending the signed conjugacy class of $U$ to that of $V$. A pointwise trace inequality on a common representation obstructs the fixed comparison. Equal histograms can coexist with such an inequality because the histograms have no pairing of individual representations.

## Exact pointwise tag-81 witness

Use row-major coefficients in $R=\mathbb F_{11}[\epsilon]/(\epsilon^2)$. In each row the actual matrix is the constant entry tuple plus $\epsilon$ times the infinitesimal tuple.

| Word | Constant matrix | Infinitesimal matrix |
| --- | --- | --- |
| $x$ | `(0,10,1,3)` | `(0,3,3,3)` |
| $y$ | `(0,7,3,0)` | `(0,0,0,3)` |
| $H$ | `(1,0,0,1)` | `(0,0,0,0)` |
| $U$ | `(2,6,1,9)` | `(3,2,7,3)` |
| $V$ | `(10,5,4,1)` | `(1,1,9,7)` |

The corresponding $A,B$ are `(3,1,0,8)` and `(0,1,0,0)`. Both have trace zero modulo 11. Direct literal multiplication of all three words confirms $H=I$, the five determinant identities, and $\operatorname{tr}(U)=6\epsilon$ versus $\operatorname{tr}(V)=8\epsilon$. A separate ring calculation also gives these traces on the reduced comparisons `xYYXyyy` and `yyyyXYYYx` from the mounted arms. This is the first unequal-derivative mount-81 witness in the specified order. At prime 11 there are 2,640 weighted base pairs with equal constant trace and different restricted derivative functionals. They give 35,138,400 actual lifts of this group with unequal traces among 43,923,000 total lifts. The other six primes have no pointwise tag-81 inequality in this first-order comparison. The native tag-182 marked base witness re-evaluates over the dual ring at prime 5 with zero tangent, giving traces 4 and 1. Native tag 182 has no equal-base pointwise tangent difference at any frozen prime.

## Complete weighted histogram results

For each entry below, the maxima and totals are for the actual $Q_H$ of that column. The $U,V$ histograms agree bin by bin in every row. Both full histograms and all orbit weights are in the receipt.

| Prime | Native tag 182 dual homomorphisms | E40-local tag 81 dual homomorphisms |
| ---: | ---: | ---: |
| 2 | 48 | 48 |
| 3 | 648 | 648 |
| 5 | 165,000 | 165,000 |
| 7 | 115,248 | 115,248 |
| 11 | 8,784,600 | 43,923,000 |
| 13 | 4,798,248 | 23,991,240 |
| 17 | 24,054,048 | 216,486,432 |

The two actual mounts share 146,946 normalized graph nodes, with 293,892 base mount evaluations. The normalized control uses 18 more nodes. To charge the tangent computation conservatively, each of the six coordinate columns is counted separately for each differentiated word, including the relator and both companions. The main calculation charged 29,286 such columns and the control charged 144. The largest literal input has 141 letters. No cap was reached. The run used Python 3.10.0 on arm64 macOS and took about seven seconds.

Over $\mathbb F_2[\epsilon]/(\epsilon^2)$ the independent direct control enumerates all $48^2$ ordered pairs of actual dual matrices, filtering by $H=x$. Its trace histogram for $y$ and for its signed conjugate `xYX` is `[[20,12],[8,8]]`; the changed word `yyy` gives `[[36,12],[0,0]]`. All three agree with the weighted tangent algorithm. [Executable](../numerics/e59_dual_trace_counts.py) · [Full receipt](../numerics/e59_dual_trace_counts_receipt.json)

```sh
python3 -B papers/investigations-2/05_certificates/numerics/e59_dual_trace_counts.py \
  --output /tmp/e59_dual_trace_counts_receipt.json
```
