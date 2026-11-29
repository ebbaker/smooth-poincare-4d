# NSV-E71 · Independent replay of the exceptional common partner

29 November 2026 UTC. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed E replay at checkout `7d7a0b949290`. Actual serving variant and effort were unavailable. The original coordinate-framed minus \(n=2\) specimen, signed basis and exact \(K_3\) entry are those of E65. The frozen R41 request and E23 suffix receipt have SHA-256 prefixes `5f18fc0038748352` and `a483dc206afe28f09`. I reconstructed the outer moves, intersection, signed stabilizer and finite witness independently before inspecting E70. [R41 request](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) · [Signed conventions](E65_CYCLIC_MIDDLE_REPLAY.md) · [E70 checker](../numerics/e70_exceptional_partner.py) · [E23 receipt](../../../05_certificates/numerics/e23_k3_control_receipt.json)

Both signed outer legs and the exact \(\mathrm{AK}(3)\) suffix replay for the literal 89-letter word \(W'\). Its adjacent Magnus intersection strictly exceeds the subgroup on the shared generators, with \(u_0^3=z^2\) supplying a free extra generator. The full signed stabilizer is inner. A determinant-one assignment over \(\mathbf F_{19}\) kills \(W'\) and separates the prescribed partners by traces 3 and 2. Thus this exact exceptional candidate also fails the middle comparison.

## Literal word and signed outer paths

