# SP4-SPB E12 · Reverse one-product comparison at P4

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead gpt-6.2-astra/ultra. This fixed analytical E packet specifies gpt-6.2-sol/ultra. Runtime identifies Codex/GPT-6. The served executor variant, effort and tier are unavailable. Source checkout `cf64966eb4d2a835fc98a1dacf6ff0387a61a717` plus the preceding signed-bridge returns. [Frozen request](../research-progress/handoffs/REQUEST_SPB_E12_20261202.md) · [Signed input](SIGNED_JOINS_20261202.md) · [E31 ledger](../../../../05_certificates/numerics/e31_ordered_classical_ledger.json)

## Claim

In the ordinary rank-two free group, a product of any independently conjugated signed copies of the two distinct relators of $P_4=(\mathtt{XyyyxYYYY},\mathtt{XYxxY})$ cannot acquire either individual word of the ordered E31 terminal pair $(u,v)=(\mathtt{XXXXXyxxxYxYXYXYxyy},\mathtt{XXXYxxy})$ up to conjugation, inversion and any common free-basis automorphism. The two signs have sharp product-length minima $4$ and $6$ in their respective adapted trees, against $2$ for $v$. For $u$, every potential length-$18$ match forces disjoint axes. The two possible cyclic arrangements for each sign fail the signed turn equations. The target words were read from the terminal state of the E31 ledger (SHA-256 `6423dbf82e12ddd19e338211f95332da531eb030130d07e6f89ae0b2452dd63f`). The argument is symbolic and concerns this one reverse product with unrestricted whiskers.

## Signs, cyclic forms and turn rules

Use $X=x^{-1}$, $Y=y^{-1}$. The raw $P_4$ words $r,s$ abelianize to $(0,-1),(1,-2)$. Common conjugation absorbs the first whisker. Cyclic interchange and inversion of the whole product allow $w=rgs^\varepsilon g^{-1}$, with arbitrary $g\in F(x,y)$ and $\varepsilon=1$ or $-1$. Put $a=xy^{-k}$ and $t=y$, with $k=3$ for $\varepsilon=1$ and $k=1$ for $\varepsilon=-1$. Write $A=a^{-1}$ and $T=t^{-1}$. Then $[w]=\varepsilon[a]$. Substituting $x=at^k$ in the raw relators gives $r=t^{-k}At^3at^{k-4}$ and $s=t^{-k}ATat^ka t^{k-1}$ before cyclic rotation. The cyclic words are

\[
r\sim A t^3 a T^4,\qquad s\sim A T a t^k a T,\qquad s^{-1}\sim t A T^k A t a .
\]

Collapse the $a$-lines in the Cayley tree of $(a,t)$ and give each remaining edge length one. A cyclic period has translation length equal to its number of stable letters. The traversal signs of successive stable letters and their intervening vertex exponent $q$ in $t^{\sigma}a^qt^{\tau}$ determine the oriented path after one edge is fixed. Indeed, a specified initial oriented edge has a unique lift to a $t$-edge in the Cayley tree, and every subsequent endpoint and $a$-power determine the next lift. The left action is transitive and free on positively oriented edges, so matching signs and turns develops a common segment under the unique translation aligning the specified edges. The two directions on the collapsed tree are preserved by the group action.

For a target with $[z]=\pm[a_0]$ in an adapted basis $(a_0,t_0)$, every abelianization-compatible automorphism is inner-equivalent to

\[
 a_0\longmapsto a^\eta,\qquad t_0\longmapsto a^j t^\delta,
 \qquad \eta,\delta\in\{1,-1\},\quad j\in\mathbb Z .
\]

These maps realize every compatible integral matrix, and Nielsen's rank-two kernel theorem makes any two lifts of the same matrix differ by an inner automorphism. Substitution sends a turn $q$ to $\eta q+j$ inside an originally positive run, to $\eta q-j$ inside an originally negative run, and to $\eta q$ at either change of stable-letter sign. Stable-letter signs are multiplied by $\delta$. A nonzero turn at a sign change stays nonzero, so the image cyclic path stays reduced and has the same stable length. Inversion reverses and negates the turn sequence and reverses all stable-letter traversal signs. [Kassel–Reutenauer, proof of Proposition 1.12](https://arxiv.org/pdf/math/0507219#page=11)

## Overlaps and the short target

In the table, the two middle columns give the lengths of the uninterrupted sign runs and their internal turns. The final columns are the turns at their mixed-sign junctions. A zero within a run is an uninterrupted power of $t$, and a blank list has no internal turn.

