# Producing the first large error with actual words

For Edward B. Baker III with OpenAI Codex, activation beginning 2 December 2026, New York. Selected lead gpt-6.2-astra/ultra, bounded readers configured gpt-6.2-sol/ultra. Independent service settings unavailable. HEAD fd274ac32958007de87788c1a8a3aaa609b6adc0 plus [B07](B07_FOUR_CHANGES.md), [E18](E18_EXTERIOR.md) and the [B09 freeze](../research-progress/handoffs/B09_E20_E21_SIGNED_SEAM_20261202.md).

## What the first block must supply

Use the oriented error convention of B07, with four net first-slot blocks separated by four positive second-slot products. In chronological order let \(E_i\) denote the total additive errors within first-slot block \(i\), and \(d_i\) the four separate second-slot errors. A net first-slot block accumulates a plain sum because its donor stays fixed in the oriented recurrence. Every individual error has magnitude at most \(D\). The suffix column of a first-slot block with donor row \((p,q)\) is \((q+p,-p)^T\). For a second-slot step whose donor row is \((p,q)\) it is \((-q-p,p)^T\). Indeed the terminal row matrix is \(U^{-1}\), and the column is the corresponding column of the inverse prefix left-multiplied by \(U^{-1}\). Applying the rows of B07 gives the *exact* constraints
\[
 0=-E_1+E_3+d_1-d_2-d_3+d_4 ,
\]
\[
 f(k)=2E_1-E_2-(4+N)E_3+E_4-d_1+3d_2+(3+N)d_3-(5+N)d_4 .
\]
Here \(E_2,E_4\) have magnitudes at most \(ND,(N+5)D\). If \(|E_1|\le BD\) for an absolute \(B\), the first equation gives \(|E_3|\le(B+4)D\). The second then gives \(|f(k)|=O_B((N+1)D)\). Thus a bounded first error rules out the entire scheduled path for sufficiently large \(N\) at \(k=N(N+2)\) or \(k=-N(N+2)-2\), whatever later basings are chosen. E18 verifies such a bound for its telescoping padding and, for the specified positive donor and \(s=W^N\), for the repeated commutator padding.

## A replacement with slope of either sign

Let \(X=x^{-1},Y=y^{-1}\). Write \(w=x\beta\) for the actual twelve-letter word of E01, and set \(s=\beta Y^{12}\). For any cyclically reduced donor representative \(b'\) starting in \(Y\) and ending in \(x\), put \(M=[b',s]\). Then
\[
 \phi(M)=1 .
\]
To see this, \(w\) is unbordered: its only possible proper suffix starts in \(x\) at positions three or seven, which fail the prefix comparison at the second or third letter. The inverse \(w^{-1}\) is unbordered too. Neither pattern can overlap the opposite pattern, since an overlapping terminal segment would equal its own inverse as a nonempty reduced word. Thus occurrences of either sign in a cyclically reduced word repeated periodically can be counted as individual windows. Dividing by the number of periods gives the homogeneous count. This argument uses the actual signed disjoint normalization.

The displayed commutator is cyclically reduced. At \(b'|s\) the last \(x\) and initial \(\beta\) give exactly \(w\), excluding any other crossing occurrence by non-overlap. At \((b')^{-1}|s^{-1}\) and at \(s^{-1}|b'\) the two equal adjacent letters are respectively \(yy\) and \(YY\). Neither pattern crosses either junction. At \(s|(b')^{-1}\) a crossing that uses two letters of \(s\) contains \(YY\); one using only the last letter starts in \(Y\), whereas the two patterns start in \(x,y\). All four factors contain at least twelve letters for the large powers in B07, so every crossing window sees a single junction. For a shorter donor the same count holds: a window crossing two junctions separated by a donor either meets one of the double-letter junctions or crosses the already occupied \(b'|s\). Equivalently each donor factor is flanked on one side by a double-letter junction, and \(|s|\ge12\). The internal counts of each factor cancel those of its inverse. The net count is one.

Start literally at \((y,V_k)\) and right-multiply the second slot by \(y\), giving \(b=V_k y\) at cost one. For every \(k\ne0\) the cyclically reduced word of \(b\) contains \(xY\). For \(k>0\), cyclically reduce \(xw^k y\) as in B07; the surviving prefix \(P=xyxYX\) contains \(xY\), including \(k=1\). For \(k=-j<0\), \(x(w^{-1})^j y\) is cyclically reduced and already has \(xY\) inside \(w^{-1}\). Use the first such occurrence in the specified cyclic spelling, and rotate the cut to just after its \(x\). This specifies a conjugation \(b'={}^{h}b\) with initial \(Y\) and final \(x\): remove the inverse end letters by conjugation and conjugate by the inverse of the prefix up to and including that \(x\). No slot inversion is needed.

The two ordered products with temporarily rebased donor
\[
 b',\ {}^s(b')^{-1}
 \qquad\text{or}\qquad
 {}^s b',\ (b')^{-1}
\]
append \(M\) or \(M^{-1}\) respectively. Both choices use one positive and one negative product; the donor is restored to the literal \(b\) after each. For \(k=N(N+2)>0\), repeat the second pair \(N\) times, then append \(b^{-1},b^{-1}\). This gives the actual middle pair
\[
 (a_1,b_1)=(yM^{-N}b^{-2},\,b)
\]
at cost \(2N+3\) from \(I_k\), including the initial \(L\). At the negative companion \(k=-N(N+2)-2\), repeat the first pair and obtain \(a_1=yM^Nb^{-2}\) for the same cost. In reverse append \(b,b\); undo the chosen \(N\) ordered pairs in reverse order using their inverse multipliers and free donor restorations; then right-multiply \(b\) by \(y^{-1}\) using the restored first slot. This returns literally to \(I_k\).

Because \(M\) is a commutator, \(\psi_k(M)=\phi(M)=1\). In the positive case,
\[
 |E_1+N|
 =|\psi_k(yM^{-N}b^{-2})-\psi_k(y)+2\psi_k(b)+N|\le2D
\]
by two applications of the defect bound and homogeneity on \(b^{-2}\). In the negative case \(|E_1-N|\le2D\). Thus the first large signed error is realizable to bounded error on both signed subsequences. Its realization is not a solution of the endpoint equations. In particular the zero terminal partner requires the corresponding second large sum to match this actual first sum within \(4D\).

## First unclosed test

Freeze the literal \(a_1,b_1\) above. In the B07 equations set \(b_2\sim b_1\,{}^{t_2}a_1\), take the \(N\) positive first-slot additions by signed-normalized conjugates of \(b_2\), then \(b_3\sim b_2\,{}^{t_3}a_2\). Seek the second padded block at that *same* \(b_3\) with the right error and with \(b_4\sim V_k,\ a_4\sim H^{-1}\). A scalar match alone cannot impose either final conjugacy equation. The full upper bound for the specified \(T_k\) remains \(2|k|\).
