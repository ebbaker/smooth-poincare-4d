# CERT E41 · Independent prescribed-arc replay

3 December 2026 (UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen packet designates a gpt-6.2-astra/ultra lead and gpt-6.2-sol/ultra bounded execution. Codex/GPT-6 identifies the session. Actual serving variant, reviewer effort and tier are unavailable. Exact rank-two free-word computation on checkout cf64966eb4d2a835fc98a1dacf6ff0387a61a717 and the pinned working inputs. [Request](../research-progress/handoffs/REQUEST_CERT_E41_MARKED_ARC_REPLAY_20261202.md) · [Executable](../numerics/e41_marked_arc_replay.py) · [Locked receipt](../numerics/e41_marked_arc_replay_receipt.json)

E41 excludes 146 of the 256 alternating four-product tags. Two $K$ equations pass, for tags 34 and 81, and their $H$ equations fail. The attempt cap interrupts the $K$ equation of tag 23, with 109 tags unstarted. E40 agrees on all 148 roots both implementations decided, including both passing equations. These are exclusions for the tested signed, aligned alternating patterns, with arbitrary relative conjugators. [E40 receipt](../numerics/e40_marked_letter_receipt.json)

## Orientations and reduction

For the four updates in order $i,j,i,j$, fix the aligned source $(A,B)$ and aligned target $(C,D)$ in that slot order and use multiplier signs $a,b,c,d$. Write $[w]$ for an oriented conjugacy class. For products of such sets, adjacent factors commute as sets by $uv=v(v^{-1}uv)$. Inverting a set product reverses factor order and signs. The first two updates give $H\in[A][B^a]$ and $K\in[B][H^b]$, hence $K\in[B][A^b][B^{ab}]$. The last update gives $D\in[K][C^d]$, equivalently $K\in[D][C^{-d}]$. The third gives $C\in[H][K^c]$, so $H\in[C][K^{-c}]\subseteq[C][D^{-c}][C^{dc}]$ using the last update. Multiply the inverse of the second expression for either class to the right of the first. A necessary identity of products of independently conjugated boundary words is then obtained from each row.

| Equation | Oriented boundary words |
| --- | --- |
| $K$ | $B,A^b,B^{ab},D^{-1},C^d$ |
| $H$ | $A,B^a,C^{-1},D^c,C^{-dc}$ |

A product of conjugates equal to $1$ corresponds to a map of an oriented genus-zero surface to the rose. Cutting to a polygon along paths between its boundary circles produces the conjugating words. A freely trivial polygon boundary extends by removing adjacent inverse pairs. This also gives a planar model with arcs joining inverse letters: pair adjacent inverse positions as they cancel in the polygon, then identify the matching whisker positions on opposite cut sides. The noncrossing arcs concatenate to arcs with endpoints at original boundary letters or to closed curves. Each original letter is an endpoint. The two ends of a surviving arc have opposite signs since each cancellation arc and each seam identification reverses the sign, with one more arc than seam along the path. The cancellations can be realized by strips mapping across the corresponding edge midpoint, so each arc itself maps to that midpoint. An empty circle can be capped or restored using a constant disc. Zero remaining boundaries pass, one nontrivial circle fails and two nontrivial circles pass precisely when they give inverse oriented cyclic classes.

After choosing one marked position, its inverse endpoint lies on a different circle or on the same circle.

- If the endpoint is on a different circle, cutting along the arc merges the two. Trace the two parts with their inherited orientations, starting just after the marked letter on the first and at the inverse letter on the second. Their concatenation has the two inverse letters adjacent and tightening gives the merged word. The converse attaches a mapped pair of pants to the merged boundary. Its original two oriented boundary loops have the original classes, and the third has the inverse of the merged class, as follows from the product of the two chosen rotations. Reverse the boundary orientation at the attachment.
- On the same circle write the cyclic path as $sUs^{-1}V$. The two sides of a proper arc with these endpoints separate a planar domain. One can cap the other boundary components and view the arc in a disc to see the separation, then remove those caps to recover their partition. The new boundary on the $U$ side follows the terminal half of $s$, then $U$, then the initial half of $s^{-1}$, and returns along the cut at the midpoint. The two half-letter paths are inverse. The other boundary follows the other complementary arc segment with its original direction and gives $V$ by the same reasoning. Neither piece is inverted. Conversely take solution surfaces for the two sides and adjust their distinguished boundary maps in collars to those exact half-letter paths and a short interval mapping to the midpoint on each. Glue the short intervals with opposite boundary orientation. This produces one connected genus-zero surface: gluing along one interval gives Euler characteristic $\chi_1+\chi_2-1$ and merges the two distinguished boundaries. Their complementary segments reconstruct $sUs^{-1}V$ in the original orientation.

On a cyclically reduced boundary, inverse endpoints are never adjacent in either cyclic direction. Both $U,V$ are therefore nonempty freely reduced words and stay nontrivial after cyclic tightening. Each side needs at least one further boundary; exact exponent balance on the first side is necessary, and it implies balance on the second by the original root balance. Each resulting problem has fewer nonempty circles. Induction proves the recursion with a fixed marked position and all its inverse endpoints, including all separating partitions of the other components. Cyclic rotation and boundary permutation preserve the equation. Independent reversal of a boundary is a different input.

## Controls and literal witnesses

The balanced tuple $(XYxy,Y,y)$ fixes the marked dart at the first $X$ of $XYxy$ and pairs it to the $x$ on that same circle. The two oriented pieces are $Y$ and $y$ in that order. The existing $y$ circle goes to the $Y$ side and the $Y$ circle to the $y$ side, giving two inverse annulus pairs. This tests a successful self-cut carrying a boundary on each side.

For an orientation-sensitive control let $u=xyXY$ and $w=xxyXXY=xuXu$. The tuple $(w,u^{-1},u^{-1})$ passes by $w u^{-1}(x u^{-1}X)=1$. Reverse one $u^{-1}$ and the tuple remains exponent-balanced but fails. In the integer group with multiplication $(p,q,t)(p',q',t')=(p+p',q+q',t+t'+pq')$, assign $x=(1,0,0)$ and $y=(0,1,0)$. The images of $w,u,u^{-1}$ are central with third coordinates $2,1,-1$. The reversed tuple has sum $2$ in that coordinate, so conjugators cannot supply a relation. The marked recursion returns both outcomes. Removing an empty circle from $(1,x,X)$ gives a passing annulus; removing it from $(xyXY,1)$ leaves a failed disc.

The first frozen comparison is tag 17, with signs $(+,+,-,+)$, original target order, first target relator inverted and basis $(y,YX)$. Its $K$ root is the oriented tuple $(XXyxy,XYXYYYYYYXyyyxyyxxxy,XYYYxyy,XYYYxyy,XYYYxyyyy)$ in least cyclic representatives. The run rejects the root after 48 admitted nontrivial states, 273 endpoint attempts and 224 subset attempts. On the first failed recorded merge, the rotations are $X$ and $xyyyyXYYY$. Their concatenation tightens to $Xy$ in the oriented cyclic representative, while the remaining word $XYXYYYYYYXyyyxyyxxxy$ has length 20. That annulus branch fails. The capped run at tag 23 has no root decision.

For tags 34 and 81, three intercircle cuts in each $K$ witness leave the inverse pair $(XYYYxyyyy,XyyyxYYYY)$. A separate literal reducer rechecked the recorded darts, rotations, merges and annulus equality for both witnesses. They prove the two $K$ equations, while each corresponding $H$ equation rejects. A pair of passing rows would still need a common $H,K$ and a replay of the four products.

## Coverage and replay

The script reuses E39's independently checked exponent alignment and E32's basis lift. The search core is separate. It tries the marked position with the fewest inverse occurrences, breaking ties by shorter boundary, ascending oriented cyclic spelling and earliest position. It orders other circles by length, spelling and index, and endpoints by position. For every self endpoint it counts each partition mask once, including the empty and full masks rejected by the disc criterion. Memoization admits only exponent-balanced tuples of at least three nonempty circles. Exact primitive comparisons precede memo admission. Controls and campaign share the global caps, while the receipt gives separate control counts.

| Quantity | E41 |
| --- | ---: |
| Fixed alignments | 256 |
| Excluded / partial / unstarted tags | 146 / 1 / 109 |
| Rejected / accepted / partial equations | 146 / 2 / 1 |
| Nontrivial states reached / resolved | 34,471 / 34,468 |
| Primitive checks | 534,457 |
| Endpoint / subset attempts | 645,689 / 354,311 |
| Largest expanded source word / attempted merge | 583 / 129 |
| Wall time in Python 3.10.0 | 35.766 s |

The raw E41 receipt was locked before comparison with E40. All 147 common started tags had identical slot, sign, target orientation, basis lift and based source and target data. All 149 common visited equations had identical oriented input words and canonical keys. Their 148 common decided roots were 148 distinct keys, with 146 rejections and two acceptances and no disagreement. E40 decides twelve further roots and excludes 158 tags in its own run before a partial $K$ row at tag 73. E41 reaches its partial $K$ row at tag 23. Neither run closes all tags.

~~~sh
python3 -B papers/investigations-2/05_certificates/numerics/e41_marked_arc_replay.py
~~~

For the common-root check, index the E40 receipt's tag rows by its tag and equation fields, and the E41 receipt's rows in the same way. Assert the equality of E40's boundary words and state with E41's oriented input and boundary, respectively, on every visited intersection. Intersect the nonpartial keys and compare E40 pass/fail to E41 accepted/rejected. The receipt time is measured per run.

| Pinned item | SHA-256 |
| --- | --- |
| Frozen E41 request | 202f6530670562c4a46ce20128be9b603cbdc09e667960825aca716f067b975b |
| E39 alignment script | 9fba262b1f3774f0a28c3e886b937f697fac614bea68103508d0e75b2a5b48e2 |
| E32 lift script | cbefa0a32851f7e52bbcba12178f7b75ae14544965e12534502ef4dce7b3ed28 |
| E31 ordered ledger | 6423dbf82e12ddd19e338211f95332da531eb030130d07e6f89ae0b2452dd63f |
| E41 executable | 7dda4cf4b3b57ee409bccf61fc3787ad603c6708435dedc3ec193ad7e56ddf0d |
| E41 locked receipt | 5fcf82c5c91956d2a552adec11f3c848001c181411b32ff3c37717547d555cab |
| E40 compared receipt | 42f1ee18e1234d30ade0c449eed6db2ee9e552fe271ef5cecedca2b962f15e1b |
