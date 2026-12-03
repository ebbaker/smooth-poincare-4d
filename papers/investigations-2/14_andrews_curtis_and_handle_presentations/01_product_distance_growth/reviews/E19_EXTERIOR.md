# SP4-ACG E19 · Replay of the exterior first-block tests

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance at checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0`. The selected lead is `gpt-6.2-astra`/ultra and the bounded review specifies `gpt-6.2-sol`/ultra. Independently served variant, effort and tier are unavailable. Input Git blobs are `4904c7ab89c34c9e73a2a03247e76855ad3873ac` (B08 freeze), `8a8d029bde0359a20a82bc31ce73c13d7176ee76` (E18), `1abd64ff7eea125d1a0f38af2f9f78801d600c32` (B07), `40d8e61145ab09115e5459858c2592282be8f647` (E17) and `0976e6b749768a0675c966981c927364fa1ed9e5` (E01). This review independently reconstructs the word and error calculations and takes the counting witness and its defect bound from E01. [Freeze](../research-progress/handoffs/B08_E18_E19_EXTERIOR_20261202.md) · [E18](../notes/E18_EXTERIOR.md) · [B07](../notes/B07_FOUR_CHANGES.md) · [E17](E17_FOUR_CHANGES.md) · [E01](../notes/E01_COUNT.md)

**Verdict.** Both E18 bounds replay. With the literal first partner update, restoring the final partner forces the first padded block error to satisfy \(\delta_1=-N+O(D+1)\) for \(k=N(N+2)>0\), even if all later basings are unrestricted within the prescribed sign lists. The two tested arrangements have bounded \(\delta_1\) and cannot give the target for sufficiently large \(N\). For the first block with two additional negative products inserted between whole pairs, the bounds give exclusion for \(N\ge32\) for repeated constant pairs and \(N\ge44\) for translated pairs. The proof uses the specified arrangements of the first block. The arbitrary ambient first-block equations in B07 remain open.

## Multipliers and the homogeneous counts

Use the ordered basis of \(F(x,y)\), write \(X=x^{-1}\), \(Y=y^{-1}\), \(P=xyxYX\), and put \(H=PY\), \(W=[H,y]\), \(V_k=xW^k\). The E01 witness \(\phi\) is the homogeneous signed disjoint count for \(w=PyP^{-1}Y\) and \(u=w^{-1}\), with \(\phi(x)=\phi(y)=\phi(H)=0\), \(\phi(V_k)=k\) for \(k>0\), and \(2\le D=D(\phi)\le4\). Use \(\psi_k=\phi-k\operatorname{exp}_x\) on the positive domain. It is homogeneous and conjugacy invariant with the same defect, and agrees with \(\phi\) on commutators.

For fixed \(b,s\in F\), let \(b_i=s^ibs^{-i}\). The translated pairs contribute the ordered right multipliers \(b_i,b_{i+1}^{-1}\) for \(i=0,\ldots,R-1\). The adjacent factors \(b_i^{-1}b_i\) cancel, leaving \(b_0 b_R^{-1}=[b,s^R]\). Each pair can be realized by two products, conjugating and orienting the donor temporarily. The inverse uses the same factors inverted in reverse order. On any receiver \(a\), the signed error of this cancelling-sign block is \(\psi_k(a[b,s^R])-\psi_k(a)\). The \(\psi_k\)-values of \(b s^R b^{-1}\) and \(s^{-R}\) cancel, so \(|\psi_k([b,s^R])|\le D\). The block error is therefore at most \(2D\) in absolute value. A consecutive run beginning at \(i=j\) has multiplier \({}^{s^j}[b,s^R]\) for run length \(R\), with the same estimate.

For the repeated constant pair take the specified \(b=V_k y=xw^ky\) and \(s=W^N\). Before reduction, \([b,s]\) reads \(xw^k y w^N Y u^k X u^N\). Write \(u_{\rm tail}\) for \(u\) without its first letter and \(u_{\rm head}\) for \(u\) without its last. In the positive part, \(w^k y\) ends in \(P^{-1}\), which cancels the first \(P\) of the next power. In the transition to the negative part, \(Y\) cancels the first \(y\) of \(u^k\). The first \(x\) and last \(X\) of the reduced word cancel cyclically. The resulting cyclically reduced spelling is
\[
T=w^{k-1}(PyyP^{-1}Y)w^{N-1}u_{\rm tail}\,
u^{k-1}X u^{N-1}u_{\rm head}.
\]
Here \(k,N\ge2\), \(u_{\rm tail}\) starts in \(x\) and ends in \(X\), and \(u_{\rm head}\) starts in \(y\) and ends in \(Y\). The exceptional positive block starts in \(x\) and ends in \(Y\). These letters check the displayed boundaries, including the \(Yx\) between successive periods.

Any occurrence of \(w\) overlapping another \(w\) would match a proper suffix to a prefix. The only internal starts with \(x\) have beginnings `xY` and `xyX`, so neither matches. Inverse reversal excludes the same kind of border in \(u\). An overlap between \(w\) and \(u\) would force a nonempty reduced suffix to equal its own inverse as a word. Such a word would have either a self-inverse middle letter or an adjacent inverse pair at its middle. Thus each of the \(k+N-2\) aligned positive copies and \(k+N-2\) aligned negative copies per period rules out every occurrence meeting it except itself. Each remaining candidate lies entirely in one of the cyclic gaps of lengths \(13,11,1,11\). The two possible length-twelve windows in the first gap \(PyyP^{-1}Y\) contain `yy`, absent from both patterns. The same argument covers every junction in every positive power \(T^m\). Hence both disjoint counts equal \(m(k+N-2)\), and \(\phi([b,s])=\psi_k([b,s])=0\).

With fixed based multipliers \(b,{}^s(b^{-1})\), a contiguous run of \(R\) pairs multiplies the receiver by \([b,s]^R\). Its error is at most \(D\), because its multiplier has zero \(\psi_k\)-value by homogeneity. Common conjugation preserves the count, as does conjugating \(b\) by an element commuting with \(s\) while keeping \(s\) fixed. The inverse ordered pair negates the multiplier value, and \([b,s^{-1}]=s^{-1}[b,s]^{-1}s\) gives the same conclusion for an inverted \(s\). When the two additional negative products are inserted between whole pairs, the pairs form at most three uninterrupted runs. Each individual negative product has signed error at most \(D\). The full first-block bound is consequently \(5D\) for constant repetition or \(8D\) for translated pairs. With just one uninterrupted run the corresponding bounds are \(3D\) and \(4D\).

## Restoration makes the first block necessary

The B07 exit has source \((y,V_k)\), with \(\psi_k\)-values \((0,0)\). It must end in the signed classes of \((H^{-1},V_k)\) dictated by the terminal rows. Its oriented target values are \((k,0)\). The chronological update pattern is \(L,U^{-2},L,U^N,L,U^{-2},L,U^{-(N+5)}\), with the canceling sign pairs inside the two net \(-2\) blocks. Denote the four \(L\) errors by \(d_1,\ldots,d_4\) and the four first-slot block errors by \(\delta_1,e,\delta_2,g\). While the donor is held as a conjugacy class during each first-slot run, its scalar value stays fixed in the signed orientation. Thus each block error is the sum of its per-product errors. In particular, \(|d_i|\le D\), \(|e|\le ND\) and \(|g|\le(N+5)D\).

Let \(A_i\) and \(B_i\) be the scalar values after \(i\) complete \(L,U\)-blocks, with \(B_i\) unchanged by that block's \(U\)-run. Then \(B_i=B_{i-1}+A_{i-1}+d_i\) and \(A_i=A_{i-1}+z_i B_i+E_i\), with \((z_1,\ldots,z_4)=(-2,N,-2,-N-5)\), \((E_1,\ldots,E_4)=(\delta_1,e,\delta_2,g)\). Starting from zero gives
\[
\begin{aligned}
A_3&=(N+4)d_1-(N+3)\delta_1-(N+2)d_2-e-2d_3+\delta_2,\\
B_4&=d_1-\delta_1-d_2-d_3+\delta_2+d_4,\\
A_4&=A_3-(N+5)B_4+g.
\end{aligned}
\]
The terminal \(B_4=0\) requires \(\delta_2=\delta_1-d_1+d_2+d_3-d_4\), which eliminates the second padded block. Substitution yields
\[
k=(N+3)d_1-(N+2)\delta_1-(N+1)d_2-e-d_3-d_4+g.
\]

In the literal tested update, \(d_1=\psi_k(xw^ky)=-1\). Cancelling the terminal \(Yy\) and cyclically stripping the exterior \(x,X\) leaves \(w^{k-1}\) followed by \(P y\) and the length-four prefix of \(P^{-1}\). That ten-letter gap ends in \(Y\). The overlap exclusion shows that its powers have \(k-1\) positive copies per period and zero negative copies. Thus \(\phi(xw^ky)=k-1\), and \(\operatorname{exp}_x(xw^ky)=1\), as used.

It follows that
\[
\left|k+(N+2)\delta_1+(N+3)\right|\le (3N+8)D .
\]
For \(k=N(N+2)\) this bounds \(\delta_1+N\) by a constant depending only on \(D\). If a first-block arrangement gives \(|\delta_1|\le hD\), a necessary condition is
\[
N+1+\frac1{N+2}\le(h+3)D+\frac{2D}{N+2}.
\]
With \(D\le4\), this fails for \(N\ge32\) when \(h=5\) and for \(N\ge44\) when \(h=8\). This gives the stated exclusions while allowing arbitrary later basings and errors within their move counts. The test only covers the positive frozen subsequence and the stated first-block arrangements. Varying the relative basings between pairs or choosing a different literal donor changes the input to the word calculation.
