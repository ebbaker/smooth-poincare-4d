# NSV-E36 · Independent replay of the \(j=17\) middle block

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen E packet designates GPT-6.2 Sol at ultra effort. Actual serving settings were unavailable. Checkout base 7d7a0b949290. Reviewed the [E30 producer derivation](../notes/E30_SURVIVING_WORD.md) (SHA-256 prefix d840e4691c23c4d8), its [generator](../numerics/e30_surviving_word.py) (f270f0c338079f0e), the [B06 construction](../notes/B06_THREE_BLOCK_REDUCTION.md) (d7b7204213714364), the [E23 receipt](../../../05_certificates/numerics/e23_k3_control_receipt.json) (a483dc206afe28f09), and the [E26 stabilizer replay](E26_FAMILY_STABILIZER_REPLAY.md) (fafc6989771df191). I wrote a separate stack verifier and recomputed both normal products, every based state to the two outer endpoints, every suffix state, and the finite-field orbit. [Frozen E36 request](../research-progress/handoffs/REQUEST_R17_R18_20261129.md)

Both outer paths and the 47-move suffix replay. For the prescribed middle, the \(\mathrm{SL}_2(\mathbf F_{23})\) assignment kills the 809-letter based \(w_{17}\) and gives signed traces \(9\) and \(18\) for \(r\) and \(h\). With the E22 sieve, this witness leaves 576 residue classes modulo 18,810. The later E37 witness and the two earlier complementary assignments cover every integer \(j\). The E43 replay below gives a fixed-basis finite-index extension and a one-letter whisker that escapes these three witnesses.

## Reconstruction of the based words

In uppercase inverse notation, the original ordered pair \((\mathtt{XyyxYYY},\mathtt{XyxxYXX})\) becomes \((\mathtt{XYYxyyy},\mathtt{XYxxyXX})\) under \(y\mapsto Y\). Inverting the first and rotating both gives \(P_1=(r,s)=(\mathtt{XyyxYYY},\mathtt{YxxyXXX})\). Keep \(h=\mathtt{XyyyxYYYY}\), \(t=\mathtt{yXXyx}\), \(K_3=(h,t^{-1})\), and the original ordered basis \(x,y\) at both outer endpoints.

With \({}^qu=quq^{-1}\), let \(L=r^{-1}h\,{}^y(r^{-1})\,{}^yh\,{}^{y^2}(r^{-1})\). Multiplying its five displayed factors reduces to \(y\). The ordered \(h\)-part \(v\) and \(r\)-part \(z\) reduce to \(\mathtt{XyyyxYYYXyyyxYYYYY}\) and \(\mathtt{yyyXYYxyyyyXYYxyyyyXYYxYY}\), respectively. Put \(A(q)=q^{-1}x^2qx^{-2}\), \(T(q)=qx^{-2}qx\), and \(Q(q)=q^{17}T(q)q^{-17}\). Expanding \(A(v)Q(z)\) and cancelling with a stack gives the literal \(w_{17}\), of length 809, cyclic length 803, and exponent row \((-1,6)\). Its SHA-256 is \(\mathtt{0cc18a671d32f51c07deff2590c20c8ba687989f0de5c5827710fe4d2dad0804}\).

For an atom \({}^g p^e\) in a raw product with suffix \(D\), left-to-right erasure right-multiplies by \({}^{D^{-1}g}p^{-e}\). Every previously erased factor lies to its left, so \(D\) can be recomputed directly from the original atom list after that atom. Independently deleting the \(r\)-atoms in the right and left pieces of \(A(L)Q(z)\) leads to \(s\) and \(w_{17}\), with 108 and six erasures respectively. Independently deleting the \(h\)-atoms in the right and left pieces of \(A(v)Q(L)\) leads to \(w_{17}\) and \(y^{17}tY^{17}\), with 72 and four erasures respectively. For each raw product I inverted the first erasure list in reverse order and appended the second. I multiplied the resulting entire ordered list onto each starting partner before expanding it into moves.

