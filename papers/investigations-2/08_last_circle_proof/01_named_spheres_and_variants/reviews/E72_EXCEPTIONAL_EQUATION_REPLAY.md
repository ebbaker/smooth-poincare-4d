# NSV-E72 · The shifted equation at the exceptional intersection

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded E request designates GPT-6.2 Sol at ultra effort. Actual serving variant and effort were unavailable. Checkout base 7d7a0b949290. This independent reconstruction uses the original \(r,h\) in their fixed \(x,y\) basis and the exact R41 word \(W'\), whose freely reduced spelling has 89 letters and SHA-256 3be26fc61514d613ac192ebc0090c23bed9370616a80ca6890280d4eeaf08c45. It checks the exceptional intersection and the middle conjugacy. [Frozen E72 request](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) · [R41 and its predecessor](../notes/B23_MAGNUS_INTERSECTION_CONSTRAINT.md)

The actual adjacent Magnus subgroups intersect in the shared free group with one additional free generator \(d=u_0^3=z^2\). The exceptional intersection satisfies the necessary R40 condition. The stronger shifted equation still has no solution: its class-two commutator equation reduces at two index gaps to integer equations of determinant five with a nonintegral solution. Thus the specified partners are not signed conjugate in the middle quotient in the fixed basis.

## The actual exceptional intersection

Write \(X=x^{-1}\), \(Y=y^{-1}\), \(u=y^6X\), and \(u_i=y^iuy^{-i}\). Independent free substitutions for the frozen \(f=Xy^{24}xy\), \(z=f^{-1}uf\), and \(W'=u^3z^{-2}\) give
\[
 f=u_{-6}u_{18}^{-1}y^{25},\qquad
 z=u_{-7}u_{-31}^{-1}u_{-25}u_{-31}u_{-7}^{-1}.
\]
The Magnus base \(B\) has indexed generators \(u_{-31},\ldots,u_0\) and relation \(u_0^3=z^2\). Put \(a=u_{-31}\), \(b=u_{-7}\), \(c=u_{-25}\), \(k=u_0\), and \(S=\{u_{-30},\ldots,u_{-1}\}\setminus\{c\}\). Replacing \(c\) by \(z=ba^{-1}cab^{-1}\) is reversible, with \(c=ab^{-1}zba^{-1}\). Thus
\[
 B=\langle a\rangle * B_0,\qquad B_0=J*F(S),\qquad
 J=\langle k,z\mid k^3=z^2\rangle .
\]
Here \(J\) is the amalgam of the two infinite cyclic groups along \(k^3=z^2\). More explicitly the map \(k\mapsto2,\ z\mapsto3\) to \(\mathbb Z\) shows that the two generators and their common power have infinite order. The quotient \(C_3*C_2\) shows that \(k^m=z^n\) implies \(3\mid m\), \(2\mid n\), and the infinite cyclic map then gives \(m/3=n/2\). It follows that \(\langle k\rangle\cap\langle z\rangle=\langle d\rangle\) with \(d=k^3=z^2\).

Put \(K=\langle k\rangle*F(S)\) and \(D=\langle z\rangle*F(S)\) inside \(B_0\). Its free product normal form gives \(K\cap D=\langle d\rangle*F(S)\), by testing each \(J\)-syllable. The left adjacent subgroup \(L=\langle u_{-31},\ldots,u_{-1}\rangle\) equals \(\langle a\rangle*D\), freely generated on its original indexed alphabet since the change \(c\leftrightarrow z\) in that basis is reversible. The right adjacent subgroup \(R=\langle u_{-30},\ldots,u_0\rangle\) equals \(K*\langle c\rangle\). To see injectivity and identify its intersection with \(L\), expand every nontrivial \(c^n\) in a reduced alternating word on \(K,\langle c\rangle\) as \(a(b^{-1}z^n b)a^{-1}\). The interior term \(b^{-1}z^n b\) is nontrivial in \(D\). Between consecutive such blocks there is a nontrivial \(K\)-syllable in \(B_0\), so the expanded word stays reduced in \(\langle a\rangle*B_0\). It lies in \(L\) precisely when each \(K\)-syllable lies in \(D\). This covers the one-syllable and empty cases as well.

It follows that \(R\) is free on its indicated basis and that
\[
 C:=L\cap R=(\langle d\rangle*F(S))*\langle c\rangle
 =F(u_{-30},\ldots,u_{-1})*\langle d\rangle.
\]
The common-power generator lies outside the shared indexed free subgroup, by this free product. In the basis of \(R\) it is \(u_0^3\). In the basis of \(L\) the same element is
\[
 d=(u_{-7}u_{-31}^{-1})\,u_{-25}^2\,(u_{-7}u_{-31}^{-1})^{-1}.
\]

## Shift equations in degrees one and two

The shift \(\sigma:L\to R\), \(u_i\mapsto u_{i+1}\), is defined on the free indexed bases. The HNN extension with \(y\ell y^{-1}=\sigma(\ell)\) gives \(\langle x,y\mid W'\rangle\) by eliminating the indexed generators other than \(u_0\). The partners are \(r=pY,\ h=qY\), with \(p=u_{-6}u_{-4}^{-1}\), \(q=u_{-6}u_{-3}^{-1}\) in the shared indexed subgroup. Both have stable exponent \(-1\), and inversion changes it to \(1\).

If \(g(pY)g^{-1}=qY\), choose \(g\) of least reduced stable length. For a positive last stable letter of \(g\), the only possible new pinch is against the middle \(Y\) on its left, shortening \(g(pY)\). For a negative last stable letter the only possible pinch is on the right of the middle \(Y\), shortening \((pY)g^{-1}\) and hence \(g(pY)^{-1}\). The shorter words remain conjugators. With neither pinch the word has reduced length \(2\ell(g)+1>1\) whenever \(\ell(g)>0\). Therefore \(g\in B\). Now \(Ygy=q^{-1}gp\in B\) forces \(g\in R\) by Britton's lemma. The inverse shift \(\sigma^{-1}(g)\) lies in \(L\) and equals \(q^{-1}gp\in R\). Both \(\sigma^{-1}(g)\) and \(g=q\sigma^{-1}(g)p^{-1}\) lie in \(C\). [Britton, *The Word Problem*, Lemmas 3–4](https://doi.org/10.2307/1970200) · [Length-one calculation in the preceding base](E68_MAGNUS_INTERSECTION_REPLAY.md)

Use the two homomorphisms \(A=\sigma^{-1}|_C:C\to L\) and \(J_0:C\hookrightarrow L\). On shared letters their abelianized maps send \(e_i\) to \(f_{i-1}\) and \(f_i\), respectively, where \(e_i\) and \(f_i\) denote indexed coordinate vectors in \(C_{\mathrm{ab}}\) and \(L_{\mathrm{ab}}\). On the additional vector \(e_d\) they give \(3f_{-1}\) and \(2f_{-25}\), respectively. Write \(n_i\) for the shared exponent sums of \(g\) and \(\nu\) for its exponent in \(d\). The abelianization of \(A(g)=q^{-1}J_0(g)p\) in \(L\) is, with a Laurent variable \(s\),
\[
 s^{-1}\!\left(\sum_{i=-30}^{-1} n_i s^i+3\nu\right)
 =\sum_{i=-30}^{-1}n_i s^i+2\nu s^{-25}+s^{-3}-s^{-4}.
\]
At \(s=1\) this gives \(\nu=0\). The remaining equation yields \(G_R(s)=\sum_i n_i s^i=-s^{-3}\), since \((s^{-1}-1)G_R(s)=(1-s^{-1})s^{-3}\). Thus \(g=g_0 h_0\) for \(g_0=u_{-3}^{-1}\) and \(h_0\in[C,C]\).

On commutator subgroups, use the additive coordinate of degree two that sends \([v,w]=vwv^{-1}w^{-1}\) to \(\overline v\wedge\overline w\) in the exterior square of the abelianization. For an elementary construction, on \(V\oplus\Lambda^2V\) use \((v,P)(w,Q)=(v+w,P+Q+v\wedge w)\), and send each free generator to its coordinate vector with zero second component. The operation is associative by bilinearity. A commutator has second component \(2v\wedge w\) and first component zero. Products of commutators therefore have an even second component. Dividing by two defines the integral coordinate, and the commutator formula shows its naturality under the induced maps \(\Lambda^2 A\) and \(\Lambda^2J_0\). Conjugation has trivial effect on this coordinate.

In \(L\) one has
\[
 A(g_0)=u_{-4}^{-1},\qquad
 q^{-1}J_0(g_0)p=[u_{-3},u_{-6}^{-1}]\,u_{-4}^{-1}.
\]
After canceling the common abelian component and ignoring conjugations of commutator terms in the degree-two coordinate, the exact shifted equation implies
\[
 (\Lambda^2 A-\Lambda^2 J_0)\,H=f_{-6}\wedge f_{-3},
 \qquad H\in\Lambda^2 C_{\mathrm{ab}},
\]
where \(H\) is the coordinate of \(h_0\). The signs use \(f_{-3}\wedge(-f_{-6})=f_{-6}\wedge f_{-3}\).

## The integral obstruction

Send every \(f_i\wedge f_j\) with \(i<j\) to \(E_{j-i}\), the coordinate for the positive gap \(j-i\). Both maps on any pair of shared letters preserve its gap, so the difference drops out. For an exceptional pair \(e_{-m}\wedge e_d\) with \(1\le m\le30\), its gap image under the difference is
\[
 3E_m-2\operatorname{sgn}(m-25)\,E_{|m-25|},
\]
where the second term is zero at \(m=25\). The first term uses the ordered pair \((-m-1,-1)\), and the second comes from \((-m,-25)\) with its induced orientation. Let \(c_m\in\mathbb Z\) be the \(e_{-m}\wedge e_d\) coefficients of \(H\). The predicted right side has gap \(3\). The coordinates \(25,\ldots,30\) therefore force \(c_{25}=\cdots=c_{30}=0\), since \(|m-25|\le24\) throughout. For \(1\le m\le24\), the remaining columns are \(3E_m+2E_{25-m}\). Thus the gap \(3\) and gap \(22\) coordinates require
\[
 3c_3+2c_{22}=1,\qquad 2c_3+3c_{22}=0.
\]
Their rational solution is \((c_3,c_{22})=(3/5,-2/5)\), contradicting integrality.

For a short certificate of the same obstruction, weight gaps \(3,22,28\) by \(1,1,4\) respectively and all other gaps by zero modulo \(5\). Every shared pair maps to zero under the weighted difference. For exceptional pairs, only \(m=3,22,28\) can contribute. Their weighted values are \(3+2,\ 3+2,\ 12-2\), all zero modulo \(5\). The source gap has weight \(1\). This is an obstruction to the necessary equation in the free associated subgroup \(L\). It uses no claim about finite representations of the whole middle quotient. Its scope is the actual \(W'\) and prescribed fixed-basis partners. Any extension to relative basis changes uses the separately checked signed stabilizer of \(W'\).

## Complementary finite certificate

I also independently evaluated the E70 assignment into \(\mathrm{SL}_2(\mathbf F_{19})\), with row-major \(x=(0,18,1,2)\) and \(y=(2,3,10,6)\). Both determinants are one. The direct letter-by-letter value of the 89-letter \(W'\) is \(I\). The images of \(u,z\) are \((1,13,0,1)\), \((1,10,0,1)\), respectively, and indeed their third and second powers agree. The partner matrices are \(r=(7,16,16,15)\), \(h=(1,9,0,1)\) with signed traces \(3,3\) and \(2,2\) for the words and their inverses. For \(c=[x,y]\), the image of \([c,xcx^{-1}]\) is \((4,2,6,8)\), certifying a nonmetabelian image. This independently excludes signed conjugacy in the whole middle quotient for the fixed basis. [E70 producer checker and direct assignment](../numerics/e70_exceptional_partner.py)
