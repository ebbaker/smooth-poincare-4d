# NSV-E59 · The inverse whisker with a visible intersection factor

29 November 2026 (UTC). Prepared for Edward B. Baker III with OpenAI Codex
assistance. Bounded E packet on base
`7d7a0b949290e23d1aeedcaeab9d703f263d0bf8` and the working B06, B14, E49
and E50 inputs. The dispatch specifies GPT-6.2 Sol / ultra. Actual serving
model and effort are unavailable. The calculation uses the prescribed
rank-two presentation of the original coordinate-framed minus sphere.
[Frozen request](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) · [Exact checker](../numerics/e59_visible_intersection.py)

With \(g=x^{-1}\) and \(d=[xrx^{-1},h]\), the literal 121-letter held
word has both signed based outer legs and a suffix from the exact
\(K_3\) to the exact \(\mathrm{AK}(3)\) pair. Its signed stabilizer is
\(\operatorname{Inn}(F_2)\) in \(\operatorname{Aut}(F_2)\). A fresh
\(\mathrm{SL}_2(\mathbf F_{11})\) assignment kills this held word and
separates \(r,h\) by traces \(2,3\). E60 is the independent reconstruction.

## Actual word and ordered factors

Write \({}^a b=aba^{-1}\), \([a,b]=aba^{-1}b^{-1}\) and use capitals
for inverse letters. The native signs and basis conventions give the
symmetric source
\[
 (r,s)=(\mathtt{XyyxYYY},\mathtt{YxxyXXX}),\qquad
 (h,t)=(\mathtt{XyyyxYYYY},\mathtt{yXXyx}).
\]
Use \(K_3=(h,t^{-1})=(\mathtt{XyyyxYYYY},\mathtt{XYxxY})\).
As before, the displayed lift
\[
 L=r^{-1}h\,{}^y(r^{-1})\,{}^yh\,{}^{y^2}(r^{-1})
\]
reduces to \(y\). Its \(h\)-factors give \(v=h\,{}^yh\), and its
\(r\)-factors give \(z=r^{-1}\,{}^y(r^{-1})\,{}^{y^2}(r^{-1})\).
Write \(A(q)=q^{-1}x^2qx^{-2}\), \(T(q)=qx^{-2}qx\) and
\(Q(q)=x^{-1}T(q)x\). Define \(c={}^x r\). The B06 word is
\(w=u d\) for \(u=A(v)Q(z)\) and \(d=[c,h]\). The substitution
\(g(x,z)=x^{-1}\) is used only in \(Q(z)\). The perturbation \(d\)
is the prescribed word in the original generators. [B06 construction](B06_THREE_BLOCK_REDUCTION.md) · [Native signed reconstruction](../reviews/E04_WORD_RECONSTRUCTION.md)

The following two factorizations certify \(d\in N_r\cap N_h\), where
\(N_r,N_h\) are the respective normal closures.
\[
 d=({}^x r)({}^{hx}r^{-1})=({}^{c}h)h^{-1}.
\]
The reduced \(d\) is `yyxYYYXXyyyxYYYYxyyyXyyXYYYx` of length 28 and
exponent row zero. The reduced \(u\) has length 93. Concatenating \(u\)
and \(d\) gives the 121-letter reduced based \(w\) spelled below.

~~~text
yyyyyXYYYxyyyXYYYxxyyyxYYYXyyyxYYYYYXXXyyyXYYxyyyyXYYxyyyyXYYxYYXX
yyyXYYxyyyyXYYxyyyyXYYxYYxxyyxYYYXXyyyxYYYYxyyyXyyXYYYx
~~~

The spelling is cyclically reduced, has exponent row \((-1,6)\), and
has SHA-256 `59b0350f033b50ae57d59be1305d659ad3fe532571830dd9456174875d2bb8d2`
without a terminating newline.

For the first leg use \(A(L)Q(z)\). Erasing the six \(r\)-factors
from \(Q(z)\) gives \(s\). Separately erasing the six \(r\)-factors
from \(A(L)\) gives \(u\). Reverse the first erasures, then perform
the second and append the two \(r\)-factors of \(d\) in the displayed
order. For the second leg first remove \(d\) by multiplying on
the right by \(h\), then by \({}^c h^{-1}\). In \(A(v)Q(L)\), erasing
the four \(h\)-factors from \(Q(L)\) gives \(u\), and separately
erasing the four \(h\)-factors from \(A(v)\) gives
\(x^{-1}tx=\mathtt{XyXXyxx}\). Reverse the former erasures and
perform the latter. Finally conjugate the second slot by \(x\) and
invert it to obtain \((h,\mathtt{XYxxY})\).

