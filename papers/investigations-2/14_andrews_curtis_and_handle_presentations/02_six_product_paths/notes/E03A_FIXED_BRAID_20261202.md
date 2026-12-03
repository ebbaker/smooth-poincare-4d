# SP4-ACS-E03a · Replay of the frozen braid-family proposal

2 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0`. The selected lead configuration was `gpt-6.2-astra`/ultra and the bounded executor configuration in the request was `gpt-6.2-sol`/ultra. The runtime identifies Codex in the GPT-6 family. The served variant, effort and tier are unavailable. This fixed E packet uses the B01 and E03a clauses of the working [frozen request](../research-progress/handoffs/REQUEST_CERT_E01_AND_ACS_E02_20261202.md), read at SHA-256 `db01ca715b9937eb29e073594fa9593431ab450deb07c5956a56be2f1bc63397`, and the [signed update convention](../research-overview/OVERVIEW.md#word-metric).

The two oriented cyclic lengths of the computed endpoint are \(44,71\). The required signed targets have cyclic lengths \(6,49\). Both equations fail for arbitrary terminal conjugators, with the returning slot \(A\) giving the first failure. This replay excludes the single frozen conjugator tuple.

## Based replay

Work in the free group \(F(x,y)\) with fixed ordered slots, with uppercase letters denoting inverses. Start with \((A_0,B_0)=(H,x)\), where `H = xyxYXY`. Set \(W=HyH^{-1}y^{-1}\) and \(V_4=xW^4\). The frozen chronological updates are \(A_+,B_-,A_+,B_-,A_+,B_-\), with conjugators \(1,y,1,y,1,y\). For \(j=0,1,2\) the \(B\) update uses the newly computed \(A\) word in the recurrence

$$
\begin{aligned}
A_{2j+1}&=\operatorname{red}(A_{2j}B_{2j}),
&B_{2j+1}&=B_{2j},\\
A_{2j+2}&=A_{2j+1},
&B_{2j+2}&=\operatorname{red}(B_{2j+1}yA_{2j+1}^{-1}y^{-1}).
\end{aligned}
$$

Each product was reduced by scanning left to right, deleting the last retained letter whenever its inverse was next. In the table, each exponent row records the net \(x,y\) exponents of its slot.

| Step \(j\) | \(A_j\) | \(B_j\) | Exponent rows in order |
| ---: | --- | --- | --- |
| 0 | `xyxYXY` | `x` | \((1,-1),(1,0)\) |
| 1 | `xyxYXYx` | `x` | \((2,-1),(1,0)\) |
| 2 | `xyxYXYx` | `xyXyxyXYXY` | \((2,-1),(-1,1)\) |
| 3 | `xyxYXYxxyXyxyXYXY` | `xyXyxyXYXY` | \((1,0),(-1,1)\) |
| 4 | `xyxYXYxxyXyxyXYXY` | `xyXyxyXYXyxyxYXYxYXXyxyXYXY` | \((1,0),(-2,1)\) |
| 5 | `xyxYXYxxyXyxyXYXYxyXyxyXYXyxyxYXYxYXXyxyXYXY` | `xyXyxyXYXyxyxYXYxYXXyxyXYXY` | \((-1,1),(-2,1)\) |
| 6 | `xyxYXYxxyXyxyXYXYxyXyxyXYXyxyxYXYxYXXyxyXYXY` | `xyXyxyXYXyxyxYXYxYXXyxyXYXyxyxYXYxxyXyxyXYXYxyxYXYxYXyxyxYXYxYXXyxyXYXY` | \((-1,1),(-1,0)\) |

The terminal rows are the negatives of the initial rows, as required. Equivalently, the row action is

$$
(B_-A_+)^3
=\begin{pmatrix}1&1\\-1&0\end{pmatrix}^{\!3}
=-I.
$$

## Terminal equations and reverse data

The free representative of \(W\) is `xyxYXyxyXYXY`. The two target representatives below come from inverting \(H\) and \(V_4\). Each target and each recorded word at step 6 is freely reduced and has first and last letters that are not mutual inverses, so all four are cyclically reduced. Two cyclically reduced conjugate words have equal length. The comparison is oriented because the terminal inversions are already specified.

| Equation in \(F(x,y)\) | Computed representative | Length | Signed target representative | Length |
| --- | --- | ---: | --- | ---: |
| \(A_6=c_AH^{-1}c_A^{-1}\) | `xyxYXYxxyXyxyXYXYxyXyxyXYXyxyxYXYxYXXyxyXYXY` | 44 | `yxyXYX` | 6 |
| \(B_6=c_BV_4^{-1}c_B^{-1}\) | `xyXyxyXYXyxyxYXYxYXXyxyXYXyxyxYXYxxyXyxyXYXYxyxYXYxYXyxyxYXYxYXXyxyXYXY` | 71 | `yxyxYXYxyXYXyxyxYXYxyXYXyxyxYXYxyXYXyxyxYXYxyXYXX` | 49 |

For a product using \(a\,r^e a^{-1}\), the unchanged slot still contains \(r\), so its inverse product uses \(a\,r^{-e}a^{-1}\). Starting from the computed pair at step 6, the chronological inverse labels are \(B_+,A_-,B_+,A_-,B_+,A_-\), with conjugators \(y,1,y,1,y,1\). Free reduction recovered every table row in reverse order, ending at the literal \((H,x)\). A successful witness ending at the prescribed literal target would reverse its terminal rebasing first, replacing each target \(t\) by \(c\,t^{-1}c^{-1}\), and then apply this inverse product convention. The first endpoint equation already prevents that rebasing for this trial.
