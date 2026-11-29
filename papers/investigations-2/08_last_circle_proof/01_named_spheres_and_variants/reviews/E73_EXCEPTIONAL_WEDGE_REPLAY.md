# NSV-E73 · Class-two obstruction at the exceptional seam

29 November 2026 UTC. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded non-author replay at base `7d7a0b949290`. Actual serving variant and effort were unavailable. The frozen request has SHA-256 prefix `5f18fc0038748352` and the E69 normal-form replay has prefix `372aa7e23a8f2d41`. This calculation takes the native \(x,y\) identification at both switches and uses the literal R41 word. [E73 freeze](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) · [B06 criterion](../notes/B06_THREE_BLOCK_REDUCTION.md) · [E69 HNN reduction](E69_MAGNUS_WIDTH_REPLAY.md)

**Verified.** For \(W'=u^3z^{-2}\) as frozen, the adjacent Magnus subgroups have an exceptional intersection. The fixed-basis middle conjugator equation nonetheless has no solution. A mod-five linear functional on the commutator quotient of the free left subgroup annihilates all 465 source columns and sends the actual partner defect to \(1\).

## Both interval ends and the exceptional generator

Set \(u=y^6X\), where \(X=x^{-1}\), \(Y=y^{-1}\), and \(u_j=y^juy^{-j}\). Using \(x=u^{-1}y^6\) in \(f=Xy^{24}xy\) gives \(f=u_{-6}u_{18}^{-1}y^{25}\). Hence
\[
 z=f^{-1}uf=u_{-7}u_{-31}^{-1}u_{-25}u_{-31}u_{-7}^{-1}.
\]
Put \(a=u_{-31}\), \(b=u_{-7}\), \(c=u_{-25}\), \(k=u_0\). The indexed word \(W'\) cyclically reduces to \(k^3ba^{-1}c^{-2}ab^{-1}\) of width 31. The base of the HNN presentation is \(\mathcal B=\langle u_{-31},\ldots,u_0\mid k^3=z^2\rangle\); the left and right subgroups are \(L=\langle u_{-31},\ldots,u_{-1}\rangle\), \(R=\langle u_{-30},\ldots,u_0\rangle\), with shift \(\sigma(u_i)=u_{i+1}\). The base embeds, and eliminating the indices recovers \(F/\langle\!\langle W'\rangle\!\rangle\). [E69 HNN presentation](E69_MAGNUS_WIDTH_REPLAY.md#base-and-arbitrary-conjugator)

Write \(S=\{u_i:-30\le i\le-1,\ i\ne-25\}\), including \(b\). In \(\mathcal B\) replace \(c\) by \(z=b a^{-1} c a b^{-1}\), with inverse \(c=a b^{-1} z b a^{-1}\). This gives
\[
 \mathcal B=\langle a\rangle*(T*F(S)),\qquad
 T=\langle k,z\mid k^3=z^2\rangle
   =\langle k\rangle*_{\langle k^3\rangle=\langle z^2\rangle}\langle z\rangle .
\]
The factors of \(T\) are infinite cyclic and their embedded intersection is \(\langle d\rangle\), \(d=k^3=z^2\), by amalgamated normal form. Inside \(T*F(S)\) put \(K_0=\langle k\rangle*F(S)\), \(D_0=\langle z\rangle*F(S)\). A syllable from \(T\) in the reduced form of an element of \(K_0\cap D_0\) belongs to both cyclic subgroups of \(T\), so \(K_0\cap D_0=\langle d\rangle*F(S)\). The normal-form theorem includes the vertex inclusions and the exact edge intersection used here. [Collins, §2 Theorem 2.1 and Corollary 2.1](https://bremy.perso.math.cnrs.fr/BielefeldKM.pdf)

Since \(a,b\in L\), replacing \(c\) with \(z\) in its listed generators gives \(L=\langle a\rangle*D_0\). In particular its original indexed letters remain a free basis, via the reversible change between \(c\) and \(z\). For \(R\), any reduced alternating word on \(K_0\) and nonzero powers of \(c\) remains reduced in \(\langle a\rangle*(T*F(S))\) after each \(c^j\) is written \(a(b^{-1}z^jb)a^{-1}\). The middle term is nontrivial, and intervening nontrivial \(K_0\) syllables separate adjacent \(a\) syllables. This gives \(R=K_0*\langle c\rangle\) and its original free indexed basis. The same test shows that such a reduced \(R\) word belongs to \(L\) exactly when every \(K_0\) syllable is in \(D_0\), since all \(b^{-1}z^jb\) already lie in \(D_0\). First and last omitted syllables cause no new cancellations. Therefore
\[
 C=L\cap R=(\langle d\rangle*F(S))*\langle c\rangle
           =F(u_{-30},\ldots,u_{-1})*\langle d\rangle .
\]
In the \(R\) basis \(d=k^3=u_0^3\), and in the \(L\) basis \(d=(b a^{-1} c a b^{-1})^2\). The signs in these two representations fix the comparison.

## Conjugator equation and its abelianization

The two native words are \(pY,qY\), where \(p=u_{-6}u_{-4}^{-1}\), \(q=u_{-6}u_{-3}^{-1}\). Their stable exponent is \(-1\) and the relator has stable exponent zero, so inverse conjugacy is excluded. For a direct conjugacy choose a shortest reduced stable-letter conjugator \(g\) sending \(pY\) to \(qY\). If \(g=\gamma y^\varepsilon v\) has positive length, the only new Britton pinches next to the middle \(Y\) are \(y(vp)Y\) for \(\varepsilon=1\) and \(Yv^{-1}y\) for \(\varepsilon=-1\). The first shortens \(g(pY)\). The second shortens \((pY)g^{-1}\), and therefore \(g(pY)^{-1}\). Both replacements are still conjugators, while absence of either pinch leaves reduced length greater than one. Thus \(g\in\mathcal B\). The equation \(Ygy=q^{-1}gp\) then puts \(g\in R\) and \(\sigma^{-1}g\in L\). The right-hand side is in \(R\), and symmetry of the equation \(g=q(\sigma^{-1}g)p^{-1}\) puts \(g\) in \(L\) as well. Thus \(g,\sigma^{-1}g\in C\). [Britton's lemma and reduced length in Collins, §2 Theorem 2.2 and Corollary 2.2](https://bremy.perso.math.cnrs.fr/BielefeldKM.pdf)

Write \(\tau=\sigma^{-1}|_C:C\to L\), \(\iota:C\hookrightarrow L\). In \(L\) the necessary exact equation is \(\tau(g)=q^{-1}\iota(g)p\). Use \(v_i\) for the abelianized shared generator of \(C\) and \(v_d\) for the extra generator. The abelianized maps \(A=\tau_{\rm ab}\), \(B=\iota_{\rm ab}\) into \(L_{\rm ab}\) with basis \(e_{-31},\ldots,e_{-1}\) are
\[
 A(v_i)=e_{i-1},\quad B(v_i)=e_i\quad(-30\le i\le-1),\qquad
 A(v_d)=3e_{-1},\quad B(v_d)=2e_{-25}.
\]
The lower shared endpoint \(-30\) shifts to \(-31\), and the upper shared endpoint \(-1\) shifts to \(-2\). The image of \(v_d\) under \(A\) is at the upper end \(-1\) of the left interval because \(d=u_0^3\) in \(R\). Under \(B\), the conjugating \(a,b\) exponents cancel and \(2e_{-25}\) remains. The equation for the abelianization \(\sum_i m_i v_i+n v_d\) of \(g\) becomes
\[
 \sum_i m_i(e_{i-1}-e_i)+n(3e_{-1}-2e_{-25})=e_{-3}-e_{-4}.
\]
Summing all coordinates gives \(n=0\). The adjacent differences are linearly independent, as seen successively starting at coordinate \(-31\). The unique solution is \(m_{-3}=-1\), all other \(m_i=0\). Thus \(g=g_0\eta\) with \(g_0=u_{-3}^{-1}\) and \(\eta\in C'\).

## Actual defect and all columns

Use \([s,t]=sts^{-1}t^{-1}\). In the class-two quotient of \(L\), the images of \(\tau(\eta),\iota(\eta)\) are central. Substituting \(g=g_0\eta\) into the required equation yields
\[
 \tau(\eta)\iota(\eta)^{-1}
   =\tau(g_0)^{-1}q^{-1}\iota(g_0)p
   =u_{-4}\big[u_{-3},u_{-6}^{-1}\big]u_{-4}^{-1}.
\]
The central commutator quotient of a free group identifies \([u_i,u_j]\) with \(e_i\wedge e_j\). For this use, the bilinearity follows by reducing modulo the third lower central subgroup, and independence follows by mapping \(u_i\) to \((e_i,0)\) in the class-two group \(L_{\rm ab}\times\Lambda^2 L_{\rm ab}\) with multiplication \((v,w)(v',w')=(v+v',w+w'+\sum_{i<j}v_i v'_j e_i\wedge e_j)\). Its commutator has exterior coordinate \(v\wedge v'\). The same construction applies to the free group \(C\). The defect above is \(e_{-3}\wedge(-e_{-6})=e_{-6}\wedge e_{-3}\), with positive coefficient at gap 3. The exterior coordinate of the left side must belong to the image of \(\Lambda^2 A-\Lambda^2 B\).

On an ordered pair \(e_i\wedge e_j\), \(i<j\), let \(\ell(e_i\wedge e_j)=w(j-i)\) modulo five, where \(w(3)=1\), \(w(22)=1\), \(w(28)=4\) and every other weight is zero. On each of the \(\binom{30}{2}=435\) shared–shared columns, the two images have the same gap \(j-i\) since one shifts both indices. Their difference evaluates to zero even over the integers. On a mixed column \(v_i\wedge v_d\), the image difference is \(3e_{i-1}\wedge e_{-1}-2e_i\wedge e_{-25}\). The first wedge is ordered with gap \(-i\). In the second wedge the order changes at \(i=-25\); the wedge itself is zero at that index. This accounts for every one of the 30 mixed columns.

| Index \(i\) | First term | Second term | Integer sum |
| --- | ---: | ---: | ---: |
| \(-28\) | \(3w(28)=12\) | \(-2w(3)=-2\) | \(10\) |
| \(-22\) | \(3w(22)=3\) | \(+2w(3)=2\) | \(5\) |
| \(-3\) | \(3w(3)=3\) | \(+2w(22)=2\) | \(5\) |
| Other 27 indices | \(0\) | \(0\) | \(0\) |

For the last row the first term vanishes by \(-i\notin\{3,22,28\}\). The second can reach gap 3 only at \(-28,-22\) and gap 22 only at \(-3\) in this interval. Gap 28 would require \(i=-53\) or \(i=3\), both outside. An independent integer enumeration of the 435 and 30 columns gives the same table. The image of the difference is therefore killed by \(\ell\), but the defect gives \(\ell(e_{-6}\wedge e_{-3})=1\). This excludes the necessary fixed-basis equation for \(W'\).

The class-two projection was applied to the equation in the free subgroup \(L\). It furnishes a linear obstruction there, with no extension to a homomorphism from the full middle group required. The separate finite-image test and any extension across relative basis actions depend on their own checks for this literal signed class.
