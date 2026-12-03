# ACS-E09 · Native tag-168 endpoint cuff incidence

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance at checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0`. The request specifies an Astra/ultra lead and a Sol/ultra bounded executor. This helper inherited the active GPT-6 Codex route. The served variant, effort and tier are unavailable. Working SHA-256 prefixes are `86c317004588` for the request, `857f07ea8b00` for E01, `2f2e76b09206` for E06 and `2f4a2d23edb7` for E02. [Frozen request](../research-progress/handoffs/REQUEST_CERT_E08_CONNECTED_CUTS_20261202.md) · [Signed schedules](E01_SIGNED_ROWS_20261202.md) · [Weights](E06_PANTS_WEIGHTS_20261202.md) · [Native intake](E02_NATIVE_INTAKE_20261202.md)

**Result.** The degree-one genus-two minimum recorded in the request excludes 36 schedules, all with mask \(++\), by an integer weight of cost two. Each of the other 46 schedules has an integer weight of cost four. Of those, 44 have a cost-four choice using a cuff from the initial or terminal \(H\), comprising 36 schedules with mask \(++\) and eight with mask \(--\). Failure of the connected genus-one \(H\)-cuff test leaves two schedules, both \(\mathrm{ABAABA}\) with mask \(--\) and chronological signs \(\mathtt{+-++-+}\) and \(\mathtt{-+--+-}\). These counts are conditional on the stated surface tests.

## Incidence and coverage

Use the logical order \(A,B\), namely native slots \(1,0\). The word \(H\) is the returning value in \(A\) and \(U,V\) are the partner endpoints. Put \(h=[H]=(1,-3)\) and \(b=[U]=[V]=(-1,2)\) in \(H_1(F(x,y);\mathbb Z)\). Their determinant in this order is \(-1\).

For step \(j\), write \(P_j\) for the pants whose formal boundary is the new value minus the old value minus \(e_j\) times the multiplier value. In each E01 schedule assign \(w_j(t)\) by moving backward from the coefficient pair \((t,\beta)\). The weight is the current coefficient of the updated slot. Preserve that coefficient on the old symbol and add \(e_j w_j(t)\) to the multiplier coefficient. The total boundary is \(tA_6-\alpha tA_0+\beta B_6-B_0\) for the terminal mask \((\alpha,\beta)\). The initial \(A_0\) and the terminal \(A_6\) both map to the class of \(H\) up to orientation, and their signed terms cancel after the substitution. The residual boundary is \(V-U\). The cost is \(C(t)=\sum_{j=1}^6 |w_j(t)|\).

If the first and last \(A\)-updates are \(f\) and \(\ell\), the initial \(A_0\) is a cuff of precisely \(P_1,\dots,P_f\). It is the old value at \(f\) and the multiplier earlier. The terminal \(A_6\) is a cuff of precisely \(P_\ell,\dots,P_6\). It is the new value at \(\ell\) and the multiplier later. Detect incidence in either interval by some \(|w_j(t)|>0\), so either orientation of a used pants counts. If \(t=0\) it is still possible for initial or terminal \(H\)-cuffs to be glued in cancelling pairs.

The two intervals are disjoint, and a pants carries at most one of these two formal endpoint symbols. The net coefficients at those symbols then give \(C(t)\ge 2|t|\). Equality for \(t\ne 0\) is impossible in the eight residual orders. Equality would require every used pants to contain an endpoint \(H\)-cuff. Each residual order begins or ends with \(A\). If it begins with \(A\), the first \(A\)-pants is the unique contributor to the initial \(A\)-coefficient, so its weight is nonzero. Its new \(A\)-symbol can balance only in the next \(A\)-pants and the intervening \(B\)-pants, all without an endpoint \(H\)-cuff because there are at least three \(A\)-updates. Their weights would vanish. If the order ends with \(A\), apply the same reasoning to the old symbol at the last \(A\)-pants, with its earlier occurrences. This proves strictness. Hence all integer choices of cost at most four occur among \(-1,0,1\). For two copies use \(2t\in\mathbb Z\) and \(D=2C(t)\). For \(D=4\) only \(t=0,\pm\tfrac12\) are possible. For \(D=6\) only \(t=\pm\tfrac12\) are possible, because at integer \(t\) the cost is even. The latter parity follows by summing the formal cuff coefficients modulo two, where each three-cuff pants contributes its multiplicity. The two endpoint \(A\)-coefficients sum to zero modulo two, as do the two partner coefficients.

## Complete arithmetic

The calculation took the E01 sign rules directly and evaluated the E06 recurrence over their 82 residual signed schedules. It checked the starting coefficient pair \((\alpha t,1)\) as an affine identity and reproduced every E06 minimum count by order and mask. The table groups sign strings with identical incidence outcomes. In the integer columns each cell gives cost and incidence when the cost is at most four. A dash gives cost greater than four. The double columns give every parameter with the indicated exact cost and its incidence.

| Order | Mask | Multiplier signs | \(t=-1\) | \(t=0\) | \(t=1\) | \(D=4\) double | \(D=6\) double |
| --- | --- | --- | --- | --- | --- | --- | --- |
| AAABBA | ++ | `++-+--` `++--+-` `+-++--` `+-+-+-` `-+++--` `-++-+-` | — | 2 none | 4 both | 0 none | \(+\tfrac12\) both |
| AAABBA | ++ | `+--+-+` `+---++` `-+-+-+` `-+--++` `--++-+` `--+-++` | 4 both | 2 none | — | 0 none | \(-\tfrac12\) both |
| AABAAB | ++ | `+-++--` `+-+-+-` `-+++--` `-++-+-` | — | 4 final | 4 both | — | — |
| AABAAB | ++ | `+--+-+` `+---++` `-+-+-+` `-+--++` | 4 both | 4 final | — | — | — |
| AABAAB | -- | `++-++-` | 4 both | 4 final | — | — | \(-\tfrac12\) both |
| AABAAB | -- | `--+--+` | — | 4 final | 4 both | — | \(+\tfrac12\) both |
| AABBAA | ++ | `+++---` `++-+--` | — | 2 none | — | 0 none, \(+\tfrac12\) both | — |
| AABBAA | ++ | `+-+-+-` `+-+--+` `+--++-` `+--+-+` `-++-+-` `-++--+` `-+-++-` `-+-+-+` | — | 2 none | — | 0 none | — |
| AABBAA | ++ | `--+-++` `---+++` | — | 2 none | — | \(-\tfrac12\) both, 0 none | — |
| ABAABA | ++ | `+++---` `++-+--` | — | 4 none | 4 both | \(+\tfrac12\) both | — |
| ABAABA | ++ | `+-+-+-` `+--++-` | — | 4 none | 4 both | — | — |
| ABAABA | ++ | `-++--+` `-+-+-+` | 4 both | 4 none | — | — | — |
| ABAABA | ++ | `--+-++` `---+++` | 4 both | 4 none | — | \(-\tfrac12\) both | — |
| ABAABA | -- | `+-++-+` `-+--+-` | — | 4 none | — | — | — |
| ABABAB | ++ | `++-++-` | — | 4 final | 4 both | — | \(+\tfrac12\) both |
| ABABAB | ++ | `+-++-+` `-+--+-` | — | 4 final | — | — | — |
| ABABAB | ++ | `+--+--` | — | — | 4 both | — | — |
| ABABAB | ++ | `-++-++` | 4 both | — | — | — | — |
| ABABAB | ++ | `--+--+` | 4 both | 4 final | — | — | \(-\tfrac12\) both |
| ABABAB | -- | `+-+-+-` | 4 both | 4 final | — | — | — |
| ABABAB | -- | `-+-+-+` | — | 4 final | 4 both | — | — |
| ABBAAA | ++ | `++-+--` `++--+-` `++---+` `+-++--` `+-+-+-` `+-+--+` | — | 2 none | 4 both | 0 none | \(+\tfrac12\) both |
| ABBAAA | ++ | `-+-++-` `-+-+-+` `-+--++` `--+++-` `--++-+` `--+-++` | 4 both | 2 none | — | 0 none | \(-\tfrac12\) both |
| BAABAA | ++ | `++--+-` `++---+` `+-+-+-` `+-+--+` | — | 4 initial | 4 both | — | — |
| BAABAA | ++ | `-+-++-` `-+-+-+` `--+++-` `--++-+` | 4 both | 4 initial | — | — | — |
| BAABAA | -- | `+--+--` | 4 both | 4 initial | — | — | \(-\tfrac12\) both |
| BAABAA | -- | `-++-++` | — | 4 initial | 4 both | — | \(+\tfrac12\) both |
| BABABA | ++ | `++-++-` | — | — | 4 both | — | — |
| BABABA | ++ | `+-++-+` `-+--+-` | — | 4 initial | — | — | — |
| BABABA | ++ | `+--+--` | — | 4 initial | 4 both | — | \(+\tfrac12\) both |
| BABABA | ++ | `-++-++` | 4 both | 4 initial | — | — | \(-\tfrac12\) both |
| BABABA | ++ | `--+--+` | 4 both | — | — | — | — |
| BABABA | -- | `+-+-+-` | 4 both | 4 initial | — | — | — |
| BABABA | -- | `-+-+-+` | — | 4 initial | 4 both | — | — |

| Test or class | \(++\) | \(--\) |
| --- | ---: | ---: |
| Integer \(C\le 2\) | 36 | 0 |
| Integer \(C\le 4\) with cuff, before applying \(C\le 2\) exclusion | 60 | 8 |
| Integer \(C=4\) with cuff among schedules passing the \(C\le 2\) exclusion | 36 | 8 |
| No \(C\le 4\) cuff choice among schedules passing the \(C\le 2\) exclusion | 0 | 2 |
| Any doubled \(D=4\) | 40 | 0 |
| Doubled \(D=4\) beyond the integer \(C\le 2\) exclusions | 4 | 0 |
| Any doubled \(D=6\) | 28 | 4 |
| Doubled \(D=6\) beyond the integer \(C\le 2\) exclusions | 4 | 4 |

The four additional \(D=4\) cases have order \(\mathrm{ABAABA}\), mask \(++\), and signs \(\mathtt{+++---},\mathtt{++-+--}\) at \(t=\tfrac12\) or \(\mathtt{--+-++},\mathtt{---+++}\) at \(t=-\tfrac12\). The eight additional \(D=6\) cases are the four pairs in E06's cost-three table. These twelve all carry both endpoint cuffs at the indicated double weights. The additional \(D=4\) and \(D=6\) sets are disjoint. If both double tests fail, 34 cases survive the double and degree-one cost-two tests, with 28 masks \(++\) and six masks \(--\). If the \(D=4\) test fails and the \(D=6\) test gives no exclusion, 42 survive, with 32 masks \(++\) and ten masks \(--\). Failure of the \(H\)-cuff test excludes all twelve additional doubled cases already, while its two remaining cases have no \(D=4\) or \(D=6\) choice.

## Saturation and the cut

Assume a normalized free-group lift of a schedule and an integer choice with \(C\le 4\). Gluing the weighted pants along equal formal symbols with opposite orientations, and along the matching signed \(H\)-cuffs via free-homotopy annuli, yields an oriented surface mapped to the two-circle rose with external boundary \(V,U^{-1}\). The boundary class of a compact oriented component maps to zero in homology. Since each of \(V,U^{-1}\) has nonzero exponent row, both must be on one component. That component has two boundaries and genus at least two by the one-copy surface result recorded in the request. Its negative Euler characteristic is \(2g\ge4\). Every component made of pants and gluing annuli has negative Euler characteristic equal to its number of pants. Thus \(C=4\), the partner component has genus exactly two and all four pants belong to it.

Each used initial or terminal \(H\)-cuff is glued internally. An embedded seam produced by that gluing represents \(H\) or \(H^{-1}\) up to conjugacy, with homology image \(\pm h\). If the seam separates the connected surface, the oriented boundary of either cut piece contains one copy of the seam and a subset of the two external boundaries. Its image in homology would force \(h\in\mathbb Z b\), which contradicts \(\det(h,b)=-1\). The seam is therefore nonseparating. Cutting it keeps the surface connected, preserves Euler characteristic and adds two oppositely oriented \(H\)-boundaries. Since \(\chi=-4\) and there are now four boundaries, the cut surface has genus one. This is the necessary \(V,U^{-1},H,H^{-1}\) surface for all 44 cuff cases after the degree-one cost-two exclusion.

For a double of cost \(D=4\) or \(6\), every component meeting the external boundary must contain equal numbers of \(V\) and \(U^{-1}\), again because \(b\ne0\). Two such components would each carry a full one-copy pair, forcing a total of at least eight pants. Hence all four boundaries lie on one component, of genus at most one when \(D=4\) and at most two when \(D=6\), after discarding closed components. The E09 conclusions are necessary surface conditions for the specified tag-168 fit and the 82 fixed signed rows.
