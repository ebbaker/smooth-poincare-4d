# SP4-ACP-E02 · Four-product schedules

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. The program selected `gpt-6.2-astra`/ultra for the lead and requested `gpt-6.2-sol`/ultra for bounded helpers. This return used the GPT-6 Codex runtime. The independently served variant, effort and tier are unavailable. Checkout `25a39d80f080d30d889651fe044e2356d4992442` with the working-tree [B02 freeze](../research-progress/handoffs/B02_CONTEST_AND_CERT_REQUEST_20261202.md). This is an E packet because the endpoints, move set, exact matrix test and held-area premise were fixed. The derivation is by hand.

Of the 256 normalized signed schedules, 28 reach the endpoint exponent matrix up to independent terminal signs, all with terminal signs \((+,+)\). The held-area theorem excludes 24 of these schedules. The four remaining schedules have updated labels \(ABBA\) and signs \((e,f,-f,-e)\) for independent \(e,f\in\{1,-1\}\).

## Fixed basis and normalization

In \(F(x,y)\) set \(H=xyxy^{-1}x^{-1}y^{-1}\) and \(V=x(HyH^{-1}y^{-1})^3\). Slots \(A,B\) follow their source labels \((H,x)\) to the ordered target \((H,V)\). The basis and ordered labels are fixed. Individual conjugations and inversions cost zero. Write \({}^a u=aua^{-1}\). Each normalized update keeps a based representative of the other slot and multiplies the live slot on the right by an arbitrary conjugate of the other word to power \(1\) or \(-1\). Rebasing either slot changes the relative conjugator. An inversion of the other slot reverses the multiplier sign, and inverting the result of an update on \(r^{-1}\) gives a conjugate of \(r\,{}^a s^{-e}\) since

$$
(r^{-1}\,{}^a s^e)^{-1}={}^a s^{-e}r.
$$

Thus one can fix the initial representatives and carry orientations through a sequence by absorbing intermediate inversions into the product signs. After the last product each slot may be a conjugate of its target to a separate terminal sign. [Normalization in the manuscript](../manuscript/terminal.tex) · [D06 replay](../reviews/D06_MANUSCRIPT_COMPARISON_20261202.md#cost-schedules-and-marking)

## All signed schedules and terminal masks

Both ordered exponent matrices are \(R=\left(\begin{smallmatrix}1&-1\\1&0\end{smallmatrix}\right)\), of determinant \(1\). Use

$$
A_e=\begin{pmatrix}1&e\\0&1\end{pmatrix},\qquad
B_f=\begin{pmatrix}1&0\\f&1\end{pmatrix},
$$

where \(A_e\) adds \(e\) times row \(B\) to row \(A\), and \(B_f\) adds \(f\) times row \(A\) to row \(B\). In a written schedule the letters appear in chronological order, so the last update matrix is the leftmost factor of the product \(P\). For terminal signs \(\alpha,\beta\) the condition is

$$
PR=\operatorname{diag}(\alpha,\beta)R,
\quad\text{equivalently}\quad P=\operatorname{diag}(\alpha,\beta).
$$

Modulo two the mask becomes the identity. The two possible updates act on the three nonzero vectors of \(\mathbb F_2^2\) as distinct transpositions. Split the four consecutive labels into their first two and last two. A same-label pair is the identity and a different-label pair is one of two inverse three-cycles. Cancellation requires either two same-label pairs or two different-label pairs in opposite orders. Hence the only possible label orders are \(AAAA,AABB,ABBA,BAAB,BBAA,BBBB\). The other ten orders fail for every choice of signs and mask.

Over \(\mathbb Z\), write the four chronological signs as \(e,f,g,h\). A same-label order has matrix \(A_{e+f+g+h}\) or \(B_{e+f+g+h}\), which is diagonal exactly when the sum vanishes. For \(AABB\) the matrix is

$$
B_{g+h}A_{e+f}=
\begin{pmatrix}1&e+f\\ g+h&1+(g+h)(e+f)\end{pmatrix}.
$$

Its off-diagonal entries require both block sums to vanish. For \(ABBA\), put \(t=f+g\). Then

$$
A_h B_t A_e=
\begin{pmatrix}1+ht&e+h+hte\\ t&1+te\end{pmatrix}.
$$

Its lower-left entry forces \(t=0\), and the upper-right then forces \(h=-e\). Conjugating the displayed matrices by the coordinate swap matrix interchanges \(A\) and \(B\), proving the analogous arithmetic for \(BBAA\) and \(BAAB\). Each diagonal case has \(P=I\), which fixes both terminal signs to \(+1\).

| Label order | Conditions on signs | Schedules passing the exponent test | Disposition |
| --- | --- | ---: | --- |
| \(AAAA\) | \(e+f+g+h=0\) | 6 | Held-area contradiction with 0 products in \(B\) |
| \(AABB\) | \(f=-e,\ h=-g\) | 4 | Held-area contradiction with 2 products in \(B\) |
| \(ABBA\) | \(g=-f,\ h=-e\) | 4 | Four word-level cases remain |
| \(BAAB\) | \(g=-f,\ h=-e\) | 4 | Held-area contradiction with 2 products in \(B\) |
| \(BBAA\) | \(f=-e,\ h=-g\) | 4 | Held-area contradiction with 2 products in \(B\) |
| \(BBBB\) | \(e+f+g+h=0\) | 6 | Held-area contradiction with 4 products in \(B\) |

This accounts for all \(4^4\cdot 4=1024\) schedule–mask pairs. Exactly 996 fail at the exponent step and 24 fail at the held-area step below.

## Reduction to the held-area theorem

The five orders subject to the held-area test have at most one run of updates to \(A\). Whenever a \(B\) update occurs, slot \(A\) is in the signed conjugacy class of \(H\). Before its run of updates this is the source class and after its run this is the terminal class. For \(BBBB\), slot \(A\) always lies in that class. In particular, for \(BAAB\) the first and last updates to \(B\) may use two different \(A\) representatives, both signed conjugates of \(H\). Omit the updates to \(A\) and rewrite each multiplier \({}^a A^\delta\) as a signed conjugate of \(H\). This keeps the actual \(B\) word at each step, with any of its free rebasing operations carried along. The resulting path changes \(x\) to \(V\) with \(H\) fixed and at most four products. The R01 held-area theorem gives \(d_H(x,V)=6\), allowing both terminal signs and arbitrary conjugating words. That is the contradiction in each of the five rows. [Exact held-area theorem](../manuscript/area.tex) · [D05 replay](../reviews/D05_HELD_RELATOR_AND_FAMILY_20261202.md#the-family-and-all-signed-quotient-choices)

For the surviving order the \(B\) updates use the same modified first word \(K=H\,{}^a x^e\). The terminal test is the existence of \(a,b,c,d\in F(x,y)\) such that

$$
M=x\,{}^b K^f\,{}^c K^{-f}\ \text{is conjugate to }V,
\qquad K\,{}^d M^{-e}\ \text{is conjugate to }H.
$$

Indeed, the middle two updates occur while the first slot holds \(K\), and the final update uses \(M^{-e}\). Conversely these identities with given conjugators supply the ordered products and terminal rebasings. The E02 classification leaves these coupled equations to B02. Its coverage is for this fixed basis and ordered endpoints with arbitrary conjugators.

The input SHA-256 prefixes are `b557f9f17816` for the B02 freeze, `1a4ee6877cd3` for D05, `d6c20bdded35` for D06, `f4b3ac25ad9e` for `area.tex`, and `c0cdbee36266` for `terminal.tex`.
