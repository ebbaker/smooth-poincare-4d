# NSV-E04 · Independent replay of the held-relator obstruction

29 November 2026 (UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. The request designates GPT-6.2 Sol at ultra effort for this E packet. Actual serving settings were unavailable. Working base `fe5ddadc280501b96af2b4d930a818c9c1528fdf`. Evidence consists of symbolic reconstruction, independent exact matrix products and literal signed word replay. [Issued request](../research-progress/handoffs/REQUEST_E04_WORD_REPLAY_20261129.md) · [Producer arguments](../notes/B05_COLLAPSE_OF_POWER_SEAMS.md) · [AK trace input](../notes/E01_AK_TRACE.md)

Starting from the symmetric native pair, every switch within the conjugate-power family of B05 returns the whole pair to its original signed conjugacy orbit under a common free-basis change. Any finite number of those switches followed by one last block fails to reach either exact target, AK(3) or the checked \(K_3\) seed. Both possible last held classes at each target fail. The exclusion applies to the reversed itineraries as well. It is a rank-two result without stabilization and leaves unrestricted equivalence and smooth recognition open.

## Signed starts and ordered controls

Write capitals for inverses in \(F(x,y)\). The slots of the coordinate-framed E06 diagram give \((\mathtt{XyyxYYY},\mathtt{XyxxYXX})\), with two zero-turn coordinate attachments and outward-first boundary orientation. Under the common \(y\mapsto Y\), the literal pair becomes \((\mathtt{XYYxyyy},\mathtt{XYxxyXX})\). Invert the first word to \(\mathtt{YYYXyyx}\), move its first three letters to the end, and move the first letter of the second word to its end. This gives \(P_1=(\mathtt{XyyxYYY},\mathtt{YxxyXXX})\). Generator interchange sends the first relator exactly to the second. Shehper et al. report the equivalence to AK(3) for the \(n=2\) row with final \(y\), whose second relator \(\mathtt{XXXYxxy}\) rotates to the second word of \(P_1\). Carreras treats that link as a premise in Corollary 5 and gives the separate \(n=3\) equivalence in Theorem 4. [E06 diagram](../../../05_certificates/numerics/e06_handles.json) · [Shehper et al., v2 §3.3](https://arxiv.org/html/2408.15332v2#S3.SS3) · [Carreras, v1 Theorem 4 and Corollary 5](https://arxiv.org/html/2607.23611v1#S4)

I replayed both ledgers in Python 3.10.0 with an independent free reducer that deletes the first adjacent inverse pair until none remain. I used the ordered live pair at each right multiplication and \(w\mapsto awa^{-1}\) for the recorded conjugating letter \(a\). Every freely reduced output equals the literal recorded pair. The \(K_3\) suffix is a positive control on its own ordered seed.

| Ledger | Ordered initial pair | Ordered terminal pair | Conjugations, inversions, products | Based and cyclic total peaks |
| --- | --- | --- | --- | --- |
| E31 native, 66 moves | `(XyyxYYY,YxxyXXX)` | `(XXXXXyxxxYxYXYXYxyy,XXXYxxy)` | 52, 6, 8 | 32, 29 |
| E23 control, 47 moves | `(XyyyxYYYY,XYxxY)` | `(xyxYXY,xxxYYYY)` | 37, 5, 5 | 23, 19 |

Input SHA-256 prefixes are `f898a23925988690` for the handle diagram, `6423dbf82e12ddd1` for the E31 ledger and `a483dc206afe28f09` for the E23 receipt. [E31 ledger](../../../05_certificates/numerics/e31_ordered_classical_ledger.json) · [E23 ordered suffix](../../../05_certificates/numerics/e23_k3_control_receipt.json) · [Earlier E24 replay](../../../05_certificates/reviews/E24_SEED_REPLAY_20261129.md)

## One block and arbitrary common changes of basis

Write \([w]_\pm\) for the union of the conjugacy classes of \(w\) and \(w^{-1}\). A block tracks one held class \([h]_\pm\). Pass to \(Q_h=F/\langle\!\langle h\rangle\!\rangle\). Appending a signed conjugate of the held relator to the partner has identity effect in \(Q_h\). The partner's conjugations and inversions preserve its signed conjugacy class there. A common automorphism sends every relator and every conjugating word to its image. It carries this comparison to the quotient by the transformed held word, so all basis changes can move to the block boundary together. The reverse uses inverse basis changes and operations. A right multiplication by the inverse live relator is realized by temporarily inverting the multiplier.

If the prior held class comes from \(r=\mathtt{XyyxYYY}\) or \(r'=\mathtt{YxxyXXX}\), then at a switch it becomes the partner for the last block. In the exact terminal basis with held word \(h\) and other word \(s\), the necessary condition is that \(s\) and \(\alpha(r_i)\) have the same signed conjugacy class in \(Q_h\) for some \(\alpha\in\operatorname{Aut}(F)\) and \(r_i\in\{r,r'\}\). Zero-length initial or final blocks allow the same check when there is just one nonempty block or the switch is made at the target.

## Reconstruction of the switch

Set \(W_j(U,V)=U^{-1}V^jUV^{-(j+1)}\). Write the held class as \([W_n(x,y)]_\pm\) and the prospective pivot as \([W_m(U,V)]_\pm\). The two relator exponent columns have determinant \(\pm1\) at \(P_1\), and every admitted move preserves its absolute value. Thus a prospective pivot \(U^{-1}V^aUV^{-b}\) must have \(|a-b|=1\). Expressing it in the generator \(V^{-1}\) negates both exponents. Cyclically rotating to start at the third factor takes \((a,b)\) to \((-b,-a)\) and replaces \(U\) by \(U^{-1}\). These operations put the exponents in the form \((m,m+1)\) with \(m\ge0\). When \(m=0\), \(W_0(U,V)=V^{-1}\) literally.

The two exponent columns are \(-e_y\) and \(-\exp(V)\), so write \(\exp(V)=(\delta,\ell)\) with \(\delta=\pm1\). Put \(V_0=x^\delta y^\ell\) and \(U_0=y^\varepsilon V_0^q\). If \(\exp(U)=(a_0,b_0)\), matching exponents requires \(q=\delta a_0\) and \(\varepsilon=b_0-q\ell=\pm1\) by unimodularity of \((U,V)\). The displayed words form a free basis by the Nielsen constructions \(y^\varepsilon=U_0V_0^{-q}\) and \(x^\delta=V_0y^{-\ell}\). Nielsen's rank-two kernel theorem gives simultaneous inner conjugacy between \((U,V)\) and \((U_0,V_0)\). Removing the terminal \(V_0^q\) in \(U_0\) gives a conjugate of the prospective pivot by the identity \(W_m(y^\varepsilon V_0^q,V_0)=V_0^{-q}W_m(y^\varepsilon,V_0)V_0^q\). [Kassel–Reutenauer, §3, pp. 14–15 of arXiv:math/0507219v1](https://arxiv.org/pdf/math/0507219#page=14)

For \(\delta=1\) use the common shear \(x\mapsto xy^{-\ell}\) fixing \(y\). This sends \(V_0\) to \(x\) and conjugates \(W_n(x,y)\) by \(y^\ell\). For \(\delta=-1\) use the common shear \(x\mapsto y^\ell x\) fixing \(y\). This sends \(V_0\) to \(x^{-1}\) and fixes \(W_n(x,y)\) literally. Rotating the inverse relator proves \([W_j(A,B^{-1})]_\pm=[W_j(A,B)]_\pm\). It removes \(\delta\) in the prospective pivot. If \(\varepsilon=-1\), common inversion of \(y\) removes that sign and preserves \([W_n(x,y)]_\pm\) by the same identity. The ordered pair is now \(([W_n(x,y)]_\pm,[W_m(y,x)]_\pm)\). Each transformation is reversible. In the HNN quotient the two shears are inner because \(y^nxy^{-n}=xy\) and \(y^{n+1}xy^{-(n+1)}=yx\).

For \(n=2,3\) the cyclic HNN length of \(W_m(y,x)\) in \(\mathrm{BS}(n,n+1)\) is \(2m+1\) for \(m\ge1\). The pinches \(x^{-1}y^k x\) and \(xy^k x^{-1}\) require \(n\mid k\) and \(n+1\mid k\), respectively. The two turns of \(y^{-1}x^myx^{-(m+1)}\) have residues \(1,-1\), so both survive. Reversing either generator sign retains residues of absolute value one. The primitive case \(m=0\) has the single stable letter \(x^{-1}\), hence length one. Cyclic HNN length equals translation length in the Bass–Serre tree with unit edges and is invariant under conjugation and inversion. [Andrew, Prop. 2.36](https://eprints.soton.ac.uk/457103/1/Naomi_Andrew_thesis_corrected.pdf)

At \(P_1\) the incoming partner has length five. Signed conjugacy in the quotient forces \(2m+1=5\) at the first switch, including when \(m=0\) is offered as a pivot. The full pair is again \(P_1\) up to one common basis change and independent signed conjugacy. The literal generator interchange exchanges the two original word roles. Applying the argument to successive completed switches covers arbitrarily many native blocks and arbitrary intermediate partner words inside them. The last-block comparison can then start directly from a transported native pair.

### A changed held class in a fixed basis

Keep \(r=W_2(x,y)\) held. Conjugate the second slot \(s=W_2(y,x)\) by \(y^2\), to \(\mathtt{yxxyXXXYY}\). Right multiply that slot successively by \(g r^\sigma g^{-1}\) using the following signed data.

| \(g\) | \(\sigma\) | Freely reduced second slot |
| --- | ---: | --- |
| `yyxxxYXYYY` | \(-1\) | `YxyyyxyXXXYY` |
| `yyxxxYYYY` | \(-1\) | `YxyxyyyyXXXYY` |
| `yyxxYYx` | \(+1\) | `YxyxyXyyXXYY` |
| `yyxYYx` | \(+1\) | `YxyxyXYXyyXYY` |
| `x` | \(+1\) | `YxyxyXYXYX` |

These products delete the five occurrences of \(r^{\pm1}\) introduced by substituting \(y^2xy^{-2}=xry\) into \(s\) in the free group. The changed word is \(W_2(y,xy)\), of cyclic length ten versus seven for \(s\), so the signed cyclic classes differ in the original basis. Switching to hold the new word is a conjugate-power switch with index two. The common \(x\mapsto xy^{-1}\) sends it to \(s\) and sends \(r\) to \(yry^{-1}\). The products reverse by appending the conjugates with opposite sign in reverse order.

## Last block to the exact target

For determinant-one matrices \(A,B\) over a commutative ring put \(M=A^{-1}BA\), \(t=\operatorname{tr}B\), and \(k=\operatorname{tr}(ABA^{-1}B^{-1})\). The trace of \(MB^{-1}\) is \(k\) by inversion and conjugation. Cayley–Hamilton gives \(M^2=tM-I\) and \(B^{-3}=(t^2-1)B^{-1}-tI\). Multiplying and tracing gives
\[
\operatorname{tr}(r(A,B))=t+t(t^2-1)(k-2).
\]
Swapping \(x,y\) inverts the commutator, inverting \(x\) sends it to \(x^{-1}[x,y]^{-1}x\), and \(x\mapsto xy\) fixes it. These Nielsen generators give invariance of \(k\) in every free basis. The same formula covers \(r'\) by composing the substitution with the generator interchange. At \(k=3\) the native trace is an exact cube in the coefficient ring. [Kassel–Reutenauer, equation (1.1) and proof of Theorem 1.8](https://arxiv.org/pdf/math/0507219#page=8)

Use \(b=\mathtt{xyxYXY}, c=\mathtt{xxxYYYY}, u=\mathtt{XyyyxYYYY}, v=\mathtt{XYxxY}\). A matrix \((a,b,c,d)\) is listed in row-major order. I multiplied the matrices independently using adjugates for inverses. Each held word evaluates to \(I\).

| Held | Ring | \(A\) | \(B\) | Commutator matrix | Partner matrix and trace |
| --- | --- | --- | --- | --- | --- |
| \(b\) | \(\mathbb Z\) | \((1,1,0,1)\) | \((1,0,-1,1)\) | \((1,1,1,2)\) | \((13,3,4,1)\), \(14\) |
| \(c\) | \(\mathbb F_7\) | \((0,-1,1,-1)\) | \((0,-1,1,0)\) | \((1,1,1,2)\) | \((1,1,2,3)\), \(4\) |
| \(v\) | \(\mathbb F_{17}\) | \((0,-1,1,1)\) | \((2,1,3,2)\) | \((7,12,6,8)\) | \((7,13,12,3)\), \(10\) |
| \(v\) | \(\mathbb Z\) | \((0,1,-1,1)\) | \((0,1,-1,2)\) | \((3,-1,1,0)\) | \((5,-4,-11,9)\), \(14\) |

In the first and fourth rows \(8<14<27\). The cubes in \(\mathbb F_7\) are \(\{0,1,6\}\). For the \(\mathbb F_{17}\) row, \(B\) has trace \(4\) and \(k=15\). Substitution of all seventeen residues into \(t+13t(t^2-1)\) gives \(\{0,1,2,5,6,8,9,11,12,15,16\}\). This contains every native trace under any free-basis substitution and excludes \(10\). For the integral \(v\)-held row there is also the short check \(A^3=-I\) and \(\operatorname{tr}(BA)=0\). With determinant one this gives \((BA)^2=-I=A^3\), equivalent to \(v(A,B)=I\).

In the remaining row \(u=W_3(x,y)\) is held and \(Q_u=\mathrm{BS}(3,4)\). If a native basis image could match \(v\), the determinant condition would hold for that incoming pair because the last block preserves it. Thus the normalization above gives cyclic HNN length five for the incoming native partner. The opposite-sign turns in \(v=x^{-1}y^{-1}x^2y^{-1}\), one across the cyclic boundary, both involve \(y^{-1}\). Neither is a pinch, so \(v\) has cyclic HNN length three.

For each AK row I independently replayed the control from \(\beta(b,cb)\) if \(b\) is held, and \(\beta(bc,c)\) if \(c\) is held, with \(\beta(x)=xy,\ \beta(y)=y\). Apply \(\beta^{-1}\) to both slots, then invert the held word, append it to the partner, and invert the held word again. Each sequence has the literal endpoint \((b,c)\). The partner traces match at \(14\) and \(4\). For the \(\mathbb F_{17}\) row the distinct start \(\beta(x(uv)^{-1}x^{-1},v)=(\mathtt{xyXYXyxyyyyXYYY},\mathtt{YXYxyx})\) reaches \((u,v)\). After undoing \(\beta\), conjugate the partner by \(x^{-1}\), invert it, temporarily invert \(v\), and right multiply the partner by that inverse. Restore \(v\). The pulled-back \(x\)-matrix \(AB^{-1}=(3,15,16,1)\), with the same \(B\), gives held word \(I\) and partner trace \(10\), agreeing with the terminal trace.

## Scope

The signs, common basis convention, stated obstructions and \(K_3\) control replayed. The finite-field computation uses the full polynomial range as an upper bound on the native trace image. The switch induction applies while each newly held class belongs to the conjugate-power family, followed by a last block with a specified target relator. A different intermediate held class or endpoint needs its own comparison. The 47 checked moves certify the \(n=3\) leg. A native join to \(K_3\) is still needed to use that leg for the coordinate-framed specimen.

A checked expanded native path to AK(3), with the admitted five-dimensional handle interpretation and standard AK thickening, would identify the smooth outward-oriented unmarked boundary with \(S^4\). The present replay constrains the specified algebraic path families. The ordered parametrized belts, framing and closing maps, puncture germ and signed boundary, and metric, pole and residue transport each still require a geometric identification. [Native marked intake](../notes/LCP_NATIVE_INTAKE_20261129.md) · [Gabai, v2 Remark 13.5(ii)](https://arxiv.org/pdf/2212.02004v2#page=62)
