# A double cobordism and the four-dimensional Whitney trick

2 December 2026, America/New_York. Brainstorm for Edward B. Baker III on his proposed use of a six-dimensional filling. Prepared with OpenAI Codex assistance, GPT-6 family. The exact serving variant and effort are unavailable. Project input at `116de6f9c81d` is the [smooth handle cancellation overview](../../../investigations-2/08_last_circle_proof/03_smooth_handle_cancellation/research-overview/OVERVIEW.md). All manifolds and maps below are smooth. The construction uses classical results and gives a conditional route to recognition.

## Where the Whitney disk has to live

Let \(W^5\) be a compact oriented cobordism between closed simply connected four-manifolds \(M_0,M_1\). Give the proposal its strongest natural starting point by assuming that both end inclusions are homotopy equivalences, so \(W\) is an \(h\)-cobordism. In a relative handle decomposition with handles of indices two and three, the belt spheres \(A_i\) of the two-handles and the attaching spheres \(B_j\) of the three-handles lie in a common four-dimensional level \(Y\). Handle slides can arrange \(A_i\cdot B_j=\delta_{ij}\). Each extra pair of opposite signs still consists of two actual points in \(Y\). [Schwartz, §2 and Definition 2.3](https://doi.org/10.2140/agt.2020.20.3313)

A Whitney move removes such a pair using a disk whose boundary follows an arc on each sheet. For a clean move the disk must be embedded, its interior must miss the sheets involved and any sheets to be preserved, and the normal framing prescribed by the boundary arcs must extend over it. Simple connectivity of \(Y\) gives a null-homotopy of the boundary loop. A disk spanning it can be made embedded and framed at the cost of introducing intersections with the sheets. Sliding across a disk pierced by another sheet can turn that piercing into two new intersections. This is why removing the disk's self-intersections addresses only part of the problem. [Conant–Schneiderman–Teichner, §1, Figures 1–2, pp. 1419–1420](https://people.mpim-bonn.mpg.de/teichner/Math/ewExternalFiles/gt-2012-16-031p.pdf#page=2)

The dimension count shows what happens on returning to \(Y\). In a thickening \(Y\times I^k\), two pieces of a disk of dimension two generically miss each other for \(k>0\). To project that disk back without hitting a sheet \(A\subset Y\), its interior must miss the entire \(A\times I^k\). The expected intersection dimension is

\[
2+(2+k)-(4+k)=0.
\]

Also, distinct points of the disk at different heights can project to the same point of \(Y\). In a product neighborhood a sufficient test for a single move is that projection embeds the disk with its boundary on the prescribed arcs, its interior disjoint from all relevant sheets, and the required Whitney framing in \(Y\).

There is a concrete example of failure to return a disk with prescribed boundary. Take a generic immersed disk \(u:D^2\to D^4\) bounded by a trefoil in \(S^3\). Choose a smooth height \(h:D^2\to(-1,1)\) vanishing near the boundary and separating the two preimages of each of the finitely many double points. Then \((u,h)\) is a properly embedded disk in \(D^4\times(-1,1)\) with the same boundary knot at height zero. That knot cannot bound a smooth embedded disk in \(D^4\), since its signature has absolute value two and a slice knot has signature zero. This example tests disk descent with fixed boundary. The handle problem additionally prescribes two sheet arcs and their framing. [Murasugi, Theorem 9.2, Corollary 9.2.1 and the trefoil calculation, pp. 416–417](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/murasug2.pdf#page=31)

## The proposed five-dimensional face already exists in a standard six-ball

A cobordism \(W\) with two ends can be a *face* of a six-manifold, with other faces meeting it along those ends. Every \(W\) has the thickening \(W\times[0,1]\). For example, the Dolgachev surface in Donaldson's paper and \(\mathbb{CP}^2\#9\overline{\mathbb{CP}^2}\) are simply connected and smoothly \(h\)-cobordant, and Donaldson distinguishes their diffeomorphism types. Their cobordism has this thickening too. [Donaldson, introduction, pp. 141–142](https://projecteuclid.org/journals/journal-of-differential-geometry/volume-26/issue-1/Irrationality-and-the-h-cobordism-conjecture/10.4310/jdg/1214441179.pdf#page=2)

For a smooth homotopy four-sphere \(\Sigma\), the six-manifold can even be a standard ball.

1. Kervaire gives a compact contractible smooth \(C^5\) with \(\partial C=\Sigma\). Remove an open coordinate five-ball to form \(W=C\setminus\operatorname{int}D^5\), with \(\partial W=\Sigma\sqcup(-S^4)\). Van Kampen gives \(\pi_1W=1\). Excision gives \(H_*(W,S^4;\mathbb Z)=0\), and duality gives \(H_*(W,\Sigma;\mathbb Z)=0\). Both end inclusions are homotopy equivalences by simple connectivity and Whitehead's theorem. [Kervaire, Theorem 3 and its dimension-four proof, p. 70](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/kervsmoo.pdf#page=5)
2. Set \(V=C\times[0,1]\) and round its corners. It is contractible. Its boundary is the double of \(C\) along the connected \(\Sigma\), so van Kampen makes \(\partial V\) simply connected. The smooth disk characterization in dimension six now gives \(V\cong D^6\). Equivalently, deleting a small open six-ball produces a simply connected six-dimensional \(h\)-cobordism to which the product theorem applies. [Milnor, §9, Proposition A, pp. 108–109](https://webhomes.maths.ed.ac.uk/~v1ranick/surgery/hcobord.pdf#page=113)
3. In one copy of \(C\) keep the coordinate \(D^5\) and its complement \(W\) distinguished. Absorbing the collar of \(\Sigma\), the boundary of this standard six-ball decomposes as

   \[
   \partial V=C_0\ \cup_\Sigma\ W\ \cup_{S^4}\ D^5,
   \]

   where \(C_0\) is the other copy of \(C\). Both outer faces are contractible. To identify this decomposition with the two ends and side of a standard cylinder \(D^5\times[0,1]\), a diffeomorphism would have to carry \(W\) to \(S^4\times[0,1]\). Its restriction to the corner would then identify \(\Sigma\) with \(S^4\). The disk characterization allows the image of the distinguished faces to be arbitrary.

There is a symmetry built into this construction. With symmetric rounding, \(t\mapsto 1-t\) induces a smooth involution of \(\partial V\cong S^5\) with fixed set precisely \(\Sigma\times\{1/2\}\). A smooth conjugacy of this involution to equatorial reflection would identify its fixed set with the standard \(S^4\). Proving such a conjugacy would require control of the involution as well as the ambient sphere.

## A condition the second cobordism could supply

One can ask for a smooth height on \(V\) whose restriction \(f:W\to[0,1]\) equals the usual endpoint coordinate on collars, takes values in \((0,1)\) in the interior, and has no critical points on \(W\). Flowing a vector field tangent to \(W\) with \(df(X)=1\) gives \(W\cong S^4\times[0,1]\). An ambient height can have nonzero differential everywhere and still have a critical point on \(W\) wherever its differential annihilates \(TW\). This identifies a geometric condition a six-dimensional construction could actually test. At the level of a single handle pair, the corresponding target is a clean framed Whitney move in \(Y\). For smooth Poincaré it would suffice, for each \(\Sigma\), to find one \(W\) on which all the required pairs can be cancelled. [Milnor, §3, Theorem 3.4, and §5, Theorem 5.4](https://webhomes.maths.ed.ac.uk/~v1ranick/surgery/hcobord.pdf) · [Project handle formulation](../../../investigations-2/08_last_circle_proof/03_smooth_handle_cancellation/research-overview/OVERVIEW.md)