A live factor \({}^a p^\sigma\) followed by suffix \(D\) is erased
by right multiplication by \({}^{D^{-1}a}p^{-\sigma}\). Each erasure
list runs left to right in its indicated part, with \(D\) computed
after earlier erasures in that list. Reversal reverses the order and
inverts every multiplier. The checker verifies the full ordered
normal multiplications by free reduction, and the stream expands
and verifies each elementary state using the E30 boundary-cancellation
replay. The final 47 moves use the original E23 receipt and the
CERT-E24 replay, including all five product checks. [Ledger method](E30_SURVIVING_WORD.md) · [E23 receipt](../../../05_certificates/numerics/e23_k3_control_receipt.json) · [CERT-E24 replay](../../../05_certificates/numerics/e24_seed_ledger_replay.py)

| Based path | Positive / negative normal factors | Conjugations | Inversions | Right multiplications | Moves | Peak total / single | Longest whisker |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| \((r,s)\to(r,w)\) | \(4/10\) | 1,094 | 20 | 14 | 1,128 | \(218/135\) | 70 |
| \((h,w)\to K_3\) | \(7/3\) | 303 | 7 | 10 | 320 | \(139/121\) | 35 |
| \(K_3\to(\mathtt{xyxYXY},\mathtt{xxxYYYY})\) | — | 37 | 5 | 5 | 47 | \(23/14\) | — |

The outer-stream digests in table order are
`380e9159ff4ebd4424332e9247c1d0a117e1c1aa6990b06f2643c376d047c43d`
and `b3a817101147cc711f8e9f9df2298bb85335399f2ad324de48b43c89e5978997`.
The original suffix receipt digest is
`a483dc206afe28f09fdf89d6070b255b611e3e964022f6bd782db1e0acf44e41`.
The complete stream has 1,525 lines and 293,096 bytes, with SHA-256
`d115b766013193de5ba0e0b347aec449da823d04706be4946c94d69553fc9337`.
Each streamed object uses sorted keys, compact separators and a trailing
line feed. The complete stream has the signed factors, based states and
ordered endpoints.

## Exact signed stabilizer

Normalize by \(\nu(x)=y^{-1}x^6,\ \nu(y)=x\). The inverse sends \(x\)
to \(y\) and \(y\) to \(y^6x^{-1}\). After cyclic reduction the row is
\((0,1)\), with \(L_x=136\), \(L_y=35\). The normalized cyclic word
\(W\) is the concatenation below.

~~~text
yXXXYxxxyXXXYxxxxxxYxxxxxxxxxYXXXyxxxYXXXXXyXXXXXXyXXXXXXyXXXyXXYxxxxyXXYxxxxyXXYXX
yXXXXXXyXXXyXXYxxxxyXXYxxxxyXXYxxxxYxxxxxxYxxxxxxxxYXXXyXXXXXXyxxxYxxYxxxyXXXXyXXXYxxxxx
~~~

