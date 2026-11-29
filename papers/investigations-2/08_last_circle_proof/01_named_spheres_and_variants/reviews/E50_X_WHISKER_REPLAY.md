# NSV-E50 · Independent replay of the \(g=x,\ d=1\) middle word

29 November 2026 UTC. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded E request designates GPT-6.2 Sol at ultra effort. Actual serving settings were unavailable. Checkout base `7d7a0b949290`. I reconstructed the words, signed factors, based states, and stabilizer before inspecting E49. For the comparison I used the E49 note, checker, and E23 receipt at SHA-256 prefixes `941217f1c8bd24c6`, `79a99338a72bd83f`, and `a483dc206afe28f09`. [Frozen request](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) · [E49 derivation](../notes/E49_X_WHISKER.md) · [E49 checker](../numerics/e49_x_whisker.py) · [E23 receipt](../../../05_certificates/numerics/e23_k3_control_receipt.json)

The two proposed outer paths and the exact 47-move suffix replay. The only outer automorphism preserving the signed middle class is the identity. Its quotient separates the two required partners both in the E49 assignment to \(\mathrm{SL}_2(\mathbf F_{19})\) and in a separate assignment to \(S_5\). Thus the prescribed middle block fails even with relative basis changes preserving this held signed class.

## Based words and signed paths

Work in \(F(x,y)\), with uppercase inverses and conjugation \({}^g u=gug^{-1}\). The substitution \(y\mapsto Y\) sends the ordered native pair \((\mathtt{XyyxYYY},\mathtt{XyxxYXX})\) to \((\mathtt{XYYxyyy},\mathtt{XYxxyXX})\). Invert the first and apply conjugation by \(\mathtt{yyy}\) to it and by \(\mathtt{x}\) to the second. This gives \(P_1=(r,s)=(\mathtt{XyyxYYY},\mathtt{YxxyXXX})\). Use \(h=\mathtt{XyyyxYYYY}\), \(t=\mathtt{yXXyx}\), and \(K_3=(h,t^{-1})\). The B06 construction starts with
\[
L=r^{-1}h\,{}^y(r^{-1})\,{}^yh\,{}^{y^2}(r^{-1}),\qquad
v=h\,{}^yh,\qquad
z=r^{-1}\,{}^y(r^{-1})\,{}^{y^2}(r^{-1}).
\]
An adjacent-inverse stack reduces these to \(y\), \(\mathtt{XyyyxYYYXyyyxYYYYY}\), and \(\mathtt{yyyXYYxyyyyXYYxyyyyXYYxYY}\), respectively. Write \(A(q)=q^{-1}x^2qx^{-2}\), \(T(q)=qx^{-2}qx\), and \(Q(q)=xT(q)x^{-1}\). The literal based word is
~~~
yyyyyXYYYxyyyXYYYxxyyyxYYYXyyyxYYYYYXyyyXYYxyyyyXYYxyyyyXYYxYYXXyyyXYYxyyyyXYYxyyyyXYYxYY
~~~
This is \(w=A(v)Q(z)\), of based length 89 and cyclic length 85, with exponent row \((-1,6)\). Its SHA-256 over the displayed letters is `0a22ba9eba6f5b47e74af088d9afb80ca5ebddd5dca4cad844bceac27f71de37`. [B06 construction](../notes/B06_THREE_BLOCK_REDUCTION.md)

For erasure, if a live product has the factor \({}^g p^e\) followed by suffix \(D\), right multiplication by \({}^{D^{-1}g}p^{-e}\) deletes it. For each deletion list I processed the selected raw factors from left to right, recomputed \(D\) from the remaining raw suffix and checked the new based product by reduction. In the native product \(A(L)Q(z)\), erasing the six \(r\)-factors from \(Q(z)\) gives \(s\), and independently erasing the six \(r\)-factors from \(A(L)\) gives \(w\). In the target product \(A(v)Q(L)\), erasing the four \(h\)-factors from \(Q(L)\) gives \(w\), and independently erasing the four \(h\)-factors from \(A(v)\) gives \({}^xt=\mathtt{xyXXy}\). Reversing the first erasure list in each case, with inverted multipliers, and following the second gives the required based paths. In the target path conjugation by \(X\) and inversion of that partner then give the exact \((h,\mathtt{XYxxY})\).

