# LCP-E47 · Smooth phase selection with prescribed end germs

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen request][request] specifies bounded GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable. Working checkout 7d7a0b949290 with the uncommitted [round 26][round] and the [E44 angular orientation][toric].

**Verdict.** The four strict phase inequalities in round 26 are necessary and sufficient with the given end germs and common real lift. A solution can be chosen with positive uniform phase clearance and slope on the entire middle interval. A one-sided Lipschitz mesh allowance certifies the inequalities.

## Sign and admissible phases

Write \(x=|W|^2\), \(\theta=\arg Z\), and \(\phi=\arg W\). Use \(v=d\theta\wedge dx\wedge d\phi\) on \(0<x<1\), in the outward orientation of E44. The graph of an allowed height \(t(x)\) inherits this orientation by projection. For the toric primitive \(F(x,t)d\theta+G(x,t)d\phi\), put \(\widehat F(x)=F(x,t(x))\), \(\widehat G(x)=G(x,t(x))\). The graph field determined by contraction with \(v\) is
\[
 K=\widehat G'\partial_\theta-\widehat F'\partial_\phi,\qquad
 ( \widehat F d\theta+\widehat G d\phi)(K)
 =\widehat F\widehat G'-\widehat G\widehat F'
 =|\widehat F+i\widehat G|^2\,\frac{d}{dx}\Theta(x,t(x)).
\]
The primes here include the height derivative through \(t(x)\). On each interior torus the field has constant angular coefficients, so the normalized angular area is an invariant probability. An exact gauge has zero mean there. On a full graph over \(S^3\) any primitive differs from the given primitive by an exact form. Thus a torus with nonpositive determinant rules out positive evaluation for any primitive, and its invariant mean witnesses the same obstruction. Strict positivity on all tori and on the prescribed end graphs gives an outward contact primitive and a strict positive lower bound for every invariant mean by compactness.

Let the closed middle strip be \(a\le x\le b\) with \(0<a<b<1\) and smooth bounds \(t_-(x)<t_+(x)\). The nonzero derivative \(\partial_t\Theta\) has a fixed sign. Order the phases of its two height boundaries as \(L(x)<U(x)\). The common real lift and strict height monotonicity give a smooth inverse for the height of a phase strictly between \(L\) and \(U\). Denote the lifted end germs by \(e_a,e_b\), and put \(A=e_a(a)\), \(B=e_b(b)\). They have positive derivative and are strictly within the allowed phases on sufficiently short middle-side intervals at the seams. This uses the specified positive end germs and the same real lift as the strip.

## Exact criterion and interpolation with margins

With \(A\in(L(a),U(a))\) and \(B\in(L(b),U(b))\), the criterion is
\[
 A<B,\quad A<U(y)\ (a\le y\le b),\quad
 L(x)<B\ (a\le x\le b),\quad
 L(x)<U(y)\ (a\le x\le y\le b).
 \tag{1}
\]
Necessity follows by comparing the endpoint and intermediate values of the strictly increasing phase \(\Phi(x)=\Theta(x,t(x))\) with its open pointwise bounds. The same-height pair in (1) includes the local allowed-width check.

For sufficiency let \(m>0\) be any common lower bound for the gaps in (1) and for \(A-L(a)\) and \(U(b)-B\). Such an \(m\) exists by compactness of \([a,b]\) and of the pair triangle. Pick \(a<a'<b'<b\) in the two end-germ intervals, sufficiently close to the seams to ensure the following:

- The end germs on \([a,a']\) and \([b',b]\) have phase clearance at least \(m/2\) and a common slope lower bound \(g>0\).
- Their inner values \(A'=e_a(a')\) and \(B'=e_b(b')\) differ from \(A,B\) by at most \(m/8\) respectively.