| Oriented period | Positive run | Negative run | $+\to-$ | $-\to+$ |
| --- | --- | --- | ---: | ---: |
| $r$ | $3$ · $(0,0)$ | $4$ · $(0,0,0)$ | $1$ | $-1$ |
| $s$ | $k$ · $k-1$ zeros | $2$ · $(-1)$ | $1$ | $1$ |
| $s^{-1}$ | $2$ · $(1)$ | $k$ · $k-1$ zeros | $-1$ | $-1$ |

For cancellation compare $r$ with the oriented axis of $g s^{-\varepsilon}g^{-1}$. For equal signs the only matching sign change is $-\to+$ and the mixed segments are subpaths of the aligned $T^3At$. The three negative edges agree in the final three places of the negative run of $r$. A fourth negative edge is unavailable in $s^{-1}$, and the positive internal turns $0$ and $1$ disagree. The constant negative overlaps align some positions of the negative runs of lengths $4$ and $3$. If $i$ and $b$ are the positions in $r$ and $s^{-1}$ respectively, the offsets $i-b=-2,-1,0,1,2,3$ give maximal negative lengths $1,2,3,3,2,1$. Only offset $1$ extends through the matching turn. Constant positive overlaps have at most one edge and extend into a negative run only at the indicated mixed alignment. For opposite signs the only matching change is $+\to-$. The mixed segment is $taT$, using the sole positive edge of $s$ and the first edge of its negative run. The $-1$ within the negative run of $s$ bars extension. Every other same-sign alignment has at most one edge. Thus the possible positive opposing intersection lengths are $1,2,3,4$ for equal signs and $1,2$ for opposite signs. In particular each maximum is attained by the displayed alignment.

For intersections where the factors translate in the same direction compare $r$ with $s^\varepsilon$. At equal signs the positive runs both have length three and zero internal turns. Their offsets $-2,-1,0,1,2$ give respective common positive lengths $1,2,3,2,1$, and only offset $0$ extends across the matching $+\to-$ turn to give $t^3aT$. Constant negative matches have at most one edge. At opposite signs the sole compatible change is $-\to+$ with segment $TAt$. Constant sign matches have at most one edge. This describes the periods for all intersections, including all placements within a run and the possible extensions at its ends.

