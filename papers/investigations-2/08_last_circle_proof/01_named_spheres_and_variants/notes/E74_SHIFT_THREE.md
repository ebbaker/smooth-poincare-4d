# NSV-E74 · The shift-three exceptional middle

29 November 2026 (America/New_York), prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed E execution on checkout `373588cbba38`, using the literal B24 successor, the E70/E71 signed basis and the original E23 suffix. The packet recommends GPT-6.2 Sol / ultra. Actual serving settings are unavailable. [Frozen allocation](../research-progress/handoffs/REQUEST_NSV_ALLOCATION_20261129.md) · [Literal successor](B24_EXCEPTIONAL_SHIFT_EQUATION.md) · [Executable replay](../numerics/e74_shift_three.py)

Both prescribed signed outer paths for the 775-letter held word replay. Its adjacent Magnus intersection is exceptional and its full signed stabilizer is inner. The class-two conjugator equation has an integral solution. A representation in \(\mathrm{SL}_2(\mathbb F_{11})\) kills the held word and gives the two partners traces \(4\) and \(9\), excluding the join at the prescribed switches for every relative basis return preserving this signed held class.

## Literal support and exact outer paths

Use \(X=x^{-1}\), \(Y=y^{-1}\), and \({}^g w=gwg^{-1}\). The source is \((r,s)=(\mathtt{XyyxYYY},\mathtt{YxxyXXX})\) and the target entry is \(K_3=(h,t^{-1})\) for \((h,t)=(\mathtt{XyyyxYYYY},\mathtt{yXXyx})\). Set
\[
 u=y^6X,\qquad f_*=(x^2y^{-144}X^2)(Xy^{-36}x)(xy^{84}X)y^{99},\qquad
 z_*=f_*^{-1}uf_*,\qquad W_*=u^3z_*^{-2}.
\]
Free reduction gives based lengths \(371,747,775\) for \(f_*,z_*,W_*\). The based \(W_*\) is cyclically reduced, with exponent row \((-1,6)\) and SHA-256 `3ffe95136ab6d23c5126fab7270864eab114e690a9d852f314f8ee1742da9133`.

For \(u_i=y^iuy^{-i}\), substitution of \(x=u^{-1}y^6\) gives
\[
 f_* = u_0^{-1}u_6^{-1}u_{-138}u_{-144}u_{-150}u_{-186}^{-1}
       u_{-180}^{-1}u_{-96} y^3 .
\]
Put \(a=u_{-189},\ c=u_{-3},\ k=u_0,\ d=u_3\) and \(v=u_{-141}u_{-147}u_{-153}a^{-1}u_{-183}^{-1}u_{-99}\). Shifting the indexed prefix down by three gives \(c^{-1}d^{-1}v\), hence \(z_*=v^{-1}dc d^{-1}v\). The cyclically reduced indexed spelling is \(k^3v^{-1}dc^{-2}d^{-1}v\), with 19 indexed letters, support \(\{-189,-183,-153,-147,-141,-99,-3,0,3\}\) and width \(192\).

For \(B_n=\langle x,y\mid Xy^nx=y^{n+1}\rangle\), each of the two pinches in \(x^2y^{-144}X^2\) multiplies the exponent by \(n/(n+1)\). The other conjugations each give a single pinch and the final factor contributes 99.

| Quotient | Projections of the four factors, as \(y\)-exponents | Total | Based conjugator and result |
| --- | --- | ---: | --- |
| \(B_2\) | \((-64,-54,56,99)\) | 37 | \(a_s=y^{-28}(xy^{-6})^3,\ {}^{a_s}W_*=s\) |
| \(B_3\) | \((-81,-48,63,99)\) | 33 | \(a_t=y^{-93},\ {}^{a_t}W_*=t\) |

The projected spelling \(u^3y^{-b}xy^{-6}xy^{b-6}\) for \(b=37,33\) is exactly E70's. Its edge-slide calculation supplies the same based conjugators. New signed products were constructed from the literal defects \(s^{-1}{}^{a_s}W_*\) and \(W_*^{-1}{}^{a_t^{-1}}t\). The checker takes each leftmost Britton pinch, uses the E64 signed expansion in the held relator, and reverses and inverts the erasures. It verifies the free equality of each resulting normal product to its defect. [E70 conjugators](E70_EXCEPTIONAL_PARTNER.md) · [E64 pinch template](E64_CYCLIC_MIDDLE_LEDGERS.md)

| Held relation | Successive pinches as (first stable letter, intervening \(y\)-exponent) |
| --- | --- |
| \(r\) | \((X,-126),(X,36),(X,54),(X,-192),(X,-6),(x,-144),(x,-96),(X,-36),(x,84),(x,-117),(x,-72),(x,-42)\) |
| \(h\) | \((x,-84),(X,36),(x,144),(x,108),(X,6),(X,-36),(X,-48),(X,99),(x,88),(x,60),(X,192)\) |

