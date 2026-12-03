# CERT E39 · Independent five-boundary replay

2 December 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded E request designates Sol 6.2/ultra. Exact serving variant and effort are unavailable. Frozen checkout `cf64966eb4d2a835fc98a1dacf6ff0387a61a717` and signed-bridge inputs. Rank-two free-group derivation and bounded exact computation. [E39 request](../research-progress/handoffs/REQUEST_CERT_E39_FIVE_BOUNDARY_REPLAY_20261202.md) · [SPB B08](../../08_last_circle_proof/03_smooth_handle_cancellation/02_signed_presentation_bridge/brainstorm/notes/B08_ALTERNATING_FOUR_P4_20261202.md)

The two necessary five-boundary equations and the planar recursion replay. The first actual comparison, tag 17's \(K\) equation, reached the 100,000-state cap after 411,851 matching candidate gluings. The equation and tag remain partial. The other 255 tags were unstarted. Both literal positive controls produced planar witnesses. [Executable](../numerics/e39_five_boundary_replay.py) · [Locked receipt](../numerics/e39_five_boundary_replay_receipt.json)

## Boundary identities

Write \([w]\) for the oriented conjugacy class of \(w\) in \(F(x,y)\). Products of these sets commute since \(uv=v(v^{-1}uv)\), which moves the first factor through the second by conjugation. Also \(([w_1]\cdots[w_r])^{-1}=[w_r^{-1}]\cdots[w_1^{-1}]\), and the factors can then be reordered. These formulas keep the prescribed sign in each independently conjugated factor. When a gauge records an inversion of a live slot, reversing that slot's product reverses the order as well as all factor signs. Commutation of the conjugacy classes moves the resulting factors back into update order. Thus the four multiplier signs in the normalized exponent schedule also apply to the oriented class products, with endpoint signs recording the remaining orientations.

Use \(A,B\) for the two transported source words in order of first update, and \(C,D\) for the signed terminal words in the same slot order. With multiplier signs \(a,b,c,d\), the intermediate words satisfy
\[
 H\in[A][B^a], \qquad K\in[B][H^b],\qquad
 C\in[H][K^c],\qquad D\in[K][C^d].
\]
Substitution into the second inclusion gives \(K\in[B][A^b][B^{ab}]\). The last inclusion gives \(K\in[D][C^{-d}]\), because the \(K\)-factor can be isolated in a conjugate of the equality for \(D\). The third inclusion gives \(H\in[C][K^{-c}]\). Substituting the last inclusion's consequence for \(K^{-c}\) yields \(H\in[C][D^{-c}][C^{dc}]\).

When opposite set products contain the same element, multiplying by the inverse of the second product gives a product of conjugates equal to \(1\). The independent five-boundary equations therefore use these oriented boundary words.

| Equation | Boundaries |
| --- | --- |
| \(K\) | \(B,A^b,B^{ab},D^{-1},C^d\) |
| \(H\) | \(A,B^a,C^{-1},D^c,C^{-dc}\) |

Failure of either equation excludes its entire signed tag, with any whiskers. If both pass, their separate witnesses may refer to different \(H,K\). A complete chain needs shared intermediate words and literal signed products that replay forwards and backwards.

## Complete cut recursion

A product of conjugates of oriented boundary words equals \(1\) if and only if those words occur as the oriented boundaries of a genus-zero surface mapped to the rose with oriented edges \(x,y\). Cutting the surface along arcs to a common basepoint yields the product with their whiskers. Conversely a product equal to \(1\) gives a map on this cut boundary that extends across a disc, producing the required surface. Boundary components that map trivially can be capped or restored with a constant disc removed. If a construction gives separate surfaces, connect them by tubes along a tree, mapping the tubes by paths between the images of the attaching discs. This operation keeps genus zero and preserves the boundary data. The base cases are the sphere with no boundary, the disc with one trivial boundary, and the annulus with inverse oriented conjugacy classes.

Choose a midpoint of each edge so its regular preimage in the surface is a disjoint union of circles and arcs. A relative piecewise-linear perturbation gives this picture with one boundary crossing for each letter of the fixed cyclic words. The arcs pair inverse oriented letters by the orientation of the surface and the coorientation of the target midpoint. Suppose there were no arcs joining distinct nonempty circles. Take thin annular collars of the original nonempty boundaries and thin bands around the midpoint arcs. Each connected component of this neighborhood then contains one original boundary. Its new frontier curves avoid all midpoint preimages, including the disjoint closed ones, by taking their neighborhoods sufficiently thin. The complement of the two midpoints in the rose is a tree. Cap each frontier curve by a disc mapped to that tree. A neighborhood component is planar, so capping it gives a disc mapped to the rose with one original nonempty cyclically reduced boundary. That contradicts the nontriviality of the boundary word. Hence an interboundary arc exists.