I independently expanded the signed factors into elementary moves and then replayed the producer's actual stream with my stack, checking each of its 20 signed factors against my derived lists and each of its 1,331 elementary states against the live ordered pair. In a factor block, the other relator equalled the claimed signed conjugate immediately before right multiplication and was restored afterward. All 1,357 records, including the six boundary records, checked.

| Leg | Positive / negative factors | Conjugations | Inversions | Right multiplications | Moves | Peak total / single |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| \(P_1\to(r,w)\) | \(3/9\) | 1,000 | 18 | 12 | 1,030 | \(206/127\) |
| \((h,w)\to K_3\) | \(6/2\) | 241 | 5 | 8 | 254 | \(106/89\) |
| \(K_3\to(\mathtt{xyxYXY},\mathtt{xxxYYYY})\) | — | 37 | 5 | 5 | 47 | \(23/14\) |

The respective outer NDJSON digests are `034ac5a48dbd3fb2411a62bf535f5a718f0cb35d291c39f6f47b7618e6d2585f` and `b744ce8ce212b4141ce9c41084b1afff06d5a3874e6a6de3d3a01743c673eff8`. For the suffix I separately checked each E23 receipt state and the five reverse edges. At one-based steps \(5,18,22,35,38\), the recorded operands reduce to \(RgSg^{-1}\) and \(gS^{-1}g^{-1}\); their product is the exact based \(R\). The terminal ordered relators in the fixed basis \(x,y\) encode \(xyx=yxy\) and \(x^3=y^4\). [E23 signed suffix](../../../05_certificates/numerics/e23_k3_control_receipt.json)

## Complete signed stabilizer

Use the normalization \(\nu(x)=ab^6\), \(\nu(y)=b\), with inverse \(a\mapsto xy^{-6}\), \(b\mapsto y\). In this alphabet the cyclically reduced word is
~~~
ABBBabbbABBBabbbbbbabbbbbbbbbaBBBAbbbaBBBBBABBBABBabbbbABBabbbbABBaBBABBBBBBABBBABBabbbbABBabbbbABBabbb
~~~
It has row \((-1,0)\), 23 \(a^{\pm1}\)-letters and 80 \(b^{\pm1}\)-letters. A signed stabilizer can only have generator rows \((\epsilon,0),(j,\delta)\) with \(\epsilon,\delta\in\{1,-1\}\) and \(j\in\mathbb Z\). The representative lift \(a\mapsto a^\epsilon\), \(b\mapsto a^j b^\delta\) covers each such matrix up to an inner change, by Nielsen's rank-two kernel theorem. [Kassel–Reutenauer, arXiv:math/0507219v1, proof of Proposition 1.12](https://arxiv.org/pdf/math/0507219#page=11)

A cyclic gap \((s,p,t)\) between \(b\)-letters of signs \(s,t\), with intervening \(a\)-exponent \(p\), becomes a gap with exponent \(\epsilon p+j(s+t)/2\). Opposite-sign gaps already have \(p\ne0\) and stay nonzero. A vanishing same-sign gap joins equal-sign \(b\)-letters. Thus the number of \(b\)-letters is invariant under the candidate lifts, and the new cyclic length is \(80+\sum|\epsilon p+j(s+t)/2|\). The opposite-sign gaps contribute 16 letters. The multiplicities of \(sp=0,1,-1\) among the same-sign gaps are 57, six, and one. The exact cyclic length is \(96+57|j|+6|j+\epsilon|+|j-\epsilon|\), at least \(103+50|j|\). A single same-sign zero gap also gives the finite enumeration bound \(|j|\le23\) for length-preserving lifts. I substituted all 188 bounded lifts literally and checked their lengths against the gap formula. Only \(j=0\) preserved length for each of the four sign pairs. Cyclic rotation comparison with the required orientation, \(w\) for \(\epsilon=1\) and \(w^{-1}\) for \(\epsilon=-1\), preserved the class only for \((\epsilon,\delta,j)=(1,1,0)\).