For an expanded factor, I checked the transformed held word against the signed conjugate before multiplication and checked restoration immediately afterward. I computed the next based pair from the live pair by cancellation of adjacent inverse letters, and compared each entire state record against the producer stream without importing its generator or its reducer. In the target leg the final 17 single-letter conjugations by \(Y\) give \((h,t)\) and one inversion gives the exact ordered \(K_3\). The regenerated stream agreed byte for byte on all 96,755 records, including factor records and headers, from start to finish.

| Leg | Positive / negative factors | Conjugations | Inversions | Right multiplications | Moves | Peak total / single |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| \(P_1\to(r,w_{17})\) | 54 / 60 | 92,040 | 120 | 114 | 92,274 | 2366 / 1567 |
| \((h,w_{17})\to K_3\) | 40 / 36 | 4,089 | 73 | 76 | 4,238 | 826 / 809 |
| \(K_3\to(\mathtt{xyxYXY},\mathtt{xxxYYYY})\) | — | 37 | 5 | 5 | 47 | 23 / 14 |

The two outer digests are

~~~text
ab643a55ed77d8ad5267f7fa0f533e5fff21525c5874e65613850864842a8ff3
141742aced18d494ac80559341c747e6a650443d7a9e2e2acb805b8661a61f01
~~~

For the suffix, every elementary step kept the generator list fixed and the five recorded right multiplications used the other live relator. The products were at steps 5, 18, 22, 35 and 38 in one-based numbering. In each, for the reverse edge labeled \(R,S,g\), the changed relator immediately before the move was \(\operatorname{red}(RgSg^{-1})\), the other relator was \(\operatorname{red}(gS^{-1}g^{-1})\), and the new changed relator was the exact \(R\). The endpoint normalization used the remaining inversions and conjugations. [Original receipt and ordered states](../../../05_certificates/numerics/e23_k3_control_receipt.json)

## Finite-field certificate and signed stabilizer

Use row-major tuples, ordinary matrix multiplication, and left-to-right word evaluation in \(\mathbf F_{23}\). Assign \(x=(0,22,1,6)\) and \(y=(1,3,13,17)\). Both determinants are one. Evaluating each letter of the based \(w_{17}\) gives the identity. Direct evaluation gives

| Word | Image | Trace of image | Trace of inverse |
| --- | --- | ---: | ---: |
| \(r\) | \((10,19,20,22)\) | 9 | 9 |
| \(h\) | \((6,16,3,12)\) | 18 | 18 |

For \(c=[x,y]\), the commutator of \(c\) and \(xcx^{-1}\) evaluates to \((18,6,9,12)\). The two inputs to that commutator lie in the derived subgroup, so the generated image is nonmetabelian. In \(F/\langle\!\langle w_{17}\rangle\!\rangle\) signed conjugacy would preserve trace in this assignment, which separates the prescribed partners.

For the stabilizer I independently substituted \(x\mapsto ab^6,\ y\mapsto b\) in the literal based \(w_{17}\) and cyclically reduced. The resulting word has length 829 and row \((-1,0)\). I counted cyclic gaps \((s,p,t)\) between \(b\)-letters, where \(p\) is the intervening signed \(a\)-exponent. The numbers of gaps \((+,0,+)\) and \((-,0,-)\) are 187 and 184. There are 11 same-sign gaps with \(p\ne0\). The \((-,1,+)\) and \((+,1,-)\) counts are 58 and 52. The row forces a potential stabilizer to be represented by \(a\mapsto a^\epsilon,\ b\mapsto a^k b^\delta\) up to an inner map, for \(\epsilon,\delta\in\{1,-1\}\) and \(k\in\mathbf Z\). Under this lift the new gap exponent is \(\epsilon p+k(s+t)/2\). Opposite-sign gaps stay nonzero, so the new cyclic word retains all \(b\)-letters. The 371 same-sign zero gaps and 11 other same-sign gaps force strict length growth for \(k\ne0\). A flip of \(b\) alone exchanges the counts 187 and 184. A flip of \(a\) alone preserves them, whereas its required signed target is the inverse word, which exchanges them. Flipping both letters would require the cyclic word to equal its reversal up to rotation, which would exchange the counts 58 and 52. The only outer stabilizer is the identity. The kernel of abelianization for a rank-two free-group automorphism is the inner automorphism group by Nielsen's theorem. [Kassel–Reutenauer, proof of Proposition 1.12 and reference 26](https://arxiv.org/pdf/math/0507219#page=11) · [E26 proof over all \(j\)](E26_FAMILY_STABILIZER_REPLAY.md)

