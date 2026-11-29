# NSV-E64 · A common partner with cyclic finite images

29 November 2026 (UTC). Prepared for Edward B. Baker III with OpenAI
Codex assistance. Bounded E packet on base
`7d7a0b949290e23d1aeedcaeab9d703f263d0bf8` and the working B06 and R38
inputs. The frozen prescription specifies GPT-6.2 Sol / ultra. Actual
serving model and effort are unavailable. The result concerns the
prescribed rank-two comparison of the original coordinate-framed minus
sphere with the exact \(K_3\) input. [Frozen E64 request](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) · [Exact checker](../numerics/e64_cyclic_middle.py)

The R39 word admits both signed based outer paths and the exact
\(K_3\) to \(\mathrm{AK}(3)\) suffix. Its full signed stabilizer is
\(\operatorname{Inn}(F_2)\). Every finite image of its middle quotient
is cyclic and identifies the two partners. Their conjugacy in the
actual middle quotient remains open here.

## Literal word and the two outer conjugations

Use the fixed source
\((r,s)=(\mathtt{XyyxYYY},\mathtt{YxxyXXX})\), the target held
relator \(h=\mathtt{XyyyxYYYY}\), and \(t=\mathtt{yXXyx}\), so
\(K_3=(h,t^{-1})\). Capitals denote inverses. For \({}^a b=aba^{-1}\),
set
\[
 f=Xy^{18}xy^{-4},\qquad u=y^6X,\qquad z=f^{-1}uf,\qquad
 V=u^2z^{-1}u^{-1}z .
\]
The reduced based spelling is the concatenation below. [Native signs](../reviews/E04_WORD_RECONSTRUCTION.md) · [B06 outer comparison](B06_THREE_BLOCK_REDUCTION.md)

~~~text
yyyyyyXyyyyyyXyyyyXYYYYYYYYYYYYYYYYYYxxYYYYYYXyyyyyyyyyyyyyyyyyyxYYYY
xYYXYYYYYYYYYYYYYYYYYYxyyyyyyXXyyyyyyyyyyyyyyyyyyxYYYY
~~~

Its based length is 123, cyclic length 115, and exponent row
\((-1,6)\). The literal SHA-256 without a terminating newline is
`b676528089caabdd30bde076418a31b8bb038fa5131a9112896c1b519609bbb5`.

In \(B_i=\langle x,y\mid Xy^i x=y^{i+1}\rangle\) for \(i=2,3\),
the word \(f\) reduces to \(y^b\) with \(b=23,20\) respectively.
Indeed \(18\) is divisible by \(i\), and
\(b=(18/i)(i+1)-4\). In either quotient write
\(P=u^2y^{-b}\). Conjugation by \(P^{-1}\) gives the cyclic form
\[
 x\,y^{b-6}\,x\,y^{-b}\,X\,y^{b+6}\,X\,y^6\,X\,y^{-b}.
\]
In \(B_2\) at \(b=23\) this is already cyclically HNN-reduced.
In \(B_3\) at \(b=20\), the turn \(x y^{-20} X\) pinches to
\(y^{-15}\), producing \(x y^{25} X y^6 X y^{-20}\).

For a cyclic form \(\prod_j e_j y^{g_j}\) with stable symbols
\(e_j\in\{x,X\}\), choose \((p_j,q_j)=(i,i+1)\) for \(e_j=x\)
and \((i+1,i)\) for \(e_j=X\). The identity
\(y^{p_jk_j}e_j=e_j y^{q_jk_j}\) gives the gap formulas
\[
 g'_j=g_j+q_jk_j-p_{j+1}k_{j+1}.
\]
In a based comparison this transforms the word after conjugation by
\(y^{p_0k_0}\), with indices cyclic. The two sets of integral slopes
are as follows. The conjugator uses the prefix taking the target
cyclic form back to its required based partner.

| Quotient | Stable symbols | Starting gaps | Slopes \(k_j\) | Target gaps | Target prefix |
| --- | --- | --- | --- | --- | --- |
| \(B_2\) | `xxXXX` | \((17,-23,29,6,-23)\) | \((-7,-2,-10,3,4)\) | \((0,1,0,0,-1)\) | \(Y\) |
| \(B_3\) | `xXX` | \((25,6,-20)\) | \((-4,2,3)\) | \((1,0,1)\) | \(yXXy\) |

