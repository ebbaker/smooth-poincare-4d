# SP4-SPB-E07 · One signed product at the E31 terminal pair

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead gpt-6.2-astra/ultra. Frozen E routing gpt-6.2-sol/ultra. The session identifies Codex/GPT-6. Actual serving variant, execution effort and service tier are unavailable. Activation checkout `cf64966eb4d2a835fc98a1dacf6ff0387a61a717`, setup baseline `094e9818e098f44378a5c95bf6376a1caa0e4bf8`. [Frozen request](../research-progress/handoffs/REQUEST_E07_PREFIX_SEAM_20261202.md) · [B01 input freeze](../brainstorm/notes/B01_SOURCE_OR_SIGNED_SEAM_20261202.md)

## Result and scope

For the exact [CERT E31 terminal pair](../../../../05_certificates/numerics/e31_ordered_classical_ledger.json),

\[
u=\mathtt{XXXXXyxxxYxYXYXYxyy},\qquad v=\mathtt{XXXYxxy},
\]

no product of independently conjugated, signed copies of the two distinct words lies in the signed free-basis orbit of the AK braid or either relator of $P_3$ or $P_4$. The smallest stable-letter lengths are $10$ for equal signs and $12$ for opposite signs in their respective primitive-direction splittings. The target lengths are $2$ or $4$. This is a hand calculation on the terminal pair. The ledger's SHA-256 was checked against B01 as `6423dbf82e12ddd19e338211f95332da531eb030130d07e6f89ae0b2452dd63f`. The E31 move path is inherited. This result closes the specified one-product route if independently replayed. Joins using multiple products or other inputs remain separate questions.

## Splittings and cyclic forms

Write $X=x^{-1}$, $Y=y^{-1}$, and let $[w]$ denote the exponent vector in $(x,y)$. We have $[u]=(-2,-1)$ and $[v]=(-1,0)$. Common conjugation collects the two independent whiskers into one arbitrary $g$. Reordering the product preserves its conjugacy class. Inversion of the whole product followed by a cyclic interchange reverses both signs. Thus it suffices to test $u(gv^\varepsilon g^{-1})$, for $g\in F(x,y)$ and $\varepsilon=\pm1$. The product direction is $-[(x^{k}y)]$, with $k=3$ for $\varepsilon=1$ and $k=1$ for $\varepsilon=-1$.

Take the free basis $a=x^k y$, $t=x$, and write $A=a^{-1}$. Use the tree with vertices $f\langle a\rangle$ and positively oriented edges indexed by $f\in F$, from $f\langle a\rangle$ to $ft\langle a\rangle$. It is the graph obtained from the $(a,t)$ Cayley tree by collapsing the $a$-lines. The $F$-action has trivial edge stabilizers and preserves edge orientation. Write $\ell$ for translation length with each remaining edge of length one. A cyclically reduced free word in $a,t$ has $\ell$ equal to its count of $t^{\pm1}$ letters: each cyclic period gives a geodesic after collapse, since successive opposite $t$ letters in the collapsed path have a nontrivial $a$ turn. The same count gives zero on classes conjugate into $\langle a\rangle$.

Substitute $y=t^{-k}a$ and $Y=At^k$. The cyclic form of $u$ before collecting the zero exponents for $k=1$ is

\[
a t^3 A t^{k+1} A t^{k-1} A t^{k-1} A t a t^{-k} a t^{-(5+k)}.
\]

| Input | Cyclic representative | $\ell$ |
| --- | --- | --- |
| $u$, $k=3$ | $a t^3 A t^4 A t^2 A t^2 A t a t^{-3} a t^{-8}$ | 23 |
| $u$, $k=1$ | $a t^3 A t^2 a^{-3}t a t^{-1}a t^{-6}$ | 13 |
| $v$, both $k$ | $t^{-3}A t^2 a$ | 5 |

## Cancellable axis overlap

Read $u$ forward and $g v^{-\varepsilon}g^{-1}$ forward to compare the two paths in the direction in which their common edges would cancel in the product. An oriented path records each traversal sign and the intervening vertex turn $p$ in a subword $t^\sigma a^p t^\tau$. Matching an initial edge with the same traversal sign determines the translating group element since the positively oriented edges form a free transitive $F$-set. Successive edges match precisely when their traversal signs and intervening turns match. Within an uninterrupted power of $t$ the turn is zero.

