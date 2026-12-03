# SP4-ACG-E01 · A counting witness for all-integer product-distance growth

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. The lead selected GPT-6.2 Astra at ultra effort and specified GPT-6.2 Sol at ultra effort for this bounded E packet. The runtime identifies Codex in the GPT-6 family. The independently served variant, effort and tier are unavailable. Checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0`, using the working-tree B01/E01 freeze, the child setup, and ACP through R03 with baseline `f2025325bd03323e2e1ec3e1657fd425061109bc`. Calegari's author-hosted edition and Andrews–Curtis §1 were checked on this date. Word calculations below are analytical. [Frozen request](../research-progress/handoffs/B01_E01_COUNT_20261202.md) · [Fixed graph](../research-overview/OVERVIEW.md) · [Source records](../references/README.md) · [ACP continuation](../../continuation-notes/ACP_GROWTH_SIX_PRODUCTS_AND_NATIVE_MOVES_20261202.md)

**Result.** The frozen pattern yields a homogeneous quasimorphism \(\phi\) with \(\phi(H)=\phi(x)=0\), \(\phi(W)=1\) and \(2\le D(\phi)\le4\). For the minimum number \(d(k)\) of products in the ordered, fixed-basis graph with both slots movable,

\[
2^{d(k)}D(\phi)\ \ge\ |k|\qquad(k\in\mathbb Z).
\]

In particular \(d(k)\ge\log_2(|k|/4)\) for \(k\ne0\), so \(d(k)\) diverges as \(|k|\to\infty\). This applies with unrestricted intermediate words and conjugators.

## The pattern and its inverse

Work in the discrete free group \(F(x,y)\) in the displayed basis. Write \(X=x^{-1}\), \(Y=y^{-1}\), \(P=xyxYX\), and \(V_k=xW^k\). Then \(H=PY=xyxYXY\), \(P^{-1}=xyXYX\), and \(H^{-1}=yxyXYX\). In \(W=HyH^{-1}Y=(PY)y(yP^{-1})Y\), cancel \(Yy\). The remaining word and its inverse are

\[
w=PyP^{-1}Y=xyxYXyxyXYXY,\qquad
u=w^{-1}=yxyxYXYxyXYX.
\]

Both are reduced, and \(Yx\) and \(Xy\) at their respective power junctions are reduced. Each length-twelve window in the positive periodic word is determined by its starting position in one copy of \(w\), including positions whose windows cross a junction. The first four letters distinguish every candidate except the complete copy of \(w\) at position one.

| Position | First four letters | First difference from the possible pattern |
| ---: | --- | --- |
| 1 | `xyxY` | Full copy of \(w\) |
| 2 | `yxYX` | Differs from \(u\) at 3 |
| 3 | `xYXy` | Differs from \(w\) at 2 |
| 4 | `YXyx` | Initial letter |
| 5 | `Xyxy` | Initial letter |
| 6 | `yxyX` | Differs from \(u\) at 4 |
| 7 | `xyXY` | Differs from \(w\) at 3 |
| 8 | `yXYX` | Differs from \(u\) at 2 |
| 9 | `XYXY` | Initial letter |
| 10 | `YXYx` | Initial letter |
| 11 | `XYxy` | Initial letter |
| 12 | `Yxyx` | Initial letter |

For \(n\ge1\), each of the \(n\) disjoint periods in \(w^n\) contributes one copy of \(w\). A disjoint configuration has at most \(n\) copies by length. The table excludes \(u\) even at junctions. Reversing and inverting the cyclic windows shows that \(u^\infty\) has exactly one \(u\) start per period and no \(w\) start.

## Homogenization, normalization and defect

For a nonempty reduced pattern \(v\), let \(c_v(g)\) be the maximum number of disjoint copies of \(v\) in the freely reduced representative of \(g\). Set \(h=c_w-c_u\), with
\(D(f)=\sup_{a,b\in F}|f(ab)-f(a)-f(b)|\). This is the little count of Definition 2.25 of Calegari's *scl*. Proposition 2.30 gives \(D(h)\le2\) for a reduced pattern in the symmetric free basis. In fact \(w=PyP^{-1}Y\) is a reduced expression of the second form in part (2) of the proposition. Inversion takes disjoint configurations of \(w\) bijectively to disjoint configurations of \(u\), so \(h(g^{-1})=-h(g)\). [Definition 2.25, p. 21](https://math.uchicago.edu/~dannyc/books/scl/scl.pdf#page=30) · [Proposition 2.30, pp. 22–23](https://math.uchicago.edu/~dannyc/books/scl/scl.pdf#page=31)

Finite defect allows Lemma 2.21 to be applied to \(h\). Thus \(q(g)=\lim_{n\to\infty}h(g^n)/n\) exists and \(|q(g)-h(g)|\le D(h)\). Taking the subsequence of positive multiples of an integer \(r>0\) gives \(q(g^r)=rq(g)\). Oddness of \(h\) gives \(q(g^{-1})=-q(g)\), and \(q(1)=0\). For \(t\in F\), the identity \((tgt^{-1})^n=tg^nt^{-1}\) and two applications of the defect bound give \(|h(tg^nt^{-1})-h(g^n)|\le2D(h)\). Division by \(n\) proves conjugacy invariance, in agreement with §2.2.3. Corollary 2.59 gives \(D(q)\le2D(h)\le4\). The same factor of two follows by expanding \((ab)^n\) as \(a^n\) followed by the \(n\) conjugates \(a^{-i}ba^i\) in descending order \(i=n-1,\ldots,0\). In each factor \(a^{-i}ba^i\), use \(|h(a^{-i}ba^i)-q(b)|\le D(h)\). The defect bound over the \(n\) products then gives \(|h((ab)^n)-h(a^n)-nq(b)|\le2nD(h)\). Dividing by \(n\) recovers the bound. [Lemma 2.21 and §2.2.3, pp. 18–19](https://math.uchicago.edu/~dannyc/books/scl/scl.pdf#page=27) · [Corollary 2.59, p. 31](https://math.uchicago.edu/~dannyc/books/scl/scl.pdf#page=40)

The period calculation gives \(h(W^n)=n\) and \(q(W)=1\). Powers of \(x\) and \(y\) have neither pattern, so \(q(x)=q(y)=0\). The word \(H\) is cyclically reduced. In one period of \(H^\infty=(xyxYXY)^\infty\), the only candidate \(w\) starts are positions 1 and 3. Position 1 has \(Y\) at the sixth place of its window, where \(w\) has \(y\). Position 3 has \(Y\) in the second place, where \(w\) has \(y\). The sole candidate \(u\) start is position 2 by its initial letter, and its third letter is \(Y\), where \(u\) has \(y\). Hence \(h(H^n)=0\) and \(q(H)=0\).

The exponent rows for \(H,x\) are \((1,-1),(1,0)\), with determinant one. The unique real homomorphism \(\ell\) agreeing with \(q\) at these two elements satisfies \(\ell(x)=0\) and \(\ell(x)-\ell(y)=0\). Thus \(\ell=0\), and \(\ell(W)=0\) also follows from \(W=[H,y]\). Put \(\phi=q-\ell=q\). Subtracting a homomorphism preserves the defect. The defect tested on \((HyH^{-1},Y)\) is exactly one because both factors have \(\phi\)-value zero and their product is \(W\). This is the commutator estimate \(|\phi([H,y])|\le D(\phi)\) from §2.2.3 at the chosen word. The literal negative endpoint below gives a defect witness of size two. [Calegari, §2.2.3, p. 19](https://math.uchicago.edu/~dannyc/books/scl/scl.pdf#page=28)

## Both signs at the literal endpoint

Homogeneity gives \(\phi(W^k)=k\) for every integer \(k\). In the prescribed order of multiplication,

\[
|\phi(xW^k)-k|\le D(\phi).
\tag{1}
\]

The exact values can also be read from cyclic words. For \(k>0\), \(xw^k\) is cyclically reduced. Each inserted \(x\) in its powers is immediately followed by the first \(x\) of a \(w\)-block. Any occurrence containing the insertion either contains \(xx\) or ends at the insertion. Neither pattern contains \(xx\) or ends in \(x\). Thus only the complete copies internal to the \(w^k\)-blocks count. In the \(n\)-th power there are \(kn\) disjoint \(w\) occurrences and no \(u\) occurrences, giving \(\phi(V_k)=k\). At \(k=0\), \(\phi(V_0)=\phi(x)=0\).

For \(k=-j<0\), \(V_k=xu^j\). Its initial \(xyx\) and final \(XYX=(xyx)^{-1}\) cancel by conjugation, leaving a cyclically reduced substring starting at position 3 of the first \(u\) and ending at position 9 of the last \(u\). The retained word starts and ends with \(y\). The new junction \(yy\) appears in neither pattern, so occurrences in powers of this cyclically reduced representative lie inside the retained substring of one period. Within \(u^j\) only the aligned copies of \(u\) can occur. The two trimmed ends leave \(\max(j-2,0)\) such copies. Conjugacy invariance and counting in powers therefore give

\[
\phi(V_{-j})=-\max(j-2,0)\qquad(j\ge1).
\]

For \(j=2\), the pair \((x,W^{-2})\) has product defect \(|0-0-(-2)|=2\). This certifies \(2\le D(\phi)\le4\).

## Every path in the prescribed graph

Take an arbitrary path from \((H,x)\) to \((H,V_k)\) with \(m\) products. A product updates either slot by multiplying its current representative on the right by the other slot or by any signed conjugate of it, after free moves. The source move definitions are in Andrews and Curtis, §1, pp. 192–193. The cost and fixed labels here are the frozen graph convention. The initial pair normally generates \(F\) since putting \(x=1\) in \(H\) leaves \(y^{-1}\), and free moves and products preserve the normal closure. There are finite paths to the targets since \(W=H(yH^{-1}Y)\) and \(W^{-1}=(yHY)H^{-1}\) each give two products in the partner using signed conjugates of the held \(H\). [Andrews–Curtis §1](https://scispace.com/pdf/free-groups-and-handlebodies-1ftppv9dqq.pdf#page=1) · [Graph convention](../research-overview/OVERVIEW.md)

Let \(M_j=\max(|\phi(r_1)|,|\phi(r_2)|)\) at the state with \(j\) products completed. Free inversions and conjugations preserve \(M_j\). For \(i\ne l\), write the update as \(r_i\mapsto r_i a r_l^\epsilon a^{-1}\) with \(a\in F\) and \(\epsilon=\pm1\). Its product estimate is

\[
\big|\phi(r_i a r_l^\epsilon a^{-1})-\phi(r_i)-\epsilon\phi(r_l)\big|
\le D(\phi).
\]

The unchanged slot keeps its old absolute value, so \(M_{j+1}\le2M_j+D(\phi)\). This applies to either choice of updated slot, both multiplier signs and every based representative. Since \(M_0=0\), induction yields \(M_m\le(2^m-1)D(\phi)\). At the literal endpoint, (1) gives \(M_m=|\phi(xW^k)|\ge |k|-D(\phi)\). Combining and taking \(m=d(k)\) proves the asserted inequality.

## Seven controls and return

The exact distances in the table are the parent results in the same ordered graph. The last column is a lower bound for \(2^{d(k)}D(\phi)\) using \(D(\phi)\ge2\). Each entry dominates \(|k|\). The checked lower bound is compatible with the parent parity constraint and all-integer upper bound \(2|k|\). [ACP R01–R03](../../research-progress/REGISTER.md#r01--2-december-2026--exact-cost-for-a-held-relator) · [D05 replay](../../reviews/D05_HELD_RELATOR_AND_FAMILY_20261202.md) · [E03 and E05 replays](../../continuation-notes/CLOSING_SIX_PRODUCTS_20261202.md)

| \(k\) | \(\phi(V_k)\) | Exact \(d(k)\) | \(2^{d(k)}\cdot2\) |
| ---: | ---: | ---: | ---: |
| \(-3\) | \(-1\) | \(6\) | \(128\) |
| \(-2\) | \(0\) | \(4\) | \(32\) |
| \(-1\) | \(0\) | \(2\) | \(8\) |
| \(0\) | \(0\) | \(0\) | \(2\) |
| \(1\) | \(1\) | \(2\) | \(8\) |
| \(2\) | \(2\) | \(4\) | \(32\) |
| \(3\) | \(3\) | \(6\) | \(128\) |

E01 returns the uniform logarithmic lower bound for non-author replay. Its proof uses the free-group counting-defect theorem and the exact group operations in the fixed ordered graph. The parent exact distances provide controls, and the asymptotic growth order remains open. [Sole register](../research-progress/REGISTER.md) · [Next contests](../research-plan/PLAN.md)