Cut along that arc. The cut leaves a planar surface and merges the two original circles. The arc maps to a point, so at the cut the two inverse chosen letters cancel. The resulting boundary word is the product of the oriented rotations with the chosen letter at the end of the first and its inverse at the start of the second, followed by free and cyclic tightening. Conversely a pair of pants mapped by those rotations glues a solution of the merged tuple to a solution of the original tuple. This proves completeness by induction on the number of nonempty components. Taking least oriented rotations and sorting allows memoization without changing the equation.

## Reproducible scope and controls

The executable follows the E32 signed target order and the E34 basis fit, including both compositions of each inverse lift, before reordering into first-update order. It recomputes all 256 exponent fits and verifies that both boundary rows have zero total exponent. The source alignment uses independent write-head free reduction. At a join of two already cyclically reduced factors it strips the two matched letters and tightens the remaining seam before cyclic tightening. The order is aligned total freely reduced source length, then tag index \(8(16i+s)+4u+m\) for first slot \(i\), sign index \(s\), target swap \(u\) and orientation mask \(m\). It loops through increasing boundary-index pairs and increasing oriented letter positions, counts every matching gluing before consulting its resulting state, and caches all base cases. [Shared E34 basis fit](../numerics/e34_terminal_quotient.py) · [Shared Nielsen lift](../numerics/e32_three_product.py)

| Quantity | Recorded |
| --- | ---: |
| Exponent fits constructed | 256 |
| Started / unstarted tags | 1 / 255 |
| Completed / partial literal rows | 0 / 1 |
| Distinct states reached / resolved | 100,000 / 99,997 |
| Matching candidate gluing attempts | 411,851 |
| Maximum expanded source word across all fits | 583 |
| Maximum attempted concatenation before tightening | 39 |
| Wall time, Python 3.10.0 | 11.581 s |

Tag 17 uses slots \(0,1,0,1\), signs \((+,+,-,+)\), no target swap and first target relator inverted. The basis is `(y,YX)` and the aligned source has freely reduced total length 27. The canonical \(K\) equation is `("XXyxy","XYXYYYYYYXyyyxyyxxxy","XYYYxyy","XYYYxyy","XYYYxyyyy")`. Three active states were unresolved at the cutoff. The receipt records all three, the exact unstarted order, and the first definitive local failed join. That join concatenates `YYYYXYYYYYYXyyyXyxyyyxxxyyyX` and `xyyXYYY`, giving canonical `XYYYYYYXyyyXyxyyyxxxyyyyyXYYYYYYY`. The other remaining boundary `XYYYxyyyy` is not its inverse cyclic class, so this branch rejects at the annulus base case.

The literal positive fixture starts at \((x,y)\) and performs four alternating products with multipliers of signs \((+,-,+,-)\). The exact terminal pair is `(xyX,YX)`. Its \(K\) equation uses `X·xy` to get `y`, then `Y·y` to get the empty word, leaving the inverse pair `(Y,y)`. Its \(H\) equation uses the rotation `YX` of `XY` and `x` to get `Y`, then the same empty and inverse-pair steps. The receipt stores all oriented rotations, concatenations and tightened words. The negative control `("xyXYxyXY","x","X")` is balanced in exponent sum. In \((\bigoplus_{\mathbb Z}\mathbb Z)\rtimes\mathbb Z\), send \(x\) to the vector \(e_0\) and \(y\) to the shift by one. The commutator square has vector \(2e_0-2e_1\), whereas the sum of conjugate images of \(x,X\) is \(e_i-e_j\). These cannot add to zero, agreeing with the graph. Empty and mutually inverse boundary controls also pass.

~~~sh
python3 -B papers/investigations-2/05_certificates/numerics/e39_five_boundary_replay.py
~~~

The state cap precedes any literal tag decision. The completed gluing subproblems are evidence for those subproblems and the stated algorithm. No exclusion of a four-product tag or inference about the smooth boundary follows from this run.

## Comparison after locking

The locked receipt SHA-256 is `ce00efd4ca60b3fe8e129934a24e1c30d6a1c75e4d8dfb6ac0f8e200faa57f11`. The later E38 comparison agrees on the first tag, its signs and basis, its canonical boundary tuple, the three active states at the cutoff, exact graph counts and the list of 255 unstarted tags in order. The two implementations use independent gluing reducers and share the frozen rank-two basis lift. All four of E38's positive boundary certificates also reduce to the identity when their recorded conjugators are applied and concatenated with the independent free reducer. [E38 producer receipt read after lock](../numerics/e38_five_boundaries_receipt.json)
