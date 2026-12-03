# SP4-ACG E07 · Replay of based compression on a commutator frame

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. The assigned lead is `gpt-6.2-astra`/ultra and the bounded request specifies `gpt-6.2-sol`/ultra. This replay ran as a separate Codex GPT-6 agent with independently served variant, effort and tier unavailable. Checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0`. Input SHA-256 prefixes are `ef6066c94983` (E05 at intake), `4b2df095893d` (E06) and `c7e1f0dc7668` (B04). [E05](../notes/E05_WORD_DIGITS.md) · [E06](../notes/E06_VERTICAL.md) · [Frozen request](../research-progress/handoffs/B04_ENDPOINTS_E07_E08_E09_20261202.md)

**Verdict.** Let $(a,b)$ normally generate the discrete free group $F(x,y)$ and write $W=[a,b]=aba^{-1}b^{-1}$. In the fixed ordered graph with individual conjugation and inversion free, for every $p,q,k\in\mathbb Z$ there is a path between the literal pairs

$$
(aW^p,bW^q)\longrightarrow (aW^p,bW^{q+k}).
$$

For $k\ne0$ the cost is at most $\min\{2|k|,8n+2\}$, where $n$ is the least positive integer with $F_{2n+2}\ge |k|+1$ and $F_0=0,F_1=1$. The bound is logarithmic in $|k|$ and independent of $p,q$. The empty path handles $k=0$. The E05 intake has one erroneous intermediate expansion identified below. Its stated word transitions and the E06 construction replay with the corrected expansion. Applying the bound to the original braid-family endpoints requires a separate based transfer. [Fixed graph](../research-overview/OVERVIEW.md)

## Products and their literal inverses

Write \(R=rW^j\) and \(D=dW^\ell\) for receiver and donor. For the first-slot update \(U\) take \((r,d;j,\ell)=(a,b;p,q)\) and \(\sigma=1\). For the second-slot update \(L\) take \((r,d;j,\ell)=(b,a;q,p)\) and \(\sigma=-1\). Both cases give \(dr=W^{-\sigma}rd\). The underlying operations are the right product and independent conjugations and inversions from Andrews–Curtis §1. The following recipes preserve the donor as a literal word at the end of each edge. [Original scan, pp. 192–193](https://scispace.com/pdf/free-groups-and-handlebodies-1ftppv9dqq.pdf#page=1)

For digit zero, let \(Y=W^{-j}DW^j=W^{-j}dW^{\ell+j}\). Temporarily replace the donor by \(Y\), multiply \(R\) by it on the right and restore \(D\) by conjugation with \(W^j\). Cancellation gives \(RY=rdW^{j+\ell}\). The expansion at E05 intake omitted the left factor \(W^{-j}\) in \(Y\). Its recipe and subsequent product formula use the full conjugate. The inverse at \(T=rdW^{j'}\) has \(j=j'-\ell\). Choose \(Y^{-1}=W^{-j}D^{-1}W^j\) on the donor slot by free moves, form \(TY^{-1}=R\) and then restore the donor by inverse free moves.

For digit one, set \(X=W^{-\ell}RW^\ell\) by a receiver conjugation. Take one right product \(XD\) and conjugate it by \(D\), producing \(DX=drW^{j+\ell}\). Conjugate once more by \(W^\sigma\), yielding \(T=rdW^{j+\ell-\sigma}\). The inverse at arbitrary \(T=rdW^{j'}\) recovers \(j=j'-\ell+\sigma\). Apply the conjugations by \(W^{-\sigma}\) and \(D^{-1}\) in order, giving \(XD\). Invert \(D\) temporarily, multiply once by \(D^{-1}\), and restore \(D\). Conjugation of the receiver by \(W^\ell\) yields \(R\). Both reversals apply to arbitrary integer target exponents, so the reverse edges with zero digits can follow an outward arm with any chosen digits.

The new carrier is \(rd\) for either digit. The forward carrier maps \(U(a,b)=(ab,b)\), \(L(a,b)=(a,ba)\) satisfy \([ab,b]=W=[a,ba]\) by cancellation. Inverses multiply the updated carrier by the donor carrier's inverse and preserve the same commutator. In particular \(L^{-1}(a,b)=(a,ba^{-1})\) has \([a,ba^{-1}]=W\). These statements concern the underlying carriers and permit arbitrary displayed exponents. The normal closure of a displayed pair equals the carriers' normal closure. Indeed every displayed entry belongs to the latter normal closure. In the quotient that kills the displayed entries, the carriers equal powers \(W^{-p},W^{-q}\), commute, and give \(W=1\). Thus they vanish as well.

## Several digits on one excursion

In the exponent column \(z=(p,q)^T\), the edge maps are \(Uz-\alpha e_A\) and \(Lz+\beta e_B\), with \(\alpha,\beta\in\{0,1\}\) and

$$
U=\begin{pmatrix}1&1\\0&1\end{pmatrix},\qquad
L=\begin{pmatrix}1&0\\1&1\end{pmatrix}.
$$

For outgoing linear maps \(S_1,\ldots,S_N\) and digits \(d_1,\ldots,d_N\), let \(P_t=S_t\cdots S_1\). Taking the inverse zero-digit edges in reverse order makes the overall translation

$$
P_N^{-1}\left(P_N z+\sum_{t=1}^N P_NP_t^{-1}d_t\right)
=z+\sum_{t=1}^N P_t^{-1}d_t.
$$

The carriers return literally because the underlying carrier maps of the inverse arm reverse the outgoing maps. The formula permits simultaneous digits on any subset of outgoing edges, from any $z$. Reversing the full excursion performs the opposite translation at the same cost using the already checked inverse edges.

For $n$ repetitions of $U,L$ on the outward arm put $C=LU$. The inverse powers, verified at $j=1$ and by multiplying by $C^{-1}=\left(\begin{smallmatrix}2&-1\\-1&1\end{smallmatrix}\right)$, are

$$
C^{-j}=\begin{pmatrix}F_{2j+1}&-F_{2j}\\-F_{2j}&F_{2j-1}\end{pmatrix}\qquad(j\ge1).
$$

In cycle $j+1$, $0\le j<n$, a unit \(U\) digit contributes \(-C^{-j}e_A\), since \(U^{-1}e_A=e_A\). A unit \(L\) digit contributes \(C^{-(j+1)}e_B\). In chronological order these vectors are \((-F_s,F_{s-1})^T\) for \(1\le s\le 2n\), including the initial \(U\) by direct substitution. If the first \(m-1\) Fibonacci weights cover \([0,F_{m+1}-1]\) in integer subset sums, a choice of the \(m\)-th adds the interval \([F_m,F_m+F_{m+1}-1]\). Their union is \([0,F_{m+2}-1]\) because \(F_m\le F_{m+1}\). The empty subset at \(m=0\) starts the induction. The chosen depth therefore permits the horizontal component \(v_1=-|k|\) of one excursion translation \(T_v\). Unchosen digits cost the same as chosen digits, giving \(4n\) products for \(T_v\) and its reverse. With \(\varphi=(1+\sqrt5)/2\), the Fibonacci recursion gives \(F_{2n+2}\ge\varphi^{2n}\) by induction, so \(n\le\lceil\tfrac12\log_\varphi(|k|+1)\rceil\).

## Moving the shear and returning the literal endpoints

Use \(T_{-v}\) at \((a,b)\), then the zero-digit \(L^{-1}\) to change the carriers to \((a,ba^{-1})\). Use precisely the same \(T_v\) itinerary at these moved carriers, which have the same based \(W\) and hence use the same digit translations, and finish with zero-digit \(L\). The two excursions each preserve their own starting carriers. The final \(L\) recovers \((a,(ba^{-1})a)=(a,b)\). From any initial exponent column \(z\), the result is

$$
L\big(L^{-1}(z-v)+v\big)=z+(L-I)v=z+(0,-|k|)^T .
$$

The reverse itinerary realizes \(+(0,|k|)^T\) at the same cost for every \(z\). In that reverse itinerary \(L^{-1}\) goes first and the reversed excursion runs at \((a,ba^{-1})\). The two shears each cost one product. Thus the path cost is at most \(8n+2\) with the stated literal endpoints. In both directions the shear arguments act on translated exponents through the same arbitrary-exponent recipes.

For a signed check from a nonzero column, choose \(k=-4\), \(n=2\) and select weights \(F_1,F_4\). Their columns add to \(v=(-4,2)^T\). Starting at \((-2,1)^T\), the segment endpoints are \((2,-1)^T,(2,-3)^T,(-2,-1)^T,(-2,-3)^T\); the middle excursion uses the moved carriers. The reversed itinerary from \((-2,1)^T\) instead gives \((-2,5)^T\) at the original carriers. A finite free-reduction check ran both itineraries on \((H,y)\) and checked the literal word pair and the carrier commutator after every product. Both used 18 products. The check also tested the four single-edge reversals from \((-2,1)^T\).

For unit vertical translation use \(L_1\) followed by \(L_0^{-1}\). The carriers return exactly and \(L^{-1}(Lz+e_B)=z+e_B\). Its reverse gives the negative unit. Iterating gives the \(2|k|\) bound and the costs \(0,2,4,6\) through \(|k|\le3\), verified on the same \((H,y),(-2,1)^T\) input by free reduction. These are constructed path costs for the carrier endpoints. The parent exact controls for \((H,x)\) concern their own literal endpoints. [Parent controls](../../research-progress/REGISTER.md#r01--2-december-2026--exact-cost-for-a-held-relator) · [Sole register](../research-progress/REGISTER.md)
