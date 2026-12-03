# SP4-ACG E04 · One turnaround conjugation forces the original partner

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. Checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0`, with the working [B02 freeze](../research-progress/handoffs/B02_ROW_AND_WORD_20261202.md) at Git blob `068ee6fd47802effd1950455941924eabb917aa7`. Selected lead `gpt-6.2-astra`/ultra and bounded helper requested as `gpt-6.2-sol`/ultra. Independently served variant, effort and tier are unavailable. Working proof for non-author replay.

In the discrete free group \(F(x,y)\) with its fixed ordered basis, put \(H=xyxy^{-1}x^{-1}y^{-1}\), \(W=[H,y]\) with \([u,v]=uvu^{-1}v^{-1}\), and \(V_k=xW^k\). Start at the ordered pair \((H,x)\). For every integer \(n\ge1\), perform \(C^n\), conjugate one slot at the turnaround by any \(g\in F(x,y)\), then perform the literal inverse \(C^{-n}\). Here \(C=L\circ U\) with bare \(U(a,b)=(ab,b)\) and \(L(a,b)=(a,ba)\). If the pair immediately after the inverse has first slot \(H\) literally, its second slot is \(x\) literally. Thus this \(4n\)-product pattern reaches \((H,V_k)\) only for \(k=0\), even when the second slot may be conjugated or inverted at the end. The positivity proof below works with an arbitrary first word in place of \(H\). [Fixed graph](../research-overview/OVERVIEW.md) · [Andrews–Curtis §1, operations (iii)–(iv), pp. 192–193](https://scispace.com/pdf/free-groups-and-handlebodies-1ftppv9dqq.pdf)

## Simultaneous endpoint equations

With \(P_0=A\) and \(Q_0=B\) in two formal letters define
\[
P_{j+1}=P_jQ_j,\qquad Q_{j+1}=Q_jP_jQ_j .
\]
Then \(C^n(a,b)=(P_n(a,b),Q_n(a,b))\). Both words are positive. The \(B\)-letter counts start at \(0,1\) and transform by \((p,q)\mapsto(p+q,p+2q)\), so both counts are positive for \(n\ge1\). The bare inverses are \(U^{-1}(a,b)=(ab^{-1},b)\) and \(L^{-1}(a,b)=(a,ba^{-1})\), in the order \(L^{-1}\) then \(U^{-1}\) per reverse cycle.

For the proposed literal first slot \(H\) and arbitrary second slot \(v\), write \(P(v)=P_n(H,v)\) and \(Q(v)=Q_n(H,v)\). For each \(g\), the corresponding equations are necessary and sufficient by invertibility of \(C^n\).

| Turnaround operation | Simultaneous equations |
| --- | --- |
| Conjugate the first slot by \(g\) | \(P(v)=gP(x)g^{-1}\), \(Q(v)=Q(x)\) |
| Conjugate the second slot by \(g\) | \(P(v)=P(x)\), \(Q(v)=gQ(x)g^{-1}\) |

In particular, the same \(g\) is used on the stated changed slot and the other slot is compared by equality in \(F\).

## A class-two obstruction for the literal target

Map \(x,y\) to integral upper unitriangular \(3\times3\) matrices \(I+E_{12},I+E_{23}\), respectively, and use bars for images. The commutator of matrices with entries \((a,b,c)\) and \((a',b',c')\) at \((12,23,13)\) is \(I+(ab'-a'b)E_{13}\). Thus \(z=[\bar x,\bar y]=I+E_{13}\) is central of infinite order. The \(x,y\) exponent sums of \(H\) are \(1,-1\), giving \(\bar W=[\bar H,\bar y]=z\). For either positive word \(R=P_n,Q_n\) with \(r\) occurrences of \(B\) one has
\[
\overline{R(H,V_k)}=\overline{R(H,x)}\,z^{kr}.
\]
The equality in the unchanged slot implies \(kr=0\), hence \(k=0\). This comparison uses the based representative \(V_k\) itself. For the conjugate \(y^kV_ky^{-k}\), the commutator \([\bar y^k,\bar x]=z^{-k}\) cancels \(z^k\) and the quotient image is \(\bar x\).

## Positive-word injectivity gives the arbitrary-partner assertion

For a positive word \(R(A,B)\) with \(r>0\) occurrences of \(B\) and fixed \(a\in F(x,y)\), the map \(b\mapsto R(a,b)\) is injective. Work in \(\mathbb Z\langle\!\langle s,t\rangle\!\rangle\) and send \(x\mapsto1+s\), \(y\mapsto1+t\). The images are units by geometric series, defining a group homomorphism \(M\) with constant term \(1\) for every group element. To see injectivity, write a nonidentity reduced word in alternating syllables \(z_1^{e_1}\cdots z_j^{e_j}\), where \(z_i\in\{x,y\}\) and \(e_i\ne0\). In its series, consider the alternating monomial of degree \(j\) obtained by taking the variable corresponding to \(z_i\) in each position. An individual syllable contributes a power of one variable, so its contribution to that alternating monomial has degree at most one. All \(j\) syllables must therefore contribute degree one, giving coefficient \(\prod_i e_i\ne0\). The image of the word differs from \(1\).

If \(b'\ne b\), let \(D\ne0\) be the least-degree homogeneous term in \(M(b')-M(b)\), of degree \(d\ge1\). Replace the \(B\)-factors in the expanded product for \(M(R(a,b))\) one by one by \(M(b')\). At each replacement the difference in degree \(d\) is \(D\), since the factors on either side have constant term \(1\). Thus the degree-\(d\) difference of the final series is \(rD\ne0\) over \(\mathbb{Z}\), proving injectivity. Apply this to the unchanged coordinate in either endpoint equation to conclude \(v=x\). In particular, under the literal first-slot hypothesis, any successful single conjugation at the turnaround acts trivially on the changed slot as well.

## Terminal conjugacy and the two controls

Write \(X=x^{-1}\), \(Y=y^{-1}\) and \(p=xyxYX\). From \(H=pY\) one obtains \(W=py p^{-1}Y\), with freely reduced word `xyxYXyxyXYXY`. This word and its inverse are cyclically reduced of length 12. If \(k>0\), \(xW^k\) is already cyclically reduced, of length \(12k+1\). If \(k=-m<0\), \(W^{-1}\) starts with `yxy` and ends with `XYX`. The reduced word \(x(W^{-1})^m\) cyclically cancels three end pairs, \(x\) with \(X\), \(y\) with \(Y\), then \(x\) with \(X\). The exposed ends are both \(y\), giving cyclically reduced length \(12m-5\). Cyclically reduced length is invariant under conjugation because it equals the limit of \(|u^j|/j\) for \(j\to\infty\), with word length \(|\cdot|\) in \(x,y\). A conjugation changes each \(|u^j|\) by at most twice the conjugator length. Inversion also preserves the length. Both lengths for \(k\ne0\) exceed the length 1 of \(x\). Thus postcomposing the bare inverse by free conjugation or inversion of its partner cannot reach \(V_k\).

With no turnaround operation the two arms compose to the identity. Conjugating both slots by the same \(g\) at the turnaround gives \((gHg^{-1},gxg^{-1})\) after the inverse, as each bare operation commutes with simultaneous conjugation. Its first slot is \(H\) exactly when \(g\) centralizes \(H\), and the second remains conjugate to \(x\). For \(k=0\) the identity conjugation provides the forward path and the inverse path.

The hypothesis fixes \(H\) immediately after the bare inverse. An independent final rebase of that slot would allow the equations to start at \((hHh^{-1},v)\) on the terminal side, whereas the injectivity argument uses the same fixed first word in both evaluations. The result concerns this single-turnaround pattern within the full Andrews–Curtis graph.
