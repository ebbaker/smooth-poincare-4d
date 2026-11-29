# NSV-E70 · The \(u^3z^{-2}\) common partner

29 November 2026 (UTC). Prepared for Edward B. Baker III with OpenAI Codex
assistance. Bounded E packet on base
`7d7a0b949290e23d1aeedcaeab9d703f263d0bf8` and the working B06 and E64
inputs. The dispatch recommends GPT-6.2 Sol / ultra. Actual serving
settings are unavailable. The comparison uses the fixed rank-two
presentation of the original coordinate-framed minus sphere and the
exact \(K_3\) entry. [Frozen E70 request](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) · [Exact checker](../numerics/e70_exceptional_partner.py)

Both prescribed signed based outer paths and the exact suffix replay.
The full signed stabilizer of the 89-letter held word is
\(\operatorname{Inn}(F_2)\), and an \(\mathrm{SL}_2(\mathbf F_{19})\)
assignment kills the held word and separates its middle partners.
Thus the specified middle fails even with relative basis changes
returning to this signed held class.

## Literal word and the two outer comparisons

Write \(X=x^{-1}\), \(Y=y^{-1}\), and use
\[
 (r,s)=(\mathtt{XyyxYYY},\mathtt{YxxyXXX}),\qquad
 (h,t)=(\mathtt{XyyyxYYYY},\mathtt{yXXyx}),\qquad
 K_3=(h,t^{-1}).
\]
The fixed R41 words are \(u=y^6X\), \(f=Xy^{24}xy\),
\(z=f^{-1}uf\) and \(W'=u^3z^{-2}\). The literal reduced based \(W'\)
is the concatenation below. [Native sign reconstruction](../reviews/E04_WORD_RECONSTRUCTION.md) · [B06 fixed basis](B06_THREE_BLOCK_REDUCTION.md)

~~~text
yyyyyyXyyyyyyXyyyyyyXYXYYYYYYYYYYYYYYYYYYYYYYYYxxYYYYYYxYYYYYYX
yyyyyyyyyyyyyyyyyyyyyyyyxy
~~~

The based and cyclic lengths are both 89 and the exponent row is
\((-1,6)\). The SHA-256 of this spelling without a line break is
`3be26fc61514d613ac192ebc0090c23bed9370616a80ca6890280d4eeaf08c45`.

In \(B_i=\langle x,y\mid Xy^i x=y^{i+1}\rangle\), for \(i=2,3\),
the conjugator \(f\) reduces to \(y^b\) with \(b=37,33\),
respectively. This follows from
\(b=(24/i)(i+1)+1\). Thus the based projected product is
\(u^3 y^{-b}x y^{-6}x y^{b-6}\). In \(B_2\), rotate by conjugating
this word by \((u^3y^{-37})^{-1}\) to obtain
\(x y^{-6}x y^{37}X y^6X y^6X y^{-37}\).
In \(B_3\), first pinch \(Xy^{-33}x\) to \(y^{-44}\).
The based word becomes \(y^6 X y^6 X y^{-44} x y^{27}\),
and conjugation by \(y^{-6}\) gives \(X y^6 X y^{-44}x y^{33}\).

