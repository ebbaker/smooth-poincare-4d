# DLP-E05 · Independent replay of the marked ellipsoid

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded E packet requested GPT-6.2 Sol/ultra. Actual serving variant and effort are unavailable. Base \(6945e9e9c890\). Inputs are the [frozen request](../research-progress/handoffs/DLP_R03_ELLIPSOID_REQUEST_20261201.md) (SHA-256 prefix 5b3230a9d8e5), the [fixed control](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md) (e6edd1af3b87), and the [original markings](../notes/E01_MARKED_SCALE_20261129.md) (348e25950b1e). The central leaf calculation was reconstructed independently of the producer's return. The final section independently checks the producer's subsequently communicated exact-minimum claim on the same specified collar.

The trace \(\beta=P\lambda_G|_H\) is the unique solution of the prescribed boundary Hodge equations. In the outward Euclidean physical clock its value satisfies
\[
 \beta(K)>P\kappa\sqrt\epsilon
       \left(\frac{129}{65536}-2^{-100}\right)
       >\frac{P\kappa\sqrt\epsilon}{512}
\]
on the entire specified ellipsoid. The estimate includes the first matching term and its derivative.

## Source and exactness

Gerig's Example 1.7 gives the birth polynomial on complex-oriented \(\mathbb C^2\), the retained small twisted circle, and the Euclidean end. The matching used here follows the defining expression in Taubes (2.7), using the cutoff fixed in the control. In coordinates \((z_{\mathrm{phys}},w_{\mathrm{phys}})=\sqrt\epsilon(Z,W)\), put
\[
 \begin{gathered}
 u=|Z|^2,\quad v=|W|^2,\quad Q=u+v,\quad
 \sigma=\tfrac i2(dZ\wedge d\bar Z+dW\wedge d\bar W),\\
 E=(Z,W),\quad \alpha_0=\tfrac12\iota_E\sigma,\quad
 \epsilon=2^{-60},\quad \kappa=2^{-80},\quad
 P=\kappa\epsilon^2,\quad \lambda=R_G/\sqrt\epsilon=2^{80},\\
 p=u-v-1,\qquad C=(u-v-2)/4,\qquad
 M=\lambda W-\bar Z\bar W,\qquad N=\lambda W/3-\bar Z\bar W/4.
 \end{gathered}
\]
Write \(b(Q)=\epsilon^{-1}\chi(Q/2)\), with \(\chi\) the source control's normalized cutoff. The completed normalized two-form and its primitive through the first matching region are
\[
 \begin{split}
 \omega_G&=\Omega_{\rm raw}+d(b\alpha_0),\qquad
 \Omega_{\rm raw}=p\,\sigma+\Re(iM\,dZ\wedge dW),\\
 \lambda_G&=\ell_{\rm raw}+b\alpha_0,\qquad
 \ell_{\rm raw}=C\,\iota_E\sigma+\Re\!\bigl(iN(Z\,dW-W\,dZ)\bigr).
 \end{split}
\]
The pullback of the physical two-form is \(P\omega_G\). In particular the factor \(\epsilon^{-1}\) in \(b\) comes from the physical first-shell addition, whose standard primitive scales by \(\epsilon\). The closedness of the raw form can also be checked by \(d((u-v)\sigma)=d\Re(i\bar Z\bar W\,dZ\wedge dW)\). Cartan's formula on its homogeneous closed pieces of coefficient degrees \(0,1,2\) gives the respective radial primitive factors \(1/2,1/3,1/4\), yielding \(d\ell_{\rm raw}=\Omega_{\rm raw}\). Adding \(d(b\alpha_0)\) proves exactness across \(Q=2\), including the flat seam. [Gerig, arXiv v3, Example 1.7](https://arxiv.org/pdf/1905.10938#page=3) · [Taubes, §2, (2.1)–(2.7) and (2.16)](https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806605523900329985-1806605523900329985-9fa5106dca972fdc95f65c34eac2bf03.pdf#page=3)

## Coulomb equation in the transported round metric

Use \(F(z,w)=(\sqrt a\, z,w)\), \(a=257/128\), with \(|z|^2+|w|^2=1\). Here \(z,w\) denote round sphere coordinates. The \(F\)-pullback of the diagonal part of \(\lambda_G\) is
\[
 \left(C+\frac b2\right)\left(a\,\Im(\bar z\,dz)+\Im(\bar w\,dw)\right),
\]
where the coefficient depends only on the squared moduli. The duals of the two angular one-forms on the round sphere generate the two plane rotations. Their flows are isometries and their derivatives of this coefficient vanish. This proves zero divergence for the entire diagonal expression, including \(b\alpha_0\).

