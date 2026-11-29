# NSV-E49 · The literal \(x\)-whisker

29 November 2026 (UTC). Prepared for Edward B. Baker III with OpenAI Codex
assistance. This bounded E calculation uses base
`7d7a0b949290e23d1aeedcaeab9d703f263d0bf8` and the working B06, E13, E16,
E30 and E43 inputs. The frozen packet specifies GPT-6.2 Sol / ultra. Actual
serving model and effort are unavailable. The calculation concerns the
prescribed rank-two switch comparison on the original coordinate-framed
minus source. [Frozen request](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) · [Exact checker](../numerics/e49_x_whisker.py)

For \(g=x,d=1\), both based outer legs and the exact signed \(\mathrm{AK}(3)\)
suffix replay. The 89-letter middle word has signed stabilizer
\(\operatorname{Inn}(F_2)\) in \(\operatorname{Aut}(F_2)\). Its quotient admits
an \(\mathrm{SL}_2(\mathbf F_{19})\) image with partner traces \(6\) and \(5\).
This excludes the prescribed middle block allowing relative basis changes
whose composite preserves the signed held class. E50 is the independent
reconstruction.

## Based words and signed products

Use \(X=x^{-1}\), \(Y=y^{-1}\) and \({}^q f=qfq^{-1}\). The ordered symmetric
source is \(P_1=(r,s)=(\mathtt{XyyxYYY},\mathtt{YxxyXXX})\) and the suffix
starts at \(K_3=(h,t^{-1})=(\mathtt{XyyyxYYYY},\mathtt{XYxxY})\), where
\(t=\mathtt{yXXyx}\). The signs and common change of generators from the
native pair are those recorded in E04. [Signed native reconstruction](../reviews/E04_WORD_RECONSTRUCTION.md)

Use the ordered word
\[
 L=r^{-1}h\,{}^y(r^{-1})\,{}^yh\,{}^{y^2}(r^{-1})=y
\]
and its displayed \(h\)-factors \(v=h\,{}^yh\) and \(r\)-factors
\(z=r^{-1}\,{}^y(r^{-1})\,{}^{y^2}(r^{-1})\). Put
\[
 A(q)=q^{-1}x^2qx^{-2},\qquad T(q)=qx^{-2}qx,\qquad Q(q)=xT(q)x^{-1}.
\]
The \(g=x\) substitution leaves the conjugator \(x\) in the second
factor. Thus the literal B06 word is \(w=A(v)Q(z)\). The based reduction
is the concatenation below. [B06 common-partner formula](B06_THREE_BLOCK_REDUCTION.md) · [E43 escape](E43_NONCYCLIC_WHISKERS.md)

~~~text
yyyyyXYYYxyyyXYYYxxyyyxYYYXyyyxYYYYYX
yyyXYYxyyyyXYYxyyyyXYYxYYXXyyyXYYxyyyyXYYxyyyyXYYxYY
~~~

The based length is 89, cyclic length 85, and exponent row \((-1,6)\).
The SHA-256 of the concatenated letters without a line break is
`0a22ba9eba6f5b47e74af088d9afb80ca5ebddd5dca4cad844bceac27f71de37`.

For the native product use the raw template \(A(L)Q(z)\). Removing
the six displayed \(r\)-factors in \(Q(z)\) gives \(s\). Removing the six
in \(A(L)\) gives \(w\). Reverse the first list of erasures and follow
the second list. For the target product use \(A(v)Q(L)\). Removing
the four displayed \(h\)-factors in \(Q(L)\) gives \(w\), while removing
the four in \(A(v)\) gives \(xtX=\mathtt{xyXXy}\) in based reduced form.
Reverse the former list and follow the latter. Then conjugate the
second slot by \(X\) and invert it, passing from \(\mathtt{xyXXy}\) through
\(\mathtt{yXXyx}\) to \(\mathtt{XYxxY}\) while keeping \(h\).