Transporting each based move through the quotient by the held signed relator kills every multiplication by that relator and retains the partner's signed conjugacy class under inversions and conjugations. Relative changes of basis induce isomorphisms between these quotients. Their composite at the two specified \(w_{17}\) endpoints belongs to its signed stabilizer and so acts by conjugation. Thus the separated signed traces also exclude a middle block with such relative basis changes.

## Exact orbit and enlargement of the earlier sieve

The witness maps \(z,A(v),T(z)\) to \(Z=(22,16,22,15)\), \(D=(22,13,10,7)\), \(U=(12,11,8,17)\), respectively. The list below starts at \(U\) and advances by \(M\mapsto ZMZ^{-1}\).

~~~text
(12,11,8,17) (0,22,1,6)  (15,15,17,14) (16,3,0,13)
(11,5,21,18) (6,14,18,0) (7,10,13,22)  (22,7,12,7)
(10,4,7,19)  (13,0,4,16) (9,9,2,20)
~~~

The next iterate returns to \(U\), and all 11 entries are distinct. Exactly the sixth zero-based entry is \(D^{-1}\). The relation \(w_j=A(v)z^jT(z)z^{-j}\) therefore evaluates to the identity precisely at \(j\equiv6\pmod {11}\), including negative \(j\). I also evaluated the literal reduced words at \(j=-5,16,-37\), giving the identity, \((21,9,2,2)\), and \((19,15,5,4)\), respectively. E26 extends the signed-conjugacy exclusion to relative basis changes preserving the held signed class for every certified \(j\).

The E22 complement had one allowed class modulo 18, four modulo 5, ten modulo 11, and sixteen modulo 19. The E30 image deletes one of those ten classes modulo 11. Coprimality gives \(1\cdot4\cdot1\cdot16=64\) newly covered classes and \(1\cdot4\cdot9\cdot16=576\) outside the combined E22 and E30 cover, per period 18,810. Enumeration of that one-period complement puts the nearest nonnegative and negative surviving integers at \(35\) and \(-37\). [Earlier signed sieve](../notes/E22_INTEGER_WHISKERS.md)

## Non-author replay of the complete integer cover

For E37 I used pairs \((a,b)\) allowing a separate evaluation in \(\mathbf F_7[u]/(u^2+1)\). The squares modulo 7 are \(0,1,2,4\), so \(u^2+1\) is irreducible. Multiplication of \((a,b)\) and \((c,d)\) gives \((ac-bd,ad+bc)\) modulo 7. Use \(a+7b\) for encoded entries below. The assignment \(x=(0,6,1,17),\ y=(4,13,46,24)\) has determinant one for both generators and gives \(r=(5,33,23,46)\) and \(h=(29,0,3,12)\). Their signed traces are \(44=2+6u\) and \(41=6+5u\). The commutator of the derived elements used above gives \((21,34,38,35)\), certifying a nonmetabelian image.

