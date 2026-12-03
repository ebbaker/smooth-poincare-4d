# SP4-SPB E14 · Independent reverse-product replay

3 December 2026 (UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. This bounded analytical review follows the branch's selected gpt-6.2-astra/ultra lead and gpt-6.2-sol/ultra executor routing. Codex/GPT-6 identifies the session. Actual reviewer variant, effort and tier are unavailable. Review inputs are checkout cf64966eb4d2a835fc98a1dacf6ff0387a61a717 and the working-tree E12 note pinned below. Calculations are symbolic. [E12 note](../notes/E12_REVERSE_CONTROL_20261202.md) · [E12 request](../research-progress/handoffs/REQUEST_SPB_E12_20261202.md)

## Result

From the literal ordered pair $P_4=(\mathtt{XyyyxYYYY},\mathtt{XYxxY})$, no mixed product of independently conjugated signed copies of the two distinct relators is in the signed automorphic orbit of either E31 terminal word $(\mathtt{XXXXXyxxxYxYXYXYxyy},\mathtt{XXXYxxy})$. The sharp adapted lengths for equal and opposite product signs are $4$ and $6$. The E31 second word has adapted length $2$. All four disjoint-axis arrangements that could acquire the first word fail at the turns where traversal sign changes or at their relation to the signed exponent vector. This is an exclusion of one reverse product with arbitrary conjugators. [E31 ledger](../../../../05_certificates/numerics/e31_ordered_classical_ledger.json)

## Stable-letter replay

Let $r,s$ be the two P4 words, let $u,v$ be the two E31 words, and use uppercase for inverses. Simultaneous reversal of both factor signs is achieved up to conjugacy by inverting the product, which also inverts the candidate target. A common conjugation and cyclic interchange reduce the comparison to $w=rgs^\varepsilon g^{-1}$ with $\varepsilon=\pm1$ and arbitrary $g$. The raw exponent vectors are $[r]=(0,-1)$, $[s]=(1,-2)$. Set $a=xy^{-k},\,t=y$, where $k=3$ for $\varepsilon=1$ and $k=1$ for $\varepsilon=-1$. Then $[w]=\varepsilon[a]$. The substitutions $x=at^k$ and $X=t^{-k}A$ give the cyclic periods

$$
r\sim A t^3 a T^4,\qquad s\sim A T a t^k a T,\qquad s^{-1}\sim t A T^k A t a.
$$

Collapse each $a$-line in the Cayley tree of $(a,t)$. The resulting tree has positive edges indexed by $f\in F(x,y)$ from $f\langle a\rangle$ to $ft\langle a\rangle$. The edge lifts determine the intervening vertex exponent $q$ in $t^\sigma a^q t^\tau$. Left translation preserves both edge signs and these exponents, and acts freely and transitively on positive edges. Thus matching two specified edges of the same traversal sign determines the relative translation. The common path extends precisely while the subsequent signs and turns match in both directions. A cyclic period with nonzero turns at sign changes has translation length equal to its stable-letter count.

| Period | Positive run | Negative run | Turn $+\to-$ | Turn $-\to+$ |
| --- | --- | --- | ---: | ---: |
| $r$ | Three with zero turns | Four with zero turns | $1$ | $-1$ |
| $s$ | $k$ with zero turns | Two with turn $-1$ | $1$ | $1$ |
| $s^{-1}$ | Two with turn $1$ | $k$ with zero turns | $-1$ | $-1$ |

For opposing factor directions compare $r$ with $s^{-\varepsilon}$. For equal signs the only compatible mixed turn is $-\to+$. It aligns the final three negative edges of $r$ with the three of $s^{-1}$, followed by one positive edge. It extends no farther on the negative side because $s^{-1}$ has only three negatives and on the positive side because its positive turn $1$ disagrees with $0$. The constant-negative alignments with relative index shifts $-2,-1,0,1,2,3$ have lengths $1,2,3,3,2,1$ before the mixed extension at shift $1$. Constant-positive alignments share at most a single edge before any mixed extension. For opposite signs the only compatible mixed turn is $+\to-$. The sole positive edge of $s$ and its first negative edge align, but the next internal negative turn is $-1$ against $0$. No constant-sign alignment length exceeds one in this comparison. Aligning the first edge of $T^3At$ or $taT$ respectively realizes these maxima.

For same-direction intersections compare $r$ with $s^\varepsilon$. With equal signs the only compatible mixed turn is $+\to-$, with longest shared path $t^3aT$. The constant-positive runs align for lengths $1,2,3,2,1$ before any mixed extension and the negative runs have at most one edge in common with constant sign. With opposite signs the only compatible mixed turn is $-\to+$, giving $TAt$. The then available positive turn $1$ disagrees with $0$ and $s^{-1}$ has only one negative. These tests compare full cyclic periods and include offsets starting inside either run.

For disjoint axes the concatenation of the two factor periods with their shortest connector in the two directions is cyclically geodesic. Its length is the sum of the factor lengths plus twice the connector length. With a common vertex and consistent translations on any common edges, the concatenation of the periods at that vertex is cyclically geodesic and has length equal to the sum. For an opposed segment of $m$ edges shorter than both periods, choose the endpoint at which $r$ goes into the segment and write the oriented words for $r$ and $gs^{-\varepsilon}g^{-1}$ as $L R$ and $L S$ with $L$ the shared path. Use the same lift of the last shared edge to base both tails. Their product in the desired directions is conjugate to $R S^{-1}$. Both tails contain stable letters, and cancellation at either cyclic junction would contradict maximality of the shared path at the corresponding endpoint. Thus the product length is the sum of the period lengths minus $2m$.

For the equal signs align $L=T^3At$ with remainders $R=t^2aT$, $S=atA$. They are read from cyclic representatives of $r,s^{-1}$ and give $R S^{-1}=t^2aTaTA$ of length $7+5-8=4$. For opposite signs align $L=taT$ with $R=T^3At^2$, $S=ATa$ from $r,s$ and get $R S^{-1}=T^3At^2Ata$ of length $7+3-4=6$. This checks attainment as well as both lower bounds.

## Signed basis lifts and the target periods

If the target basis is $(a_0,t_0)$ with target exponent direction $[a_0]$, a compatible lift can be taken as $a_0\mapsto a^\eta,\ t_0\mapsto a^j t^\delta$, with $\eta,\delta=\pm1$, $j\in\mathbb Z$. The first column is $(\eta,0)$ and unimodularity forces the second to be $(j,\delta)$. These substitutions are invertible and have the indicated matrix. The inherited rank-two Nielsen kernel theorem gives inner equivalence to any other lift with that matrix. [Kernel statement and inspected source](E06_ONE_PRODUCT_REPLAY_20261202.md#abelianization-and-the-target-length)

Inside an originally positive run the new turn is $\eta q+j$, and inside an originally negative run it is $\eta q-j$. At either mixed turn the new turn is $\eta q$, since the extra powers from the two incident edges cancel. Signs of edges are multiplied by $\delta$. Inversion reverses and negates both stable-letter signs and turn exponents. Consequently a nonzero mixed turn survives the lift and the cyclic length is preserved. For $v$ use $(a_0,t_0)=(x,y)$ to get $a_0^{-3} t_0^{-1}a_0^2 t_0$ with exponent vector $-[a_0]$ and stable length $2$.

For $u$ take $a_0=x^2y,\ t_0=x$, so $y=T_0^2a_0$ and $Y=A_0t_0^2$. Direct collection gives

$$
u=T_0^7a_0t_0^3A_0t_0^3A_0t_0A_0t_0A_0t_0a_0T_0^2a_0.
$$

The total exponent is $-[a_0]$. Its two stable-letter runs each have length nine. Their internal turns are $(0,0,-1,0,0,-1,-1,-1)$ and $(0,1,0,0,0,0,0,0)$ in positive and negative order. Both mixed turns are $1$. Thus after taking the target sign $\chi\in\{1,-1\}$ and lifting, its exponent vector is $-\eta\chi[a]$ and both mixed turns are $\eta\chi$. This relation is independent of rotation, common conjugation, $j$ and $\delta$.

## Four length-eighteen cases

Length eighteen requires disjoint axes, separated by $d=3$ for equal signs and $d=4$ for opposite signs. Start the factor periods at the nearest vertices on their axes. A cut inside a run leaves both mixed turns inside that period, while the other period supplies at least one more. Such a cut cannot yield the two target sign changes. Both cuts therefore occur at sign changes and each period contributes exactly one mixed turn. Each traversal of the connector and its two adjoining junctions must preserve traversal sign. If the first period begins with sign $\sigma$, the connector has constant sign $-\sigma$ and the second period begins with $-\sigma$.

To track the relative conjugator, write the rotated periods $R a^p,S a^q$ with $R,S$ beginning and ending in stable letters. Rebase at the nearest vertices by the corresponding cyclic prefixes. The bridge word can then be written

$$
g_0=a^\lambda t^{-\sigma}a^{b_1}t^{-\sigma}\cdots a^{b_{d-1}}t^{-\sigma}a^\mu.
$$

The period of the product is $R a^p g_0 S a^q g_0^{-1}$, with the four bridge junction turns $p+\lambda,\mu,q-\mu,-\lambda$. Endpoint lift choices are absorbed in $\lambda,\mu$. At the initial vertex both outgoing axis directions have sign $\sigma$, so the first bridge edge exits the axis. At the far vertex both outgoing directions along the second axis have sign $-\sigma$, so the reversed bridge exits that axis as well. This accounts for arbitrary vertex exponents without imposing a further cancellation constraint.

| Factor signs and $\sigma$ | $R a^p$ | $S a^q$ | Positive and negative run lengths | Mixed turns ordered $+\to-$, $-\to+$ |
| --- | --- | --- | --- | --- |
| Equal, $+$ | $t^3aT^4A$ | $TATat^3a$ | $3+3+3,\ 4+3+2$ | $(1,1)$ |
| Equal, $-$ | $T^4At^3a$ | $t^3aTATa$ | $3+3+3,\ 2+3+4$ | $(1,-1)$ |
| Opposite, $+$ | $t^3aT^4A$ | $TAtatA$ | $2+4+3,\ 4+4+1$ | $(1,-1)$ |
| Opposite, $-$ | $T^4At^3a$ | $tatATA$ | $3+4+2,\ 1+4+4$ | $(-1,-1)$ |

In every row the mixed turns are exactly the internal mixed turns of the two factor periods. For $\sigma=+$ the positive run follows the positive part of $S$, the return bridge and the positive part of $R$. The negative run follows the negative part of $R$, the outward bridge and the negative part of $S$. For $\sigma=-$ the positive run follows the positive part of $R$, outward bridge and positive part of $S$, while the negative run follows the negative part of $S$, return bridge and negative part of $R$. The outward bridge contributes $b_1,\ldots,b_{d-1}$ internally and the return contributes $-b_{d-1},\ldots,-b_1$. Inserting the four junction exponents above reproduces the E12 internal turn table.

The second and third rows fail because a lifted $u^\chi$ has equal mixed turns. In the first and fourth they equal $\varepsilon$, whereas a lifted $u^\chi$ with the required exponent vector $\varepsilon[a]$ has both turns $-\varepsilon$. This excludes all four cases regardless of bridge parameters and of the correspondence between the two target runs and the two product runs. The exclusion uses only the frozen P4 and E31 inputs and one reverse product.

| Input | SHA-256 |
| --- | --- |
| E12 proof | cc1bf7f66a3a10d7b016ed1f51f8c58737e5d555db930ea760457eb61702ecc6 |
| E12 frozen request | a69eb3800af7cff7e455980767088e3ebdfad887702583c92ba0451dad4384cb |
| E31 ordered ledger | 6423dbf82e12ddd19e338211f95332da531eb030130d07e6f89ae0b2452dd63f |
