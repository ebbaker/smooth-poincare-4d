# An orientable surface obstruction to six products

2 December 2026, New York. Prepared for Edward B. Baker III with OpenAI Codex assistance, checkout fd274ac32958007de87788c1a8a3aaa609b6adc0. Lead selection gpt-6.2-astra/ultra, bounded checks configured gpt-6.2-sol/ultra. Runtime family GPT-6 Codex; independently served variant, effort and tier unavailable. This is a proof with finite exact integer and free-word checks in the ordered, unstabilized graph.

**Theorem.** Let $F=F(x,y)$, $H=xyxy^{-1}x^{-1}y^{-1}$, $W=[H,y]$. The minimum product count from $(H,x)$ to $(H,xW^4)$ is eight, allowing independent signed conjugations at zero cost and a signed conjugate of the current other slot at every product.

### From a six-step path to a small surface

Give every normalized slot value its own symbol when it changes. For a product $r'=r a s^e a^{-1}$ there is an oriented pair of pants mapping to the rose with boundary $r'-r-e s$ (the signs specify boundary orientations). Every time a symbol is reused, its boundary loops are freely homotopic with the specified orientations. Thus any integral combination of these six pants gives an actual oriented surface: use oriented copies, pair matching opposite cuffs by annuli, and apply the two endpoint conjugations when pairing terminal to initial loops. This construction works for every length of the six whiskers and retains the same intermediate words.

Here is the finite weighting rule. If the row multiplication returns the terminal diagonal $(\alpha,\beta)$, initialize the coefficients of the last pair to $(t,\beta)$. Walking backward over a step targeting $i$ with sign $e$, take as its pants weight the coefficient $w$ of $i$ and add $e w$ to the coefficient of the other slot. The source coefficients are $(\alpha t,1)$, hence the oriented remaining boundary, after identifying the two $H$ ends, is $V-U$. The Euler cost is at most $C(t)=\sum|w|$. One may discard closed components. Each connected component containing a boundary has zero total exponent vector on that boundary. Since $[U]=[V]\ne0$, the single copies of $V,U^{-1}$ belong to the same component. A connected orientable surface with these two boundaries has cost $2g$.

There are 16,384 signed-schedule/mask tests and 260 integral passes. Holding the returning slot, the two-change lemma, a fixed partner and a single contiguous returning-slot block dispose of the orders specified individually in [E01](E01_SIGNED_ROWS_20261202.md). Of the remaining 82, 36 admit integral cost two and 46 admit integral cost four. This includes all alternating orders for both terminal masks and all twelve cases where the rational and integral minima differ. An integer in $\{-1,0,1\}$ suffices in every remaining case. Thus **every remaining six-product realization requires a connected surface of genus at most two with oriented boundary $xW^4,x^{-1}$**. The [weight calculation](E06_PANTS_WEIGHTS_20261202.md) and [independent integral replay](../reviews/E04A_SURFACE_RECURRENCE_20261202.md) include the sign and coefficient checks. The finite obstruction below uses integral surfaces directly.

### A complete inverse-letter test

Represent a list of oriented boundary classes by a sorted multiset of cyclically reduced words modulo oriented cyclic rotation. For nontrivial words let $T(L,D)$ mean that they bound an oriented surface of total negative Euler characteristic at most $D$, possibly disconnected. Give each boundary degree one. The empty list bounds the empty surface. A pair of inverse necklaces may always be removed by supplying an annulus. At budget zero every nontrivial circle must belong to such a pair.

Choose one oriented letter on one boundary. In a transverse map to the rose the midpoint of its generator edge has preimage a compact one-manifold. The interval meeting the chosen letter has its other end on an inverse letter. Cutting along it adds one to the Euler characteristic. If the two letters occur on the same circle, remove them and use the two intervening oriented arcs as new boundary words. Both are nontrivial: the initial circle was cyclically reduced, the arcs are nonempty and each is freely reduced. If they occur on different circles, rotate their words to $aP,a^{-1}Q$. Cutting gives the single word $PQ$. If this is trivial the two original circles are inverse necklaces. Their annulus may be removed at zero cost, capping the trivial new boundary and retaining any other pieces. In every nontrivial child all boundary classes remain nontrivial, so there are no disks and the budget decreases by one. Freely and cyclically reduce for the next call by changing the boundary map through an annulus.

Conversely each accepted child supplies the parent by attaching the inverse band, or an annulus in the inverse-pair case. Boundary homotopies can be extended along collars. These operations prove necessity and sufficiency by decreasing budget or removing two circles. The finite recursion examines every possible mate, so a negative answer at the root covers all choices of the original six free-group conjugators. The one-boundary inverse-letter pairing method is classically due to Culler. The argument here gives the multiple-boundary, disconnected recurrence and its budget conventions directly. [Culler, §1 and Theorem 2.1](https://marc-culler.info/static/home/papers/QuadraticWords.pdf#page=3)

| Actual boundary | Budget 0 | Budget 2 | Budget 4 |
| --- | --- | --- | --- |
| $xW^4,x^{-1}$ | No | No | No |
| Native tag 168, $V,U^{-1}$ | No | No | Yes |

The braid run had exhausted 10,699 memo misses and 12,037 candidate band matches cumulatively at budget four. The native one-copy checks brought the totals to 12,458 and 14,053. The first implementation stopped at its resource guard in the conditional doubled native test without recording which guard fired. The independent implementation recorded its five-million-state limit on that double. Both completed single-copy decisions stand. The [independent reading](../reviews/E04A_SURFACE_RECURRENCE_20261202.md) also gives the four band matches and terminal annulus for a positive native genus-two surface. [Exact implementation](../numerics/e07_surfaces.py) · [Frozen graph](../research-progress/handoffs/REQUEST_CERT_E07_ORIENTED_SURFACES_20261202.md)

### Eight based products and their inverses

Take $T=yH^{-1}y^{-1}$, so $HT=W$. For $j=0,1,2,3$, start at $(H,xW^j)$ and use
$$
 (H,xW^j)\xrightarrow{B,+,1}(H,xW^jH)
 \xrightarrow{B,-,y}(H,xW^{j+1}).
$$
All expressions specify based free words, with free reduction after each product. The returning slot is literally $H$ throughout. Terminal signs are $(+,+)$, both terminal conjugators are $1$, and no terminal operation is needed. In reverse order, for $j=3,2,1,0$ append $yHy^{-1}$ to $xW^{j+1}$, which gives $xW^jH$, then append $H^{-1}$, which gives $xW^j$. This restores both ordered slots literally. The inherited short-path bound excludes lengths below six and parity excludes seven. With the genus-two exclusion this proves the theorem. [Inherited bound](../../reviews/E03_SIX_PRODUCTS_REPLAY_20261202.md)

The [independent full-distance replay](../reviews/E04B_FOURTH_POWER_20261202.md) reconstructed the integral signed weights on all 220 mixed row-passing schedules, used a separate connected-cut implementation to exclude genus at most two, and verified the eight-step ledger both ways.