The only possible generator rows for a signed stabilizer are
\((\varepsilon,j),(0,\delta)\), where \(\varepsilon,\delta=\pm1\).
Use \(x\mapsto x^\varepsilon y^j,\ y\mapsto y^\delta\) for each row
matrix. Nielsen's rank-two kernel theorem makes every lift of that
matrix differ from this one by an inner automorphism. [Kassel–Reutenauer, arXiv:math/0507219v1, proof of Proposition 1.12, PDF p. 11](https://arxiv.org/pdf/math/0507219#page=11) · [E13 method](E13_FIRST_SURVIVOR.md)

For successive \(x\)-letter signs \(s,t\) and intervening \(y\)-exponent
\(m\), the new gap is \(\delta m+j(s+t)/2\). The opposite-sign gaps start
nonzero and stay so. Each vanishing same-sign gap joins equal-sign
\(x\)-letters, so all 136 such letters survive. The opposite-sign
gaps contribute 20 letters. The multiplicities of \(sm=0,-1,1\) for
same-sign gaps are \(101,14,1\). The exact cyclic length is
\[
 156+101|j|+14|j-\delta|+|j+\delta|
 \ \ge\ 171+86|j|.
\]
Only untwisted lifts preserve length. A single same-sign zero gap
also gives the finite bound \(|j|\le35\). The checker substitutes
all 284 lifts in that window and compares reduced lengths to the
formula and cyclic rotations to the required orientation.

For \(\delta=1\) the target is \(W\), and for \(\delta=-1\) it is
\(W^{-1}\). The cyclic counts \(C(\mathtt{xx})=53\) and
\(C(\mathtt{XX})=48\) exclude \((\varepsilon,\delta)=(-1,1)\)
and \((1,-1)\) against their respective orientations. For
\((-1,-1)\) the \(\mathtt{XY}\) count in the image is
\(C(\mathtt{xy})=7\), while in \(W^{-1}\) it is \(C(\mathtt{yx})=2\).
The latter pair excludes the reversal required by flipping both
letters. The identity outer lift is the only one left.

## Earlier assignments and the new quotient witness

The first three rows below are the complementary integer-whisker
assignments. The \(\mathbf F_{19}\) and \(S_5\) rows are the E49
and E50 assignments for the positive \(x\)-whisker. The
\(\mathbf F_{23}\) row also checks the earlier E30 assignment
recorded in B14. For the matrix rows each image of \(d\) and \(w\)
has determinant one and is distinct from both \(I\) and \(-I\).
In particular the held word escapes projectively and the
perturbation is visible in the same projective images. The
permutation images of \(d,w\) are both nonidentity. The
\(\mathbf F_{49}\) convention encodes \(a+b\lambda\) by \(a+7b\)
with \(\lambda^2=-1\). [B14 assignments](B14_SIGNED_WORD_RETURN.md) · [E37 field convention](E37_SURVIVING_PROGRESSION.md) · [E50 permutation replay](../reviews/E50_X_WHISKER_REPLAY.md)

| Earlier assignment | \(u\) | \(d\) | \(w\) |
| --- | --- | --- | --- |
| \(\mathbf F_{17}\) | \((5,7,14,13)\) | \((5,13,12,11)\) | \((7,6,5,2)\) |
| \(\mathbf F_5\) | \((2,2,0,3)\) | \((4,3,4,2)\) | \((1,0,2,1)\) |
| \(\mathbf F_{49}\) | \((40,9,44,37)\) | \((17,12,24,2)\) | \((43,31,13,1)\) |
| \(\mathbf F_{19}\) | \((4,12,11,0)\) | \((5,7,13,7)\) | \((5,17,17,1)\) |
| \(S_5\) | \((4,2,0,1,3)\) | \((3,1,4,0,2)\) | \((1,2,3,4,0)\) |
| \(\mathbf F_{23}\) | \((4,7,17,7)\) | \((14,20,16,18)\) | \((7,22,5,6)\) |

The new assignment is in \(\mathrm{SL}_2(\mathbf F_{11})\). The matrix
tuples use row-major order.

| Word | Image over \(\mathbf F_{11}\) |
| --- | --- |
| \(x\) | \((0,10,1,1)\) |
| \(y\) | \((0,2,5,7)\) |
| \(r\) | \((5,1,6,8)\) |
| \(h\) | \((3,5,2,0)\) |
| \(A(v)\) | \((3,8,6,9)\) |
| \(x^{-1}T(z)x\) | \((9,2,4,1)\) |
| \(u\) | \((4,3,2,10)\) |
| \(d\) | \((10,8,9,4)\) |
| \(w\) | \((1,0,0,1)\) |

Direct evaluation of the complete 121-letter word gives \(I\).
The matrices of \(u\) and \(d\) are inverse and neither is central.
The assignment therefore sees the actual perturbation and kills its
product with \(u\). The partner images have determinant one. The
trace of each image agrees with its inverse, namely \(2\) for \(r\)
and \(3\) for \(h\). Their trace squares are also distinct. The
commutator of the images of \([x,y]\) and \({}^x[x,y]\) is
\((3,8,9,6)\), giving a nonmetabelian image.

The bounded companion search used scalar \(x\) followed by
\((0,-1,1,a)\) in increasing \(a\). For every such \(x\) it
enumerated all determinant-one \(y\) by first row, then by the
bottom-right entry if the upper-right entry is nonzero and by the
bottom-left entry otherwise. It first required unequal partner
traces, then tested \(u d=I\) by its structured factors. The
search stopped at pair 3,979 over \(\mathbf F_{11}\), after the
prime fields through \(7\) gave no unequal-trace witness.
The complete run with ledger generation took under one second
on arm64 macOS using Python 3.10.0.

In \(F_2/\langle\!\langle w\rangle\!\rangle\), conjugacy or inversion
of a partner preserves its trace under the displayed assignment.
Intermediate basis changes transport the corresponding quotient
and the partner classes. When their composite preserves this
signed held class, it acts by inner conjugation in the middle
quotient, by the stabilizer calculation. The traces therefore
exclude the prescribed middle block for this \(g,d\), with or
without those relative basis changes. Other whiskers and
intersection perturbations, other switches, and the smooth
recognition of the original sphere remain open in this calculation.

~~~sh
python3 -B papers/investigations-2/08_last_circle_proof/01_named_spheres_and_variants/numerics/e59_visible_intersection.py
python3 -B papers/investigations-2/08_last_circle_proof/01_named_spheres_and_variants/numerics/e59_visible_intersection.py --ledger /tmp/sp4-nsv-e59-ledgers.ndjson
~~~