Here \(Z=(13,1,26,44)\), \(D=(9,35,32,16)\), and \(U=(40,37,45,41)\). Under conjugation by \(Z\) the complete ordered orbit is
\[
 (40,37,45,41),\quad(38,41,40,36),\quad(16,14,24,9)=D^{-1}.
\]
All three entries are distinct and the next iterate returns to the first. Thus this assignment kills the actual based \(w_j\) precisely at \(j\equiv2\pmod3\). By independent evaluation it kills the literal words at \(-37,-1,2,17,35\), with the \(-5,-2,0\) controls giving nonidentity matrices. I also replayed the two earlier assignments over \(\mathbf F_{17}\) and \(\mathbf F_5\) from their original generator tuples and found exact orbit hits \(0\bmod 3\) and \(1\bmod3\), with distinct signed partner traces \(11,7\) and \(3,4\), respectively. The three assignments cover all \(j\in\mathbf Z\). By E26 this excludes every prescribed \(g=y^j,d=1\) middle block, including relative changes preserving its held signed class. [E22 assignments](../notes/E22_INTEGER_WHISKERS.md) · [E37 full progression](../notes/E37_SURVIVING_PROGRESSION.md) · [E26 all-integer stabilizers](E26_FAMILY_STABILIZER_REPLAY.md)

I also checked the three partial assignments reported during the E37 search. In the first row the traces are \(6,10\) and the orbit includes \(D^{-1}\) at index 7, so it already covers \(-37\). The two \(\mathbf F_{107}\) assignments have period 27. The complete cover above is independent of these partial assignments.

| Field | \(x\) | \(y\) | Period | Index of \(D^{-1}\) | Partner traces |
| --- | --- | --- | ---: | ---: | --- |
| \(\mathbf F_{23}\) | \((0,22,1,5)\) | \((0,2,11,2)\) | 11 | 7 | \(6,10\) |
| \(\mathbf F_{107}\) | \((0,106,1,18)\) | \((0,21,56,7)\) | 27 | 8 | \(32,5\) |
| \(\mathbf F_{107}\) | \((0,106,1,57)\) | \((0,59,29,9)\) | 27 | 17 | \(64,74\) |

## Non-author E43 replay in the fixed basis

For arbitrary \(g\), B06 simplifies to \(w_g=A(v)\,g(x,z)\,T(z)\,g(x,z)^{-1}\). For each of the three witnesses of the complete cover, let \(\psi_i\) evaluate the original \(x,y\) at the displayed \(X_i,Y_i\), and let \(\theta_i\) evaluate the same letters at \(X_i,Z_i=\psi_i(z)\). Thus
\[
\psi_i(w_g d)=D_i\,\theta_i(g)U_i\theta_i(g)^{-1}\,\psi_i(d).
\]
Here \(D_i=\psi_i(A(v))\), \(U_i=\psi_i(T(z))\), and \(d\in N_r\cap N_h\) so the outer comparisons persist. An intersection perturbation uses the original \(Y_i\) in \(\psi_i(d)\), whereas the conjugator uses \(Z_i\) as the image of \(y\).

Let \(N=\bigcap_i\ker(\pi_i\theta_i)\), where \(\pi_i\) projects \(\mathrm{SL}_2\) to \(\mathrm{PSL}_2\), and let \(K=\bigcap_i\ker\psi_i\). These are normal finite-index subgroups of the free group. For every \(g\in N\langle y\rangle\), write \(g=n y^j\). Each \(\theta_i(n)\) is central and cancels out of conjugation, so the \(j\bmod3\) witness kills \(w_g d\) whenever \(d\in K\cap N_r\cap N_h\). This covers a finite-index subgroup of whiskers. The square traces of the partners are \(2,15\) over \(\mathbf F_{17}\), \(4,1\) over \(\mathbf F_5\), and \(24,32\) in the \(\mathbf F_{49}\) encoding above. Square traces separate their projective classes up to inversion and conjugation. Consequently \(K\) can be enlarged to \(\bigcap_i\ker(\pi_i\psi_i)\) when the witnesses are interpreted in \(\mathrm{PSL}_2\). A central \(-I\) in the perturbation may give \(w_g d\) image \(-I\) in \(\mathrm{SL}_2\), which becomes the identity after projection. In particular I directly evaluated \(d=[r,h]^{36}\in N_r\cap N_h\) at the original generator images and obtained \(I,I,-I\) in the three fields in table order. The projective orders of the three images of \([r,h]\) are \(9,3,12\). [E43 producer checker](../numerics/e43_noncyclic_whiskers.py)