Use capitals for inverses, \({}^g w=gwg^{-1}\), \(r=\mathtt{XyyxYYY}\), \(s=\mathtt{YxxyXXX}\), \(h=\mathtt{XyyyxYYYY}\) and \(t=\mathtt{yXXyx}\). The signed native pair is \((r,s)\) and \(K_3=(h,t^{-1})\). Set \(u=y^6X,\ f=Xy^{24}xy,\ z=f^{-1}uf\). The unreduced template of \(W'=u^3 z^{-2}\) is \(u\,u\,u\,f^{-1}u^{-1}u^{-1}f\). Adjacent-inverse cancellation gives the following based word, concatenating both lines.

~~~text
yyyyyyXyyyyyyXyyyyyyXYXYYYYYYYYYYYYYYYYYYYYYYYY
xxYYYYYYxYYYYYYXyyyyyyyyyyyyyyyyyyyyyyyyxy
~~~

The based and cyclic lengths are both 89, the exponent row is \((-1,6)\), and the SHA-256 of the literal letters is `3be26fc61514d613ac192ebc0090c23bed9370616a80ca6890280d4eeaf08c45`.

Write \(B_n=\langle x,y\mid X y^n x=y^{n+1}\rangle\), \(n=2,3\). The image of \(f\) is \(y^b\) with \(b=24(n+1)/n+1\), giving \(b=37,33\), respectively. Substituting this in the two slots gives
\[
 W_b'=y^6X y^6X y^6X y^{-b}x y^{-6}x y^{b-6}.
\]
For a cyclic word with letters \(T_i\) and following gaps \(d_i\), use \((p_i,q_i)=(n,n+1)\) for \(T_i=x\) and \((p_i,q_i)=(n+1,n)\) for \(T_i=X\). Thus \(T_i y^{q_i}=y^{p_i}T_i\). Replacing each \(T_i\) by \(y^{p_i k_i}T_i y^{-q_i k_i}\) gives new cyclic gaps \(d_i-q_i k_i+p_{i+1}k_{i+1}\), and conjugates the resulting cyclic spelling by \(y^{p_1k_1}\) in the based product.

| Quotient | Prefix for rotation | Stable letters | Old gaps | Insertion slopes \(k_i\) | New gaps |
| --- | --- | --- | --- | --- | --- |
| \(B_2\) | \(P=(y^6X)^3y^{-37}\) | \(x,x,X,X,X\) | \((-6,37,6,6,-37)\) | \((32,51,39,24,14)\) | \((0,1,0,0,-1)\) |
| \(B_3\) | \(P=y^6\) after pinch | \(X,X,x\) | \((6,-44,33)\) | \((22,15,30)\) | \((0,1,1)\) |

In \(B_2\) the new spelling is \(ysy^{-1}\) and \(p_1k_1=64\). Undoing the rotation gives \(W'=C_r s C_r^{-1}\) with \(C_r=P y^{65}=(y^6X)^3y^{28}\). In \(B_3\) first pinch \(Xy^{-33}x\) to \(y^{-44}\) in the literal expression. Then \(W_b'\) becomes \(y^6Xy^6Xy^{-44}xy^{27}\). The table gives \(Yty\) with \(p_1k_1=88\), so undoing rotation gives \(W'=C_h t C_h^{-1}\) with \(C_h=y^{93}\).

For an explicit based path, use the local identity \(E(T,k)=T y^{qk}T^{-1}y^{-pk}\). With the held relator \(R_n=Xy^nx y^{-(n+1)}\), one has \(E(X,1)=R_n\) and \(E(x,1)={}^{x}R_n^{-1}\). For \(k>0\), expand \(E(T,k)\) as the ordered product of \({}^{y^{pj}} E(T,1)\) for \(j=0,\ldots,k-1\). For \(k<0\), expand it as the ordered product of \({}^{y^{pj}}E(T,1)^{-1}\) for \(j=-1,\ldots,k\) decreasing. Each identity holds by free cancellation. At the two \(f\)-slots the local defect old times inverse new is \(E(X,24/n)\) for \(f\) and \({}^{y^{-b}}E(X,24/n)^{-1}\) for \(f^{-1}\). At the \(B_3\) pinch use \(E(X,-11)\). At each cyclic slide use its displayed \(E(T_i,k_i)\) in order, with \(P\) and \(P^{-1}\) still surrounding the rotated word.

If \(O=\ell\,\mathrm{old}\,D\) is the live word and \(K=\mathrm{old}\,\mathrm{new}^{-1}\), right multiplication by \({}^{O^{-1}\ell}K^{-1}\) changes \(O\) to \(\ell\,\mathrm{new}\,D\). Expand \(K^{-1}\) by reversing and inverting its local factors. I checked each based equality by a cancellation stack. For the source, conjugate \(s\) by \(C_r\), then reverse and invert the ordered list from \(W'\) to \(C_r s C_r^{-1}\). For the target, follow the list to \(C_h t C_h^{-1}\), conjugate the partner by \(y^{-93}\) and invert it. The normal factors below are expanded by arranging and then restoring the held signed relator, with exactly one partner multiplication per factor.

| Based path | Positive / negative factors | Conjugations | Inversions | Right multiplications | Moves | Peak total / single |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| \((r,s)\to(r,W')\) | \(89/95\) | 24471 | 190 | 184 | 24845 | \(457/271\) |
| \((h,W')\to(h,t^{-1})\) | \(49/45\) | 16899 | 91 | 94 | 17084 | \(600/337\) |
| \(K_3\to(\mathtt{xyxYXY},\mathtt{xxxYYYY})\) | — | 37 | 5 | 5 | 47 | \(23/14\) |

I separately replayed the E70 stream using the same cancellation stack, which checked every factor, move and boundary record. Its path uses the inverse of each displayed conjugator and reduces the full based defects by successive HNN pinches. Both factor counts agree with the independent construction, and the whisker lengths differ. E70 uses 38,481 source moves and 31,354 target moves. The corresponding peak total lengths are 563 and 891. The two E70 stream segment digests are `f17f5d5b388e0a6eecdf223c72cc0caecc3a38cec222a77c60227747699971e1` and `64180f7a00f06812ff00b1d7c76f636844948defa5053aef441c5cf5c2739bb1`. [E70 checker](../numerics/e70_exceptional_partner.py)

The original suffix starts at the exact ordered pair \((\mathtt{XyyyxYYYY},\mathtt{XYxxY})\). Every receipt state replays. At reverse product steps \(5,18,22,35,38\), the operands agree with the based reductions of \(RgSg^{-1}\) and \(gS^{-1}g^{-1}\) for the original forward edge. Their product is the exact \(R\). The terminal pair encodes \(xyx=yxy,\ x^3=y^4\) in the original basis. [E23 suffix](../../../05_certificates/numerics/e23_k3_control_receipt.json)

## Full signed stabilizer

Normalize by \(x\mapsto ab^6,\ y\mapsto b\), whose inverse sends \(a\mapsto xy^{-6}, b\mapsto y\). The normalized row is \((-1,0)\). The cyclically reduced image \(Q\) has 74 letters of type \(b^{\pm1}\) and nine of type \(a^{\pm1}\). Every signed stabilizer has generator rows \((\epsilon,0),(j,\delta)\), with \(\epsilon,\delta=\pm1\), and target orientation \(\epsilon\). Take the lifts \(a\mapsto a^\epsilon,\ b\mapsto a^j b^\delta\). The rank-two basis theorem makes any other lift of those rows inner-equivalent. [Kassel–Reutenauer, Theorem 3.2 and Corollary 3.3(a)](https://arxiv.org/pdf/math/0507219#page=17)

For a cyclic gap \((s,m,t)\) between successive \(b\)-signs with intervening \(a^m\), the new exponent is \(\epsilon m+j(s+t)/2\). For opposite signs \(m\ne0\) and its magnitude is fixed. If a same-sign gap becomes zero, the resulting \(b\)-letters still have equal signs. Thus all 74 \(b\)-letters survive. The opposite-sign gaps contribute seven to the length, and the same-sign gaps have 68 instances of \(sm=0\) and two of \(sm=1\). The cyclic length is exactly
\[
 81+68|j|+2|j+\epsilon|\ge83+66|j|.
\]
Hence \(j=0\). Same-sign gaps of exponent \(+1\) occur only at positive pairs, and exponent \(-1\) only at negative pairs. Flipping \(b\) alone gives a negative equal-sign gap of exponent \(+1\), absent in the original orientation. Flipping \(a\) alone gives a positive equal-sign gap of exponent \(-1\), absent in the required inverse orientation. Flipping both requires equality with the ordinary reversal up to rotation, but \((+,2,-)\) occurs once and \((-,2,+)\) never occurs. Literal substitutions and rotation tests confirm only \((\epsilon,\delta,j)=(1,1,0)\). The full signed stabilizer is \(\operatorname{Inn}(F_2)\).

## Actual exceptional intersection and the shifted constraint

In the basis \(u=y^6X,y\) put \(u_i=y^iuy^{-i}\). Since \(x=u^{-1}y^6\), the frozen \(f,z\) become
\[
 f=u_{-6}u_{18}^{-1}y^{25},\qquad
 z=u_{-7}u_{-31}^{-1}u_{-25}u_{-31}u_{-7}^{-1}.
\]
In the Magnus base on the interval \([-31,0]\) write \(a=u_{-31}, b=u_{-7}, c=u_{-25}, k=u_0\) and \(S=\{u_{-30},\ldots,u_{-1}\}\setminus\{c\}\). Replacing \(c\) by \(z=b a^{-1}c a b^{-1}\) has the inverse \(c=a b^{-1}z b a^{-1}\). The base is
\[
 B=\langle a\rangle * (J*F(S)),\qquad J=\langle k,z\mid k^3=z^2\rangle.
\]
The factor \(J\) is the amalgam of its two infinite cyclic subgroups along \(E=k^3=z^2\). Its amalgam normal form proves that \(\langle k\rangle\cap\langle z\rangle=\langle E\rangle\) and that \(E\) has infinite order.

Let \(K=\langle k\rangle*F(S)\), \(D=\langle z\rangle*F(S)\) inside \(J*F(S)\). Their intersection is \(\langle E\rangle*F(S)\), since each \(J\)-syllable of a word in both is in the cyclic intersection just computed. The adjacent indexed subgroups are
\[
 L=\langle a\rangle*D,\qquad R=K*\langle c\rangle.
\]
For \(L\), the change of letter \(z\leftrightarrow c\) is a free-basis conjugation among the displayed generators. For \(R\), rewriting each nonzero \(c^m\) as \(a(b^{-1}z^m b)a^{-1}\) keeps an alternating reduced \(K,\langle c\rangle\) word reduced in \(\langle a\rangle*(J*F(S))\). The middle terms \(b^{-1}z^m b\) belong to \(D\). Thus an \(R\)-word belongs to \(L\) exactly when all its \(K\)-syllables belong to \(D\). It follows that
\[
 C=L\cap R=F(\{u_{-30},\ldots,u_{-1}\})*\langle E\rangle .
\]
These decompositions also verify that \(L,R\) are free on their full indexed bases. The shift \(\sigma(u_i)=u_{i+1}\) gives the HNN extension by \(y\), whose presentation eliminates the indexed letters to recover the actual quotient by \(W'\).

With \(p=u_{-6}u_{-4}^{-1}\), \(q=u_{-6}u_{-3}^{-1}\), the two partners are \(pY,qY\). Both have stable exponent \(-1\), excluding inversion. If there is a conjugator, choose one of least stable length. A last stable \(y\) in it can pinch only with the central \(Y\) on the left, allowing shortening by multiplication on the right by \(pY\). A last stable \(Y\) can pinch only on the right, allowing shortening by \((pY)^{-1}\). With no pinch the purported conjugate has stable length greater than one. Thus the conjugator \(g\) lies in \(B\); rearranging the equation forces \(g\in R\), \(\sigma^{-1}(g)=q^{-1}gp\in L\cap R\), and then \(g\in C\) as well. This is the length-one reduction of E68 applied to the computed exceptional intersection. [Britton, Lemmas 3–4](https://doi.org/10.2307/1970200) · [Length-one reduction](E68_MAGNUS_INTERSECTION_REPLAY.md#the-length-one-comparison-and-free-lift)

In the free alphabet of \(C\), denote the exponent of \(E\) in \(g\) by \(\beta\), and those of the shared letters by \(\alpha_i\). In the free basis of \(R\), \(E=u_0^3\), and shifting down sends it to \(u_{-1}^3\) in \(L\). In the free basis of \(L\), \(E=b a^{-1}c^2 a b^{-1}\) contributes two to the exponent of \(u_{-25}\) and zero elsewhere. Summing the abelianized shifted equation in \(L\) gives \(\sum\alpha_i+3\beta=\sum\alpha_i+2\beta\), hence \(\beta=0\). The \(u_{-31}\) coordinate gives \(\alpha_{-30}=0\), and then \(\alpha_{i+1}=\alpha_i+\mathbf1_{i=-3}-\mathbf1_{i=-4}\) for \(-30\le i\le-2\). Thus \(\alpha_{-3}=-1\), and the other shared exponents are zero. An exponent sum of zero allows actual exceptional letters. The finite witness below supplies the exclusion. E72 develops a separate class-two obstruction to the shifted equation. [E72 shifted comparison](E72_EXCEPTIONAL_EQUATION_REPLAY.md)

## Exact finite separation

A search with companion \(x\) and determinant-one lifts of tested trace triples found a witness in \(\mathrm{SL}_2(\mathbf F_{19})\). I evaluated the actual signed letters separately in the assignment below, using row-major matrices and checking determinants and inverse traces.

| Word | Image | Trace |
| --- | ---: | ---: |
| \(x\) | \((0,18,1,2)\) | 2 |
| \(y\) | \((10,12,3,17)\) | 8 |
| \(u\) | \((15,10,7,6)\) | 2 |
| \(f\) | \((12,11,0,8)\) | 1 |
| \(z\) | \((3,15,1,18)\) | 2 |
| \(u^3=z^2\) | \((5,11,2,16)\) | 2 |
| \(W'\) | \((1,0,0,1)\) | 2 |
| \(r\) | \((12,12,2,10)\) | 3 |
| \(h\) | \((18,4,18,3)\) | 2 |

Here \(u\) has order 19 and \(z=u^{11}\). The commutator of \([x,y]\) and \(x[x,y]x^{-1}\) is \((14,12,15,17)\), which is noncentral, so even the projective image is nonmetabelian. Squared traces \(9,4\) separate the partner images up to conjugation and inversion in \(\mathrm{PSL}_2(\mathbf F_{19})\). In particular the displayed linear representation already separates the signed classes in the actual quotient. I also checked the E70 assignment by evaluating the literal signed words. Its \(x\) is the same, its \(y=(2,3,10,6)\), and its partner images are \((7,16,16,15)\), \((1,9,0,1)\). The two assignments are conjugate by \((1,9,10,2)\) of determinant 7, which commutes with the specified \(x\) and carries the E70 image of \(y\) to the one in the table. [E70 checker](../numerics/e70_exceptional_partner.py)

In a middle block holding \(W'\), multiplying the partner by any conjugate of \(W'\) preserves its image in the middle quotient. Relative basis changes returning to the same signed class act there by an inner automorphism by the stabilizer computation. The two distinct trace classes rule out this block with the specified endpoint identifications. The exceptional intersection is realized at this common partner, but the intersection condition does not imply conjugacy. Other middle words, smooth recognition and transport of the original marks remain open.

**Successor input only.** For \(f_*=(x^2y^{-144}X^2)(Xy^{-36}x)(xy^{84}X)y^{99}\), \(z_*=f_*^{-1}uf_*\), and \(W_*=u^3z_*^{-2}\), the four displayed factors project to powers of \(y\) with exponents \((-64,-54,56,99)\) in \(B_2\) and \((-81,-48,63,99)\) in \(B_3\). The sums are \(37\) and \(33\). In the basis \(u=y^6X,y\), the \(y\)-exponent of \(f_*\) is \(3\). Free reduction gives based lengths \(371\) for \(f_*\) and \(775\) for \(W_*\). Literal evaluation modulo \(19\) gives \(W_*=(12,8,16,6)\) in the E70 assignment and \(W_*=(13,1,7,5)\) in the E71 assignment, in row-major order. Both matrices are noncentral. [B24 successor input](../notes/B24_EXCEPTIONAL_SHIFT_EQUATION.md)
