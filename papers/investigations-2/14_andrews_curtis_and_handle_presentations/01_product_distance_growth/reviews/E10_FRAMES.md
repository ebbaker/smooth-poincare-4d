# SP4-ACG E10 · Replay of exact commutator frames and shifted exit

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. Checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0`. The [E10 request](../research-progress/handoffs/B05_EXIT_E10_E11_E12_20261202.md) has Git blob `24aa53ef98bffe12889b4a4f5085e9ad06b71ecb`. The [E09 input](../notes/E09_FRAMES.md) has blob `488f428c95fd4128885b5a7b6f3b3d82cc6c55e1`, and the [ACP area input](../../manuscript/area.tex) has blob `0a766815179d9ab750d664e9f9de14763e8b6f61`. The request specifies Astra/ultra leadership and Sol/ultra for bounded helpers. This reply inherits the session configuration. Independently served variant, effort and tier are unavailable. The replay shares the fixed free-group marking, commutator orientation and ACP annular-area lemma with E09. I recomputed the word and chain calculations by hand and inspected the relevant passages in the author-hosted primary source.

| E09 claim | E10 verdict and scope |
| --- | --- |
| Six opposite-block rows | Replayed. Three square cuts up to rotation by whole blocks. A hexagon cut is impossible. |
| Image of every exact solution of \([a,b]=W\) | Replayed. All generate the same based subgroup \(K\), using Culler's pairing argument for minimal-genus solutions. |
| Signed conjugacy in the marked subgroup | Replayed. The class of \(xW^k\) meets \(K\) exactly when \(k=0\). |
| Correction after the specified reverse exit | Replayed. Once the exit has produced \(x(D^{-1}WD)^q\), any path to \(xW^k\) with \(H\) held needs at least \(2|k|\) further products for every \(q,k\in\mathbb Z\). |

## Word cuts and marking

Take \(F(x,y)\), \(X=x^{-1}\), \(Y=y^{-1}\), \(D=xy\), \(P=D xD^{-1}=xyxYX\), \(H=PY\), and \(W=[H,y]=[P,y]\), with \([a,b]=aba^{-1}b^{-1}\). Cancelling \(Yy\) in the expansion from \(H\) gives the cyclically reduced spelling `xyxYXyxyXYXY`. Orientable genus-one Wicks forms have two or three consecutive nonempty blocks followed in the same order by their inverses. The halves have length six. An admissible block has length \(1\) to \(5\) and its inverse starts six places later. The first letter of the opposite block determines the last letter of the candidate. Repeating the comparison gives the following results, with starts numbered from zero. [Culler §3, pp. 138–140](https://marc-culler.info/static/home/papers/QuadraticWords.pdf#page=6)

| Start mod 6 | Lengths passing the last-letter test | Matched block and opposite block | Failed comparisons of inverse candidate and opposite block |
| ---: | --- | --- | --- |
| 0 | 5 | `xyxYX`, `xyXYX` | — |
| 1 | 3 | `yxY`, `yXY` | — |
| 2 | 1, 5 | `x`, `X` | `XYxyX`, `XYXYx` |
| 3 | 3, 5 | `YXyxy`, `YXYxy` | `Yxy`, `YXY` |
| 4 | 3 | `Xyx`, `XYx` | — |
| 5 | 1, 3 | `y`, `Y` | `YXY`, `Yxy` |

Direct matching is symmetric under adding six to the start. The successful lengths induce the three successor cycles \((0\,5)\), \((1\,4)\), \((2\,3)\), with a total length of six in each cycle. Thus each half closes after two blocks. Starting at the next block of a square replaces \((a,b)\) by \((b,a^{-1})\), retaining the same letter pairings and generated subgroup after the basepoint transport. Wrapping past the original starting position adds a left factor \(W\) to the prefix transporter, and each transported subgroup contains \(W\).

At start zero the pair is \((P,y)\). At start one the pair \((yxY,Xyx)\) is again \((P,y)\) after conjugating by the prefix \(x\). At start nine the pair is \((D^{-1}YD,x)\) and the prefix is \(s_0=PyDX\). With \(c=PyP^{-1}\), one has \(s_0D^{-1}=c\) and \(s_0xs_0^{-1}=cPc^{-1}\). The transported pair is \((cYc^{-1},cPc^{-1})\). Since \(c\in K=\langle P,y\rangle\), all three based subgroups equal \(K\). In \(F/\langle\!\langle H\rangle\!\rangle\) one has \(P=y\), and the braid relation allows the quotient map \(x\mapsto(12)\), \(y\mapsto(23)\). The image of \(K\) in the braid quotient is \(\langle y\rangle\). This subgroup excludes the image of the literal \(x\) by the permutation test.

## Why the cuts exhaust exact commutator solutions

Here \(W\) is nonidentity and is a single commutator, so its commutator genus is one. Any literal solution gives a based map from the orientable once-punctured torus to the two-petal rose with boundary representing \(W\). Theorem 1.4 in Marc Culler's *Using surfaces to solve equations in free groups*, *Topology* 20 (1981), 133–145, tightens any map of this minimal genus, and §1.6 gives an orientable inverse-letter pairing on the boundary. In the proof of Theorem 3.1 the disk components made of consecutive parallel bands each retain their individual pairings in reverse order on the two boundary arcs. The construction applies to the tight map from the given solution, so it coalesces its pairing to one of the standard forms of §3.2. The square cases above exhaust these coalescings. A square cut realizes precisely the paired letters given by a thickening of the two-loop rose with that ribbon order. Subdivide its two edges by the letters of the blocks and map each subdivided edge to the corresponding letter edge of the target rose. The midpoint fibres then cut the thickening into disks and give the same reverse-order pairing on opposite blocks. Its two spine loops read the two blocks used above. [Theorem 1.4 and §1.6, pp. 134–135](https://marc-culler.info/static/home/papers/QuadraticWords.pdf#page=2) · [Theorem 3.1 and §3.2, pp. 138–140](https://marc-culler.info/static/home/papers/QuadraticWords.pdf#page=6)

Theorem 1.7 identifies tight maps with the same pairing up to homeomorphism of the domain and homotopy. The proof of Theorem 4.1 explicitly translates this into precomposition with a boundary-word-stabilizing automorphism and postcomposition by a target inner automorphism. Its equivalence applies to literal solutions and forces the target conjugator to centralize \(W\). Precomposition preserves the image subgroup. The centralizer is cyclic and has generator \(W\) up to inversion, since the spelling has no proper period. Periods \(1,3,4\) fail at index zero, period \(2\) at index one, and period \(6\) at index two. A proper power of a cyclically reduced word has a proper period dividing its length. Thus the target conjugator belongs to \(\langle W\rangle\subset K\). This accounts for arbitrary based solutions, including pairs whose original written commutator has cancellation. [Theorem 1.7, pp. 135–136](https://marc-culler.info/static/home/papers/QuadraticWords.pdf#page=3) · [Proof of Theorem 4.1, p. 141](https://marc-culler.info/static/home/papers/QuadraticWords.pdf#page=9)

## Signed conjugacy in the subgroup

The labelled graph has outgoing labels \(x,y,Y\) at vertex 0, \(X,y\) at vertex 1, and \(Y,x,X\) at vertex 2, with the tree edges \(0\xrightarrow{x}1\xrightarrow{y}2\). The \(y\)-loop is at 0 and the \(x\)-loop is at 2. The loops off the tree give the based generators \(y\) and \(DxD^{-1}\), and the outgoing labels are distinct at each vertex. Free reduction of a loop removes backtracking and cyclic reduction removes inverse edges at the two ends, giving a circuit with possibly a new base vertex. A cyclic rotation changes the starting vertex on the circuit. Thus a cyclically reduced representative of any conjugacy class meeting \(K\) reads around a circuit of this graph.

For \(k>0\), \(xW^k\) is cyclically reduced. Its \(W\) block begins with \(xy\), readable only from vertex 0, but its preceding \(x\) cannot enter vertex 0. For \(k=-m<0\), the inverse block has spelling `yxyxYXYxyXYX`. In cyclically reducing \(x(W^{-1})^m\), the first three letters \(xyx\) cancel against the final \(XYX\). For every \(m\ge1\) the remainder begins \(yxY\) and ends at a \(y\). A circuit must realize the resulting \(yy\) junction at vertex 0, since that is the only place with two successive \(y\) steps available. From 0 the initial \(yx\) leads to 1, which has no outgoing \(Y\). Reversing a circuit gives its inverse, covering the allowed signs. At \(k=0\), the signed class of \(x\) meets \(K\) through \(P=DxD^{-1}\).

## Reverse recipe and held correction

The entry conjugates \(x\) by \(D\), right-multiplies \(P\) by \(H^{-1}\), then conjugates the partner by \(H^{-1}\) to obtain \(H^{-1}P=y\). The held slot is restored to \(H\). Applying the reverse recipe to \(yW^q\) yields successively \(PW^qH^{-1}\), \(PW^q\), then \(x(D^{-1}WD)^q\). The recipe charges one product in either direction.

For its correction, let \(s=(12)\), \(t=(23)\), and let \(\rho\) send \((x,y)\) to \((s,t)\). The positive \(y\)-edge in \(H\) contributes \(s\), and the two negative steps contribute \(-ts\) and \(-1\), so the \(y\)-chain is \(D_y(H)=s-ts-1\). Project to the three left orbits \(\{1,s\}\), \(\{t,st\}\), \(\{ts,sts\}\), and write \(\eta\) for the last coefficient. The translates of \(D_y(H)\) by \(1,t,ts\) project to \(\eta=-1,1,-1\). These representatives cover every translate after projection. The chains of the original axis and the shifted axis are

\[
 D_y(W)=(1-t)D_y(H)=2s-2ts-1+t,qquad
 D_y(D^{-1}WD)=tsD_y(W)=2t-2st-ts+sts.
\]

Their projected values are respectively \(-2\) and \(0\). Both axes map to the identity, so any signed integer power scales its chain by that exponent. The initial \(x\) contributes no \(y\)-edge and translates the chain by \(s\), which fixes the projection. For \(U_q=x(D^{-1}WD)^q\) and \(V_k=xW^k\) the projected values on \(U_q,V_k,V_k^{-1}\) are \(0,-2k,2k\). Their images, including the inverse, are all \(s\). An endpoint conjugator must therefore map to \(\langle s\rangle\). Its translate fixes the projection, and the additional conjugation chain is a \((1-s)\)-multiple erased by that projection. The held-factor lemma expresses any such path as a product of one signed conjugate of \(H\) per charge after collecting all free product orientations and rebasings. The quotient kills each factor, so their chains add, and each contributes absolute value one. Every allowed endpoint sign then requires at least \(2|k|\) products. [ACP held-factor and chain lemmas](../../manuscript/area.tex)

The replay establishes the exact-carrier result, the subgroup-confined exit obstruction, and the held correction bound for the specified shifted axis. A charged path using auxiliary conjugators outside \(K\) and products in the \(H\) slot can change the marking and falls outside these exit arguments. The general product distance with both slots eligible remains governed by its own endpoint conditions.
