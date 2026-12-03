# SP4-ACG E21 · Replay of the signed first-block error

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance at checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0`. The lead selected `gpt-6.2-astra`/ultra and the bounded request specifies `gpt-6.2-sol`/ultra. The review ran as a separate Codex GPT-6 agent. Independently served variant, effort and tier are unavailable. Input SHA-256 prefixes are `226b78c02d19` (B09/E20), `4cb69ab155ff` (freeze) and `7af04beb622b` (E18). [Freeze](../research-progress/handoffs/B09_E20_E21_SIGNED_SEAM_20261202.md) · [E20](../notes/B09_SIGNED_SEAM.md) · [E18](../notes/E18_EXTERIOR.md)

**Verdict.** The based construction realizes the proposed large first-block quasimorphism error to within \(2D\), for both specified signs, with \(2N+3\) charged products and a literal inverse. The restored partner equation excludes the bounded-error E18 arrangements on the scheduled large-power subsequences. After the new first block the remaining gap is simultaneous literal realization of the next blocks and the two terminal conjugacy equations.

## The seam count and donor cuts

Write \(X=x^{-1},Y=y^{-1}\), \(w=\texttt{xyxYXyxyXYXY}=x\beta\), and \(u=w^{-1}\). The only internal \(x\)'s of \(w\) are at positions 3 and 7. A proper suffix starting at either of these fails to match a prefix at letter 2 or 3, respectively. Thus two \(w\)'s cannot overlap, and reversal and inversion show the same for \(u\). To overlap a \(w\) with a following \(u\) would require a nonempty suffix of \(w\) to equal its own inverse as a reduced word. The same argument interchanges \(u,w\). In a finite reduced word each signed count is therefore just the number of matching windows, with disjointness automatic. In a cyclically reduced periodic word, boundary truncation of the last period changes at most eleven starts. Taking the homogeneous limit gives the signed count over the cyclic period. [Counting normalization](../notes/E01_COUNT.md)

Set \(s=\beta Y^{12}\) and let \(b'\) be any cyclically reduced donor starting in \(Y\) and ending in \(x\). Then \(s\) starts in \(y\) and ends in \(Y\), and the word \(M=b's(b')^{-1}s^{-1}\) is cyclically reduced. The junction between \(b'\) and \(s\) has \(w=x\beta\) in its last donor letter and first eleven letters of \(s\). Any other window crossing that junction overlaps this one. The junctions \((b')^{-1}\mid s^{-1}\) and \(s^{-1}\mid b'\) contain \(yy\) and \(YY\), respectively. Neither \(w\) nor \(u\) contains either repeated letter. At the remaining \(s\mid(b')^{-1}\) junction a window taking two or more letters from \(s\) contains \(YY\). One taking only the last letter begins in \(Y\), which is neither pattern's first letter. These arguments exclude the offending windows even when they cross a second junction, so no minimum length of \(b'\) is needed. Counts of windows contained in single factors cancel in inverse pairs. It follows that \(\phi(M)=1\).

For the actual donor \(b=V_k y=xW^k y\), if \(k>0\) cancel \(Yy\) at the end and strip the outer \(x,X\). The resulting cyclically reduced core \(C\) begins with \(\texttt{xyxYX}\). The first occurrence of \(xY\) is after the prefix \(\ell=\texttt{xyx}\), including \(k=1\). If \(k=-j<0\), then \(b=xu^j y\) is already cyclically reduced: the initial \(xy\), the internal joins \(Xy\) and cyclic join \(yx\) are reduced. Its first \(xY\) is after the prefix \(\ell=\texttt{xyxyx}\), including \(j=1\). In either case write \(b=gCg^{-1}\), with \(g=x\) or \(g=1\), and split \(C=\ell t\). Conjugation by \(\ell^{-1}g^{-1}\) gives \(b'=t\ell\), which starts in \(Y\) and ends in \(x\). The case \(k=0\) has cyclic word \(xy\) and no \(xY\) cut. Also \(b'\) lies outside \(J_k\) for each nonzero tested sign: \((b')^{-1}\) begins in \(X\), and the folded graph for \(J_k\) has no outgoing \(X\) edge at its basepoint. [Folded graph](E17_FOUR_CHANGES.md#folded-graphs-and-the-ambient-conjugacy-obstruction)

## Literal products and the value they supply

Write \({}^g r=grg^{-1}\). The original exit starts at \(I_k=(y,V_k)\). One positive second-slot right product gives \((y,b)\). Holding \(b\) literally between charged moves, use the following ordered right multipliers on the first slot:

| First multiplier | Second multiplier | Appended word |
| --- | --- | --- |
| \(b'\) | \({}^s(b')^{-1}\) | \(M=b's(b')^{-1}s^{-1}\) |
| \({}^s b'\) | \((b')^{-1}\) | \(M^{-1}=sb's^{-1}(b')^{-1}\) |

Each multiplier is obtained by freely conjugating \(b\) and inverting it for the negative sign if needed, performing one product and undoing those donor operations. With \(N\ge1\), the positive target \(k=N(N+2)\) uses \(N\) copies of the second row. The negative target \(k=-N(N+2)-2\) uses \(N\) copies of the first row. In both cases finish with two negative right products by \(b^{-1}\). Writing \(\epsilon=-1\) for the positive target and \(\epsilon=1\) for the negative target, the resulting pair is

$$
(a_1,b_1)=(yM^{\epsilon N}b^{-2},b).
$$

Its cost is \(1+2N+2=2N+3\) from \(I_k\), and the net first-slot block is \(U^{-2}\). The inverse first multiplies by \(b,b\). It then repeats the selected row's multipliers in reverse order with signs inverted, reversing the sequence of all pairs. Every donor is again restored to \(b\) after its product. The first slot is thereby restored to \(y\). Finally apply the one charged second-slot product by \(y^{-1}\), temporarily inverting and restoring the first slot, to recover \(V_k\) literally.

For \(\psi_k=\phi-f(k)\operatorname{exp}_x\), the homomorphism term vanishes on \(M\), so \(\psi_k(M^{\epsilon N})=\epsilon N\). During the first-slot block its donor has fixed oriented value \(\psi_k(b)\) and net coefficient \(-2\). Therefore

$$
E_1=\psi_k(yM^{\epsilon N}b^{-2})-\psi_k(y)+2\psi_k(b),
\qquad |E_1-\epsilon N|\le2D
$$

by applying the defect bound at the two indicated joins and using homogeneity on \(b^{-2}\). A finite free-reduction check confirmed the seam for shorter donors \(\texttt{Yx},\texttt{Yxx},\texttt{YXyx}\). It also checked the cyclic rotations, commutator signs and ordered prefix inverses at \(k=\pm1,\pm2,3,-5,8,-10\), with one and two pairs. The identities and seam argument give the result for the full stated range.

## Restored-partner constraint and the open word test

Keep the frozen itinerary with net first-slot blocks \((-2,N,-2,-5-N)\) and all four second-slot additions positive. Let \(E_i\) be the four first-slot block errors and \(d_i\) the individual second-slot errors. A prefix of determinant one and a terminal row matrix \(U^{-1}\) give a suffix \(U^{-1}P^{-1}\) at prefix matrix \(P\). If the unchanged row is \((p,q)\), the suffix contribution is \((p+q,-p)^T\) for a first-slot error and \((-p-q,p)^T\) for a second-slot error. Substitution of the independently replayed rows gives the full list. [Schedule replay](E17_FOUR_CHANGES.md#signed-schedule-and-error-columns)

| Error | Terminal column |
| --- | --- |
| \(E_1\) | \((2,-1)^T\) |
| \(E_2\) | \((-1,0)^T\) |
| \(E_3\) | \((-4-N,1)^T\) |
| \(E_4\) | \((1,0)^T\) |
| \(d_1\) | \((-1,1)^T\) |
| \(d_2\) | \((3,-1)^T\) |
| \(d_3\) | \((3+N,-1)^T\) |
| \(d_4\) | \((-5-N,1)^T\) |

The terminal partner value zero gives \(E_3=E_1-d_1+d_2+d_3-d_4\), in particular \(|E_3-E_1|\le4D\). Eliminating \(E_3\) from the first value yields the necessary equality

$$
f(k)=-(N+2)E_1-E_2+E_4+(N+3)d_1-(N+1)d_2-d_3-d_4 .
$$

Here \(|E_2|\le ND\), \(|E_4|\le(N+5)D\) and \(|d_i|\le D\). Thus a fixed bound \(|E_1|\le BD\) gives

$$
|f(k)|\le D\big((B+4)N+2B+11\big),
$$

incompatible with \(|f(k)|=N(N+2)\) for sufficiently large \(N\) and fixed \(B\). For E18's ordered translates, each consecutive run telescopes to a conjugate of a commutator. The run contributes at most \(2D\), one defect for its product on the receiver and one for the commutator. For repetition with literal donor \(xW^k y\) and relative basing \(W^N\) at \(k,N\ge2\), the cyclically trimmed commutator exhibits equal aligned counts with gaps \(13,11,1,11\). The only gap of length at least twelve is \(PyyP^{-1}Y\), where \(P=\texttt{xyxYX}\), and its two windows contain \(yy\). The non-overlap argument gives zero homogeneous value. Each repetition run then contributes at most \(D\). Two additional negative products placed between whole pairs give at most three runs and two errors, so \(B=8\) for the translate test and \(B=5\) for the repeated test suffice. This exclusion uses the restored second-slot value and leaves other first-block basings available. [E18 details](../notes/E18_EXTERIOR.md) · [Independent E19 replay](E19_EXTERIOR.md)

With the new literal \(a_1,b_1\), the next positive second-slot addition must produce a single \(b_2\sim b_1\,{}^{t_2}a_1\). The ensuing \(N\) positive first-slot additions use this donor class, giving a common \(a_2\) for the third second-slot product \(b_3\sim b_2\,{}^{t_3}a_2\). The second padded block must use that same \(b_3\), have \(E_3\) within \(4D\) of the actual \(E_1\), and link with the fourth second-slot product and last first-slot block to give \(b_4\sim V_k\) and \(a_4\sim H^{-1}\). The equations use ordinary conjugacy in the oriented schedule and permit ambient basings. The constructed error is an exact word-level input to these equations. Enforcing both terminal equations at the prescribed costs remains open. [Four-change equations](../notes/B07_FOUR_CHANGES.md#what-a-based-realization-must-change) · [Sole register](../research-progress/REGISTER.md)
