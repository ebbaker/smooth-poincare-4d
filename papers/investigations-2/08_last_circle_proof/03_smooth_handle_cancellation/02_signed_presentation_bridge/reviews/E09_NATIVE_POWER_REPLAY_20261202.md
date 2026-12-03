# SP4-SPB-E09 · Independent replay of the native power-slot obstruction

2 December 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. The packet specifies gpt-6.2-sol/ultra. The session identifies Codex/GPT-6. Reviewer variant, execution effort and service tier are unavailable. Activation checkout cf64966eb4d2a835fc98a1dacf6ff0387a61a717, setup baseline 094e9818e098f44378a5c95bf6376a1caa0e4bf8. The replay concerns rank-two free words and uses exact substitutions and tree paths. [Frozen request](../research-progress/handoffs/REQUEST_E09_NATIVE_POWER_20261202.md) · [Lead proof](../notes/B02_AK_POWER_AT_P1_20261202.md)

## Result

At the literal symmetric pair $(r,s)=(XyyxYYY,YxxyXXX)$, no first product of independently conjugated signed copies of the two distinct relators can lie in the signed automorphic orbit of $c=x^3Y^4$. The only candidate tree geometry has disjoint axes at distance one. In that geometry, each of the two required length-six runs would have an equal pair of internal turn exponents at one of its ends. An admissible image of $c$ always has a run with both end pairs unequal. The calculation covers both factor orders, both relative signs, simultaneous inversion, arbitrary relative whiskers and common free-basis changes. Together with the [E06 first-product proof](E06_ONE_PRODUCT_REPLAY_20261202.md), this rules out reaching either $n=3$ joint control or the joint AK(3) pair from $P_1$ with at most two mixed relator multiplications.

## Power normal form and its automorphic orbit

Set $d=xY$ and $p=d^3Y$. The equations $y=p^{-1}d^3$ and $x=d p^{-1}d^3$ exhibit the free basis $(p,d)$. In abelianization, $[p]=(3,-4)=[c]$. Substitution in the two powers of $c$ gives

$$
(d p^{-1}d^3)^3(d^{-3}p)^4
=d\,p^{-1}d^4p^{-1}d\,p\,d^{-3}p\,d^{-3}p.
$$

Use the tree collapsing the $p$-lines, with each $d$-edge of unit length. The two cyclic runs of stable letters have length six. The internal $p$-exponents after their first five edges are $(-1,0,0,0,-1)$ for the positive run and $(0,0,1,0,0)$ for the negative run. The turn at each boundary between the runs has exponent $1$.