In cyclic form \(\prod_j e_j y^{g_j}\), use \((p_j,q_j)=(i,i+1)\)
for \(e_j=x\) and \((i+1,i)\) for \(e_j=X\). The identity
\(y^{p_jk_j}e_j=e_j y^{q_jk_j}\) gives gaps
\(g'_j=g_j+q_jk_j-p_{j+1}k_{j+1}\) after conjugation by
\(y^{p_0k_0}\). Indices are cyclic. Then conjugate by the target
prefix in the table to restore the based partner.
[E64 edge-slide method](E64_CYCLIC_MIDDLE_LEDGERS.md)

| Quotient | Stable sequence | Initial gaps | \(k_j\) | Target gaps | Target prefix |
| --- | --- | --- | --- | --- | --- |
| \(B_2\) | `xxXXX` | \((-6,37,6,6,-37)\) | \((-32,-51,-39,-24,-14)\) | \((0,1,0,0,-1)\) | \(Y\) |
| \(B_3\) | `XXx` | \((6,-44,33)\) | \((-22,-15,-30)\) | \((0,1,1)\) | \(y\) |

The resulting literal words \(a_s=y^{-28}(xy^{-6})^3\) and
\(a_t=y^{-93}\) satisfy \(a_s W'a_s^{-1}=s\) in \(B_2\) and
\(a_t W'a_t^{-1}=t\) in \(B_3\). The same held word therefore meets
both comparisons in the fixed basis. In B06 notation set
\(g=a_s a_t^{-1}\). The defect \(w_g^{-1}a_sW'a_s^{-1}\) lies in
\(N_r\cap N_h\) by these two comparisons and has zero exponent row.

## Signed products and exact based paths

Use the E64 pinch template with \(A=Xy^i x\), \(B=y^{i+1}\) and
held \(p=AB^{-1}\). For \(Xy^{ik}x=A^k\), expand \(A=pB\)
or \(A^{-1}=B^{-1}p^{-1}\). For \(xy^{(i+1)k}X=xB^kX\),
expand \(B=p^{-1}A\) or \(B^{-1}=A^{-1}p\). In each expansion
erase signed \(p\)-factors from left to right. For current suffix \(D\),
erasing \(q p^\sigma q^{-1}\) right-multiplies by
\({}^{D^{-1}q}p^{-\sigma}\), where \({}^a b=aba^{-1}\).
Use the leftmost available Britton pinch on the reduced based word
at each step. The sequences below give the initial stable letter
and the intervening \(y\)-exponent.

| Based defect | Pinches in order |
| --- | --- |
| \(s^{-1} a_s W'a_s^{-1}\) | \((X,-24),(X,-64),(X,-102),(X,24),(x,-117),(x,-72),(x,-42)\) |
| \((W')^{-1}a_t^{-1}ta_t\) | \((X,-24),(X,24),(X,33),(x,88),(x,60),(X,90)\) |

Each defect freely reduces to the identity after these replacements.
Reverse the erasures and invert their multipliers to obtain the
signed additions. The first product takes \(s\) to \(a_s W'a_s^{-1}\),
then conjugation of slot 2 by \(a_s^{-1}\) gives \(W'\). The second
takes \(W'\) to \(a_t^{-1}ta_t\), then conjugation of slot 2 by \(a_t\)
and inversion give \(t^{-1}=\mathtt{XYxxY}\).
The E30 stream expands and replays every reduced based state.
The suffix interpreter checks all five operand products and every
based state from the original E23 receipt. [E30 stream](E30_SURVIVING_WORD.md) · [E23 suffix](../../../05_certificates/numerics/e23_k3_control_receipt.json) · [CERT-E24 interpreter](../../../05_certificates/numerics/e24_seed_ledger_replay.py)

| Based path | Positive / negative factors | Conjugations | Inversions | Right products | Moves | Peak total / single | Longest whisker |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| \((r,s)\to(r,W')\) | \(89/95\) | 38,107 | 190 | 184 | 38,481 | \(563/373\) | 184 |
| \((h,W')\to K_3\) | \(49/45\) | 31,169 | 91 | 94 | 31,354 | \(891/535\) | 264 |
| \(K_3\to(\mathtt{xyxYXY},\mathtt{xxxYYYY})\) | — | 37 | 5 | 5 | 47 | \(23/14\) | — |

The outer-stream digests in order are
`f17f5d5b388e0a6eecdf223c72cc0caecc3a38cec222a77c60227747699971e1`
and `64180f7a00f06812ff00b1d7c76f636844948defa5053aef441c5cf5c2739bb1`.
The original suffix receipt digest is
`a483dc206afe28f09fdf89d6070b255b611e3e964022f6bd782db1e0acf44e41`.
The complete stream uses sorted JSON keys, compact separators
and one line feed per object. It has 70,166 lines and 32,819,086 bytes,
with SHA-256 `4bee03ea38aa91c9d6680af4c652540c243eff312d0c6edbbd34a5b8bdfc101d`.

## Full signed stabilizer

Normalize by \(x\mapsto y^{-1}x^6,\ y\mapsto x\), whose inverse is
\(x\mapsto y,\ y\mapsto y^6x^{-1}\). The normalized cyclic word \(W\)
has row \((0,1)\), \(L_x=74\), \(L_y=9\), and spelling

~~~text
yyyXXXXXXXyXXXXXXXXXXXXXXXXXXXXXXXXYxxxxxxYYXXXXXXyxxxxxxxxxxxxxxxxxxxxxxxxYxxxxxxx
~~~

The possible generator rows are \((\varepsilon,j),(0,\delta)\),
where \(\varepsilon,\delta=\pm1\). Nielsen's rank-two kernel theorem
lets us test one lift per matrix. Choose
\(x\mapsto x^\varepsilon y^j,\ y\mapsto y^\delta\).
A cyclic gap between successive \(x\)-letter signs \(s,t\) with
\(y\)-exponent \(m\) becomes \(\delta m+j(s+t)/2\).
Opposite-sign gaps stay nonzero, and closing a same-sign gap
leaves adjacent equal-sign letters. Hence all 74 \(x\)-letters
survive. Opposite-sign gaps contribute 7 to length, and the
same-sign multiplicities for \(sm=0,-1\) are \(68,2\).
The exact length is \(81+68|j|+2|j-\delta|\ge83+66|j|\).
Once a same-sign zero gap is found, every possible length-preserving
lift has \(|j|\le9\), so the checker also substitutes all 76
lifts in that window and checks the length formula. [E13 method](E13_FIRST_SURVIVOR.md) · [Nielsen kernel as stated by Kassel–Reutenauer, Proposition 1.12 proof](https://arxiv.org/pdf/math/0507219#page=11)

Only untwisted lifts preserve length. For the single flips
\((\varepsilon,\delta)=(-1,1),(1,-1)\), the cyclic `XY` count in
the image is two against one in the required target \(W^\delta\).
For the double flip, `XYY` occurs once in the image against zero
in \(W^{-1}\), excluding the reversal case. Least-rotation tests
retain only \((1,1,0)\). Conjugating back by the normalization
gives \(\operatorname{Inn}(F_2)\) as the full signed stabilizer.

## Direct finite obstruction

Use the following row-major matrices modulo 19.

| Word | Value |
| --- | --- |
| \(x\) | \((0,18,1,2)\) |
| \(y\) | \((2,3,10,6)\) |
| \(r\) | \((7,16,16,15)\) |
| \(h\) | \((1,9,0,1)\) |
| \(f\) | \((8,3,0,12)\) |
| \(u\) | \((1,13,0,1)\) |
| \(z\) | \((1,10,0,1)\) |
| \(u^3=z^2\) | \((1,1,0,1)\) |
| \(W'\) | \((1,0,0,1)\) |

The two generators and partners have determinant one. Direct
letterwise evaluation of the full held word agrees with the
structured identity. The partner traces with inversion allowed
are \(3\) and \(2\). Even their squares differ in the field.
The commutator of the images of \([x,y]\) and \({}^x[x,y]\) is
\((4,2,6,8)\), giving a nonmetabelian image.

The bounded prime-field search took scalar and companion
representatives for \(x\) and all determinant-one \(y\), ordered
by first row and then by the bottom-right entry if the upper-right
entry is nonzero or the bottom-left entry otherwise. It first
tested for unequal partner traces and then for the equality
\(f^{-1}u^2f=u^3\). It found the displayed witness at pair 28,127
in \(\mathbf F_{19}\), after searching the primes through 17.
The complete run with the streamed ledger took under four seconds
on arm64 macOS with Python 3.10.0.

The witness factors through \(F/\langle\!\langle W'\rangle\!\rangle\).
Conjugation and inversion preserve trace, so it prevents signed
conjugacy of the two specified partners in that quotient. A composite
relative basis change preserving the held signed class acts by inner
conjugation, leaving the obstruction valid. The conclusion applies
to this actual held word and these two prescribed switches.
The structure of the adjacent Magnus intersection is a separate
question for E71/E72. Other lifts, other switches and smooth
recognition remain open.

~~~sh
python3 -B papers/investigations-2/08_last_circle_proof/01_named_spheres_and_variants/numerics/e70_exceptional_partner.py
python3 -B papers/investigations-2/08_last_circle_proof/01_named_spheres_and_variants/numerics/e70_exceptional_partner.py --ledger /tmp/sp4-nsv-e70-ledgers.ndjson
~~~
