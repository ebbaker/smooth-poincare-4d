# SP4-ACG E02 · Error transport along a returning row path

2 December 2026, New York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. Base checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0` plus the dated [B02 freeze](../research-progress/handoffs/B02_ROW_AND_WORD_20261202.md). The freeze specifies `gpt-6.2-sol`/ultra execution. The dispatcher explicitly set that helper configuration. Actual serving variant, effort and tier are unavailable. Inputs are the [fixed graph](../research-overview/OVERVIEW.md), the [E01 witness and endpoint calculation](E01_COUNT.md), and the [parent exact controls](../../continuation-notes/CLOSING_SIX_PRODUCTS_20261202.md). This return gives a symbolic row estimate and a counterexample in the formal error recurrence.

## Signed step and terminal signs

Use the ordered slots \(A,B\) in \(F(x,y)\), with \(H=xyxy^{-1}x^{-1}y^{-1}\), \(W=[H,y]=HyH^{-1}y^{-1}\), and \(V_k=xW^k\), \(k\in\mathbb Z\). The product distance \(d(k)\) runs from \((H,x)\) to \((H,V_k)\). All conjugators range over \(F(x,y)\), either slot may change, and inversion and conjugation are free within each slot. The fixed-slot order and product-only cost are the project conventions for the operations in Andrews–Curtis §1, pp. 192–193. [Source record](../references/README.md)

Let \(\phi\colon F(x,y)\to\mathbb R\) be the homogeneous quasimorphism with \(\phi(H)=\phi(x)=0\), \(\phi(W)=1\) and defect \(D\le4\) supplied by E01. The transport argument uses homogeneity, conjugacy invariance and the single-product defect bound. Conjugacy invariance for a homogeneous quasimorphism is proved in Calegari §2.2.3, p. 19, which also gives \(D\ge|\phi(W)|=1\). [Source record and passages](../references/README.md)

Let \(R_t\) be the matrix of oriented exponent rows after \(t\) products, with each row recording exponents in the ordered basis \((x,y)\). Let \(v_t\) be the column of \(\phi\)-values for the same representatives. Start with \(R_0=\begin{pmatrix}1&-1\\1&0\end{pmatrix}\) and \(v_0=0\).

When slot \(i\) is changed with donor \(j\ne i\), the product has input factors \(p,q\) conjugate to the current oriented representatives of \(i,j\) raised to signs \(\alpha,\beta\in\{1,-1\}\). Choose \((pq)^\alpha\) as the new oriented receiver and keep the donor orientation. Then both the exponent row and \(\phi\)-value of the old receiver have coefficient \(+1\). The donor coefficient is \(\epsilon_t=\alpha\beta\). In \(v_t\), the additional error is confined to \(i=i_t\) and equals \(\delta_t=\alpha(\phi(pq)-\phi(p)-\phi(q))\). Thus

\[
 S_t=I+\epsilon_t E_{i_tj_t},\qquad
 R_t=S_tR_{t-1},\qquad
 v_t=S_tv_{t-1}+\delta_t e_{i_t},\qquad |\delta_t|\le D.
\]

This orientation choice is available at each step irrespective of the free sign changes in the original path. The final oriented representatives are signed conjugates of the literal endpoints. Write \(P_t=S_t\cdots S_1\) with \(P_0=I\). As \(W\) is a commutator, the terminal exponent rows of the literal endpoints are again \(R_0\). Hence \(R_m=\Delta R_0\) for a diagonal sign matrix \(\Delta\). The invertibility of \(R_0\) yields \(P_m=\Delta\), and \(\det P_m=1\) yields \(\Delta=\pm I\). In particular \(|v_{m,B}|=|\phi(V_k)|\). The same matrix conclusion holds whenever two independent ordered starting rows return up to signs. Both types of signed addition reduce modulo two to transpositions of the three nonzero elements of \(\mathbb F_2^2\). As \(P_m\equiv I\pmod 2\), \(m\) is even.

## Two bounds for each coefficient

The contribution of the error from product \(t\) to \(v_m\) is \(\delta_t c_t\), where

\[
 c_t=(S_m\cdots S_{t+1})e_{i_t}
     =P_m P_t^{-1}e_{i_t}
     =P_m P_{t-1}^{-1}e_{i_t}.
\]

The last equality uses \(S_t^{-1}e_{i_t}=e_{i_t}\), since \(j_t\ne i_t\). The suffix uses \(m-t\) signed additions. The inverse prefix uses \(t-1\) inverse additions, each again signed, followed by terminal signs.

Let \(F_0=0\), \(F_1=1\) and \(F_{s+2}=F_{s+1}+F_s\). Starting with a unit coordinate vector, after \(s\) signed additions the two absolute coordinates, sorted from largest to smallest, are bounded by \((F_{s+1}, F_s)\). At a step from bounds \((M,N)\), the updated absolute value is at most \(M+N\) and the unchanged absolute value is at most \(M\). The sorted bounds become \((M+N,M)\), giving the claim by induction. Consequently, in either terminal coordinate,

\[
 |(c_t)_j|\le F_{1+\min(t-1,m-t)}.
\]

The estimate applies to every actual product error separately, even when errors in the same or different coordinates are correlated. For \(m=2r\) the sum of these bounds is \(2\sum_{s=1}^{r}F_s=2(F_{r+2}-1)\), including \(r=0\) with an empty sum. Because \(v_0=0\),

\[
 |\phi(V_k)|\le 2D(F_{r+2}-1).
\]

The endpoint has \(|\phi(xW^k)-k|\le D\) by homogeneity and the defect bound, including negative \(k\). Thus every path with \(m=2r\) products obeys

\[
 |k|\le D(2F_{r+2}-1)\le4(2F_{r+2}-1).
\]

With \(\lambda=(1+\sqrt5)/2\) and \(F_{r+2}\le\lambda^{r+1}\), this defect-only estimate gives \(d(k)\ge 2\log_\lambda((|k|+4)/8)-2\). In particular \(d(k)\) diverges as \(|k|\to\infty\).

E01 evaluates the same witness exactly at the endpoints. Put \(b(k)=k\) for \(k\ge0\) and \(b(k)=\max(-k-2,0)\) for \(k<0\). Its cyclic-word calculation gives \(|\phi(V_k)|=b(k)\), so the row estimate strengthens to

\[
 b(k)\le 2D(F_{d(k)/2+2}-1)\le8(F_{d(k)/2+2}-1).
\]

This also gives the sign-independent inequality \(|k|\le8(F_{d(k)/2+2}-1)+2\). [Literal endpoint calculation](E01_COUNT.md#both-signs-at-the-literal-endpoint)

| Exact control \(k\) | Inherited \(d(k)\) | \(b(k)\) | Right-hand side at the exact distance using \(D\le4\) |
| ---: | ---: | ---: | ---: |
| \(-3\) | 6 | 1 | 32 |
| \(-2\) | 4 | 0 | 16 |
| \(-1\) | 2 | 0 | 8 |
| \(0\) | 0 | 0 | 0 |
| \(1\) | 2 | 1 | 8 |
| \(2\) | 4 | 2 | 16 |
| \(3\) | 6 | 3 | 32 |

All seven pass. The endpoint estimate forces a positive product count whenever \(b(k)>0\). [Parent proofs and replay](../../continuation-notes/CLOSING_SIX_PRODUCTS_20261202.md)

## A single formal error near the turnaround

Write \(U=\begin{pmatrix}1&1\\0&1\end{pmatrix}\), \(L=\begin{pmatrix}1&0\\1&1\end{pmatrix}\), and \(C=LU=\begin{pmatrix}1&1\\1&2\end{pmatrix}\). For \(n\ge1\), the forward path does \(n\) cycles of \(U\) then \(L\). Its time reverse starts with \(L^{-1}\) then \(U^{-1}\), and repeats this pair \(n\) times. Thus \(m=4n\) and \(P_m=I\). Induction by multiplication with \(C\) and the Fibonacci recurrence gives

\[
 C^n=
 \begin{pmatrix}
 F_{2n-1}&F_{2n}\\ F_{2n}&F_{2n+1}
 \end{pmatrix},
 \qquad
 C^{-n}=
 \begin{pmatrix}
 F_{2n+1}&-F_{2n}\\ -F_{2n}&F_{2n-1}
 \end{pmatrix}.
\]

Allow one formal scalar error \(\delta\) on the last forward \(L\), so \(i_{2n}=B\), with every other error zero. Its terminal contribution is

\[
 \delta C^{-n}e_B
   =\delta\begin{pmatrix}-F_{2n}\\ F_{2n-1}\end{pmatrix}.
\]

The first inverse \(L^{-1}\) has the same column because \(L^{-1}e_B=e_B\). At \(n=1\), undoing \(L\) keeps \(e_B\), then undoing \(U\) sends it to \((-1,1)^T\). This checks the signs and order. The terminal partner coefficient, \(F_{2n-1}\), has order \(\lambda^{m/2}\) as \(n\to\infty\). Hence a uniform \(O(m)\) bound on each coefficient fails for signed closed rows, even with a single bounded formal error.

For the prescribed word endpoint \(H\) in the first slot, \(v_{m,A}=0\). The displayed single-error vector would force \(\delta=0\), since \(F_{2n}>0\). The recurrence counterexample concerns coefficient growth and leaves open which coordinated errors an actual word path can realize. [Frozen word test](../research-progress/handoffs/B02_ROW_AND_WORD_20261202.md)