For disjoint axes the product length is the sum of the translation lengths plus twice the distance between the axes. At a vertex-only intersection or on a common segment with coinciding product-factor translation directions, the length is the sum. For opposing product-factor directions and intersection length $m<\min\{\ell(u),\ell(v)\}$, it is $\ell(u)+\ell(v)-2m$. In the last formula, one can rebase the two words being compared at the start of their oriented common path and write them $CP$ and $CQ$, where $C$ traverses the common path. The product is conjugate to $PQ^{-1}$. Both tails have stable letters, and maximality of the shared path at its two ends prevents backtracking at the two cyclic junctions. The case $m=\min\{\ell(u),\ell(v)\}$ requires a separate reduction because one of these tails can consist entirely of a vertex word. [Conder, *Journal of Algebra* 553 (2020), Proposition 3.5 and Appendix A with Paulin, checked on 2 December 2026](https://arxiv.org/pdf/1908.11114#page=9)

**Equal signs ($k=3$).** The comparison period for $v^{-1}$ can be read as $t^{-2} a t^3 A$. Its $-\to+$ turn is $+1$ and its $+\to-$ turn is $-1$. For $u$ both sign changes have turn $+1$. A common segment without a sign change has length at most three. A common segment with a sign change must use the $-\to+$ transition, which in $u$ is the end of $t^{-8}$ followed by $a t^3$. The adjacent uninterrupted powers in $v^{-1}$ have lengths two and three. The common segment has at most five edges, attained by aligning $C=t^{-2}a t^3$. Once the two periodic positions are fixed the translating element is fixed by the first edge. Every maximal alignment uses these positions modulo each axis period. Translating the position along the $u$ axis conjugates the product by a power of $u$, and a shift along the $v^{-1}$ axis leaves the conjugated $v$ unchanged after matching. Hence the length-five case is one product conjugacy class after fixing the signs.

Rebase at the first edge of $C$. The aligned representatives for $u$ and the conjugate of $v^{-1}$ are $CD$ and $CA$, where

\[
D=A t^4 A t^2 A t^2 A t a t^{-3} a t^{-6}.
\]

The product is conjugate to $Da$. Cycling the terminal $a$ next to the initial $A$ cancels them and joins $t^{-6}$ to $t^4$. The resulting cyclically reduced representative is

\[
t^{-2} A t^2 A t^2 A t a t^{-3} a,
\]

of length $10$. Every smaller opposing overlap has length at most four, yielding at least $23+5-8=20$. Thus the exceptional alignment realizes the minimum $10$. Subtracting $5$ from $23$ would miss the extra four pairs of cancelling stable letters.

**Opposite signs ($k=1$).** Compare with $v=t^{-3} A t^2 a$. Its $-\to+$ turn is $-1$ and its $+\to-$ turn is $+1$. For $u$ both changes have turn $+1$. A common segment with a sign change must use $+\to-$, which for $u$ is $t a t^{-1}$. It cannot extend on either side along the uninterrupted $t$-powers of $v$, because the preceding turn in $u$ is $-3$ and the following turn is $+1$. A segment with constant traversal sign has length at most three, attained by matching the entire $t^{-3}$ of $v$ into the $t^{-6}$ of $u$. The maximum length is therefore three, strictly below five. The minimum product length is $13+5-2\cdot 3=12$.

## Target orbits and braid control

Use the relators of $P_3$, $P_4$ and the AK braid with the signs read in the [branch overview](../research-overview/OVERVIEW.md#the-exact-bridge).

For each target word $w$ choose a basis $(a_0,t_0)$ with $[a_0]=\pm[w]$, and use $A_0=a_0^{-1}$. The exponent vectors below are primitive, so any automorphism $\phi$ compatible with the target slope has matrix columns $(\eta,0)$ and $(j,\delta)$ in the source and target adapted bases, for $\eta,\delta\in\{1,-1\}$ and $j\in\mathbb Z$. This matrix lifts to the free basis map $a_0\mapsto a^\eta$, $t_0\mapsto a^jt^\delta$. The inherited rank-two Nielsen kernel theorem makes every other lift a common inner conjugate of this lift. The lift maps tree vertices to tree vertices and edges to edges, reversing their orientations when $\delta=-1$, since the image of $t_0$ has one stable letter and the vertex factors correspond. Its inverse has the same property, so translation lengths agree. This checks the full compatible orbit, including conjugates and both signs of the target relator. The statement of the inherited kernel input was checked in Kassel–Reutenauer §3. [CERT E19 input](../../../../05_certificates/notes/E19_TWO_ENDED_BASIS_20261129.md#exact-orbit-key) · [Kassel–Reutenauer, arXiv:math/0507219v1, §3](https://arxiv.org/pdf/math/0507219#page=14) · [Nielsen 1917, publisher record](https://doi.org/10.1007/BF01457113)

| Target | $(a_0,t_0)$ | Representative in that basis | $\ell$ |
| --- | --- | --- | --- |
| AK braid $b=xyxYXY$ | $(xy^{-1},y)$ | $a_0t_0^2a_0t_0^{-1}A_0t_0^{-1}$ | 4 |
| $P_3$ and $P_4$ first relator $Xy^3xY^4$ | $(y,x)$ | $t_0^{-1}a_0^3t_0a_0^{-4}$ | 2 |
| $P_3$ or $P_4$ second relator $Xy^\sigma x^2y^\sigma$, respectively $\sigma=+1$ or $-1$ | $(xy^{2\sigma},y^\sigma)$ | $A_0t_0a_0t_0^{-2}a_0t_0$ | 4 |

In particular the braid in its own primitive-direction splitting has four stable letters, providing the positive control. In the last row, substitute $x=a_0t_0^{-2}$ to obtain $t_0^2A_0t_0a_0t_0^{-2}a_0t_0^{-1}$ before cyclic reduction. Every displayed target representative is cyclically reduced. Their lengths exclude either sign of product even for a match of one slot alone. The second AK power relator lies outside the frozen target list. A revised input or a different move class requires its own calculation.
