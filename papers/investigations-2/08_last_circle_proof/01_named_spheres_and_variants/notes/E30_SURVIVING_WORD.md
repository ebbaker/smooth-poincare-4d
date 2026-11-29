# NSV-E30 · The integer whisker \(g=y^{17}\)

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen execution recommendation is gpt-6.2-sol/ultra. Actual serving model and effort are unavailable. The working base is \(\mathtt{7d7a0b949290}\) with the second-horizon inputs. The calculation concerns the prescribed unmarked, oriented rank-two presentation comparison on the original minus sphere. [Frozen request](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) · [Reproducible calculation](../numerics/e30_surviving_word.py)

The 809-letter based word has both signed outer paths. Its quotient has a nonmetabelian image in \(\mathrm{SL}_2(\mathbf F_{23})\) with partner traces \(9\) and \(18\). This rules out the middle block with the prescribed switches, including relative changes of basis preserving the signed held class. The same image excludes the whole residue \(j\equiv6\pmod{11}\) in the integer family \(g=y^j,d=1\). The new ledger and image await non-author replay.

## The middle word and the outer products

Capitals denote inverse letters in \(F(x,y)\). The original ordered coordinate-framed pair is \((\mathtt{XyyxYYY},\mathtt{XyxxYXX})\). The recorded common change \(y\mapsto Y\), inversion of the first relator and signed cyclic rotations give \(P_1=(r,s)=(\mathtt{XyyxYYY},\mathtt{YxxyXXX})\). Let \(h=\mathtt{XyyyxYYYY}\) and \(t=\mathtt{yXXyx}\), so the exact suffix starts at \(K_3=(h,t^{-1})\). [Native signed reconstruction](../reviews/E04_WORD_RECONSTRUCTION.md) · [K3 suffix replay](../../../05_certificates/reviews/E24_SEED_REPLAY_20261129.md)

For \({}^q f=qfq^{-1}\), use the ordered lift and its retained factors
\[
 L=r^{-1}h\,{}^{y}(r^{-1})\,{}^yh\,{}^{y^2}(r^{-1}),\qquad
 v=h\,{}^yh,\qquad z=r^{-1}\,{}^{y}(r^{-1})\,{}^{y^2}(r^{-1}).
\]
Free reduction gives \(L=y\). Define \(A(q)=q^{-1}x^2qx^{-2}\), \(T(q)=qx^{-2}qx\), and \(Q(q)=q^{17}T(q)q^{-17}\). The B06 substitution gives \(w=A(v)Q(z)\). Its based spelling is the concatenation of the following lines.

~~~text
yyyyyXYYYxyyyXYYYxxyyyxYYYXyyyxYYYYYXXyyyXYYxyyyyXYYxyyyyXYYxyXYYxyyyyXYYxyy
yyXYYxyXYYxyyyyXYYxyyyyXYYxyXYYxyyyyXYYxyyyyXYYxyXYYxyyyyXYYxyyyyXYYxyXYYxyy
yyXYYxyyyyXYYxyXYYxyyyyXYYxyyyyXYYxyXYYxyyyyXYYxyyyyXYYxyXYYxyyyyXYYxyyyyXYY
xyXYYxyyyyXYYxyyyyXYYxyXYYxyyyyXYYxyyyyXYYxyXYYxyyyyXYYxyyyyXYYxyXYYxyyyyXYY
xyyyyXYYxyXYYxyyyyXYYxyyyyXYYxyXYYxyyyyXYYxyyyyXYYxyXYYxyyyyXYYxyyyyXYYxyXYY
xyyyyXYYxyyyyXYYxyXYYxyyyyXYYxyyyyXYYxYYXXyyyXYYxyyyyXYYxyyyyXYYxYYxyyXyyxYY
YYXyyxYYYYXyyxYXyyxYYYYXyyxYYYYXyyxYXyyxYYYYXyyxYYYYXyyxYXyyxYYYYXyyxYYYYXyy
xYXyyxYYYYXyyxYYYYXyyxYXyyxYYYYXyyxYYYYXyyxYXyyxYYYYXyyxYYYYXyyxYXyyxYYYYXyy
xYYYYXyyxYXyyxYYYYXyyxYYYYXyyxYXyyxYYYYXyyxYYYYXyyxYXyyxYYYYXyyxYYYYXyyxYXyy
xYYYYXyyxYYYYXyyxYXyyxYYYYXyyxYYYYXyyxYXyyxYYYYXyyxYYYYXyyxYXyyxYYYYXyyxYYYY
XyyxYXyyxYYYYXyyxYYYYXyyxYXyyxYYYYXyyxYYYYXyyxYYY
~~~