The signs can also be checked from gap counts. There are 31 positive and 26 negative equal-sign zero gaps. Flipping \(b\) alone exchanges these counts for a target required to have the original orientation. Flipping \(a\) alone preserves them for a target required to have the inverse orientation, which exchanges them. Flipping both letters would require equality up to rotation with the reversal, but the gap \((-,1,+)\) occurs seven times and its reversal \((+,1,-)\) twice. Conjugating the stabilizer back by \(\nu\) gives exactly \(\operatorname{Inn}(F(x,y))\).

The invariant \(b\)-letter count of 80 also distinguishes this signed orbit from the earlier tested families with the same exponent row. The E26 reduced \(y^j\) templates have 92 such letters at \(j=0\), 120 at \(j=1\), and 94 at \(j=-1\). Their period word and inverse each contribute 15 \(b\)-letters, giving increments of 30 on each ray. For the earlier \(w_0[r,h]^k\) family the counts are 92 at \(k=0\) and \(110+14(|k|-1)\) for \(|k|\ge1\). I checked these counts by cyclically splitting \(\nu([r,h]^{\pm1})=P D_\pm P^{-1}\) with common \(P=\mathtt{BBBBBBAbb}\). The two cores are \(\mathtt{aBBBAbbbaBABBabbbbAB}\) and \(\mathtt{baBBBBAbbabABBBabbbA}\), each with 14 \(b\)-letters. The reduced \(\nu(w_0)P\), each core power, and \(P^{-1}\) join freely, and cyclic reduction removes one \(B/b\) pair for either sign at every nonzero power. [E26 templates](E26_FAMILY_STABILIZER_REPLAY.md#normalized-words-and-cyclic-junctions) · [Earlier commutator family](../notes/E16_Y_WHISKER.md#comparison-with-the-earlier-middle-classes)

## Finite images of the actual middle quotient

I evaluated the E49 assignment by direct letterwise matrix multiplication modulo 19, checking determinants and inverse traces separately. All tuples are row-major.

| Word | Image in \(\mathrm{SL}_2(\mathbf F_{19})\) | Trace |
| --- | --- | ---: |
| \(x\) | \((0,18,1,12)\) | 12 |
| \(y\) | \((0,4,14,11)\) | 11 |
| \(A(v)\) | \((6,1,6,17)\) | 4 |
| \(xT(z)x^{-1}\) | \((17,18,13,6)\) | 4 |
| \(w\) | \((1,0,0,1)\) | 2 |
| \(r\) | \((9,15,7,16)\) | 6 |
| \(h\) | \((18,9,14,6)\) | 5 |

The commutator of \(c=[x,y]\) and \(xcx^{-1}\) evaluates to \((3,11,3,5)\), so the image is nonmetabelian. Conjugation and inversion preserve trace in \(\mathrm{SL}_2\). The two traces therefore separate the signed conjugacy classes in \(F/\langle\!\langle w\rangle\!\rangle\).

The independent permutation check uses \(x=(1,2,3,4,0)\), \(y=(0,2,3,4,1)\) in image-tuple notation on \(0,\ldots,4\), with the rightmost factor acting first. Direct multiplication on the 89-letter word gives the identity. The images \(r=(2,0,1,4,3)\) and \(h=(3,0,1,2,4)\) have cycle types \((2,3)\) and \((1,4)\). These types separate the same signed conjugacy classes.

During the prescribed middle block, multiplications by conjugates of the held relator vanish in the corresponding quotient. Relative basis changes transport that quotient and its partner class. At the specified ends, their composite preserves the signed class of \(w\), so it acts by conjugation. Both finite images contradict the resulting necessary partner comparison. The exclusion applies to this \(g=x,d=1\) lift with the specified first and last held relators and their fixed signed endpoints. The wider B06 criterion permits other whiskers and intersection factors. Smooth recognition of the originally framed minus sphere and transport of its marks remain open.
