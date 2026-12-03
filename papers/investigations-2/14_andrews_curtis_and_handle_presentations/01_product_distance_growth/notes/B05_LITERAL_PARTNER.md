# Where the compressed path meets the prescribed endpoint

2 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. Lead selected gpt-6.2-astra/ultra, bounded readers configured gpt-6.2-sol/ultra. GPT-6 Codex is identified, independent service metadata unavailable. Checkout fd274ac32958007de87788c1a8a3aaa609b6adc0, parent R01–R03 at f2025325bd03323e2e1ec3e1657fd425061109bc, the dated continuation and [pre-execution predictions](../research-progress/handoffs/B05_EXIT_E10_E11_E12_20261202.md). All words are based in the free group on the fixed ordered pair \(x,y\). Slot order is fixed. Write \(P={}^{xy}x,\ H=P y^{-1},\ W=[P,y]=[H,y],\ V_k=xW^k\).

## Reaching the literal second word

Let \(C(0)=0\), and for \(k\ne0\) put
\[
 C(k)=\min\{2|k|,\,8n+2\},\qquad n=\min\{j\ge1:F_{2j+2}\ge |k|+1\}.
\]
The [word identities](E05_WORD_DIGITS.md) and [digit construction](E06_VERTICAL.md) give a based path of cost at most \(C(k)\) from \((a,b)\) to \((a,b[a,b]^k)\), with a based inverse of the same cost. The result holds in either sign and with arbitrary initial powers already on the two carriers. [Independent replay](../reviews/E07_COMPRESSION.md)

Write \(S=(H,x),\ T_k=(H,V_k),\ I_k=(y,V_k)\). In the original graph there is a path \(S\to I_k\) of cost at most \(C(k)+3\). The following table gives both directions. A left multiplication by \(J={}^{g}D^{\pm1}\) with donor \(D\) costs one: temporarily set the donor to \(J\), right-multiply the receiver by it, conjugate the receiver by \(J\) and restore the donor. This effects \(R\mapsto JR\). Its inverse uses \(J^{-1}\) on the left.

| Stage | Forward | Inverse, read from bottom up | Products |
| --- | --- | --- | ---: |
| Open | Rebase \(x\) to \(P\) by \(xy\). Left-multiply \(H\) by \(P^{-1}\) and invert the resulting \(y^{-1}\). Obtain \((y,P)\). | Invert \(y\), left-multiply by \(P\), then rebase the donor by \((xy)^{-1}\) to \(x\). | 1 |
| Translate | At \((y,P)\) the based commutator is \(W^{-1}\). Use the vertical translation with integer \(-k\) to reach \((y,PW^k)\). | Apply the exact inverse translation, recovering \((y,P)\). | \(\le C(k)\) |
| Close | Let \(J_1={}^{x^2}y,\ J_2={}^{x}y^{-1}\). In order, left-multiply \(PW^k\) by \(J_2\), then \(J_1\). The product \(J_1J_2=x^2yx^{-1}y^{-1}x^{-1}=xP^{-1}\) gives \(xW^k\). | Left-multiply by \(J_1^{-1}\), then \(J_2^{-1}\), recovering \(PW^k\). The donor is \(y\) throughout. | 2 |

Thus \(xW^k\) has been produced in its prescribed slot, with the prescribed axis and orientation, for every \(k\). When \(k=0\), the direct one-product path from \(S\) to \(I_0\) holds \(x\) and left-multiplies \(H\) by \(P^{-1}\), then inverts. One may retain the longer table path as well.

## The remaining distance

