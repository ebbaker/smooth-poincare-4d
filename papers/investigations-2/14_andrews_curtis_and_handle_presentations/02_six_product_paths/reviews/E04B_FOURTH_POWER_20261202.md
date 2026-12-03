# ACS E04b · Independent fourth-power distance check

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance in checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0`. The request records the selected lead `gpt-6.2-astra`/ultra and bounded executor configuration `gpt-6.2-sol`/ultra. The runtime identifies Codex in the GPT-6 family. The served variant, effort and tier are unavailable. I authored the two failed fixed trials. This review recomputed the signed schedules, cuff weights, connected cut graph and held ledger without importing the CERT implementations. It follows the [E04b request](../research-progress/handoffs/REQUEST_CERT_E08_CONNECTED_CUTS_20261202.md), read at SHA-256 `86c317004588ee349a6ab33c7a3e6d5b47cc715291ee518c93f7a3f7823e277d`, and compares the [E01 schedule record](../notes/E01_SIGNED_ROWS_20261202.md), [E06 weights](../notes/E06_PANTS_WEIGHTS_20261202.md), and [E04a review](E04A_SURFACE_RECURRENCE_20261202.md).

**Verdict.** In the ordered fixed-basis metric on \(F(x,y)\) with arbitrary independent signed conjugations at zero cost, the distance from \((H,x)\) to \((H,x[H,y]^4)\) is **eight products**, where \(H=xyxy^{-1}x^{-1}y^{-1}\). Every mixed six-product signed schedule would give a connected genus-at-most-two surface over the rose with oriented boundaries \(x[H,y]^4\) and \(x^{-1}\). The independent connected cut graph excludes that surface. The two single-label orders are excluded by the unchanged partner class and the held-slot lower bound, respectively. The eight-product held path and its inverse both reach their literal targets.

## Schedule and weight coverage

Write \(U=x\), \(W=HyH^{-1}y^{-1}\) and \(V=xW^4\). Each charged move has normalized form \(r'=r\,a s^e a^{-1}\), where \(s\) is the unchanged slot, \(a\) is any free word and \(e=\pm1\). A free rebase of \(s\) is absorbed in \(a,e\). If the actual updated word has orientation \(-1\) relative to the current normalized representative \(r\), then \(r^{-1}b\) is conjugate to \((rb^{-1})^{-1}\) for every signed conjugate \(b\) of \(s\). This moves all remaining free rebasing to the terminal equations. The fixed generators and slot order are used throughout. [Existing normalization](../../reviews/E03_SIX_PRODUCTS_REPLAY_20261202.md#elementary-moves-and-signed-normalization)

The common initial and target exponent matrix in logical order \(A,B\) has rows \((1,-1),(1,0)\) and determinant \(1\). The transvections multiply its left side, last move leftmost. Accordingly each six-product schedule must send the identity matrix to \(\operatorname{diag}(\alpha,\beta)\), where \(\alpha,\beta\) are the terminal signs. Over \(\mathbb F_2\) both types of transvection act as transpositions on the three nonzero two-vectors, and terminal signs reduce to the identity. Any based path has even product count. A path with zero, two or four products extends to six by appending cancelling pairs of products.

For each of the \(4^6\) chronological signatures I added \(e\) times the other row to the updated row of a fresh identity matrix and compared the result to the four diagonals. The \(16{,}384\) comparisons gave 260 passes in 22 ordered label strings, with 244 masks \(++\), 16 masks \(--\), and zero mixed masks. For the pants weights, reverse the schedule starting at coefficients \((t,\beta)\). At each step store the current coefficient \(w_j(t)\) of the updated slot and add \(e_j w_j(t)\) to the coefficient of its multiplier. The coefficients at the source are \((\alpha t,1)\). For every pass I evaluated \(C(t)=\sum_j|w_j(t)|\) on zero and all rational zeros of its nonconstant affine terms. For the integer minimum I evaluated the floors and ceilings of the same points. The piecewise affine function is convex. Its outermost intervals are unbounded in cost unless all terms are constant, in which case \(t=0\) suffices. Each nonconstant segment has its minimum over the integers at an endpoint integer, or at every integer in that segment if its slope vanishes.

| Rational minimum | Integer minimum | Among all 260 | Among the 82 E01 residual schedules |
| ---: | ---: | ---: | ---: |
| 0 | 0 | 20 | 0 |
| 2 | 2 | 84 | 36 |
| 2 | 4 | 4 | 4 |
| 3 | 4 | 8 | 8 |
| 4 | 4 | 124 | 34 |
| 6 | 6 | 20 | 0 |

For the residual column I kept the orders with three or four \(A\)-steps, dropping a contiguous block of four \(A\)'s. This recovers 82 cases in eight orders, with 72 masks \(++\) and 10 masks \(--\). In all twelve cases where the minima differ, the rational minimizer is unique at \(t=\pm\tfrac12\) and the integer choice \(t=0\) costs four. The full arithmetic also gives the bound \(C(t)\le4\) at an integer \(t\) for all 220 mixed schedules, so the braid proof can omit the two-change reduction. The only minima above four are the twenty `BBBBBB` signatures. The twenty `AAAAAA` signatures leave the class of \(U\) unchanged, and its cyclic length \(1\) differs from the cyclic length \(49\) of either orientation of \(V\).

## From product equations to an oriented surface

For the \(j\)th product the three loops \(r'\), \((a s^{e_j}a^{-1})^{-1}\), \(r^{-1}\) multiply to \(1\) in that order. This supplies a map from a pair of pants to the two-petal rose. Its formal signed boundary is \(r'-r-e_j s\). Label the cuffs by formal slots at the stages at which the word values are created, carrying each label until it is updated. Both terminal labels of a mixed schedule are distinct from the corresponding initial labels. Backward coefficient propagation proves the boundary identity

$$
\sum_j w_j(t)(r'_j-r_j-e_j s_j)
  = t A_6+\beta B_6-\alpha t A_0-B_0.
$$

Take \(|w_j(t)|\) copies of each pair of pants for an integer \(t\), reversing orientation for negative weights. Equal and opposite cuffs can be joined by annuli since the relevant oriented loops are freely homotopic after reversing the induced orientation of one cuff. This uses exactly the conjugacy supplied by the actual equations, including any unrestricted whisker in a product or terminal rebase. The \(A\) endpoints cancel since \(A_6\) represents \(H^\alpha\) and \(A_0=H\). The sign \(\beta\) on \(B_6\) makes its surviving cuff represent \(V\); the cuff at \(-B_0\) represents \(U^{-1}\). These are individual boundary circles of degree one in the specified words. The Euler characteristic of the assembled surface is \(-C(t)\).

Because \([V]=[U]=(1,0)\) in abelianization, the two surviving boundary circles lie on the same component. Each connected oriented component has zero sum of its oriented boundary classes. All components use at least one pair of pants and have nonpositive Euler characteristic. Discarding closed components gives a connected surface with two boundaries and \(-\chi\le4\), hence genus at most two.

## Independent connected cut computation

The state is a genus upper bound \(g\) and a sorted tuple of nonempty oriented cyclic necklaces. Cyclically reduce and choose the lexicographically least rotation of every necklace. An empty word can be capped or restored by removing an interior disk carrying a constant map. Orientation is retained. The terminal tests are an empty boundary, which admits a constant map, and the genus-zero cases with one or two nonempty circles. The one-circle case fails and the two-circle case requires inverse necklaces. At every connected state the boundary exponent sum must vanish.

Put a surface map in transverse position at a point in the interior of the edge containing a chosen occurrence. The component of that preimage through the occurrence is a proper arc, and its other end has the inverse sign relative to the boundary orientations. Exhausting all mates of one chosen occurrence therefore suffices. A cut between different circles joins their remaining arcs and keeps the genus and connectedness. For a cut on the same circle, the two complementary arcs form two new circles. If the cut preserves connectedness, the genus drops by one. Otherwise, the unchanged boundaries partition between the two components and the two genera sum to the original genus. Both child exponent sums must vanish. These alternatives follow from the change of one in Euler characteristic and the indicated boundary changes. Conversely one can attach a mapped rectangle along the two cut segments to reverse any listed cut, using collars to realize the displayed boundary words before attachment. Each cut deletes two letters before any additional reductions. Working with an upper bound on genus gives the same transitions, because trivial handles can be added disjoint from the boundaries.

The standalone implementation picked the occurrence with the fewest inverse mates, breaking ties by index in the sorted tuple and then by cyclic position. It used the following loops and cached exact \((g,\text{tuple})\) answers. Separate-circle joins use the residual arcs in the written orientations, with no inversion quotient.

```text
possible(g, circles already normalized):
    return True for no circles
    return False for nonzero total exponents
    if g = 0 and there is one circle: return False
    if g = 0 and there are two circles: return inverse-necklace equality
    choose minimum (inverse-mate count, circle index, letter position)
    rotate that circle so the chosen letter a is first
    for every occurrence of inverse(a):
        if it is on another circle:
            delete a and its mate; concatenate the two residual cyclic arcs
            test possible(g, normalize(unchanged circles plus concatenation))
        otherwise:
            split the chosen circle a s inverse(a) t into s and t
            if g > 0:
                test possible(g-1, normalize(unchanged circles plus s and t))
            for every assignment of unchanged circles between the two children:
                first = normalize(s plus its assigned circles)
                second = normalize(t plus its assigned circles)
                skip if either child has nonzero total exponents
                for h from 0 through g:
                    test possible(h, first) and possible(g-h, second)
        return True upon any successful test
    return False
