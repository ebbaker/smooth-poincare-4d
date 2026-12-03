# SP4-ACG E05 · Based word digits with exact reverse moves

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. Checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0` and working [B03 freeze](../research-progress/handoffs/B03_DIGITS_E03_E05_E06_20261202.md), Git blob `417073ed531b1e21e0f870a921202dbd093fa493`. Selected lead `gpt-6.2-astra`/ultra. The handoff specifies `gpt-6.2-sol`/ultra for bounded execution. The dispatcher explicitly set the helper to that configuration. Independently served model, effort and tier are unavailable. Symbolic E05 result for one carrier pair and any integral exponents, independently checked in [E07](../reviews/E07_COMPRESSION.md). The expanded donor in the zero-digit formula incorporates the typographical correction raised in that review.

Work in the fixed ordered rank-two graph in the discrete free group \(F(x,y)\). A right product costs one, while individual conjugations and inversions are free. The operation types used are inversion, right multiplication and arbitrary individual conjugation, as listed in Andrews–Curtis §1, pp. 192–193. Fixed slots and the cost are conventions of [this graph](../research-overview/OVERVIEW.md). [Original source](https://scispace.com/pdf/free-groups-and-handlebodies-1ftppv9dqq.pdf#page=1) · [Source record](../references/README.md)

## Based transitions

Fix \(a,b\in F(x,y)\) with \(W=[a,b]=aba^{-1}b^{-1}\). At every stage the displayed pair is \((aW^p,bW^q)\) for the current carriers and any \((p,q)\in\mathbb Z^2\). It has the same normal closure as \((a,b)\). Its two entries belong to the normal closure of the carriers, and in the quotient by the displayed pair the carriers equal \(W^{-p},W^{-q}\). They commute there, so \(W=1\) and both carriers vanish. Thus a normally generating carrier pair supplies vertices for every exponent pair.

Multiplication of the carriers by \(U(a,b)=(ab,b)\) or \(L(a,b)=(a,ba)\) preserves \(W\) literally, since \([ab,b]=[a,b]=[a,ba]\). Also \(ab=Wba\) in the free group. The following transitions have one charged product each.

| Move | Literal source | Literal target |
| --- | --- | --- |
| \(U_0\) | \((aW^p,bW^q)\) | \((abW^{p+q},bW^q)\) |
| \(U_1\) | \((aW^p,bW^q)\) | \((abW^{p+q-1},bW^q)\) |
| \(L_0\) | \((aW^p,bW^q)\) | \((aW^p,baW^{p+q})\) |
| \(L_1\) | \((aW^p,bW^q)\) | \((aW^p,baW^{p+q+1})\) |

Here is one recipe for both rows and both orders of the carrier product. Call the receiver \(R=rW^j\) and donor \(D=dW^k\), where \((r,d;j,k)=(a,b;p,q)\) for \(U\) and \((b,a;q,p)\) for \(L\). Put \(\sigma=1\) for \(U\) and \(\sigma=-1\) for \(L\). Then \([r,d]=W^\sigma\) and \(dr=W^{-\sigma}rd\).

For digit zero, rebase the donor to \(Y=W^{-j}DW^j=W^{-j}dW^{k+j}\), multiply \(R\) on the right by \(Y\), then restore the donor by conjugation by \(W^j\). The new receiver is

\[
RY=rW^j W^{-j}DW^j=rdW^{j+k}.
\]

For digit one, rebase the receiver to \(X=W^{-k}RW^k\), right-multiply it by \(D\), and conjugate the product by \(D\). This gives the opposite carrier order without disturbing the donor. The final receiver conjugation is by \(W^\sigma\). The two identities are

\[
D(XD)D^{-1}=DX=dW^k W^{-k}RW^k=drW^{j+k},
\qquad W^\sigma(DX)W^{-\sigma}=rdW^{j+k-\sigma}.
\]

For \(U_1\) the \(ba\) order is followed by conjugation by \(W\), reducing the exponent by one. For \(L_1\) the \(ab\) order is followed by conjugation by \(W^{-1}\), increasing the exponent by one. All powers used in the conjugations are integral and the cancellations hold also when either exponent is zero or negative. At the target the carrier in the changed slot is \(rd\), and the donor is displayed as \(D\).

## One-product inverses

Start at the literal target of the specified transition, with receiver \(T=(rd)W^{j'}\) and donor \(D=dW^k\). The carrier inverse multiplies \(rd\) on the right by \(d^{-1}\), returning to \(r\). Both inverse recipes restore the original displayed receiver and donor.

For digit zero, recover \(j=j'-k\). Construct \(Y=W^{-j}DW^j\) by donor conjugation, freely invert it, and right-multiply \(T\) by \(Y^{-1}\). Invert the donor again and conjugate it by \(W^j\), restoring \(D\). The identity \(TY^{-1}=(RY)Y^{-1}=R\) gives the receiver.

For digit one, recover \(j=j'-k+\sigma\). Conjugate \(T\) first by \(W^{-\sigma}\), then by \(D^{-1}\), to get \(XD\). Invert the donor, right-multiply by \(D^{-1}\), and restore the donor orientation. Conjugation of the resulting \(X\) by \(W^k\) returns \(R\). The inverse digit is attached to the same edge as its forward digit. The recipes apply with any integral \(j',k\), so the reverse arm can use an edge with digit zero even when its corresponding forward edge used digit one.

## Excursions and concatenation

Write \(v=(p,q)^T\), \(e_A=(1,0)^T\), \(e_B=(0,1)^T\), and use the matrices

\[
U=\begin{pmatrix}1&1\\0&1\end{pmatrix},\qquad
L=\begin{pmatrix}1&0\\1&1\end{pmatrix}.
\]

For any forward sequence \(S_1,\ldots,S_n\) of these two moves, let \(P_t=S_t\cdots S_1\) and \(P_0=I\). The updated coordinate at move \(t\) is \(i_t=A\) for \(U\) and \(B\) for \(L\). That move sends \(v\) to \(S_tv+\delta_t e_{i_t}\), with \(\delta_t\in\{0,-1\}\) for \(U\) and \(\delta_t\in\{0,1\}\) for \(L\). Choose those digits along the forward arm, then take all zero-digit inverses in reverse order. The carrier pair returns exactly to \((a,b)\) and the full \(2n\)-product excursion sends

\[
v\longmapsto v+\Delta,\qquad
\Delta=\sum_{t=1}^{n}P_t^{-1}\delta_te_{i_t}
       =\sum_{t=1}^{n}P_{t-1}^{-1}\delta_te_{i_t}.
\]

Indeed the exponent column immediately before the return is \(P_nv+\sum_t P_nP_t^{-1}\delta_te_{i_t}\), and the return acts by \(P_n^{-1}\). The last equality uses \(S_t^{-1}e_{i_t}=e_{i_t}\). A digit at a single move therefore supplies its signed inverse-prefix column. The literal source and target of the excursion are

\[
(aW^p,bW^q)\longrightarrow (aW^{p+\Delta_A},bW^{q+\Delta_B}).
\]

Reading the full excursion backward gives the translation by \(-\Delta\) with the same cost. It starts with the zero-digit forward arm and ends with the chosen-digit inverses. Since the formulas hold at any starting \(v\), successive excursions on the restored carriers add their translation vectors and their charged costs, with the exact target pair of one serving as the exact source pair of the next.

For the two-move arm \(U,L\), a single \(U_1\) gives \((-1,0)^T\), and a single \(L_1\) gives \(U^{-1}e_B=(-1,1)^T\). Both digits together give \((-2,1)^T\). For example, starting at \((-2,1)^T\), \(U_1,L_1,L_0^{-1},U_0^{-1}\) gives successive exponent pairs \((-2,1),(-2,0),(-2,2),(-4,2)\). Reading this path backward recovers the original exponents and carriers.

A literal free-reduction self-check on the fixed seed \((a,b)=(H,y)\) confirms the four one-edge formulas and their inverses at receiver and donor exponent pairs \((-2,1),(-1,-2),(0,0)\). On that same seed it also confirms both final words of the mixed-digit excursion above.
