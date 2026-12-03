# CERT E38 · Five-boundary equations for four alternating products

2 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen request records an Astra/ultra lead and GPT-6.2 Sol/ultra bounded execution. Actual runtime identifies Codex based on GPT-6. The served variant and effort are unavailable. Input checkout `cf64966eb4d2a835fc98a1dacf6ff0387a61a717` plus the signed-bridge freeze. [Request](../research-progress/handoffs/REQUEST_CERT_E38_FIVE_BOUNDARIES_20261202.md) · [B08 decision](../../08_last_circle_proof/03_smooth_handle_cancellation/02_signed_presentation_bridge/brainstorm/notes/B08_ALTERNATING_FOUR_P4_20261202.md)

**The exact recursion reached its state cap inside the first equation for tag 17.** It evaluated 99,997 descendant states and rejected them all. Three ancestor states remain open, including the initial five-boundary equation. No complete tag was excluded, 255 tags were unstarted, and no target equation witness was found. The independent E39 execution reported the same stopping counts and tag.

## Signed derivation

Use $F(x,y)$, with upper-case letter names for inverses. The exact source pair is E31's `(XXXXXyxxxYxYXYXYxyy,XXXYxxy)`, verified by replay of its 66 based moves. The target is the exact $P_4$ pair `(XyyyxYYYY,XYxxY)`. A tag fixes the alternating order $i,j,i,j$, four multiplier signs $a,b,c,d\in\{+1,-1\}$, and one of eight signed target orders. Use E34's common-basis normalization, which gives one unimodular matrix and all its possible lifts up to simultaneous inner conjugation. Move the aligned source and signed target to update order, writing them $(A,B)$ and $(C,D)$, respectively. Capital variables here denote words, independently of the literal letter convention. [E31 ledger](../numerics/e31_ordered_classical_ledger.json) · [E34 basis normalization](E34_TERMINAL_QUOTIENT_20261202.md#exact-endpoints-and-basis-accounting)

Write $P(U_1,\ldots,U_k)$ for the set of elements of $F$ that are products of independently conjugated elements in the indicated oriented classes. It is closed under common conjugation. Adjacent factors $f,g$ may be replaced by $g,g^{-1}fg$, preserving the based product $fg$ and exchanging the two conjugacy classes. The inverse exchange sends $(u,v)$ to $(uvu^{-1},u)$. Thus the order of the classes is immaterial. To invert a product, invert each factor, reverse the order of the factors, and then use these exchanges to place its classes in the chosen order. This permits an explicit uniform treatment of a negative exponent $a,b,c,d$ without identifying a class with its inverse.

Let $H$ be the word updated first and $K$ the word updated second. Then

$$
H\in P(A,B^a),\qquad K\in P(B,H^b),\qquad
C\in P(H,K^c),\qquad D\in P(K,C^d).
$$

The second relation and the first give $K\in P(B,A^b,B^{ab})$. Rebase $D$ at the $K$ factor in the fourth relation and solve for $K$, giving $K\in P(D,C^{-d})$. In the third relation solve for $H$, giving $H\in P(C,K^{-c})$. The expression for $K$ from the final relation gives $K^{-c}\in P(D^{-c},C^{dc})$, and therefore $H\in P(C,D^{-c},C^{dc})$. For example, $c=+1$ inverts the expression $D C^{-d}$, so the resulting orientations are $D^{-1},C^{d}$ after exchanging the factors. When $c=-1$, they remain $D,C^{-d}$.

Identifying two based products for the same intermediate word, after conjugation if needed, then multiplying by the inverse product on one side gives the following necessary identities. Each row asks whether a product of independent conjugates of the five listed oriented words equals the identity.

| Equation | Oriented boundary list |
| --- | --- |
| $K$ | $(B,A^b,B^{ab},D^{-1},C^d)$ |
| $H$ | $(A,B^a,C^{-1},D^c,C^{-dc})$ |

A failed equation excludes its tag at every whisker length. Two independently accepted equations certify only the two individual planar identities. Realizing the chain requires common oriented intermediate words $(H,K)$ and compatible conjugators in the four live products.

## Exact planar recursion

An identity of independently conjugated boundary loops gives a map of a genus-zero surface with these oriented boundary loops to the rose $S^1\vee S^1$. Cut the standard planar surface along paths from its boundary circles to one basepoint. Map those cuts to the conjugating words and fill the remaining disk using the free reduction of the product. Conversely, cutting a surface map in this way reads a product of conjugates that is freely trivial. Empty boundary words can be capped or introduced again by drilling small disks with constant boundary maps. If a planar solution is presented as a disjoint union, interior connected sums join it to a connected genus-zero solution, preserving the boundary maps. The joining tubes can map to paths between the removed disks' constant values. [E15 planar-map replay](../../08_last_circle_proof/03_smooth_handle_cancellation/02_signed_presentation_bridge/reviews/E15_FOUR_BOUNDARY_REPLAY_20261202.md#genus-zero-equivalence-and-empty-boundaries)

Take preimages of points in the two rose edges away from the vertex, after choosing a piecewise-linear map transverse to those points and keeping the boundary labels fixed. The preimages pairing boundary letters are disjoint arcs with inverse endpoints. One can obtain the same arcs by free cancellations on the cut disk and regluing the copies of the cuts. Closed preimages can be discarded for this pairing. If all arcs joined letters on the same boundary, each component of a collar-and-band neighborhood would contain just one marked boundary. Its other boundaries map into the tree left after removing small intervals about the two chosen points. They can be capped there. The component then gives a disk with the original boundary loop, contrary to that loop being cyclically reduced and nonempty. Thus some arc joins distinct boundary circles. Cutting there merges the two circles. Rotate the first word to end at the chosen position and the second to start at its inverse. Freely and cyclically tightening their concatenation gives the new boundary word. The inverse letters cancel at the cut and the arc maps to a point. A successful merge can be reversed by a pair of pants mapped to the rose, or by replacing a conjugate of the merged word with the two exact rotated factors in a free-word witness.

This proves that, with three or more nonempty circles, the row accepts exactly when at least one enumerated child accepts. Each step decreases the number of boundaries. Zero circles accept, one nonempty circle rejects, and two accept exactly when their cyclic words are mutually inverse. Canonicalizing each oriented cyclic start and sorting boundary words preserves the decision. Testing only the index order $i<j$ is sufficient because exchanging the roles of the two circles gives the same tightened cyclic word. Independent inversion of an individual boundary is never used.

## What the computation completed

There are 256 tagged alignments. Sort by the total freely reduced length of the aligned source pair and then by the E32 order, retaining the lexicographic order of alternating schedules. Inside a row, visit boundary index pairs $i<j$ in order, and the inverse positions in increasing position order on the first and second words. Count each inverse-letter candidate as an attempted gluing, including candidates producing a previously memoized child. Cache base and internal states. Visit $K$ first and stop the tag at its first rejected row. The E38 driver and E39 independent replay use this same traversal.

| Quantity | Actual result |
| --- | ---: |
| Tagged alignments constructed | 256 |
| Tags fully resolved | 0 |
| Partial tag | 17, first equation $K$ |
| Unstarted tags | 255 |
| Candidate attempts at cutoff | 411,851 |
| Distinct memoized states at cutoff | 100,000 |
| Memoized failures | 99,997 |
| Memoized pending states | 3 |
| Maximum expanded word over 256 alignments | 583 symbols |

The frozen limits were 100,000 memoized equation states and 1,000,000 candidate attempts across the tagged traversal, 15,000 expanded symbols per word, and 600 seconds of wall time. The tagged run reached only the state limit. The recorded total time including controls and alignment was 19.126 seconds in Python 3.10.0 on arm64 macOS. The preflight controls used a separate graph, with 16,578 states and 49,643 attempts. See the receipt for the exact unstarted tag order, the three pending states, the unadmitted child, and the literal control witnesses. [Driver](../numerics/e38_five_boundaries.py) · [Receipt](../numerics/e38_five_boundaries_receipt.json)

Tag 17 uses update pattern $0,1,0,1$, signs $(+,+,-,+)$, original target order and inversion mask 1. The lift is `(y,YX)` with inverse `(YX,x)`. The source pair in update order is `(YYYYYYXyyyxyyxxxyXYX,YYYxyyX)`, with total reduced length 27. The target is `(yyyyXYYYx,XYxxY)`. The first $K$ state is `(XXyxy,XYXYYYYYYXyyyxyyxxxy,XYYYxyy,XYYYxyy,XYYYxyyyy)`.

One explicit failed branch from this state follows the first gluing candidate on each of three successive states, at zero-based tuples $(i,j,p,q)=(0,1,0,13),(0,1,0,4),(0,1,0,4)$. Its final two words are `XYYYYYYXyyyXyxyyyxxxyyyyyXYYYYYYY` and `XYYYxyyyy`. Their cyclic lengths are 33 and 9, so this terminal gluing route fails. The other examined branches do not settle the initial equation. At the state cap the next candidate would have inserted `(XXYYYxyxYXyyyxxyyXYxxxyXYXYYY,XXyxy)` as a new base state. That state was not admitted.

The positive controls start at `(x,y)` and perform four genuine alternating updates with nonempty whiskers, once with all positive multipliers and once with all negative ones. Each provides a graph trace and an exact conjugated product for each boundary row, checked against the literal oriented words. In a separate control five copies of the same commutator fail even though their abelian exponent sums cancel. The disconnected pairing `(x,X,y,Y,empty)` accepts and gives a literal product witness.

```sh
python3 -B papers/investigations-2/05_certificates/numerics/e38_five_boundaries.py \
  --output /tmp/e38_five_boundaries_receipt.json
```