The compact germ intervals can include a short extension across \(a,b\), preserving the slope lower bound after decreasing it if necessary. For an upper bound \(D_e\) on both germ slopes and an upper bound \(D_b\) on both barrier Lipschitz constants, it suffices to choose each trimming distance below \(\min\{(b-a)/4,m/[8(1+D_e)],m/[2(1+D_e+D_b)]\}\) within those germ intervals. Set \(\sigma=\min\{g/2,m/[8(b-a)]\}>0\) and \(s(x)=\sigma(x-a')\). On \([a',b']\) define
\[
 \begin{aligned}
 P_-(x)&=\max\left\{A',\max_{a'\le u\le x}\big[L(u)-s(u)+m/8\big]\right\},\\
 P_+(x)&=\min\left\{B'-s(b'),\min_{x\le w\le b'}\big[U(w)-s(w)-m/8\big]\right\}.
 \end{aligned}
\]
Both envelopes are nondecreasing and Lipschitz. The original Lipschitz constants for \(L-s\) and \(U-s\) bound the corresponding running extrema, since a newly included or excluded segment has length at most the change in \(x\). Every term in \(P_+\) exceeds every term in \(P_-\) by at least \(5m/8\). For two barrier terms this uses \(u\le x\le w\), the pair gap \(m\), the drift cost at most \(m/8\), and the two barrier offsets \(m/8\) each. For comparisons involving \(A'\) or \(B'\), use their \(m/8\) changes and the corresponding endpoint gap in (1). Also \(P_-(a')=A'\) and \(P_+(b')=B'-s(b')\) by the clearance of the given germs.

Let \(\tau=(x-a')/(b'-a')\). The function
\[
 P_0(x)=s(x)+(1-\tau)P_-(x)+\tau P_+(x)
 \qquad (a'\le x\le b')
\]
has both required inner endpoint values. The mixture without \(s\) is nondecreasing: for \(x<y\), first increase both envelope arguments from \(x\) to \(y\) holding \(\tau(x)\) fixed, then increase the weight of the larger envelope. Therefore \(P_0(y)-P_0(x)\ge\sigma(y-x)\). Both envelopes lie between \(L-s+m/8\) and \(U-s-m/8\), so \(P_0\) has phase clearance \(m/8\). Extend \(P_0\) by the original germ on each side, including short intervals across \(a,b\). The extension is continuous and Lipschitz with the same slope lower bound. A Lipschitz bound \(K\) is the maximum of \(1\), the two germ slope suprema, and
\[
 \sigma+\max\{\operatorname{Lip}(L-s),\operatorname{Lip}(U-s)\}
       +\frac{\sup_{[a',b']}(P_+-P_-)}{b'-a'}.
\]

Let \(P_\varepsilon\) be its convolution with a nonnegative unit-mass smooth kernel supported in \(|x|\le\varepsilon\), with \(\varepsilon\) within the extension width. On \([a,b]\) it satisfies \(P_\varepsilon'\ge\sigma\), since the finite-difference slope inequality survives convolution, and \(\|P_\varepsilon-P_0\|_\infty\le K\varepsilon\). Choose a fixed smooth \(0\le\chi\le1\) equal to one in a neighborhood of \([a',b']\) and zero near \(a,b\). Its transitions lie strictly in the smooth parts of the end germs. Then
\[
 \Phi=(1-\chi)P_0+\chi P_\varepsilon
\]
is smooth and agrees with the original germs on neighborhoods of both seams. In the transition regions its derivative is bounded below by \(\sigma-\|\chi'\|_\infty K\varepsilon\). Choose \(K\varepsilon\le m/16\) and \(K\varepsilon(1+\|\chi'\|_\infty)\le\sigma/2\). This gives the uniform margins
\[
 \Phi-L\ge m/16,\qquad U-\Phi\ge m/16,\qquad \Phi'\ge\sigma/2
 \quad\text{on }[a,b].
\]
The unique smooth height solving \(\Theta(x,t(x))=\Phi(x)\) agrees with the original height germs by invertibility. With \(M_t=\sup|\partial_t\Theta|\) on the fixed strip, its clearance in height is at least \(m/(16M_t)\). On the middle graph the determinant has lower bound \(\tfrac12\sigma\inf_{\rm strip}(F^2+G^2)>0\). The end graphs retain their given margins on their compact portions, including the axes. All constants depend on the chosen strip, lift and germs.

## Finite mesh test and scope

Suppose \(K_L,K_U\) bound the Lipschitz constants of \(L,U\). For grid nodes \(a=x_0<\cdots<x_N=b\) of maximum gap \(h\), a sufficient certified margin \(m\) is any positive lower bound for
\[
 \min\left\{
 B-A,\ A-L(x_0),\ U(x_N)-B,\
 \min_j(U(x_j)-A)-K_U h,\
 \min_i(B-L(x_i))-K_L h,\
 \min_{i\le j}\big(U(x_j)-L(x_i)\big)-(K_L+K_U)h
 \right\}.
\]
For the pair inequality, round \(x\) down to \(x_i\) and \(y\) up to \(x_j\). This preserves the order and moves each point at most \(h\). The one-variable tests follow by the corresponding single rounding. Certified lower bounds for the listed sample gaps may be used in place of exact samples. If only height and phase bounds are supplied, a Lipschitz bound for either phase barrier is \(\sup|\partial_x\Theta|+M_t\max(\operatorname{Lip}t_-,\operatorname{Lip}t_+)\). Whenever (1) holds, sufficiently fine exact meshes pass by compactness. A failed margin computation may be inconclusive, while a violated inequality at an allowed point or pair directly excludes a positive toric graph with these germs.

The selected graph is robust under a measured change of the identified graph trace. In the fixed outward unit round metric let its primitive and form be \(\alpha,\omega=d\alpha\), and let \(m_0=\min\alpha(K)>0\) with \(\iota_Kv_{\rm rd}=\omega\) for round volume \(v_{\rm rd}\). For a smooth closed form on an actual identified graph, put \(\delta=\|\widetilde\omega-\omega\|_{\infty,\mathrm{comass}}\). The [E37 primitive estimate][estimate] on \(S^3\) gives \(\widetilde\omega-\omega=d\beta\) with \(\|\beta\|_\infty\le(4/\pi)\delta\). The field difference has norm at most \(\delta\), so the evaluation of \(\alpha+\beta\) on the new field is positive if
\[
 \big[\|\alpha\|_\infty+(4/\pi)(\|K\|_\infty+\delta)\big]\delta<m_0 .
\]
This allows an identified nonsymmetric boundary form with the same oriented parametrization. The phase criterion itself concerns the stated toric strip and an actual collar and enclosing-ball parametrization when those are supplied. The given Gerig sphere and an arbitrary smooth type require their own geometric identification before a graph transfer.

[request]: ../research-progress/handoffs/REQUEST_E47_E48_PHASE_SELECTION_20261129.md
[round]: ../research-progress/REGISTER.md
[toric]: E44_TORIC_ENTRY_CHALLENGE_20261129.md#smoothness-orientation-and-helicity
[estimate]: E37_AVERAGED_PRIMITIVE_20261129.md
