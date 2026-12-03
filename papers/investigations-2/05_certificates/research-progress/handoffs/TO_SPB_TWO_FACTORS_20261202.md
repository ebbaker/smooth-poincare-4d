# To SPB · CERT E36 four-product terminal-factor comparison

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead gpt-6.2-astra/ultra. Bounded routing gpt-6.2-sol/ultra. The actual serving variant, reasoning effort and tier are unavailable. Input checkout `cf64966eb4d2a835fc98a1dacf6ff0387a61a717` plus the working SPB freezes and E34 quotient maps. [Frozen request](REQUEST_CERT_E36_TWO_FACTORS_20261202.md) · [Code](../../numerics/e36_two_factors.py) · [Receipt](../../numerics/e36_two_factors_receipt.json)

## Result

**All 2,048 signed comparisons are excluded in the two terminal free products.** Each quotient covered 1,024 tags. In 512 tags, both original slots have lists of lengths two and three in some order. The decisive two-factor slot fails in every one of those tags. The other 1,536 comparisons already fail a zero- or one-factor test. Thus the exact E31 endpoint cannot reach the literal AK(3) pair by the specified four signed right products, even with arbitrary whiskers and a common free-basis change. This result covers that four-product route from the stated endpoint.

## The projected equations

The exact ordered source is `(XXXXXyxxxYxYXYXYxyy, XXXYxxy)`. The 66-step ordered E31 ledger was replayed from P1 after checking its frozen SHA-256. The target is the literal AK pair `(xyxYXY, xxxYYYY)`. Work in ordinary rank two without stabilization. Each test uses the chosen ordered, oriented classes in the quotient that kills the last held terminal relator. A common free-basis change is moved to the endpoint by acting on all whiskers and lifted by the E19 Euclidean algorithm. The orientation bookkeeping and matrix equation are the same as in E32. [E31 ordered ledger](../../numerics/e31_ordered_classical_ledger.json) · [E32 lift and sign conventions](TO_SPB_THREE_PRODUCT_20261202.md#endpoints-and-the-finite-graph)

Use the two maps from E34. In the braid case, with $a=xy,b=xyx$, the braid gives $a^3=b^2$. Impose $a^3=b^2=1$ to pass to $C_3*C_2$, with $x=a^{-1}b$ and $y=b^{-1}a^2$. In that free product the terminal partner has cyclic syllable length 14. In the power case, impose $x^3=1=y^4$, obtaining $C_3*C_4$ with the two factor generators $x,y$. There the terminal partner has cyclic syllable length 6. Both partners are hyperbolic in their respective Bass–Serre trees. Killing either sign of the held relation gives the same quotient map. [Frozen projection data](REQUEST_CERT_E34_TERMINAL_QUOTIENT_20261202.md) · [E34 code](../../numerics/e34_terminal_quotient.py)

In the quotient begin with the empty factor list for the held word and the single positively oriented list entry $T$ for the changed terminal partner in its prescribed sign. A forward slot update with multiplier sign $\varepsilon$ is undone by appending a conjugate of the current other slot raised to $-\varepsilon$. If that power is negative, reverse its list and reverse every entry's sign. Every entry remains a conjugate of the specified sign of $T$. This gives a necessary membership condition for each original relator after basis substitution. Each factor may be conjugated independently in the membership test. There is at least one list of length at most two for every schedule.

A list of length zero requires the identity. A list of length one requires the specified oriented cyclic class. Normal forms use alternating nonidentity syllables in the two cyclic factors. A reduced word is emptied, reduced to one syllable, or made cyclically alternating by combining its first and last syllables of the same type after rotation. For hyperbolic cyclic words the conjugacy check is cyclic rotation. Inside either cyclic factor, elliptic conjugacy keeps the specific syllable. The code includes reversals only where the schedule assigns a negative exponent.

## Exact two-factor procedure

Let $p,q$ be cyclically reduced representatives of the two oriented classes, and $w$ the cyclically reduced target. In the Bass–Serre tree of $A*B$, vertices are cosets of $A$ and $B$, and edges are indexed by $G=A*B$. Write $e$ for the identity edge. The midpoint of $e$ lies on $\operatorname{Ax}(p)$ and on $\operatorname{Ax}(q)$. A period of either axis is indexed by the proper syllable prefixes of its cyclic word, since multiplying by the next syllable moves to an adjacent edge via the corresponding factor vertex. Normal forms and the ambient free action on edges give the following exhaustive placements.

- **The factor axes meet.** Choose incident edges of the two axes at a common vertex. They may coincide. Up to a common conjugation and full-period shifts, rebase the first chosen edge at $e$ and the second at $he$ with $h$ equal to the identity or one nontrivial syllable. Enumerate both cyclic phases and all such $h$. Compare every resulting product to $w$ by oriented cyclic conjugacy. The product translation length is at most the sum of the two factor lengths by the displacement bound at the common vertex.
- **The factor axes are disjoint.** Suppose $w=p'q'$ with the prescribed classes and write $[u,v]$ for the shortest bridge from the $p'$ axis to the $q'$ axis. The path from $u$ to $p'q'u$ concatenates $[u,p'u]$, the $p'$ translate of $[u,v]$, the $p'$ translate of $[v,q'v]$, and the $p'q'$ translate of $[v,u]$. Each junction is reduced because the bridge direction leaves the corresponding factor axis. The same applies across the junction with the next $p'q'$ translate. Thus this is a cyclic fundamental segment of the $w$ axis, of length $\ell(p)+\ell(q)+2d$ for bridge length $d\ge1$, containing one full $p'$ period. In particular an edge lies on both the $p'$ and $w$ axes. Conjugating the whole decomposition by a power of $w$ and changing the $p$ conjugator by right multiplication by a power of $p$ allow the edge to lie in the chosen period of each word. If the phases are specified by proper prefixes $W,P$, the unique aligning conjugator is $WP^{-1}$. The code tests whether the residual $(WP^{-1}pPW^{-1})^{-1}w$ has the class of $q$. It computes the same class by multiplying the inverse of the $P$-rotation of $p$ by the $W$-rotation of $w$. For a successful test it conjugates both resulting factors back by $W$, then checks the two oriented classes and the literal based product.

The procedure uses which axes meet and the full period in the disjoint case. The latter agrees with the disjoint length formula in Conder's Proposition 3.5 and Proposition A.1, whose no-inversion hypothesis holds for the bipartite coset tree. [Conder, arXiv:1908.11114, Proposition 3.5](https://arxiv.org/pdf/1908.11114#page=7)

## Controls and evidence

The core independently tests positive intersecting, positive disjoint, and positive opposite-sign examples in $C_3*C_4$. With $a,b$ the factor generators, the intersecting example uses $p=q=ab$ and target $(ab)^2$. The disjoint example takes $p=ab$ and an independent conjugate of $ab$ by $a^2 b^2$. Its product has cyclic length greater than the sum of the factor lengths. The opposite-sign example has target $1$ and factors $ab,(ab)^{-1}$. Replacing the inverse by the positive class leaves the identity outside the product set, as confirmed directly by abelianization in $C_3\times C_4$. The receipt gives the exact based factors recovered by the membership procedure in every positive control. It also retains a based witness for each positive two-factor slot test in the research packet.

The receipt uses `a,A` for powers one and two of the first cyclic factor, and `b,c,B` for powers one, two and three of the second. A terminal tag is $8i+4s+m$, where $i$ is the lexicographic index of the four operations in alphabet `(0,+),(0,−),(1,+),(1,−)`, $s$ is the slot swap bit, and bit zero of mask $m$ inverts the first ordered target word. Prefix levels have sizes $1,4,16,64,256$. Every tested slot preserves its factor signs.

| Last terminal relator held | Zero-factor failures | One-factor failures | Two-factor failures | Three-factor slots outside the test | Excluded tags |
| --- | ---: | ---: | ---: | ---: | ---: |
| Braid | 128 | 896 | 512 | 512 | 1,024 |
| Power | 128 | 896 | 512 | 512 | 1,024 |

Two representative decisive failures use the second source slot. Their other slot has three factors. The table gives cyclic representatives for the projected source and based representatives for the projected terminal partner.

| Tag | Signed updates | Last held case | Common basis | Projected source | Terminal partner and factor signs |
| ---: | --- | --- | --- | --- | --- |
| 304 | `(0,+),(1,+),(0,−),(1,+)` | Braid | `(xY,yyXyXyXyXyXyX)` | `abababAbabAbAbAb` | `AbAbAbabababab`, signs `+,−` |
| 285 | `(0,+),(1,+),(0,+),(1,−)` | Power | `(xYY,yyyXyyX)` | `abAcAcABac` | `abaBAB`, signs `+,+` |

In these examples the wanted cyclic lengths are respectively 16 and 10, below the sums 28 and 12, so a realizing pair of axes would have to intersect. Exhausting both cyclic phases and all shifts at a shared vertex gives respectively 784 and 216 placements for those ordered factor classes, with no matching oriented class.

The run checked every slot with at most two factors. It exhausted all 2,048 tags in 25.5 seconds, using 809,993 relative placements including the controls (806,377 disjoint-axis and 3,616 intersecting-axis placements). Repeated intersecting classes reused finite product tables. Repeated triples reused their exact membership decision. The largest expansion in the common free basis used 1,241 symbols and reduced to at most 785. The largest expansion into quotient syllables used 1,200 symbols and reduced to at most 1,196. The 15,000-symbol, 2,000,000-placement and 600-second caps were inactive.

```sh
n=papers/investigations-2/05_certificates/numerics
python3 -B "$n/e36_two_factors.py" --output /tmp/e36_two_factors_rebuild.json
```