Put \(r(k)=\operatorname{dist}(I_k,T_k)\) in the *full* ordered graph, allowing the common partner \(V_k\) to change. Then
\[
 |d(k)-r(k)|\le C(k)+3 .
\]
The two triangle inequalities use the same reversible path above. In particular, uniformly in both signs for \(|k|\ge1\),
\[
 d(k)=\Theta\!\bigl(\log(1+|k|)+r(k)\bigr).
\]
Indeed [E01](E01_COUNT.md) and the exact positive small distances give \(\log(1+|k|)\le c\,d(k)\) for an absolute constant \(c\). Fibonacci growth gives \(C(k)+3\le c'\log(1+|k|)\) on this domain. Consequently \(r(k)\le d(k)+c'\log(1+|k|)\) and \(d(k)\le r(k)+c'\log(1+|k|)\). This is an order reduction to the change between two fixed first words with the same long partner. A logarithmic upper bound on \(r\) is necessary and sufficient for logarithmic growth of \(d\). Superlogarithmic growth, including a linear lower bound, can instead be tested on \(r\) with this explicit additive error.

The opening itself has matching logarithmic order on both signs as \(|k|\to\infty\). The E01 maximum recurrence begins at zero at \(S\) and the second slot of \(I_k\) is the same literal \(V_k\) as in \(T_k\). All homogeneous and graph estimates for this lower bound apply unchanged.

## What holding the long partner costs

Let \(h(k)=d_{V_k}(y,H)\) be the held-partner distance, allowing independent rebasings and signs. Infinity is allowed. Let \(f(k)=\phi(V_k)\) be the exact value in [E01](E01_COUNT.md), let \(D=D(\phi)\), and write \(\mathrm{exp}_x\) for the \(x\)-exponent. Normalize again:
\[
 \psi_k=\phi-f(k)\,\mathrm{exp}_x,\qquad
 \psi_k(y)=\psi_k(V_k)=0,\qquad \psi_k(H)=-f(k).
\]
After each held-partner product, the absolute value on the changing word increases by at most \(D\). This follows from conjugacy invariance, oddness, and \(\psi_k(V_k)=0\). Hence \(h(k)\ge |f(k)|/D\), at least \(k/4\) for \(k\ge0\) and \(\max(|k|-2,0)/4\) for \(k<0\). The same lower bound on total cost holds if \(V_k\) is multiplied exactly twice and restored, by the [parent return lemma](../../notes/B02_RESTORING_THE_RELATOR_20261202.md) with slots reversed. A single change of \(V_k\) cannot restore its signed row. Until that change the first row, expressed in the ordered source rows of \(y,V_k\), has first coordinate \(\pm1\); multiplying the second row by it introduces a nonzero first coordinate. Later first-slot changes leave that second row alone. Every sublinear family of exits must therefore multiply the long partner at least three times eventually. This tests the held and two-return proposals on actual words. It gives no comparable lower bound for an unrestricted exit.

The more direct attempt to rebase \(yW^k\) back to the old \(x\) changes the axis to \((xy)^{-1}W(xy)\). [E09](E09_FRAMES.md) calculates the linear held-\(H\) cost still required for this output. The opening above avoids that error by retaining a bare \(y\) during the two left products. In the finite quotient of the braid group, \(x=(12)\) and \(y=(23)\), so even after killing \(H\) the distinction between those partner markings is visible.

## Baseline paths and controls

For the actual \(d(k)\), let \(N=yH^{-1}y^{-1}\), so \(W=HN\). From the literal pair \((H,xW^j)\), append \(H,N\) on the right in that order to reach \(j+1\); append \(N^{-1},H^{-1}\) to reach \(j-1\). Use the temporarily signed and conjugated first slot for each multiplier, restoring it each time. Each unit step and its inverse have cost two. The empty path covers \(k=0\). For \(r(k)\), one available path is the inverse opening followed by this based path, of cost at most \(C(k)+3+2|k|\). The [parent controls](../../continuation-notes/CLOSING_SIX_PRODUCTS_20261202.md) give exact \(d(k)=0,2,4,6\) at \(|k|=0,1,2,3\). The opening upper costs \(3,5,7,9\) from the table concern \(I_k\); none replaces these exact distances to \(T_k\). At zero \(r(0)=1\), since the abelianizations of \(H\) and \(y\) differ even up to sign. The additive error and the held estimate at all seven controls are compatible with these actual endpoint conventions.

The open component is the asymptotic order of \(r(k)\) allowing unrestricted partner changes and arbitrary basings. Neither the common row nor an intermediate conjugate match suffices. The next comparison should exploit a change of the long partner that permits a different commutator subgroup at an intermediate pair or prove a lower estimate effective across such changes.
