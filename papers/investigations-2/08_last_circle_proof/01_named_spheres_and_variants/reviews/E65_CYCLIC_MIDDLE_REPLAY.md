# NSV-E65 · Independent replay of the common partner with cyclic finite images

29 November 2026 UTC. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed E replay at base `7d7a0b949290`, with actual serving variant and effort unavailable. The input is the original coordinate-framed minus \(n=2\) presentation and the exact \(K_3\) suffix. I reconstructed both signed comparisons, a separate elementary ledger, the normalized signed stabilizer and the finite-image argument before checking the E64 stream. The frozen request, E64 checker and E23 receipt have SHA-256 prefixes `23a6e61decdfd300`, `310e7ed7d50742b7\) and `a483dc206afe28f09\) at comparison. [Frozen R39 request](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) · [E64 derivation](../notes/E64_CYCLIC_MIDDLE_LEDGERS.md) · [E64 exact checker](../numerics/e64_cyclic_middle.py) · [E23 receipt](../../../05_certificates/numerics/e23_k3_control_receipt.json)

Both outer legs reach the same literal 123-letter partner \(V\) with the specified signs, and the exact signed 47-move suffix reaches the \(\mathrm{AK}(3)\) pair. The signed stabilizer of \(V\) is inner. Every homomorphism from the middle quotient to a finite group has cyclic image and sends \(r\) and \(h\) to the same element. The actual conjugacy problem in the middle quotient is examined separately in E66.

## Literal word and outer conjugators

Use uppercase inverses, \({}^c w=cwc^{-1}\), \(r=\mathtt{XyyxYYY}\), \(s=\mathtt{YxxyXXX}\), \(h=\mathtt{XyyyxYYYY}\), and \(t=\mathtt{yXXyx}\). Thus the ordered native signed pair is \((r,s)\) and \(K_3=(h,t^{-1})\). The native \(y\) inversion and the two based relator conjugations are as checked in E50. Set \(u=y^6X\), \(f=Xy^{18}xy^{-4}\), \(z=f^{-1}uf\) and \(V=u^2z^{-1}u^{-1}z\). Adjacent-inverse reduction gives the following literal word, concatenating the three lines.

~~~text
yyyyyyXyyyyyyXyyyyXYYYYYYYYYYYYYYYYYYxxYYYYYY
XyyyyyyyyyyyyyyyyyyxYYYYxYYXYYYYYYYYYYYYYYYYYY
xyyyyyyXXyyyyyyyyyyyyyyyyyyxYYYY
~~~