```

The braid input was the normalization of \((V,U^{-1})\), namely `X` and `XYXYxxyxYXyxyXYXYxyxYXyxyXYXYxyxYXyxyXYXYxyxYXyxy`. The test at \(g=2\) exhausted in 4,955 memo misses and 27,165 visits in 0.127 seconds with peak process RSS 17,809,408 bytes. A visit counts one mate, boundary partition, or admissible genus split. The annulus `xY`, `yX` and the pair of pants `x`, `y`, `YX` were accepted at genus zero. The once-punctured commutator `xyXY` was rejected at genus zero and accepted at genus one. No limit was reached.

## Held lower bound and eight-product based ledger

For the `BBBBBB` signatures the first slot is held. Here is a direct check of the needed held obstruction, using the edge-chain functional of [ACP E03](../../reviews/E03_SIX_PRODUCTS_REPLAY_20261202.md#rechecking-the-held-distance). Map \(x,y\) to \(p=(12),q=(23)\) in \(S_3\), using right-to-left composition. This kills \(H\). Define \(D_y(w)\) to count each positive \(y\) at its starting image prefix and each negative \(y^{-1}\) with a minus sign at its ending image prefix. Cancelling adjacent inverse letters preserves the chain, and \(D_y(ab)=D_y(a)+\rho(a)D_y(b)\). Let \(\lambda\) extract the coefficient of the left-multiplication orbit \(\langle p\rangle qp\), after summing along the three \(\langle p\rangle\)-orbits. The chain of \(H\) is \(p-qp-1\). Its translates on representatives \(1,q,qp\) of the three orbits have \(\lambda\)-values \(-1,1,-1\), respectively. Thus every signed conjugate of \(H\) has absolute coefficient one, and such chains add under products since their images are trivial.

Since \(D_y(W)=(1-q)D_y(H)\) and \(\rho(W)=1\), one obtains \(\lambda(D_y(V))=-8\). The `BBBBBB` row passes have terminal sign \(\beta=1\). If the normalized partner ends at \(aVa^{-1}\), then the product of its multipliers is \(x^{-1}aVa^{-1}\), which maps to \(1\). It follows that \(\rho(a)\) centralizes \(p\), hence is in \(\{1,p\}\). Write \(b=\rho(a)\). Expanding the chain of \(x^{-1}aVa^{-1}\) gives
\[
\lambda D_y(x^{-1}aVa^{-1})=\lambda\bigl(p^{-1}bD_y(V)+(p^{-1}-1)D_y(a)\bigr)=\lambda D_y(V)=-8.
\]
The absolute value of the coefficient of six multipliers is at most six, which excludes the held six-product case for unrestricted terminal conjugators.

For the upper bound put \(J=yH^{-1}y^{-1}\), with free representative `yyxyXYXY`. The first slot always returns to the literal \(H\) after each elementary product in \(B\). The two factors of each forward pair are \(H,J\), and those of each inverse pair are \(J^{-1},H^{-1}\). A factor involving \(J\) or \(J^{-1}\) is applied by temporarily rebasing \(A\) to the corresponding literal conjugate, performing the product and undoing the rebase. A factor \(H^{-1}\) uses the temporary inversion of \(A\) in the same way.

| Products completed | Based partner before free reduction | Freely reduced length |
| ---: | --- | ---: |
| 0 | \(x\) | 1 |
| 1 | \(xH\) | 7 |
| 2 | \(xW\) | 13 |
| 3 | \(xWH\) | 19 |
| 4 | \(xW^2\) | 25 |
| 5 | \(xW^2H\) | 31 |
| 6 | \(xW^3\) | 37 |
| 7 | \(xW^3H\) | 43 |
| 8 | \(xW^4\) | 49 |

I reduced the successive factors in both directions and checked equality at every row. The forward endpoint uses the terminal signs \(++\) and both terminal conjugators equal to the identity. Its inverse begins at the prescribed literal \((H,V)\) without a preliminary rebase and ends at the literal \((H,x)\). The result concerns the fixed ordered word metric on this braid-family pair.