Each erasure list deletes left to right in the named portion of the
template. If the current raw suffix after a factor \({}^q p^\sigma\) is
\(D\), the erasure right-multiplies by \({}^{D^{-1}q}p^{-\sigma}\).
Reversing a list reverses the order and inverts each multiplier. This
gives the ordered signed products explicitly from the templates. The
checker verifies their endpoints before expansion. To expand a multiplier,
it arranges the sign and one-letter conjugations of the held relator,
right-multiplies the partner by that representative, then restores the
held relator. The E30 stream replays each reduced ordered state with a
boundary-cancellation interpreter separate from the generator's stack
reducer. The CERT-E24 interpreter checks the 47 suffix moves and all
five signed-product operands from the original E23 receipt.
[E30 ledger method](E30_SURVIVING_WORD.md) · [E23 receipt](../../../05_certificates/numerics/e23_k3_control_receipt.json) · [CERT-E24 replay](../../../05_certificates/numerics/e24_seed_ledger_replay.py)

| Based path | Positive / negative normal factors | Conjugations | Inversions | Right multiplications | Total moves | Peak total / single | Largest whisker |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| \((r,s)\to(r,w)\) | \(3/9\) | 1,000 | 18 | 12 | 1,030 | \(206/127\) | 66 |
| \((h,w)\to K_3\) | \(6/2\) | 241 | 5 | 8 | 254 | \(106/89\) | 31 |
| \(K_3\to(\mathtt{xyxYXY},\mathtt{xxxYYYY})\) | — | 37 | 5 | 5 | 47 | \(23/14\) | — |

The signed-factor and state records use compact sorted-key JSON and a
line feed after each object. The outer digests in table order are
`034ac5a48dbd3fb2411a62bf535f5a718f0cb35d291c39f6f47b7618e6d2585f` and
`b744ce8ce212b4141ce9c41084b1afff06d5a3874e6a6de3d3a01743c673eff8`.
The original E23 suffix receipt has SHA-256
`a483dc206afe28f09fdf89d6070b255b611e3e964022f6bd782db1e0acf44e41`.
The full generated stream has 1,357 lines and 252,667 bytes, with
SHA-256 `de82f8bcb42e934e566ba648a2263f847058823ff8a5f6bbde9a558763e18ab4`.

## Full signed stabilizer

Apply \(\nu(x)=y^{-1}x^6,\ \nu(y)=x\), with inverse sending \(x\mapsto y\)
and \(y\mapsto y^6x^{-1}\). The exponent row becomes \((0,1)\). A
cyclically reduced representative of \(\nu(w)\) is the concatenation
below, with \(L_x=80\) and \(L_y=23\). [E13 normalization](E13_FIRST_SURVIVOR.md)

~~~text
yXXXYxxxyXXXYxxxxxxYxxxxxxxxxYXXXyxxxYXXXXXyXXX
yXXYxxxxyXXYxxxxyXXYXXyXXXXXXyXXXyXXYxxxxyXXYxxxxyXXYxxx
~~~