After applying the first product to slot 2, conjugate by \(a_s^{-1}\). After applying the second product, conjugate by \(a_t\) and invert slot 2. This reaches the exact based \(K_3\) entry with \(t^{-1}=\mathtt{XYxxY}\). The changed outer ledgers and the 47-move E23 suffix were expanded and checked state by state. The executable regenerates them on demand, using the E30 reducer and its separate boundary-splice replay. [E30 stream](E30_SURVIVING_WORD.md) · [E23 receipt](../../../05_certificates/numerics/e23_k3_control_receipt.json)

| Expanded path | Positive / negative factors | Conjugations | Inversions | Right products | Moves | Peak total / single | Longest whisker |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| \((r,s)\to(r,W_*)\) | 202 / 208 | 369,461 | 416 | 410 | 370,287 | 2,497 / 1,663 | 829 |
| \((h,W_*)\to K_3\) | 132 / 128 | 210,977 | 257 | 260 | 211,494 | 3,239 / 1,709 | 850 |
| \(K_3\to(\mathtt{xyxYXY},\mathtt{xxxYYYY})\) | — | 37 | 5 | 5 | 47 | 23 / 14 | — |

The outer stream digests are `2d1bc40cfcd7704a50ed52de92df74fc70113e545aa21dd6a03d2489a6ab694f` and `dd2e398b7f56de0d70c384e0c7923798ff1644700bf411f395d940f3f46912a3`. The E23 receipt digest is `a483dc206afe28f09fdf89d6070b255b611e3e964022f6bd782db1e0acf44e41`. The complete NDJSON stream had 582,504 lines and 940,498,379 bytes, with SHA-256 `21b300d5a9a14e10aa790501dd1384bf2ee4b0050339f6383f83247941d76865`. The executable streamed and hashed all records without retaining them. The optional `--ledger` path writes the records to a new file.

## The intersection and the class-two equation

Let \(C_0=F(u_{-188},\ldots,u_2)\), \(L=\langle C_0,a\rangle\) and \(R=\langle C_0,d\rangle\) in the finite indexed base. Replace \(a\) by \(v=P a^{-1}Q\) with \(P,Q\in C_0\), then replace \(d\) by \(\tau=v^{-1}d\). The base is
\[
 G=J *\langle v\rangle,\qquad J=\langle C_0,\tau\mid \tau c^2\tau^{-1}=k^3\rangle .
\]
Here \(J\) is an HNN extension over \(C_0\) with the indicated isomorphism of infinite cyclic subgroups \(\langle c^2\rangle\) and \(\langle k^3\rangle\). Britton's lemmas give the embedding of \(C_0\) and the equivalence \(\tau C\tau^{-1}\in C_0\) if and only if \(C\in\langle c^2\rangle\) for \(C\in C_0\). [Britton, *The word problem*, Lemmas 3–4, pp. 20–21](https://doi.org/10.2307/1970200)

Now \(L=C_0*\langle v\rangle\) and \(R=C_0*\langle d\rangle\), since \(v\mapsto v\tau\) is an automorphism of \(G\) fixing \(J\). In a reduced word of \(R\), expand each \(d=v\tau\) and \(d^{-1}=\tau^{-1}v^{-1}\). Any \(C_0\) word between opposite signs is nontrivial. The intervening \(J\) factors for signs \(++\), \(--\), \(+-\), \(-+\) are \(\tau C\), \(C\tau^{-1}\), \(\tau C\tau^{-1}\), \(C\), respectively, and none is trivial. A word in \(L\) must have each such factor in \(C_0\). A first negative sign, a last positive sign and equal adjacent signs are excluded by their nonzero \(\tau\)-exponent. Each \(+-\) pair must therefore pinch, with \(C\in\langle c^2\rangle\). These pairs contribute powers of
\[
 D=d c^2 d^{-1}=v k^3 v^{-1}.
\]
In \(L=C_0*\langle v\rangle\), the alternating normal form also proves that adjoining \(D\) to \(C_0\) gives their free product. Thus \(L\cap R=C_0*\langle D\rangle\).

