# SP4-ACG E18 · Exterior basing at the first padded block

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Source checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0`. The lead selected GPT-6.2 Astra at ultra effort and requested GPT-6.2 Sol at ultra effort for this bounded execution. The runtime identifies Codex in the GPT-6 family. Independently served variant, effort and tier are unavailable. Input Git blobs were `4904c7ab89c34c9e73a2a03247e76855ad3873ac` for the freeze, `1abd64ff7eea125d1a0f38af2f9f78801d600c32` for B07, `40d8e61145ab09115e5459858c2592282be8f647` for E17 and `0976e6b749768a0675c966981c927364fa1ed9e5` for E01. The calculation is by reduced words and group identities. [E18 freeze](../research-progress/handoffs/B08_E18_E19_EXTERIOR_20261202.md) · [B07](B07_FOUR_CHANGES.md) · [E17](../reviews/E17_FOUR_CHANGES.md) · [Counting witness](E01_COUNT.md)

**Result.** Ordered translates of the positive-negative pair telescope for every donor. The constant relative basing in the literal test gives

\[
\phi([xW^k y,W^N])=0\qquad(k,N\ge2),
\]

so repeated copies of that pair inject no growing scalar error on the frozen subsequence \(k=N(N+2)\). The full four-change word equations remain open.

## Ordered translates

Use \({}^t b=tbt^{-1}\), \([b,s]=bsb^{-1}s^{-1}\), and a fixed donor \(b\) in the other slot. For \(i=0,\ldots,R-1\), the positive and negative right products by \({}^{s^i}b\) and \({}^{s^{i+1}}(b^{-1})\) inject \({}^{s^i}[b,s]\). Temporarily rebase the donor for each product and restore it between products. In this chronological order adjacent factors cancel, giving

\[
\prod_{i=0}^{R-1}\bigl({}^{s^i}b\bigr)\bigl({}^{s^{i+1}}(b^{-1})\bigr)
=b\,{}^{s^R}(b^{-1})=[b,s^R].
\]

The inverse uses the inverse multipliers in reverse order, with the same zero-cost restorations. For the normalized homogeneous witness \(\psi_k=\phi-\phi(V_k)\operatorname{exp}_x\) of B07, write \(D=D(\phi)=D(\psi_k)\). The net donor exponent of the block is zero. Its total scalar error for any starting receiver \(a\) is \(\psi_k(a[b,s^R])-\psi_k(a)\), of magnitude at most \(2D\). One \(D\) comes from the defect on this product. The other bounds \(|\psi_k([b,s^R])|\) because \(b s^R b^{-1}\) and \(s^{-R}\) have opposite \(\psi_k\)-values. The estimate holds for every \(R\ge0\) and arbitrary \(b,s\), including the frozen \(R=N,\ s=W^N\).

## Literal commutator count

Write \(X=x^{-1}\), \(Y=y^{-1}\), and \(P=xyxYX\). The pattern and its inverse in E01 are

\[
w=PyP^{-1}Y=xyxYXyxyXYXY,\qquad u=w^{-1}=yxyxYXYxyXYX.
\]

Let \(u_{\mathrm{tail}}\) be \(u\) with its initial \(y\) removed, and \(u_{\mathrm{head}}\) be \(u\) with its final \(X\) removed. For \(k,N\ge2\), the literal word of the tested commutator before reduction is

\[
xw^k y w^N Y u^k X u^N.
\]

At the first junction use \(w^k y=w^{k-1}PyP^{-1}\), then cancel \(P^{-1}P\) against the start of \(w^N\). The middle \(Y u^k\) reduces to \(u_{\mathrm{tail}}u^{k-1}\). These reductions give a reduced word. Cyclically trim its exterior \(x,X\) to obtain

\[
T=w^{k-1}(PyyP^{-1}Y)w^{N-1}u_{\mathrm{tail}}\,
u^{k-1}X u^{N-1}u_{\mathrm{head}}.
\]

Its exterior letters are \(x,Y\), so its powers are reduced. In particular the negative blocks on each side of the isolated \(X\) remain separate, and the last \(Y\) of \(u_{\mathrm{head}}\) followed by the first \(x\) of the next period creates a reduced junction.

Any two occurrences of \(w\) or \(u\) in a reduced word are disjoint. Two occurrences of \(w\) could overlap only if a proper nonempty suffix of \(w\) equalled a prefix. Such a suffix would start at position 3 or 7, the only internal \(x\)'s. Those candidates differ at letters 2 and 3, respectively. Reversal and inversion give the same conclusion for \(u\). An overlap of opposite patterns would identify a nonempty suffix of one pattern with its own inverse, since the other pattern starts with the inverse of that suffix. A nonempty reduced word cannot equal its inverse.

Each period of \(T\) exhibits \(k+N-2\) full aligned copies of \(w\) and the same number of \(u\). The overlap check confines any other occurrence to one of the gaps between these aligned copies. From the displayed word the gap lengths in a cyclic period are \(13,11,1,11\), apart from gaps of length zero between adjacent full copies. The length-13 gap is \(PyyP^{-1}Y\). Both length-12 windows inside it contain \(yy\), which is absent from both patterns. Thus all copies in every power \(T^n\) are the aligned copies, with equal disjoint counts of the two signs. By conjugacy invariance and the defining limit, \(\phi([xW^ky,W^N])=\phi(T)=0\). A homomorphism to \(\mathbb R\) vanishes on the commutator, so its \(\psi_k\)-value is zero as well.

## Consequence for the first pair test

With the literal \(b_1=xW^k y\) and \(s=W^N\), the same positive-negative pair repeated \(R\) times multiplies \(a\) by \([b_1,s]^R\). Homogeneity gives zero value on this entire multiplier. Its net donor exponent is zero, so the total scalar error has magnitude at most \(D\), uniformly in \(R,N,k\) and the based receiver. In the frozen padding, the proposed large error \(\delta_1=-N\) therefore cannot come from this repeated pair or the telescoping choice. If two extra negative products lie before or after the contiguous run of pairs, they increase the first-block error bound by at most \(2D\). Even if placed between whole pairs, they split the repeated or translated pairs into at most three runs. The corresponding full first-block bounds are then \(5D\) for repetition and \(8D\) for ordered translates, since each consecutive portion of the translates is a conjugate of a shorter telescope.

For the repeated test the same vanishing holds after a fixed common conjugation of \(b_1,s\), and after conjugating only the donor by an element that commutes with \(s\). Repeating the inverse pair gives the inverse commutator and the same bound. Replacing \(s\) by \(s^{-1}\) also preserves zero, since \([b,s^{-1}]=s^{-1}[b,s]^{-1}s\). Independently varying the relative basing across pairs, or changing the first partner update to produce a different literal donor, can change the cyclic-word calculation. The two tested pair arrangements do not settle the other scalar errors or the restored partner equation. [B07 error columns and shared word equations](B07_FOUR_CHANGES.md)