Write $[w]$ for the exponent sum vector in $(x,y)$. Since $[r]=(0,-1)$ and $[s]=(-1,0)$, a product with factor signs $\epsilon,\delta$ has $[w]=(-\delta,-\epsilon)$, which equals $\pm[a]$ for $a=xy$ if the signs agree and $a=xY$ if they differ. In both cases take $t=y$, $A=a^{-1}$ and $T=t^{-1}$. An automorphism sending $c$ to this abelian direction has first column $(\lambda,0)$ and second column $(m,\nu)$ in the indicated source and comparison bases, where $\lambda,\nu=\pm1$ and $m\in\mathbb Z$. Lift these columns by $p\mapsto a^\lambda,\ d\mapsto a^m t^\nu$. Any other lift is conjugate to this one by the rank-two Nielsen kernel theorem. A pair of successive original positive edges separated by $p^k$ then has turn exponent $\lambda k+m$ in the comparison tree. A pair of original negative edges has exponent $\lambda k-m$. Between edges of opposite signs, the exponent is $\lambda k$ in either order. Thus no stable-letter cancellation occurs at either sign change, the two runs retain length six, and equality tests between internal turns in one run are preserved. Inversion reverses the order and negates their exponents, so the run descended from the original positive run still has both end pairs unequal. Cyclic rebasing and common conjugation preserve those pairs as measured from the two sign changes. [Nielsen theorem and triangular lift](E06_ONE_PRODUCT_REPLAY_20261202.md#abelianization-and-the-target-length)

## Axis geometry and all cuts

Substitute $x=a t^\eta$ with $\eta=1$ for $a=xY$ and $\eta=-1$ for $a=xy$. Then $r$ cyclically becomes $A t^2 a T^3$ in either basis. Substitution in $s=T x x t X X X$ gives $T a t a t A T A T A$ for $a=xY$ and $T a T a t A t A t A$ for $a=xy$. The axis periods have five edges. Each has a cyclic run of two edges of one sign and a run of three of the other sign. On the $r$ run of three, the two internal turns are $(0,0)$. In the $xY$ row of $s$, the three $T$ edges straddle the period boundary, and their two internal turns are $(-1,-1)$. In the $xy$ row of $s$, the three $t$ edges are separated by $A$ and $A$, so their internal turns are also $(-1,-1)$. The signs of the long runs and their turn exponents are therefore

| Relative signs and basis | Signed factor | Positive length | Negative length | Turns inside the length-three run |
| --- | --- | --- | --- | --- |
| Equal, $a=xy$ | $r$ | 2 | 3 | $(0,0)$ |
| Equal, $a=xy$ | $s$ | 3 | 2 | $(-1,-1)$ |
| Opposite, $a=xY$ | $r$ | 2 | 3 | $(0,0)$ |
| Opposite, $a=xY$ | $s^{-1}$ | 3 | 2 | $(1,1)$ |

The two omitted simultaneous sign reversals interchange positive and negative lengths and negate and reverse the turns. A product changes to its inverse up to cyclic conjugation when both signs are reversed and order is exchanged. Interchanging the factors alone also preserves the conjugacy class. All choices preserve the equality of the two internal turns of each length-three run.

Each pair of successive $r$ turns contains a zero, whereas $s$ has no zero turns. Three common edges of the axes would require two common turns, in one orientation or its reverse. Thus an intersecting pair of axes shares at most two edges. An intersecting pair contributes a product length of ten for consistent orientation or a single common vertex, and at most ten for opposite orientation by removal of the overlap at both junctions. Disjoint axes at distance $j$ have product length $10+2j$. These are the cases of the [E06 path calculation](E06_ONE_PRODUCT_REPLAY_20261202.md#product-length-and-overlap-endpoints). To match $c$ the axes must be disjoint at distance one.

For actual signed factors $g,h$, let $v,w$ be the closest vertices on their respective axes. Starting at $v$, a product period follows $[v,gv]$, then $g[v,w]$, then $g[w,hw]$, then $gh[w,v]$. At each of the four junctions, including the cyclic junction, the connector meets the relevant axis from outside it, so the tree path stays geodesic on repetition. The connectors, each a single edge, have opposite signs because they come from traversing $[v,w]$ in opposite directions, and the left action preserves oriented edge signs.

The two five-edge pieces are full periods cut somewhere in their original cyclic sign patterns. A cut made at a sign change leaves exactly one sign change internal to that piece. A cut anywhere else leaves two. The target has exactly two sign changes, so both cuts must occur at a sign change and all four connector junctions must preserve signs. If the first connector has sign $\sigma$, the first piece then has sign runs $(-\sigma)^L\sigma^M$, and the second piece has sign runs $\sigma^N(-\sigma)^P$, where $(L,M)$ and $(N,P)$ each consist of 2 and 3. The connectors must have signs $\sigma,-\sigma$ in that order. The two target runs therefore have lengths $M+1+N$ and $P+1+L$, both six. This analysis covers either connector sign and either assignment of the length-three piece to the start or end of each run. In each run the intact length-three native subrun supplies an equal pair in the first or last two internal turns. Its two turns lie strictly inside a native piece, so the endpoints and any vertex-group adjustments there cannot affect them. The distinguished run of $c$ violates this necessary condition.

## Unchanged-word checks and the two-product consequence

Each original $P_1$ slot, and the unchanged E31 second slot $v_1=XXXYxxy$, is in the signed automorphic orbit of $W_2=Xy^2xY^3$. Swapping the generators in $W_2$ gives $s$, and a cyclic rotation of $s$ gives $v_1$. In the basis $(a_0,t_0)=(y,x)$ the word $W_j=X y^j xY^{j+1}$ for $j=2,3$ has adapted stable length two and equals $t_0^{-1}a_0^j t_0 a_0^{-(j+1)}$. The kernel of the $t_0$-exponent map has the Schreier basis $t_0^i a_0 t_0^{-i}$ for $i\in\mathbb Z$. Identify its abelianization with $\mathbb Z[z,z^{-1}]$ by sending that basis to $z^i$. This gives $W_j$ the polynomial $jz^{-1}-(j+1)$. In a compatible triangular lift, the image of $t_0^i$ has stable exponent $\nu i$, while the image of $a_0$ is $a^\lambda$. The resulting basis map on kernel abelianizations is $z^i\mapsto\lambda z^{\nu i}$. Inner conjugation acts by $z^k$ where $k$ is the conjugator's stable exponent, and relator inversion multiplies by $-1$. Thus a signed automorphism preserves the unordered absolute coefficient pair. The pairs $\{2,3\}$ and $\{3,4\}$ distinguish the unchanged $W_2$ slots from the common $W_3$ first slot of the controls. Stable length distinguishes $W_2$ from the second slots of $P_3,P_4$ and from the AK braid and power slots, which have lengths four and twelve respectively. [Target words and adapted lengths](E06_ONE_PRODUCT_REPLAY_20261202.md#addendum-the-two-literal-n3-endpoints)

The E31 first slot is $u_1=XXXXXyxxxYxYXYXYxyy$ with exponent vector $(-2,-1)$. Choose its own adapted basis $a=x^2y,\ t=x$. Substituting $y=T^2a$, $Y=A t^2$ gives the reduced word

$$
T^7 a t^3 A t^3 A t A t A t a T^2 a .
$$

At every cyclic change of stable sign there is a nonzero vertex power, so its length is $7+3+3+1+1+1+2=18$. Admissible automorphisms preserve the adapted stable length, because the triangular lift and its inverse each send a stable edge to one stable edge. This excludes the unchanged $u_1$ slot from every indicated target, in particular from the length-twelve power orbit. [Literal CERT E31 ledger](../../../../05_certificates/numerics/e31_ordered_classical_ledger.json)

Between mixed products, the elementary moves in question preserve the two individual signed automorphic orbits, up to slot interchange. Common free-basis changes move through a product by acting on both factors and on their whiskers. If both unchanged input slots and all first-product outputs miss both target orbits, then immediately before a second product neither live slot belongs to either target orbit. The second product leaves one of them in place, so it cannot reach the joint target, even after the allowed final changes. This argument applies to $P_1$ for all three joint endpoints by E06 and the native power result above. It also applies to the literal E31 terminal pair by the unchanged-word checks here and E08's separate first-product replay, including its opposite-sign power comparison. The result concerns these ordinary rank-two moves and stopping points. Later products and smooth realization require separate checks. [E08 first-product replay](E08_PREFIX_AND_SEAMS_REPLAY_20261202.md)

## Pinned inputs

| Input | SHA-256 |
| --- | --- |
| E09 request | 13534d79eda818f9758816e99247936e026689d168012b583d54117b198c7eb7 |
| Lead native power proof | 21eb0bb6d9978667168b2b224ba4ddc0ba0eba2c8771db91ddea1aff820ece07 |
| Lead E31 power proof | 0ddf91afaf318ff95af01ff1598b93f036fa2123c4228aaf3db8864b4a37d167 |
| E06 independent first-product review | c5f26d8c408ed8c61cea4af66770e5d5699c0a09948e1ceae5d69ede4df5a794 |
| E08 independent first-product review | fc3a9fd8647f89e2aba636b4c3a61b5edfa7aeb3458156b4815c4461128e781b |
| CERT E31 ledger | 6423dbf82e12ddd19e338211f95332da531eb030130d07e6f89ae0b2452dd63f |