Use the B23 necessary conjugator equation \(A(g)=q^{-1}B(g)p\) for \(g\in L\cap R\), where \(r=p y^{-1}\), \(h=q y^{-1}\), \(p=u_{-6}u_{-4}^{-1}\), \(q=u_{-6}u_{-3}^{-1}\), \(A\) shifts the \(R\)-presentation down one index, and \(B\) includes into \(L\). In \(L_{\mathrm{ab}}\), for ordinary shared letters \(s_i=u_i\),
\[
 A(s_i)=e_{i-1},\quad B(s_i)=e_i,\quad A(D)=2e_{-4},\quad B(D)=3e_0 .
\]
The component sum forces zero exponent on \(D\). The difference equation on consecutive indices has the unique abelian solution \(g_0=u_{-3}^{-1}\). The residual \(A(g_0)^{-1}q^{-1}B(g_0)p\) is the conjugate by \(u_{-4}\) of \([u_{-3},u_{-6}^{-1}]\), with \([a,b]=aba^{-1}b^{-1}\), so the class-two right side is \(e_{-6}\wedge e_{-3}\). [B23 HNN reduction](B23_MAGNUS_INTERSECTION_CONSTRAINT.md) · [B24 predecessor](B24_EXCEPTIONAL_SHIFT_EQUATION.md)

Write \(d_i=e_i\wedge e_{i+3}\). Under \(\Lambda^2A-\Lambda^2B\) the columns \(s_0\wedge D\) and \(s_{-3}\wedge D\) give \(-2d_{-4}\) and \(-3d_{-3}\). Each ordinary \(s_i\wedge s_{i+3}\) gives \(d_{i-1}-d_i\). A gap functional vanishing on the columns has \(2w_3=3w_3=0\), hence \(w_3=0\). The integral class-two equation has the explicit preimage of \(d_{-6}\)
\[
 s_0\wedge D-s_{-3}\wedge D+3s_{-3}\wedge s_0+s_{-4}\wedge s_{-1}+s_{-5}\wedge s_{-2}.
\]

## Full signed stabilizer

The E70 normalization \(x\mapsto y^{-1}x^6,\ y\mapsto x\) has inverse \(x\mapsto y,\ y\mapsto y^6x^{-1}\). The normalized cyclic word \(V\) has exponent row \((0,1)\), \(774\) \(x\)-letters, \(19\) \(y\)-letters and digest `3c77e7cb2969fff3f9de653f740042c165290f3cf0a6fbcc196f73ee69ba2bfc`. Possible rows of the basis images are \((\varepsilon,j),(0,\delta)\), with \(\varepsilon,\delta=\pm1\), \(j\in\mathbb Z\). Nielsen's kernel theorem in rank two reduces the analysis modulo inner automorphisms to the lifts \(x\mapsto x^\varepsilon y^j,\ y\mapsto y^\delta\). [Kassel–Reutenauer, arXiv:math/0507219v1, proof of Proposition 1.12, p. 11](https://arxiv.org/pdf/math/0507219#page=11)

For successive \(x\)-signs \(s,t\) with intervening \(y\)-exponent \(m\), the new gap is \(\delta m+j(s+t)/2\). Opposite-sign gaps stay nonzero. A vanishing same-sign gap leaves adjacent equal-sign letters, so the lengths remain additive. Opposite-sign gaps contribute 9. The multiplicities of \(sm=0,-1,1\) on same-sign gaps are \(758,8,2\). The cyclic length of the image is
\[
 783+758|j|+8|j-\delta|+2|j+\delta|\ \ge\ 793+748|j|.
\]
Thus only \(j=0\) preserves length. The cyclic counts of \(\mathtt{XY}\) in the image and in the required \(V^\delta\) are \((5,3),(5,2),(3,2)\) for \((\varepsilon,\delta)=(-1,1),(1,-1),(-1,-1)\), respectively. This leaves only the identity matrix. Returning to the prescribed basis gives the full signed stabilizer \(\operatorname{Inn}(F_2)\).

## Finite obstruction and scope

Use row-major entries modulo \(11\). Literal letterwise multiplication gives

| Word | Matrix |
| --- | --- |
| \(x\) | \((0,10,1,2)\) |
| \(y\) | \((0,2,5,7)\) |
| \(u\) | \((9,0,3,5)\) |
| \(f_*\) | \((8,4,3,3)\) |
| \(z_*\) | \((5,0,8,9)\) |
| \(u^3=z_*^2\) | \((3,0,2,4)\) |
| \(W_*\) | \((1,0,0,1)\) |
| \(r\) | \((8,0,0,7)\) |
| \(h\) | \((10,0,6,10)\) |

Each displayed matrix has determinant one. Conjugation and inversion preserve trace in \(\mathrm{SL}_2\), and the displayed \(r,h\) have traces \(4,9\). This assignment prevents signed conjugacy in \(F(x,y)/\langle\!\langle W_*\rangle\!\rangle\). Every permissible signed return acts by inner conjugation, so the obstruction applies after each such return. The deterministic scan used the E70 order of scalar and companion representatives for \(x\) and determinant-one matrices for \(y\). It stopped at pair 5,299 over \(\mathbb F_{11}\) after 9,301 pairs cumulatively, within the prime and pair bounds in the request.

The exclusion applies to the literal \(W_*\) at the two prescribed switches on the original coordinate-framed minus input. A changed held word, switch or endpoint identification outside this return problem requires its own comparison.