Consequently the following are literal free words specifying the
conjugations in the fixed basis.
\[
 a_s=y^8xy^{-6}xy^{-6},\qquad
 a_t=yX^2y^9xy^{-6}xy^{-6}.
\]
They satisfy \({}^{a_s}V=s\) in \(B_2\) and \({}^{a_t}V=t\) in \(B_3\).
The two outer partners therefore use the same \(V\), without needing
a relative change of free basis.

To compare directly with the B06 parameterization, put \(g=a_s a_t^{-1}\).
Then \({}^{a_s}V\) maps to \(s\) modulo \(N_r\) and to \({}^g t\)
modulo \(N_h\). Thus \(d=w_g^{-1}\,{}^{a_s}V\) belongs to
\(N_r\cap N_h\). Both words in this difference have row \((-1,6)\),
so \(d\in F'\). Conjugating \(V\) to the based native representative
preserves its normal closure.

## Signed normal products and elementary paths

For \(p\in\{r,h\}\), let \(p=A B^{-1}\) with
\(A=Xy^i x\), \(B=y^{i+1}\). A pinch \(Xy^{ik}x\) is freely
\(A^k\). Expand \(A=pB\) when \(k\ge0\), and \(A^{-1}=B^{-1}p^{-1}\)
when \(k<0\), then erase the signed factors of \(p\). This leaves
\(B^k\). A pinch \(xy^{(i+1)k}X\) is \(x B^k X\). Use
\(B=p^{-1}A\) or \(B^{-1}=A^{-1}p\) and erase the signed factors
to leave \(xA^kX=y^{ik}\).

For each elementary pinch in the full current free word, a displayed
factor \(q p^\sigma q^{-1}\) with remaining suffix \(D\) disappears by
right multiplication with \({}^{D^{-1}q}p^{-\sigma}\). Erase left to
right with the current suffix, using the leftmost available Britton
pinch on the reduced free word. The following sequences give
(initial stable sign, \(y\)-exponent) for the two based defects.

| Defect | Pinches in order |
| --- | --- |
| \(s^{-1}a_sVa_s^{-1}\) | \((X,-18),(X,-14),(X,18),(X,-4),(x,-9),(x,6),(X,18),(x,9),(x,12)\) |
| \(V^{-1}a_t^{-1}ta_t\) | \((X,-18),(X,18),(x,20),(X,-18),(X,18),(X,12),(X,9),(X,6)\) |

Each defect freely reduces to the empty word after these replacements.
Reverse each ordered erasure list and invert its multipliers to express
the original defect as a signed normal product. The first product takes
\(s\) to \(a_sVa_s^{-1}\), then conjugation in slot 2 by \(a_s^{-1}\)
gives \(V\). The second takes \(V\) to \(a_t^{-1}ta_t\), then conjugation
by \(a_t\) and inversion in slot 2 give \(t^{-1}\).
The E30 interpreter verifies every freely reduced ordered state
during expansion and replay. The suffix uses the original E23 receipt
and the CERT-E24 interpreter, including the five signed-product operands.
[E30 stream method](E30_SURVIVING_WORD.md) · [E23 suffix receipt](../../../05_certificates/numerics/e23_k3_control_receipt.json) · [CERT-E24 replay](../../../05_certificates/numerics/e24_seed_ledger_replay.py)

| Based path | Positive / negative factors | Conjugations | Inversions | Right products | Moves | Peak total / single | Longest whisker |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| \((r,s)\to(r,V)\) | \(21/27\) | 6,648 | 54 | 48 | 6,750 | \(370/239\) | 117 |
| \((h,V)\to K_3\) | \(21/17\) | 5,832 | 35 | 38 | 5,905 | \(541/281\) | 137 |
| \(K_3\to(\mathtt{xyxYXY},\mathtt{xxxYYYY})\) | — | 37 | 5 | 5 | 47 | \(23/14\) | — |

The outer-stream digests in table order are
`081b438aeadc90238f909e8426e8fdf0f1d63663537122e600a0ba4980f772c1`
and `0aa59f2077ef28357f8a1cd40a6b0665b53d429a574b6b82f1ed60c8edeb4e30`.
The original E23 receipt digest is
`a483dc206afe28f09fdf89d6070b255b611e3e964022f6bd782db1e0acf44e41`.
The complete stream with sorted keys, compact separators, and a line
feed after each object has 12,794 lines and 4,277,455 bytes, with
SHA-256 `05eb8fddf32c04561c3a78e28b6c1bf61f21fc45105a9a6985e2f93734ddfc0d`.
It is reproducible from the checker and existing E23 receipt.

## Full signed stabilizer

Use the normalization \(x\mapsto y^{-1}x^6,\ y\mapsto x\), with inverse
\(x\mapsto y,\ y\mapsto y^6x^{-1}\). The normalized cyclic word \(W\) is
the concatenation below. Its row is \((0,1)\), with \(L_x=104\) and
\(L_y=13\).

~~~text
yyXXyXXXXXXXXXXXXXXXXXXYxxxxxxYXXXXXXyxxxxxxxxxxxxxxxxxxYxxYXX
yXXXXXXXXXXXXXXXXXXYxxxxxxyXXXXXXyxxxxxxxxxxxxxxxxxxYxx
~~~

The possible generator rows are \((\varepsilon,j),(0,\delta)\)
with \(\varepsilon,\delta\in\{\pm1\}\). Use the lift
\(x\mapsto x^\varepsilon y^j,\ y\mapsto y^\delta\) for each pair of
rows by the rank-two Nielsen kernel theorem. For successive \(x\)-letter
signs \(s,t\) and intervening exponent \(m\), the new gap is
\(\delta m+j(s+t)/2\). Opposite-sign gaps stay nonzero. When a gap
disappears it joins equally signed \(x\)-letters. The 104 \(x\)-letters
survive. Opposite-sign gaps contribute 9, while the same-sign
multiplicities for \(sm=0,-1\) are \(92,4\). The exact length is
\[
 113+92|j|+4|j-\delta|\ \ge\ 117+88|j|.
\]
A zero same-sign gap also bounds a length-preserving twist by
\(|j|\le13\), so the checker computes all 108 lifts in this finite window.
[Kassel–Reutenauer, arXiv:math/0507219v1, proof of Proposition 1.12, PDF p. 11](https://arxiv.org/pdf/math/0507219#page=11) · [E13 gap method](E13_FIRST_SURVIVOR.md)

For the untwisted lift \((\varepsilon,\delta)=(-1,1)\) or \((1,-1)\),
the image has four cyclic occurrences of `XY`, whereas the target
\(W^\delta\) has two. For \((-1,-1)\) the image has one cyclic
occurrence of `XYY` and its target has zero. This last comparison
checks the reversal case. Both the probe checks and least-rotation
tests leave only \((1,1,0)\); in the original basis the full signed
stabilizer is exactly \(\operatorname{Inn}(F_2)\).

## Finite images and remaining middle comparison

In any finite image of \(F/\langle\!\langle V\rangle\!\rangle\),
write \(n=\operatorname{ord}(u)=\operatorname{ord}(z)\). The equality
\(z^{-1}uz=u^2\) implies equal orders for \(u,u^2\), so \(n\) is odd.
Iterating \(n\) times yields \(2^n\equiv1\bmod n\). If \(n>1\),
its least prime divisor \(p\) makes the order of \(2\) modulo \(p\)
divide both \(n\) and \(p-1\). Their gcd is one, which would give
\(2\equiv1\bmod p\). Hence \(u=1\) in every finite image. Thus
\(x=y^6\), the image is cyclic and \(r=h=y^{-1}\). By applying the
same reasoning to finite projective targets themselves, the conclusion
also holds there. The proof depends on \(z\) being conjugate to \(u\)
and so survives the change from the earlier R38 conjugating word.
[Independent finite-image control](../reviews/E63_CYCLIC_IMAGE_CONTROL.md)

The two outer paths certify only the exterior signed comparisons.
For the fixed prescribed middle block one still needs an equality
of signed conjugacy classes of \(r,h\) in the actual group
\(F/\langle\!\langle V\rangle\!\rangle\). The inner stabilizer means
the same test is necessary if relative middle basis changes return
to this held signed class. The finite images identify these partners.
The actual middle block and smooth recognition remain open.

~~~sh
python3 -B papers/investigations-2/08_last_circle_proof/01_named_spheres_and_variants/numerics/e64_cyclic_middle.py
python3 -B papers/investigations-2/08_last_circle_proof/01_named_spheres_and_variants/numerics/e64_cyclic_middle.py --ledger /tmp/sp4-nsv-e64-ledgers.ndjson
~~~