With disjoint axes at distance $d$, the product length is $\ell(r)+\ell(s)+2d$. At vertex-only intersection or with the same translation direction on the shared edges, the lengths add. With opposed translation directions on a segment of $m$ edges they add and then lose $2m$, since here $m$ is strictly less than each period length. The collapsed action has no inversions, including for products. These are the disjoint, same-direction and short opposed cases of the tree product formula. In the opposed case the matched path can also be deleted from the start of both oriented periods for $r$ and the conjugate of $s^{-\varepsilon}$, leaving two nonempty stable-letter tails whose cyclic junctions are reduced by maximality of the overlap. [Conder, Proposition 3.5 and Appendix A with Paulin](https://arxiv.org/pdf/1908.11114#page=7)

| Signs | Factor lengths | Maximum opposing overlap | Minimum product length |
| --- | --- | ---: | ---: |
| Equal | $7,5$ | $4$ | $4$ |
| Opposite | $7,3$ | $2$ | $6$ |

For $v$, take $a_0=x$, $t_0=y$. Then $v=a_0^{-3}t_0^{-1}a_0^2t_0$, of adapted length $2$ and abelianization $-[a_0]$. By the basis-lift rule this cannot be the product class for either sign.

## The eighteen-edge target

For $u$ use $a_0=x^2y$ and $t_0=x$, and put $A_0=a_0^{-1}$, $T_0=t_0^{-1}$. Substitution of $y=T_0^2a_0$ and $Y=A_0t_0^2$ gives the cyclic form

\[
u\sim a_0t_0^3 A_0t_0^3 A_0t_0 A_0t_0 A_0t_0a_0T_0^2a_0T_0^7.
\]

Its abelianization is $-[a_0]$. There are two runs of nine stable letters with internal turn strings

\[
 U=(0,0,-1,0,0,-1,-1,-1),\qquad V=(0,1,0,0,0,0,0,0),
\]

in positive and negative order, and both sign-changing turns are $+1$. For $u^\chi$, where $\chi=\pm1$, a compatible lift sends both sign-changing turns to $\eta\chi$, and its abelianization is $-\eta\chi[a]$. In particular both turns must be the negative of the coefficient of $[a]$.

An eighteen-edge product must have disjoint axes at distance $d=3$ when $\varepsilon=1$ and $d=4$ when $\varepsilon=-1$. Start each cyclic factor period at its nearest vertex to the other axis. The cyclic product traverses one full period of $r$, the bridge, one full period of $s^\varepsilon$, and the reversed bridge. Each full period has both traversal signs, so it contributes at least one sign change within the period. To give the two sign changes of $u$, each period contributes exactly one. The four junctions and both bridge traversals therefore preserve traversal sign. If $r$ starts with sign $\sigma$, it ends with sign $-\sigma$, the bridge has sign $-\sigma$, and $s^\varepsilon$ starts with sign $-\sigma$ and ends with sign $\sigma$. For equal signs each run then has length $3+3+3$ or $4+3+2$. For opposite signs these sums are $3+4+2$ and $4+4+1$.

Here is the resulting based form for all four possibilities. Write the two rotated periods as $R a^\alpha,S a^\beta$, with $R,S$ beginning and ending in stable letters, and the bridge whisker as

\[
g_0=a^\lambda t^{-\sigma}a^{b_1}t^{-\sigma}\cdots a^{b_{d-1}}t^{-\sigma}a^\mu.
\]

The product is conjugate to $R a^\alpha g_0 S a^\beta g_0^{-1}$. The bridge junction turns cyclically are $\alpha+\lambda,\mu,\beta-\mu,-\lambda$. The bridge is directed away from the chosen axis at each endpoint because the first edge outward has the traversal sign opposite to both axis directions outward there. Thus these choices give a disjoint-axis path of distance $d$ for arbitrary displayed vertex exponents. The internal turn strings below start at the first edge after the relevant sign change. In the last column the two entries are ordered $+\to-$, $-\to+$.

| Signs, $\sigma$ | $R a^\alpha$ | $S a^\beta$ | Positive internal turns | Negative internal turns | Mixed turns |
| --- | --- | --- | --- | --- | --- |
| Equal, $+$ | $t^3aT^4 A$ | $TATat^3a$ | $(0,0,1-\mu,-b_2,-b_1,-\lambda,0,0)$ | $(0,0,0,-1+\lambda,b_1,b_2,\mu,-1)$ | $(1,1)$ |
| Equal, $-$ | $T^4At^3 a$ | $t^3aTATa$ | $(0,0,1+\lambda,b_1,b_2,\mu,0,0)$ | $(-1,1-\mu,-b_2,-b_1,-\lambda,0,0,0)$ | $(1,-1)$ |
| Opposite, $+$ | $t^3aT^4 A$ | $TAtatA$ | $(1,-1-\mu,-b_3,-b_2,-b_1,-\lambda,0,0)$ | $(0,0,0,-1+\lambda,b_1,b_2,b_3,\mu)$ | $(1,-1)$ |
| Opposite, $-$ | $T^4At^3 a$ | $tatATA$ | $(0,0,1+\lambda,b_1,b_2,b_3,\mu,1)$ | $(-1-\mu,-b_3,-b_2,-b_1,-\lambda,0,0,0)$ | $(-1,-1)$ |

The rows with different mixed turns fail equality because the target's two mixed turns agree in every compatible lift. In the equal-sign common-turn row the turns equal $+1$ and $[w]=[a]$. In the opposite-sign common-turn row the turns equal $-1$ and $[w]=-[a]$. Both violate the target relation between the mixed turns and its exponent direction. This rules out all bridge parameters without a bound on their sizes.

The internal run equations also detect the incompatible alignment. Both equal-sign rows have positive turns beginning and ending in $00$. Neither $U$ nor its reversal has its first and last two entries all equal, and $V$ and its reversal each have one unequal end pair. These equality tests persist under the affine turn rule. In the opposite-sign row with equal mixed turns, the negative word ends in $000$. Neither reversed target string has a constant final triple, so a match would require $\chi=1$. If the negative string comes from $U$, then $\delta=-1$ and its final triple gives $j=\eta$. The positive string would then come from $V$, whose first two transformed entries are $(-\eta,0)$, against $(0,0)$. If the negative string comes from $V$, then $\delta=1$ and its final triple gives $j=0$. The final entry of the positive string from $U$ gives $-\eta=1$, whereas the signed exponent equality $-\eta[a]=-[a]$ requires $\eta=1$. Thus the internal data and the exponent preclude equality even in this row.

The reverse test excludes only acquisition of either frozen E31 slot in one mixed product from the literal $P_4$ orbit. The existence of a longer chain, the actual intermediate pair of any three-product chain, and the smooth realization question require separate evidence.