Write \(\eta=z\,dw-w\,dz\). The mixed pullback is
\[
 \sqrt a\ \Re\bigl(i f\eta\bigr),\qquad
 f=\lambda w/3-\sqrt a\,\bar z\bar w/4 .
\]
In the complex-bilinear extension of the round metric, \(\eta^\sharp=V=2(-w\partial_{\bar z}+z\partial_{\bar w})\). This ambient vector is tangent to every centered sphere and has zero Euclidean divergence. Its normal derivative has zero normal component by linear homogeneity, so its intrinsic round divergence vanishes. Also \(V(w)=0\) and \(V(\bar z\bar w)=2(|z|^2-|w|^2)\). Thus \(V(f)\) is real and \(\Re(iV(f))=0\), proving zero divergence for the mixed pullback. This computation works at both coordinate circles as well. It follows that \(d^*_{\rm round}\beta=0\) on \(H\). The difference of two solutions is a closed, co-closed one-form on \(S^3\), and \(H^1(S^3;\mathbb R)=0\) removes the ambiguity.

## Physical volume, sign and matching

Let \(\nu_E\) be the surface volume on \(H\) induced by the normalized Euclidean metric and its outward normal \(n\). The characteristic is \(\iota_X\nu_E=\omega_G|_H\); therefore \(X^\flat=(\iota_n*_4\omega_G)|_{TH}\). This sign follows by using a positive orthonormal frame beginning with \(n\). Put
\[
 D=\sqrt{u/a^2+v},\qquad n_0=(Z/a,W),\qquad n=n_0/D.
\]
The ellipsoid equation is \(u/a+v=1\), so \(a^{-1/2}\le D\le1\). The raw form is Euclidean self-dual, and the normalized Euclidean dual of its raw characteristic \(X_{\rm raw}\) is \(\iota_n\Omega_{\rm raw}\). The component parallel to \(n\) of this ambient covector vanishes. Write \(J\) for multiplication by \(i\) in the two planes. The diagonal pairing in \(D\ell_{\rm raw}(X_{\rm raw})\) has the factor
\(\langle JE,Jn_0\rangle=u/a+v=1\). The mixed pairing has the same factor, times \(\Re(N\bar M)\). The remaining two contractions are
\[
 \begin{split}
  \Re(iN(Z\,dW-W\,dZ))(Jn_0)
   &=-(1-a^{-1})\Re(NZW),\\
  \Re(iM\,dZ\wedge dW)(n_0,JE)
   &=(1-a^{-1})\Re(MZW).
 \end{split}
\]
Together they give the signed identity
\[
 D\ell_{\rm raw}(X_{\rm raw})
 =Cp+\Re(N\bar M)+(1-a^{-1})\Re((CM-pN)ZW). \tag{1}
\]

The ranges \(0\le v\le1\), \(u=a(1-v)\), and \(a<9/4\) give
\[
 Cp=\frac{(a-2)(a-1)}4-\frac{(a+1)(2a-3)}4v
                  +\frac{(a+1)^2}{4}v^2
       \ge \frac{129}{65536}-2v .
\]
For the other terms use
\[
 \Re(N\bar M)=\lambda^2 v/3-(7\lambda/12)\Re(ZW^2)+uv/4
                 \ge (\lambda^2/3-\lambda)v .
\]
Indeed \(\sqrt u<3/2\). Since \(|C|\le1\), \(|p|\le2\), \(|M|\le(3\lambda/2)\sqrt v\), and \(|N|\le(\lambda/2)\sqrt v\), the absolute value of the final term in (1) is at most \(4\lambda v\). The remaining coefficient of \(v\) is bounded below by \(\lambda^2/3-5\lambda-2>0\). Dividing by \(D\le1\) gives \(\ell_{\rm raw}(X_{\rm raw})\ge129/65536\).

