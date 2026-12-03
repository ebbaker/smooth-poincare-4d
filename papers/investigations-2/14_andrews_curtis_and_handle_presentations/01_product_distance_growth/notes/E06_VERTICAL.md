# SP4-ACG E06 · Vertical translations in the signed integral model

2 December 2026, New York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. Checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0`, [B03 freeze](../research-progress/handoffs/B03_DIGITS_E03_E05_E06_20261202.md) at Git blob `417073ed531b1e21e0f870a921202dbd093fa493`, and the matrix convention of [E02](E02_RETURN.md) at Git blob `168b7e7178b81c57b01853f6be1959e1e9aee5ed`. The freeze specifies `gpt-6.2-sol`/ultra execution. The dispatcher explicitly set this helper configuration. Actual serving variant, effort and tier are unavailable.

In the frozen affine model every signed vertical translation of \(\mathbb Z^2\) has a word of logarithmic cost. For \(k\ne0\), take the least \(n\ge1\) with \(F_{2n+2}\ge |k|+1\), where \(F_0=0\) and \(F_1=1\). A word for \((p,q)\mapsto(p,q+k)\) has cost at most \(8n+2\), using two excursions of depth \(n\) and two additional shears. The construction uses zero and one unit digit per forward edge and works independently of \(p,q\).

## Contributions on one excursion

Use column vectors \(z=(p,q)^T\) with coordinate units \(e_A,e_B\), and
\[
U=\begin{pmatrix}1&1\\0&1\end{pmatrix},\qquad
L=\begin{pmatrix}1&0\\1&1\end{pmatrix},\qquad
C=LU=\begin{pmatrix}1&1\\1&2\end{pmatrix}.
\]
The two choices on a forward \(U\) edge are \(z\mapsto Uz-\alpha e_A\) with \(\alpha\in\{0,1\}\). On a forward \(L\) edge they are \(z\mapsto Lz+\beta e_B\) with \(\beta\in\{0,1\}\). A chosen edge and its exact inverse each cost one. Inverse zero-digit edges are the linear maps \(U^{-1}\) and \(L^{-1}\).

Take \(n\) cycles of \(U\) then \(L\) on the outgoing arm. Return by reversing the linear edges, using zero digits throughout the return. Let \(S_t\) be the outgoing linear map at edge \(t\), \(d_t\) its chosen vector digit, and \(P_t=S_t\cdots S_1\). At the turnaround,
\[
z_{2n}=P_{2n}z+\sum_{t=1}^{2n} S_{2n}\cdots S_{t+1}d_t.
\]
The return applies \(P_{2n}^{-1}\), so the excursion of cost \(4n\) is translation by \(v=\sum_{t=1}^{2n}P_t^{-1}d_t\). The inverse excursion gives translation by \(-v\) at the same cost by reversing the chosen edges of the entire excursion.

In cycle \(j+1\), with \(0\le j<n\), a unit digit on \(U\) contributes \(-C^{-j}e_A\) since \(U^{-1}e_A=e_A\). A unit digit on \(L\) contributes \(C^{-(j+1)}e_B\). The formula
\[
C^{-j}=
\begin{pmatrix}F_{2j+1}&-F_{2j}\\-F_{2j}&F_{2j-1}\end{pmatrix}
\qquad (j\ge1)
\]
follows by induction starting from \(C^{-1}=\begin{pmatrix}2&-1\\-1&1\end{pmatrix}\) and using the Fibonacci recurrence twice. With the first \(U\) checked directly at \(j=0\), the two contributions in cycle \(j+1\) are
\[
u_{2j+1}=\binom{-F_{2j+1}}{F_{2j}},\qquad
u_{2j+2}=\binom{-F_{2j+2}}{F_{2j+1}}.
\]
Thus any subset of these \(2n\) columns is realized by its digit choices on the same outgoing arm.

## Completeness and vertical projection

For any \(m\ge0\), the subset sums of \(F_1,\ldots,F_m\) comprise the whole integer interval \([0,F_{m+2}-1]\). The empty list gives \(\{0\}\) at \(m=0\). If the first \(m-1\) digits give \([0,F_{m+1}-1]\), allowing the \(m\)-th digit gives the union with \([F_m,F_m+F_{m+1}-1]\). Since \(F_m\le F_{m+1}\), the intervals overlap or touch at consecutive integers. Their combined upper endpoint is \(F_{m+2}-1\). This also gives a procedure for choosing the digits. At stage \(m\), take digit zero when the remainder is at most \(F_{m+1}-1\). Otherwise take digit one, subtract \(F_m\), and proceed with the remaining interval.

Choose digits for \(|k|\), giving an excursion translation \(T_v\) with \(v_1=-|k|\). Apply the inverse excursion, the zero-digit \(L^{-1}\), the original excursion, and the zero-digit \(L\), in that chronological order. The resulting map is
\[
L\circ T_v\circ L^{-1}\circ T_{-v}(z)
=z+(L-I)v=z+\binom{0}{-|k|}.
\]
For \(k>0\), reverse the entire four-part word to realize translation by \((0,k)^T\). The products use no sign reflection. In a realization by changing carriers, the same excursion template must apply at the carrier pair reached by the initial zero-digit \(L^{-1}\). B03 freezes this based-word interface separately from E06.

If \(\varphi=(1+\sqrt{5})/2\), then \(F_m\ge\varphi^{m-2}\) for \(m\ge2\), by the recurrence and the cases \(m=2,3\). Hence \(n\le\lceil\frac12\log_{\varphi}(|k|+1)\rceil\). For \(k=0\) take the empty word. A unit-digit \(L\) followed by zero-digit \(L^{-1}\) gives \((0,1)^T\) at cost two. Its inverse gives \((0,-1)^T\) at cost two. Repeating at most three times verifies the controls \(k=\pm1,\pm2,\pm3\) at costs \(2,4,6\), respectively, in the affine model. Repetition for any integer gives the combined cost bound \(\min\{2|k|,8n+2\}\) for \(k\ne0\).

The proof uses the specified affine transitions over the integers. Its application to the braid-family endpoints requires the literal word transitions and the based carrier transfer owned by the lead. [Frozen interfaces and ownership](../research-progress/handoffs/B03_DIGITS_E03_E05_E06_20261202.md)