Its length is 123, its cyclic length 115, its exponent row \((-1,6)\), and its SHA-256 `b676528089caabdd30bde076418a31b8bb038fa5131a9112896c1b519609bbb5`. [Signed native conventions](E50_X_WHISKER_REPLAY.md#based-words-and-signed-paths)

Write \(B_n=\langle x,y\mid Xy^nx=y^{n+1}\rangle\) for \(n=2,3\), so the defining based relators are \(r,h\). In \(B_n\), the original \(f\) becomes \(y^{b}\) with \(b=18(n+1)/n-4\), which is 23 for \(n=2\) and 20 for \(n=3\). Substituting in all four occurrences of \(f^{\pm1}\) in the expanded word gives
\[
 V_b=y^6X y^6X y^{-b}x y^{b-6}x y^{-b}X y^b .
\]
For a cyclic representative with stable letters \(T_i\) and following gaps \(d_i\), use coefficients \((p_i,q_i)=(n,n+1)\) for \(T_i=x\) and \((n+1,n)\) for \(T_i=X\). Thus \(T_i y^{q_i}=y^{p_i}T_i\). Replacing \(T_i\) by \(y^{p_i k_i}T_i y^{-q_i k_i}\) gives new cyclic gaps \(d_i-q_i k_i+p_{i+1}k_{i+1}\). The resulting based product is \(y^{p_1 k_1}\) times the new cyclic spelling times \(y^{-p_1 k_1}\).

| Quotient | Prefix \(P\) for rotation by \(P^{-1}\) | Stable letters | Old gaps | \(k_i\) | New gaps |
| --- | --- | --- | --- | --- | --- |
| \(B_2\) | \(y^6X y^6X y^{-23}\) | \(x,x,X,X,X\) | \((17,-23,29,6,-23)\) | \((7,2,10,-3,-4)\) | \((0,1,0,0,-1)\) |
| \(B_3\) | \(y^6\) after the pinch below | \(X,X,x\) | \((6,-20,25)\) | \((-2,-3,4)\) | \((0,1,1)\) |

In \(B_2\) the new cyclic spelling is \(ysy^{-1}\), and \(p_1 k_1=14\). Undoing rotation gives \(V=C_r s C_r^{-1}\) with \(C_r=P y^{15}=y^6X y^6X y^{-8}\). In \(B_3\) first replace the terminal \(x y^{-20}X\) of \(V_b\) by \(y^{-15}\). This leaves \(y^6X y^6X y^{-20}x y^{19}\). The table then gives the cyclic spelling \(Yty\) with \(p_1 k_1=-8\). Undoing rotation gives \(V=C_h t C_h^{-1}\) with \(C_h=y^{-3}\). Both comparisons use the original ordered basis and the displayed orientation of the partner.

## Direct signed normal products and elementary replay

Here is an explicit decomposition rule for every local replacement in the preceding calculation. Let \(R_n=Xy^nx y^{-(n+1)}\) be the held based relator. For \(T\in\{x,X\}\) use \((p,q)\) as above and set \(E(T,k)=T y^{qk}T^{-1}y^{-pk}\). Then \(E(X,1)=R_n\) and \(E(x,1)={}^{x}R_n^{-1}\) are free-word identities. For \(k>0\), \(E(T,k)=\prod_{j=0}^{k-1}{}^{y^{pj}}E(T,1)\), in the stated order. For \(k<0\) the factors are \({}^{y^{pj}}E(T,1)^{-1}\) in order \(j=-1,-2,\ldots,k\). These formulas follow by cancellation in the free group.

For the four \(f\)-replacements, the unreduced template is \(u\,u\,f^{-1}u^{-1}f u^{-1}f^{-1}uf\). Take the occurrences from left to right. The local product old times inverse new is \(E(X,18/n)\) for \(f\), and \({}^{y^{-b}}E(X,18/n)^{-1}\) for \(f^{-1}\). For the \(B_3\) pinch use \(E(x,-5)\). For the cyclic slides use \(E(T_i,k_i)\) one stable letter at a time in increasing \(i\), leaving \(P\) and \(P^{-1}\) around that cyclic spelling. Each \(E\) in these rules expands into actual signed conjugates of \(R_n\).

Specifically, if the live word is \(O=\ell\,\mathrm{old}\,D\) and the local product is \(K=\mathrm{old}\,\mathrm{new}^{-1}\), right multiplication by \({}^{O^{-1}\ell}K^{-1}\) changes \(O\) to \(\ell\,\mathrm{new}\,D\). I reduced and checked that equality at each replacement, with the right-hand normal factors obtained by reversing and inverting the factors of \(K\) and conjugating each by \(O^{-1}\ell\). The four initial slots cost nine factors each in \(B_2\) and six each in \(B_3\). The subsequent counts are \(7,2,10,3,4\) in \(B_2\) and \(5,2,3,4\) in \(B_3\). This yields explicit right multiplication lists from \(V\) to \(C_r s C_r^{-1}\) and \(C_h t C_h^{-1}\).

Start the native path by conjugating \(s\) by \(C_r\), then reverse and invert the first list to reach \(V\). Start the target at \(V\), use its list, then conjugate the partner by \(y^3\) and invert it. I expanded a factor \({}^g R_n^\epsilon\) by arranging the held sign, applying the conjugating letters from right to left, multiplying the partner once, and undoing those changes to the held word. This gives the following independent elementary ledger summary.

| Path | Positive / negative factors | Conjugations | Inversions | Right multiplications | Moves | Peak total / single |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| \((r,s)\to(r,V)\) | \(28/34\) | 7694 | 68 | 62 | 7824 | \(435/265\) |
| \((h,V)\to(h,t^{-1})\) | \(21/17\) | 4905 | 35 | 38 | 4978 | \(423/259\) |

E64 obtains a separate ledger by reducing the based defects by leftmost HNN pinches. Its source conjugator toward \(s\) is \(C_r^{-1}\). Its target conjugator toward \(t\) is \(yXXy^9xy^{-6}xy^{-6}\), which reduces to \(y^3\) in \(B_3\) by pinching \(Xy^9x\) and then \(Xy^6x\). I replayed every E64 stream record by an independent adjacent-inverse stack. The source and target ledgers used 48 and 38 signed factors and 6750 and 5905 elementary moves, respectively. At each multiplication the held word was the recorded signed conjugate, and each factor block restored it before the next. The two actual stream digests are `081b438aeadc90238f909e8426e8fdf0f1d63663537122e600a0ba4980f772c1` and `0aa59f2077ef28357f8a1cd40a6b0665b53d429a574b6b82f1ed60c8edeb4e30`. The distinct counts come from the two explicit certificates for the same based endpoints. [E64 checker](../numerics/e64_cyclic_middle.py)

At the exact \(K_3=(\mathtt{XyyyxYYYY},\mathtt{XYxxY})\), the original E23 receipt replays with 37 conjugations, five inversions and five right multiplications. I verified each operand of the reversed products at steps \(5,18,22,35,38\). For the forward receipt’s \(R,S,g\) the operands are the based reductions of \(RgSg^{-1}\) and \(gS^{-1}g^{-1}\), with product the exact based \(R\). The endpoint is \((\mathtt{xyxYXY},\mathtt{xxxYYYY})\), giving \(xyx=yxy,\ x^3=y^4\) in the same basis. [E23 signed suffix](../../../05_certificates/numerics/e23_k3_control_receipt.json)

## Signed stabilizer and finite image

Normalize \(x\mapsto ab^6,\ y\mapsto b\), with inverse \(a\mapsto xy^{-6}, b\mapsto y\). The row becomes \((-1,0)\). The freely and cyclically reduced image \(W\) has 104 letters of type \(b^{\pm1}\) and 13 of type \(a^{\pm1}\). Every signed stabilizer has generator rows \((\epsilon,0),(j,\delta)\), with \(\epsilon,\delta\in\{1,-1\}\), and must send \(W\) to the orientation \(\epsilon\). The lifts \(a\mapsto a^\epsilon,\ b\mapsto a^j b^\delta\) cover these rows up to simultaneous inner conjugation by the rank-two basis theorem. [Kassel–Reutenauer, Theorem 3.2 and Corollary 3.3(a)](https://arxiv.org/pdf/math/0507219#page=17)

For the cyclic gap \((s,m,t)\) between two consecutive \(b\)-signs separated by \(a^m\), the new gap exponent is \(\epsilon m+j(s+t)/2\). Opposite-sign gaps have nonzero exponents and stay nonzero. A vanishing same-sign gap joins equal-sign \(b\)-letters. The independently reduced \(W\) has opposite-sign gap lengths summing to 9, and among same-sign gaps there are 92 instances of \(sm=0\) and four of \(sm=1\). Its new cyclic length is
\[
 113+92|j|+4|j+\epsilon|\ge117+88|j|,
\]
so \(j=0\). I confirmed the formula by literal substitution for all four sign pairs at every \(|j|\le117\). For \(j=0\), flipping \(b\) alone gives negative equal-sign gaps of exponent \(+1\) where the original has none. Flipping \(a\) alone gives positive equal-sign gaps of exponent \(-1\), absent from the target \(W^{-1}\). Flipping both would require cyclic equality between \(W\) and its ordinary letter reversal. The gap \((+,-2,-)\) occurs once, and its reversal \((-,-2,+)\) never occurs. Cyclic rotation testing confirms that only the identity sign choice preserves the required class. Thus the entire signed stabilizer in \(\operatorname{Aut}(F_2)\) is inner.

For any finite image of \(F(x,y)/\langle\!\langle V\rangle\!\rangle\), the images of \(u,z\) have the same order \(N\) because \(z=f^{-1}uf\). The relation \(V=1\) gives \(z^{-1}uz=u^2\). Thus conjugation by \(z^{-1}\) acts on the cyclic subgroup generated by \(u\) by doubling, so \(N\) is odd and the order of doubling divides \(N\). If \(N>1\), take its least prime divisor \(p\). Reduction mod \(p\) shows that the order of 2 in \((\mathbb Z/p)^\times\) divides both \(N\) and \(p-1\). Every prime divisor of \(N\) is at least \(p\), so that order is 1. This would force \(2\equiv1\pmod p\), a contradiction. Therefore \(N=1\) and \(x=y^6\) in the finite image. The image is cyclic, and both \(r\) and \(h\) evaluate to \(y^{-1}\).

The two outer ledgers and exact suffix are checked. A route through this specified middle class still requires conjugacy of \(r\) and \(h\) in the actual quotient. A relative basis change returning to this signed class induces an inner action by the stabilizer calculation. Finite images give no separation there. The separate infinite-middle calculation is recorded in E66. Smooth recognition and transport of the original marked belts, framings and puncture remain outstanding. [E66 infinite-middle calculation](../notes/E66_INFINITE_MIDDLE.md)
