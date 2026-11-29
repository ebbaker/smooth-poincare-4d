# NSV-E60 · Independent replay of the perturbed \(X\)-whisker

29 November 2026 UTC. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed E replay at base `7d7a0b949290`, with actual serving variant and effort unavailable. The input is the literal \(g=X,\ d=[xrx^{-1},h]\) at the original coordinate-framed minus \(n=2\) specimen. I reconstructed the based words, signed factors, elementary states, stabilizer and a finite assignment before comparing with E59. Input SHA-256 prefixes are `96eb451ee0d7de14d` for the freeze as read, `490c3ef3c7dcc814` for the E59 note at comparison and `a483dc206afe28f09` for the original E23 receipt. [Frozen request](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) · [E59 derivation](../notes/E59_VISIBLE_INTERSECTION.md) · [E50 conventions](E50_X_WHISKER_REPLAY.md) · [E23 receipt](../../../05_certificates/numerics/e23_k3_control_receipt.json)

Both signed outer ledgers and the 47-move suffix reproduce exactly. The 121-letter middle word has trivial signed stabilizer in \(\operatorname{Out}(F_2)\). Its quotient separates the partners by traces in \(\mathrm{SL}_2(\mathbf F_{11})\). This excludes the prescribed middle block with relative basis changes returning to that signed class.

## Literal substitutions and signed outer moves

Use uppercase inverses, \({}^g u=gug^{-1}\), and \([u,v]=uvu^{-1}v^{-1}\). Replacing \(y\) by \(Y\) in the native pair \((\mathtt{XyyxYYY},\mathtt{XyxxYXX})\) gives \((\mathtt{XYYxyyy},\mathtt{XYxxyXX})\). Invert the first word and then conjugate the first by \(\mathtt{yyy}\) and the second by \(\mathtt{x}\). The based results are \(P_1=(r,s)=(\mathtt{XyyxYYY},\mathtt{YxxyXXX})\). The target conventions are \(h=\mathtt{XyyyxYYYY}\), \(t=\mathtt{yXXyx}\), and \(K_3=(h,t^{-1})\).

The ordered common factor list
\[
 L=r^{-1}h\,{}^y(r^{-1})\,{}^yh\,{}^{y^2}(r^{-1})
\]
reduces to the single based letter \(y\). Its \(h\) sublist \(v=h\,{}^yh\) reduces to \(\mathtt{XyyyxYYYXyyyxYYYYY}\), and its \(r\) sublist \(z=r^{-1}{}^y(r^{-1}){}^{y^2}(r^{-1})\) to \(\mathtt{yyyXYYxyyyyXYYxyyyyXYYxYY}\). With \(A(q)=q^{-1}x^2qx^{-2}\) and \(T(q)=qx^{-2}qx\), the \(g=X\) instance of B06 uses \(Q(q)=X T(q)x\). In particular \(Q(1)=X\) and \(Q(y)=Xt x=\mathtt{XyXXyxx}\). Put \(c={}^xr=\mathtt{yyxYYYX}\), \(d=[c,h]\) and \(w_*=A(v)Q(z)\). These have based spellings as follows, with the first row continued across the two line breaks only for display.

~~~text
w_*  yyyyyXYYYxyyyXYYYxxyyyxYYYXyyyxYYYYYXXX
     yyyXYYxyyyyXYYxyyyyXYYxYYXX
     yyyXYYxyyyyXYYxyyyyXYYxYYxx
d    yyxYYYXXyyyxYYYYxyyyXyyXYYYx
~~~

The middle word \(w=w_*d\) is the literal concatenation, freely and cyclically reduced. The lengths of \(w_*,d,w\) are \(93,28,121\), and the SHA-256 of \(w\) is `59b0350f033b50ae57d59be1305d659ad3fe532571830dd9456174875d2bb8d2`. Its exponent row is \((-1,6)\). [Common-partner construction](../notes/B06_THREE_BLOCK_REDUCTION.md)

For a factor \({}^g p^\sigma\) followed by a live suffix \(D\) of a raw word template, right multiply by \({}^{D^{-1}g}p^{-\sigma}\) to erase it. In each list I removed the selected factors left to right, recomputed \(D\) from the current template and checked the based product by adjacent-inverse cancellation.