For \(Q>2\) on \(H\), set \(s=Q/2-1\le1/256\) and \(I=\int_0^1 e^{-1/[t(1-t)]}\,dt\). The middle half of the interval yields \(I\ge e^{-16/3}/2\), so \(I^{-1}<2^{11}\) using \(e<3\). For \(0<t\le s\), the integrand is at most \(e^{-1/t}\le e^{-256}<2^{-256}\). Applying the bounds to the integral cutoff and its derivative gives \(0\le b<2^{-193}\), \(0\le b'<2^{-186}\). On \(Q\le2\) both vanish. With \(\Delta\ell=b\alpha_0\), \(\Delta X^\flat=\iota_n*_4(b\sigma+b'\,dQ\wedge\alpha_0)|_{TH}\), use
\[
 \begin{gathered}
 |\Delta\ell|\le b\sqrt Q/2<2^{-185},\qquad
 |\Delta X|\le b+Q|b'|<4\cdot2^{-185},\\
 |\ell_{\rm raw}|\le2\lambda,\qquad |X_{\rm raw}|\le2\lambda .
 \end{gathered}
\]
Here the \(Q|b'|\) term uses \(|dQ|=2\sqrt Q\), \(|\alpha_0|=\sqrt Q/2\), and the Euclidean star on the decomposable two-form \(dQ\wedge\alpha_0\). The absolute error in the evaluation is less than \(10\lambda\,2^{-185}+4\cdot2^{-370}<2^{-100}\). This uses the ambient star of the full matching term.

The outward surface Jacobian of \(F\) is \(\det F\,|F^{-T}(z,w)|=a\sqrt{|z|^2/a+|w|^2}=aD\). Thus, on \(S^3\), the pullback of the normalized Euclidean surface volume is \(aD\,\nu_{\rm round}\), and the pullback of the physical one is \(\epsilon^{3/2}aD\,\nu_{\rm round}\). The metric for the Hodge equation is the transported round metric, whose pulled-back volume is \(\nu_{\rm round}\). Using \(\nu_E\) in the definition of \(X\) gives \(K=(P/\epsilon^{3/2})X=\kappa\sqrt\epsilon\,X\) under the physical coordinate identification. A characteristic defined with the unit round volume and the pulled-back physical two-form would therefore be \(\epsilon^{3/2}aD\,F^{-1}_*K\). The physical evaluation is precisely \(P\kappa\sqrt\epsilon\,\lambda_G(X)\). In particular \(\beta\wedge d_H\beta=\beta(K)\nu_{\rm phys}>0\) with the compact side's outward orientation.

## Ball and marked collar

The compact side is \(F(\overline B^4)\) in normalized coordinates, a smooth parametrized ball by the positive real determinant of \(F\). Define \(\rho(Z,W)=\sqrt{u/a+v}\); the collar has \(\rho=1+t\), \(|t|\le1/1024\). The product map is embedded with a smooth inverse obtained from \(\rho\), and increasing \(t\) points outward. Its ambient Euclidean radial norm is bounded by \((1025/1024)\sqrt a<3/2\). Thus \(Q<9/4<4\) throughout the collar, inside the core and first cutoff-transition region. The exact standard end begins by radius \(32\sqrt2\) in these coordinates and the prescribed cut is in that end. The pole remains at infinity. The only remaining zero has \(W=0,\ |Z|=1\), so \(\rho=a^{-1/2}<3/4\). Because \(\rho\) is 1-Lipschitz in normalized coordinates, Euclidean distance from each leaf to the circle is at least \(255/1024\), and physical distance at least \((255/1024)\sqrt\epsilon\). The physical distance between the central leaf and each endpoint leaf is exactly \(\sqrt\epsilon/1024\), by the same Lipschitz lower bound with equality on \(Z=0\).

The physical form is evaluated at its original points and the ambient marks retain their original coordinates. The clockwise circle period remains \(\pi P/2\), as seen by integrating \(P(u-1)\sigma\) on the unchanged \(W=0,\ u\le1\) disk with its reversed complex orientation. The positive compact pole chart retains the original \(\Lambda^-_p\) residue because the exterior and cut are fixed. This verifies the estimate on the specified marked standard puncture with its explicitly parametrized inside. [Original pole and circle markings](../notes/E01_MARKED_SCALE_20261129.md)

## Exact minimum on the specified collar

For a leaf \(H_t=(1+t)F(S^3)\) set \(s=(1+t)^2\), \(L=as\), \(\delta_a=1-a^{-1}\), \(A=C+b/2\), \(B=p+b\). Now \(u/a+v=s\), \(Q=L-(a-1)v\), and \(D^2=s/a+\delta_a v\). The exact outward-characteristic formula retains \(db\wedge\alpha_0\). In the ambient Euclidean metric,
\[
 dQ\wedge\alpha_0=E^\flat\wedge(JE)^\flat,\qquad
 *_4(dQ\wedge\alpha_0)=Q\sigma-dQ\wedge\alpha_0 .
\]
To see the second identity, choose an oriented unitary frame with first real vector \(E/\sqrt Q\). The star exchanges the two oriented real-plane area forms. Since \(\langle n_0,E\rangle=s\) and \(\langle n_0,JE\rangle=0\), the derivative adds \(b'(QJn_0-sJE)^\flat/D\) to \(X^\flat\). Its pairing with \(A(JE)^\flat\) vanishes by \(\langle JE,Jn_0\rangle=s\), and its pairing with the mixed primitive is \(-\delta_a Qb'\Re(NZW)/D\). The same two cross contractions as in (1) therefore give
\[
 D\lambda_G(X)
   =s\bigl(AB+\Re(N\bar M)\bigr)
        +\delta_a\Re\bigl((AM-(B+Qb')N)ZW\bigr). \tag{2}
\]
At \(W=0\), let \(A_0=(L-2)/4+b(L)/2\), \(B_0=L-1+b(L)\), and \(D_{\rm axis}=\sqrt{s/a}\). The value is \(m=s A_0B_0/D_{\rm axis}=\sqrt L A_0B_0\).

The original collar bounds give \(99/100<s<101/100\) and
\[
 2+\frac{3}{1024}<a(1023/1024)^2\le L
 \le a(1025/1024)^2<2+\frac1{80}.
\]
For the lower bound use \(a<5/2\) and \((1023/1024)^2>1-1/512\). The upper bound follows by expanding the square and using \(a<9/4\). Consequently \(Q/2-1<1/160\). On its positive range the bump integrand is bounded by \(e^{-160}<2^{-224}\), where \(e>8/3\) implies \(e^5>2^7\). Together with \(I^{-1}<2^{11}\) this gives \(b,b'<2^{-154}\), accounting for the derivative factor \(1/2\) and the integration interval of size \(<1/160\). On \(Q\le2\) both again vanish.

Throughout the collar, \(|A|<1\), \(|B|<3\), \(|B+Qb'|<4\). With \(s\) fixed, the derivative with respect to \(v\) of each coefficient meets \(|\partial_v A|<1\) and \(|\partial_v B|<4\), since \(Q=L-(a-1)v\) and \(u-v=L-(a+1)v\). Hence \(AB\ge A_0B_0-7v\). The same mixed-square estimate as in (1) applies since \(|Z|<3/2\). The last term of (2) has absolute value at most \(6\lambda v\) by \(|M|\le(3\lambda/2)\sqrt v\), \(|N|\le(\lambda/2)\sqrt v\) and \(|ZW|\le(3/2)\sqrt v\). Finally \(D-D_{\rm axis}=\delta_a v/(D+D_{\rm axis})\le v\) because \(D_{\rm axis}>1/2\). The axis value satisfies \(0<m<1\), using \(0<A_0<1/100\), \(0<B_0<3\) and \(\sqrt L<3/2\). Thus
\[
 D\bigl(\lambda_G(X)-m\bigr)
 \ \ge\ \bigl[s(\lambda^2/3-\lambda-7)-6\lambda-m\bigr]v .
\]
The coefficient is strictly positive for the frozen \(\lambda\) and entire \(s\)-interval. This proves the exact minimum and its equality locus \(W=0\). Moreover \(m>\sqrt 2\,3/4096>21/20480>1/1024\) since \(L>2+3/1024\), \(B_0>1\), and \(\sqrt 2>7/5\).

On the equality circle \(Z=\sqrt L e^{i\theta}\), the mixed form vanishes and the contracted derivative term is zero. The physical velocity is consequently \(\dot\theta=\kappa\sqrt\epsilon\,B_0/\sqrt L>0\) and the first period is \(2\pi\sqrt L/(\kappa\sqrt\epsilon\,B_0)\). Its action is \(2\pi P L A_0\). The value of the least invariant mean is \(P\kappa\sqrt\epsilon\,m\) on each leaf. Any invariant probability attaining it must be supported on the equality circle. Averaging a continuous test function over the circle's first period shows that its only invariant probability is \(d\theta/(2\pi)\), equivalently the normalized physical-time measure.

For these leaves the Hodge calculation also transports by \((1+t)F\). The diagonal rotation coefficients remain invariant, and the mixed pullback is \((1+t)^2\sqrt a\,\Re(if_t\eta)\) with \(f_t=\lambda(1+t)w/3-(1+t)^2\sqrt a\,\bar z\bar w/4\). The Euclidean surface Jacobian in round coordinates is \(saD\) before multiplication by \(\epsilon^{3/2}\). Thus the transported unit round equation and Euclidean physical clock retain the same roles on each leaf.

The [completed producer return](../notes/DLP_ELLIPSOID_HODGE_20261201.md) agrees on the Coulomb trace, cutoff margin, exact minimum, physical period and minimizing probability. Its \(C_0,D_0\) are \(A_0,B_0\) here.