The exponent row is \((-1,6)\) and cyclic length is \(803\). The SHA-256 of the concatenated letters, without a line break, is \(\mathtt{0cc18a671d32f51c07deff2590c20c8ba687989f0de5c5827710fe4d2dad0804}\). [Common-partner formula](B06_THREE_BLOCK_REDUCTION.md) · [Signed lift and erasure method](E16_Y_WHISKER.md)

For the native normal product use the raw template \(A(L)Q(z)\). Removing its 108 displayed \(r\)-factors in \(Q(z)\) gives \(s\). Removing the six in \(A(L)\) gives \(w\). Reverse the first erasure list and follow the second. The product thus right-multiplies \(s\) by 114 ordered signed conjugates of \(r\) and ends at \(w\). For the target product use \(A(v)Q(L)\). Erasing the 72 displayed \(h\)-factors in \(Q(L)\) gives \(w\), while erasing the four in \(A(v)\) gives \(y^{17}tY^{17}\). Reverse the former erasures and follow the latter. The 76 ordered signed conjugates of \(h\) then take \(w\) to \(y^{17}tY^{17}\). Seventeen conjugations of slot 2 by \(Y\) and inversion of slot 2 give \(K_3\).

Erasing a displayed \(g p^\epsilon g^{-1}\) with current raw suffix \(D\) is right multiplication by \({}^{D^{-1}g}p^{-\epsilon}\). Each erasure list deletes factors left to right in its named region. Reversal reverses the order and inverts each multiplier. Both complete products check by free reduction before expansion. Each expanded multiplication changes the held representative to the exact signed conjugate by inversions and single-letter conjugations, multiplies the partner and restores the held representative. A second evaluator cancels only across boundaries of reduced factors and compares every freely reduced ordered state to the generator's stack reduction. The suffix uses the CERT-E24 interpreter and checks the signed product operands against the original receipt. [Original suffix receipt](../../../05_certificates/numerics/e23_k3_control_receipt.json)

| Based path | Positive and negative normal factors | Conjugations | Inversions | Right multiplications | Total moves | Peak total / single |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| \(P_1\to(r,w)\) | \(54,60\) | 92,040 | 120 | 114 | 92,274 | \(2366/1567\) |
| \((h,w)\to K_3\) | \(40,36\) | 4,089 | 73 | 76 | 4,238 | \(826/809\) |
| \(K_3\to(\mathtt{xyxYXY},\mathtt{xxxYYYY})\) | — | 37 | 5 | 5 | 47 | \(23/14\) |

The largest native and target normal-factor whiskers have lengths 786 and 67. The two outer stream SHA-256 values, in table order, are

~~~text
ab643a55ed77d8ad5267f7fa0f533e5fff21525c5874e65613850864842a8ff3
141742aced18d494ac80559341c747e6a650443d7a9e2e2acb805b8661a61f01
~~~

The stream uses keys in sorted order, no intertoken whitespace and a line feed after each JSON object. Each digest includes that leg's opening ordered pair, signed normal-factor records, all elementary states and ending ordered pair. The script can stream the entire ledger to a new NDJSON file using its optional output path. That run produced 96,755 lines and 110,603,592 bytes without retaining the full sequence of based states. The frozen E23 receipt SHA-256 is \(\mathtt{a483dc206afe28f09fdf89d6070b255b611e3e964022f6bd782db1e0acf44e41}\).