- In \(A(L)Q(z)\) erasing the six \(r\) factors of \(Q(z)\) gives \(s\), and separately erasing the six \(r\) factors in \(A(L)\) gives \(w_*\). The native path reverses the former erasure list with inverted multipliers, then follows the latter. It appends \(d\) using \({}^xr\) and \({}^{hx}r^{-1}\), in that order, since \(d=c\,{}^h(c^{-1})\).
- In \(A(v)Q(L)\) erasing the four \(h\) factors of \(Q(L)\) gives \(w_*\), and separately erasing the four \(h\) factors of \(A(v)\) gives \(Xt x\). The target path first removes \(d\) by right multiplication by \(h\) and \({}^c h^{-1}\), since \(d={}^ch\,h^{-1}\). Then it reverses the \(Q(L)\) erasures with inverted multipliers and follows the \(A(v)\) erasures. Conjugate the partner by \(x\) to obtain the based \(t\) and invert it to obtain the exact \(K_3\) entry.

For each normal factor I inverted the held word if needed, conjugated by the letters of its whisker from last to first, right-multiplied the partner by the result, and restored the held word by the inverse moves. I verified the designated signed conjugate at every multiplication. Independent expansion agreed with all 24 factor records, 1,495 elementary moves and six boundary records of the E59 stream. Each elementary state was compared in the fixed ordered basis.

| Based path | Positive / negative factors | Conjugations | Inversions | Right multiplications | Total moves | Peak total / single |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| \(P_1\to(r,w)\) | \(4/10\) | 1094 | 20 | 14 | 1128 | \(218/135\) |
| \((h,w)\to K_3\) | \(7/3\) | 303 | 7 | 10 | 320 | \(139/121\) |
| \(K_3\to(\mathtt{xyxYXY},\mathtt{xxxYYYY})\) | — | 37 | 5 | 5 | 47 | \(23/14\) |