An automorphism preserving the signed conjugacy class must have
generator rows \((\varepsilon,j),(0,\delta)\) with
\(\varepsilon,\delta=\pm1,\ j\in\mathbf Z\). Take the representative
\(x\mapsto x^\varepsilon y^j,\ y\mapsto y^\delta\) for each such row
matrix. Nielsen's rank-two kernel theorem makes every other lift of
those rows inner-equivalent. [Kassel–Reutenauer, arXiv:math/0507219v1, proof of Proposition 1.12, PDF p. 11](https://arxiv.org/pdf/math/0507219#page=11)

Write \((s,m,t)\) for two successive \(x\)-letter signs and the
intervening exponent of \(y\), including the cyclic seam. Under the
lift the gap has new exponent \(\delta m+j(s+t)/2\). If \(s=-t\),
cyclic reduction gives \(m\ne0\), which remains nonzero after the
lift. Vanishing gaps with \(s=t\) join \(x\)-letters with equal signs.
All 80 \(x\)-letters therefore survive in the cyclically reduced image.
The opposite-sign gaps contribute 16 \(y\)-letters. For same-sign
gaps the multiplicities of \(sm=0,-1,1\) are \(57,6,1\). The exact
lifted length is
\[
 96+57|j|+6|j-\delta|+|j+\delta|
 \ \ge\ 103+50|j|.
\]
Only the four untwisted lifts can preserve length. The zero gap also
forces \(|j|\le23\) for any length-preserving lift, so the checker
independently reduces all \(188\) lifts in the resulting finite
window and verifies the formula.

The abelianization row fixes the target orientation as \(\delta\).
For \((\varepsilon,\delta)=(-1,+1),(+1,-1)\) the cyclic counts
\(C(\mathtt{xx})=31\) and \(C(\mathtt{XX})=26\) rule out the
required equality with the indicated orientation. For \((-1,-1)\),
the image counts \(\mathtt{XY}\) at the six occurrences of
\(\mathtt{xy}\), while the inverse target counts \(\mathtt{XY}\)
at the single occurrence of \(\mathtt{yx}\). Least-rotation
comparison therefore has only the identity lift, \((1,1,0)\).
Both conjugacy and inversion preserve the total normalized
\(x\)-letter count.

This is a different signed automorphism orbit from either earlier
family. The commutator family \(w_0[r,h]^k\) has the same normalized
row and \(x\)-letter counts 92 at \(k=0\) and \(110+14(|k|-1)\)
otherwise. These counts are preserved by every possible row lift,
and each differs from 80. For every integer whisker \(g=y^j\), the
normalized cyclic length is at least 117 and every nonzero Nielsen
twist increases it by the E25/E26 gap proof. Any comparison to
the present word at length 103 would use the same row form, which
rules it out. [E20 commutator count](../reviews/E20_WHISKER_RECONSTRUCTION.md) · [E25 integer-family calculation](E25_FAMILY_STABILIZERS.md) · [Independent E26](../reviews/E26_FAMILY_STABILIZER_REPLAY.md)

## Finite middle obstruction

Use row-major matrices over \(\mathbf F_{19}\).

| Word | Value |
| --- | --- |
| \(x\) | \((0,18,1,12)\) |
| \(y\) | \((0,4,14,11)\) |
| \(v\) | \((9,10,15,2)\) |
| \(z\) | \((9,4,18,6)\) |
| \(A(v)\) | \((6,1,6,17)\) |
| \(T(z)\) | \((13,15,1,10)\) |
| \(xT(z)x^{-1}\) | \((17,18,13,6)\) |
| \(w\) | \((1,0,0,1)\) |
| \(r\) | \((9,15,7,16)\) |
| \(h\) | \((18,9,14,6)\) |

The two generators and both partner images have determinant one.
The two factors of \(w\) are inverse matrices. Direct evaluation
of the 89-letter spelling also gives the identity. The ordered
trace pairs for the image and its inverse are \((6,6)\) for \(r\)
and \((5,5)\) for \(h\). The commutator of the images of
\([x,y]\) and \({}^x[x,y]\) is \((3,11,3,5)\), so the generated
image is nonmetabelian.

The companion search used scalar representatives of \(x\) followed
by \((0,-1,1,u)\) with \(u\) increasing. For each it enumerated
determinant-one \(y\) by first row \(a,b\), then by \(d\) if \(b\ne0\)
and by \(c\) otherwise. It first required unequal partner traces, then
tested \(xT(z)x^{-1}=A(v)^{-1}\). The searches in primes through
17 completed with no unequal-trace witness. The first accepted
assignment in \(\mathbf F_{19}\) was pair 95,829. The entire run,
including the ledger and stabilizer, took under four seconds on
arm64 macOS using Python 3.10.0.

A middle block would give signed conjugacy in
\(F_2/\langle\!\langle w\rangle\!\rangle\). Basis changes along
such a block induce isomorphisms of the transported one-relator
quotients. If the composite preserves the signed class at the
endpoints, its outer class is the identity by the full stabilizer.
Thus its action in the middle quotient can only conjugate the
transported partner. The distinct finite traces obstruct this
comparison for either sign. The result covers the prescribed
switches with literal \(g=x,d=1\). Other relative whiskers,
intersection perturbations, choices of switches, and the smooth
recognition of the original sphere remain open.

~~~sh
python3 -B papers/investigations-2/08_last_circle_proof/01_named_spheres_and_variants/numerics/e49_x_whisker.py
python3 -B papers/investigations-2/08_last_circle_proof/01_named_spheres_and_variants/numerics/e49_x_whisker.py --ledger /tmp/sp4-nsv-e49-ledgers.ndjson
~~~
