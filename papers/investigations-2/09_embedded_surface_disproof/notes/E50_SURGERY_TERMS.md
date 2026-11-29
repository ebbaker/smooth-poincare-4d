# ESD-E50 · Ordinary correction terms of all nonzero rational surgeries

29 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Actual serving model and effort unavailable. Bounded E execution on checkout `7d7a0b949290e23d1aeedcaeab9d703f263d0bf8`. The input is the full two-variable splitting from [E34](E34_SIGNED_TORSION.md) and its [signed E40 replay](../reviews/E40_TARGET_ROW_REPLAY.md), on the literal WEX diagram with PD SHA-256 `f8102835b2008bc535970e1ac34a868333d2ce338bed21b364bc0ac1c13e5348`. The calculation below uses \(\mathbb F_2\) throughout.

Let \(K\) be that signed \(16n68278\) in the ordinary outward-oriented \(S^3\), and \(O\) the unknot. For every coprime \(p,q>0\) and every \(0\le i<p\), the ordinary correction terms are

\[
\begin{aligned}
d(S^3_{p/q}(K),i_+)&=d(L(p,q),i),\\
d(S^3_{-p/q}(K),i_-)&=-d(L(p,q),i).
\end{aligned}
\]

Here \(i_+\) uses the positive Ozsváth–Szabó surgery labels in the Seifert framing, as used by Ni–Wu. The negative label \(i_-\) is pulled back from label \(i\) on the positive surgery of the mirror, with the same transport on \(O\) described below. Thus each equality is with the corresponding signed unknot surgery in matched labels. In particular, the integral homology sphere surgeries \(\pm1/q\) have \(d=0\).

## Filtration and tower maps

The input splits over \(\mathbb F_2[u,v]\) as a free generator \(z\) of \((A,M_w)=(0,0)\) and 24 unit boxes. Set \(v=1\), rename \(u=U\), and invert \(U\) to obtain the ordinary \(C=CFK^\infty(K;\mathbb F_2)\). Place \(U^n x\) at \((i,j)=(-n,A(x)-n)\). Before specialization, a homogeneous term \(u^b v^c y\) out of \(x\) has \(A(y)-b+c=A(x)\). After specialization it drops the two coordinates by \((b,c)\). This also carries the homogeneous splitting maps and homotopies to bifiltered ones. Each box is a unit square on \((x_1,Ux_2,x_3,Ux_4)\), with differential from the top-right to the sum of its two neighbors and from either neighbor to the bottom-left. These squares are acyclic over \(\mathbb F_2[U,U^{-1}]\). Their plus truncations can have finite homology, but their image from infinity is zero. [Hanselman, arXiv:2305.16271v1, §§2.2–2.3](https://arxiv.org/pdf/2305.16271#page=16)

For \(s\in\mathbb Z\), the tower in \(H_*(A_s^+)\), where \(A_s^+=C\{i\ge0\text{ or }j\ge s\}\), comes from \(z\) alone. Its bottom is \(U^{m_s}z\), with \(m_s=\max(0,-s)\), since \(U^n z\) survives exactly when \(n\le m_s\). The tower bottom in \(H_*(B^+)\) for \(B^+=C\{i\ge0\}\) is \(z\). On the towers with these respective bottoms, projection to \(i\ge0\) is multiplication by \(U^{m_s}\). For the other map, project to \(j\ge s\), apply \(U^s\) so the cut is \(j\ge0\), then use the \(U\)-equivariant equivalence with \(B^+\), which identifies the tower bottoms. Its exponent is \(s+m_s\). Consequently

\[
V_s(K)=\max(0,-s),\qquad H_s(K)=\max(0,s).
\]

Reflection dualizes the ordinary complex. The dual of each square is a square with both coordinates negated and corners reordered, and the dual free generator still has Maslov grading zero at \((0,0)\). The same exponents therefore apply to \(\bar K\). [Ni–Wu, arXiv:1009.4720v2, §2.1 and Remark 2.10](https://arxiv.org/pdf/1009.4720#page=4) · [Ozsváth–Szabó, *Holomorphic disks and knot invariants*, Proposition 3.7](https://arxiv.org/pdf/math/0209056#page=18)

## Surgery and reflection

Ni–Wu's Proposition 1.6 subtracts \(2\max\{V_{\lfloor i/q\rfloor},H_{\lfloor(i-p)/q\rfloor}\}\) from the correction term of the unknot filling \(L(p,q)=S^3_{p/q}(O)\) in the same positive label. Both inputs vanish since \(\lfloor i/q\rfloor\ge0\) and \(\lfloor(i-p)/q\rfloor\le-1\). This includes \(q>p\) without changing any labels. [Ni–Wu, arXiv:1009.4720v2, Proposition 1.6 and Remark 2.3](https://arxiv.org/pdf/1009.4720#page=3) · [Ozsváth–Szabó, *Knot Floer homology and rational surgeries*, §7.2](https://arxiv.org/pdf/math/0504404#page=42)

Transport the traversal under reflection. On the peripheral basis this gives \(\mu\mapsto-\bar\mu\), \(\lambda\mapsto\bar\lambda\), so \(-p\mu+q\lambda\) maps to \(p\bar\mu+q\bar\lambda\). The resulting orientation-preserving map \(\rho_K:S^3_{-p/q}(K)\to -S^3_{p/q}(\bar K)\) gives the precise negative label \(i_-^K=\rho_K^*\operatorname{rev}(i_+^{\bar K})\), where \(\operatorname{rev}\) is the orientation-reversal identification used in Floer duality. Apply the same definition with \(O\) to obtain \(i_-^O\). The equality for positive surgery on \(\bar K\) and \(d(-Y,\operatorname{rev}\mathfrak s)=-d(Y,\mathfrak s)\) give the negative formula. [Ozsváth–Szabó, *Absolutely graded Floer homologies and intersection forms for four-manifolds*, Proposition 4.2](https://arxiv.org/pdf/math/0110170#page=21)

## Concordance information

For each hand \(V_0=0\) gives \(\nu^+=0\). For \(0\le t\le2\) the filtration \((1-t/2)i+(t/2)j\) places the Maslov-zero generator \(z\) at zero. Every cycle representing its class has nonzero \(z\)-projection. By the filtered splitting the minimal filtration supporting that class is zero, hence \(\Upsilon_K=\Upsilon_{\bar K}\equiv0\). These bounds leave the ordinary disk question open. Involutive correction terms require the map \(\iota_K\) on the complex. For instance the figure-eight has a point-plus-box splitting and \(V_0=0\), yet \(\underline{V}_0=1\). The computation concerns only the original standard-\(S^3\) signed surgery input and its mirror needed for transport. [Hom–Wu, Definition 2.1 and Proposition 2.3](https://arxiv.org/pdf/1401.1565#page=4) · [Livingston, Definitions 5.1–5.2 and Corollary 6.2](https://msp.org/agt/2017/17-1/agt-v17-n1-p05-s.pdf#page=4) · [Hendricks–Manolescu, Theorems 1.5–1.7 and §8.2](https://web.stanford.edu/~cm5/hfi.pdf#page=53)