The two outer NDJSON digests are `380e9159ff4ebd4424332e9247c1d0a117e1c1aa6990b06f2643c376d047c43d\) and `b3a817101147cc711f8e9f9df2298bb85335399f2ad324de48b43c89e5978997`, respectively. For the suffix I also replayed the original E23 receipt by an adjacent-inverse stack and checked all five reverse product operands independently against the original forward receipt. At one-based steps \(5,18,22,35,38\) those operands reduce to \(RgSg^{-1}\) and \(gS^{-1}g^{-1}\), with product the exact based \(R\). The terminal relators give \(xyx=yxy\) and \(x^3=y^4\) in the fixed basis. [E23 signed suffix](../../../05_certificates/numerics/e23_k3_control_receipt.json)

## Complete signed stabilizer, including reversal

Normalize by \(x\mapsto ab^6,\ y\mapsto b\), with inverse \(a\mapsto xy^{-6},b\mapsto y\). The new exponent row is \((-1,0)\). Its cyclically reduced word \(W\) has 35 \(a^{\pm1}\) letters and 136 \(b^{\pm1}\) letters. A signed stabilizer has generator rows \((\epsilon,0),(j,\delta)\) where \(\epsilon,\delta\in\{1,-1\}\), \(j\in\mathbb Z\), and its target orientation is \(\epsilon\). The representative \(a\mapsto a^\epsilon,\ b\mapsto a^j b^\delta\) covers each such row matrix up to inner automorphism. This uses the rank-two statement that ordered bases with the same abelianization are simultaneously conjugate. [Kassel–Reutenauer, Theorem 3.2 and Corollary 3.3(a)](https://arxiv.org/pdf/math/0507219#page=17)

For the cyclic gap \((s,p,t)\) of consecutive \(b\)-signs \(s,t\) separated by \(a^p\), the new intervening exponent is \(\epsilon p+j(s+t)/2\). Opposite-sign gaps have \(p\ne0\) by cyclic reduction and retain their lengths. When a same-sign gap vanishes, the adjacent \(b\)-letters still have equal signs. All 136 \(b\)-letters survive. The opposite-sign gaps contribute 20 to the length, and for same-sign gaps the multiplicities of \(sp=0,1,-1\) are \(101,14,1\). The exact length after the lift is
\[
 156+101|j|+14|j+\epsilon|+|j-\epsilon|\ge171+86|j|.
\]
Hence \(j=0\). I checked the length formula and cyclic rotation for all four sign pairs at every \(|j|\le171\), and the displayed inequality rules out every nonzero integer outside that check as well.

There are 53 positive and 48 negative equal-sign zero gaps. Flipping \(b\) alone exchanges these counts for a target of original orientation, and flipping \(a\) alone preserves them for a target of inverse orientation. Both fail. Flipping both \(a\) and \(b\) can give the inverse class only if \(W\) is a cyclic rotation of its ordinary letter reversal. The gap \((-,1,+)\) occurs eight times and the reversed gap \((+,1,-)\) occurs three times. Thus the only surviving lift has \((\epsilon,\delta,j)=(1,1,0)\), giving exactly the inner signed stabilizer in the original basis.

## Finite image and the preceding assignments

I evaluated the literal words by letterwise matrix multiplication modulo 11. All generator and evaluated matrices below have determinant one. The two independently obtained assignments in the table send \(w\) to the identity, and in each assignment the traces of \(r,h\) differ. Matrix tuples are row-major.

| Word | E59 assignment | Independent assignment |
| --- | ---: | ---: |
| \(x\) | \((0,10,1,1)\) | \((0,10,1,1)\) |
| \(y\) | \((0,2,5,7)\) | \((7,10,0,8)\) |
| \(A(v)\) | \((3,8,6,9)\) | \((4,1,9,8)\) |
| \(Q(z)\) | \((9,2,4,1)\) | \((1,6,5,9)\) |
| \(w_*\) | \((4,3,2,10)\) | \((9,0,5,5)\) |
| \(d\) | \((10,8,9,4)\) | \((5,0,6,9)\) |
| \(w\) | \((1,0,0,1)\) | \((1,0,0,1)\) |
| \(r\) | \((5,1,6,8)\) | \((8,9,2,1)\) |
| \(h\) | \((3,5,2,0)\) | \((8,2,5,0)\) |
| \((\operatorname{tr} r,\operatorname{tr} h)\) | \((2,3)\) | \((9,8)\) |

The independent search used companion \(x\), one determinant-one lift per tried trace triple, and a direct literal check on the returned witness. The two assignments give the same projective witness up to conjugacy in \(\mathrm{PGL}_2(\mathbf F_{11})\). The invertible change of basis \(C=(1,8,3,4)\), of determinant 2, commutes with \(x\) and conjugates the E59 image of \(y\) to minus the independently found image. The \(y\)-exponent of \(w\) is even. Squared partner traces \(4\) and \(9\) differ in both assignments, proving signed separation even in \(\mathrm{PSL}_2(\mathbf F_{11})\). A separate permutation calculation checked each cycle type representative for \(x\) against all \(y\) on \(2,\ldots,7\) symbols, filtering on distinct partner cycle types. It found no assignment of that type. The finite obstruction uses the exact field witness above.

I also checked the five preceding assignments as stated in E59 and the earlier \(\mathbf F_{23}\) assignment. In each field the evaluations of \(d,w\) differ from both central values \(\pm I\). In \(S_5\) the table uses image tuples on \(0,\ldots,4\), with the right factor acting first.

| Preceding assignment | \(d\) | \(w\) |
| --- | ---: | ---: |
| \(\mathrm{SL}_2(\mathbf F_{17})\) | \((5,13,12,11)\) | \((7,6,5,2)\) |
| \(\mathrm{SL}_2(\mathbf F_5)\) | \((4,3,4,2)\) | \((1,0,2,1)\) |
| \(\mathrm{SL}_2(\mathbf F_{49})\) | \((17,12,24,2)\) | \((43,31,13,1)\) |
| \(\mathrm{SL}_2(\mathbf F_{19})\) | \((5,7,13,7)\) | \((5,17,17,1)\) |
| \(S_5\) | \((3,1,4,0,2)\) | \((1,2,3,4,0)\) |
| \(\mathrm{SL}_2(\mathbf F_{23})\), additional | \((14,20,16,18)\) | \((7,22,5,6)\) |

The \(\mathbf F_{49}\) encoding is \(a+7b\) for \(a+bu\) with \(u^2=-1\). The evaluations are on \(d(x,y)\) and the entire actual \(w=A(v)Q(z)d(x,y)\). [Three earlier assignments](../notes/E43_NONCYCLIC_WHISKERS.md) · [Earlier \(\mathbf F_{19}\) and \(S_5\) assignments](E50_X_WHISKER_REPLAY.md#finite-images-of-the-actual-middle-quotient) · [Earlier \(\mathbf F_{23}\) assignment](E36_WORD17_REPLAY.md)

In a block tracking the signed class of \(w\), multiplications by its conjugates vanish in the corresponding quotient. Relative basis changes transport the quotient and the signed partner class, and their composite must preserve the signed class of \(w\) at the two fixed ends. The stabilizer calculation makes this action inner, so the two explicit trace classes would have to agree for the block to exist. They are distinct. The obstruction is for this \(g,d\) and the specified outer endpoint identifications. Other intersection factors, other whiskers, and smooth transport of the original belts, framings and puncture remain open.