## Separating image and relative basis changes

The deterministic companion search tested \(x=I,-I\), then \(\left(\begin{smallmatrix}0&-1\\1&u\end{smallmatrix}\right)\) in increasing \(u\). For each \(x\) it enumerated all determinant-one \(y\) ordered by entries \(a,b\), then by \(d\) if \(b\ne0\) and by \(c\) otherwise. For \(b\ne0\), solve \(c=(ad-1)/b\). The search filtered first by unequal partner traces, then compared \(z^{17}T(z)z^{-17}\) with \(A(v)^{-1}\). It stopped at the first direct witness, pair 97,745 in the first field \(\mathbf F_{23}\). The literal word was then checked letter by letter, independently of the structured evaluation.

| Word | Image in row-major order modulo \(23\) | Determinant | Trace of image and of its inverse |
| --- | --- | ---: | --- |
| \(x\) | \((0,22,1,6)\) | 1 | |
| \(y\) | \((1,3,13,17)\) | 1 | |
| \(w\) | \((1,0,0,1)\) | 1 | |
| \(r\) | \((10,19,20,22)\) | 1 | \(9,9\) |
| \(h\) | \((6,16,3,12)\) | 1 | \(18,18\) |

The images of \(c=[x,y]\) and \(xcx^{-1}\) belong to the derived subgroup. Their commutator evaluates to \((18,6,9,12)\), proving that the generated image is nonmetabelian. Since the map kills \(w\), it factors through \(F/\langle\!\langle w\rangle\!\rangle\). The traces distinguish \(r\) and \(h\) up to conjugation and inversion there.

The E25 template checked at \(j=17\) has normalized cyclic length 829, with 371 zero gaps and 11 nonzero gaps between letters of the same sign in the repeated generator. Its imbalances for the two sign-flip tests are 3 and 6. The independent E26 proof for every integer \(j\) gives the full signed cyclic-class stabilizer \(\operatorname{Inn}(F_2)\) in \(\operatorname{Aut}(F_2)\), using Nielsen's rank-two identification of the abelianization kernel. A relative basis change through the specified middle block induces an isomorphism on its one-relator quotient. At the end of the block the composite change preserves the held signed class, hence acts by an inner automorphism. The two partner images would have to be signed conjugate in that quotient, contradicting the traces. [E25 templates](E25_FAMILY_STABILIZERS.md) · [E26 independent proof](../reviews/E26_FAMILY_STABILIZER_REPLAY.md) · [Nielsen's rank-two theorem as stated in Kassel–Reutenauer, §3](https://arxiv.org/pdf/math/0507219#page=14)

The same assignment sends \(z,A(v),T(z)\) respectively to \((22,16,22,15)\), \((22,13,10,7)\), \((12,11,8,17)\). Iterating conjugation of \(T(z)\) by \(z\) has first return at 11 and reaches \(A(v)^{-1}\) at index 6. This one image therefore kills \(w_j=A(v)z^jT(z)z^{-j}\) exactly for \(j\equiv6\pmod{11}\), with the same distinct traces at every such integer. The earlier 640 surviving classes modulo \(18{,}810\) excluded \(0\pmod{11}\) and were otherwise independent of the residue modulo 11. Removing \(6\pmod{11}\) excludes 64 of those classes, leaving 576 under the combined comparisons. This calculation covers the two specified switches with \(g=y^j,d=1\). Other intersection lifts, other switches and the smooth type of the native sphere remain open. [Earlier sieve and residue constraints](E22_INTEGER_WHISKERS.md) · [Full signed comparison](../reviews/E26_FAMILY_STABILIZER_REPLAY.md)

The recorded run used Python 3.10.0 on arm64 macOS. The stream is optional and can be regenerated from the script and the named inputs.

~~~sh
python3 -B papers/investigations-2/08_last_circle_proof/01_named_spheres_and_variants/numerics/e30_surviving_word.py
~~~