Successive powers of \(X_i,Z_i\) reach \(\{\pm I\}\) first at the orders below. In particular \(N\langle y\rangle\) consists of the three distinct cosets \(N,Ny,Ny^2\). With \(d=1\) the smallest successful positive \(k\) for every \(g\in\langle x^k,y\rangle\) is 60 for these witnesses. In fact \(x^{60}\in N\), so \(\langle x^{60},y\rangle\subset N\langle y\rangle\). [E43 producer derivation](../notes/E43_NONCYCLIC_WHISKERS.md)

| Field | Projective order of \(X_i\) | Projective order of \(Z_i\) | Sign of first central power \(X_i,Z_i\) |
| --- | ---: | ---: | --- |
| \(\mathbf F_{17}\) | 4 | 3 | \(-,-\) |
| \(\mathbf F_5\) | 3 | 3 | \(+,-\) |
| \(\mathbf F_{49}\) | 5 | 3 | \(+,-\) |

For \(g=x^k y^j\), compute the ordered \(Z_i\)-orbit \(B_{i,j}=Z_i^jU_iZ_i^{-j}\) first. For each residue of \(k\) modulo the stated order of \(X_i\), conjugate each \(B_{i,j}\) by \(X_i^k\) and compare to \(D_i^{-1}\). Both \(U_i\) and \(D_i^{-1}\) have the same nonzero trace in each field, namely \(11,4,25\), so testing \(-D_i^{-1}\) adds no hits. The independent masks are

| Field | Residues of \(k\) in its projective period | Allowed \(j\bmod3\) |
| --- | --- | --- |
| \(\mathbf F_{17}\) | \(0,1,2,3\bmod4\) | \(\{0\},\varnothing,\varnothing,\{1\}\), respectively |
| \(\mathbf F_5\) | \(0,1,2\bmod3\) | \(\{1\}\) in every row |
| \(\mathbf F_{49}\) | \(0,1,2,3,4\bmod5\) | \(\{2\},\varnothing,\varnothing,\varnothing,\varnothing\), respectively |

The union covers \(j=1\bmod3\) for every \(k\), \(j=0\bmod3\) for \(4\mid k\), and \(j=2\bmod3\) for \(5\mid k\). Hence it covers \(60+15+12=87\) of the 180 pairs modulo \((60,3)\). All three \(j\)-classes are covered exactly when \(20\mid k\). The two candidates less than 60 for subgroup-wide coverage are 20 and 40, but \(g=yx^{20}\) and \(g=yx^{40}\) escape, respectively. In both tests the \(\mathbf F_{17},\mathbf F_{49}\) outputs are \((6,14,16,12)\) and \((25,3,27,3)\). The \(\mathbf F_5\) outputs are \((2,2,0,3)\) and \((3,0,4,2)\), respectively. Checking equality of the conjugated orbit as a set in all three fields gives the simultaneous preservation condition \(k\equiv0\pmod {60}\), where each orbit is also fixed pointwise.

The empty word gives \(w_0\), which the \(\mathbf F_{17}\) witness kills. For the one-letter \(g=x\), the three based \(w_x\) values are \((6,14,16,12)\), \((1,1,3,4)\), and \((29,16,24,35)\). None is central, so \(x\) has shortest possible reduced length among escapes from the three witnesses. The inverse letter \(X\) also escapes. I built the literal B06 words at \(g=x,X,yx^{20},yx^{40}\) by substitution into the original \(s,t\) formulas. They have lengths \(89,93,179,219\), respectively, and their direct letter-by-letter evaluations agree with the structured products. These escapes delimit the scope of the three representations. The middle conjugacy at \(g=x\) itself remains open. The finite-index extension and count are fixed-basis results. The all-relative conclusion applies to the \(w_j\) with their separately proved stabilizers, and smooth recognition of the original minus sphere remains open. [General B06 lifts and perturbations](../notes/B06_THREE_BLOCK_REDUCTION.md) · [Frozen E43 request](../research-progress/handoffs/REQUEST_R17_R18_20261129.md)
