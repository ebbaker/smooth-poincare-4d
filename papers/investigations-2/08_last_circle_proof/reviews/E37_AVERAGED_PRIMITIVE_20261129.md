# LCP-E37 · Averaged primitive and contact-boundary test

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Independent bounded E37 reconstruction under the [frozen packet][request] (`b3627fa38ca8`). The packet specifies GPT-6.2 Sol/ultra as the helper setting. Actual serving model and effort are unavailable. Checkout `7d7a0b949290` with the working [collar packet][collar] (`45846977860b`) and pretest register (`d9b03e1b39b3`). The bound applies to any embedded ball with the prescribed smooth oriented parametrization by the unit round three-sphere and an actual compact two-sided symplectic collar, including the Gerig control when equipped with such a collar.

## The averaged right inverse

Let \(H=S^3\) have its unit round metric \(g\), and put \(D=\|\tau\|_{\infty,\mathrm{comass}}\) for a smooth closed two-form \(\tau\). For a pole \(y\), use \(F_y(u,x)=\exp_y(u\exp_y^{-1}x)\) on \(0\le u\le1\), \(x\ne-y\), and define
\[
  (K_y\tau)_x(v)=\int_0^1 \tau_{F_y(u,x)}
       (\partial_u F_y, (d_xF_y)v)\,du .
\]
In round polar coordinates \(x=\cos r\,y+\sin r\,n\), with \(n\) unit in \(T_yS^3\), the radial derivative of \(F_y\) in \(x\) is \(u\) times the radial unit tangent. Its wedge with \(\partial_uF_y\) vanishes. The angular derivative takes the component \(v_\perp\) perpendicular to the radial direction to a vector of length \(\sin(ur)|v_\perp|/\sin r\). Indeed the corresponding displacement \(dn\) in the sphere of unit directions has length \(|v_\perp|/\sin r\) and gives a displacement of length \(\sin(ur)|dn|\) at radius \(ur\). The geodesic speed in \(u\) is \(r\). Thus
\[
  |(K_y\tau)_x(v)|\le D|v_\perp|\int_0^1
      \frac{r\sin(ur)}{\sin r}\,du
     =D|v_\perp|\tan(r/2).
\]
The formula at \(x=y\) extends smoothly by the exponential expression. The homotopy identity gives \(dK_y\tau=\tau\) off \(-y\). At \(-y\) the possible singularity is integrable. To verify the identity globally in distributions, test it against a smooth one-form, apply Stokes after removing the radius-\(\varepsilon\) geodesic ball at \(-y\), and let \(\varepsilon\) decrease to zero. The boundary pairing is bounded by \(4\pi\sin^2\varepsilon\,D\cot(\varepsilon/2)\) times the test-form sup norm, which tends to zero. The interior pairings converge by local integrability.

Average with normalized round measure \(d\mu=dV/(2\pi^2)\), setting \(a=\int_{S^3}K_y\tau\,d\mu(y)\). The averaged bound at every \(x\) is
\[
  \|a\|_\infty\le \frac{4\pi D}{2\pi^2}\int_0^\pi
       \sin^2r\,\tan(r/2)\,dr=\frac4\pi D,
\]
using \(\sin^2r\tan(r/2)=\sin r(1-\cos r)\). This same estimate gives Fubini for the distributional derivative, so \(da=\tau\).

Smoothness follows by fixing the singularity before differentiating. Near any \(x_0\), choose a smooth rotation \(R_x\in SO(4)\) sending \(x_0\) to \(x\), and identify tangent vectors by \(v_x=R_xv_0\). The homotopy is rotation-equivariant, hence after rotation of the integration variable
\[
  a_x(R_xv_0)=\int_{S^3}(K_y(R_x^*\tau))_{x_0}(v_0)\,d\mu(y) .
\]
The kernel is now fixed at \(x_0\); the sole pole of the integrand's bound is \(y=-x_0\). Derivatives in \(x\) act on the smooth family \(R_x^*\tau\). On each compact parameter neighborhood each such derivative is uniformly bounded in comass, so its integral is dominated by a constant times the same integrable \(\tan(d_g(y,x_0)/2)\). Differentiation under the integral to every order gives a smooth one-form. Its distributional exterior derivative is therefore the ordinary derivative. This proves the claimed constant as an upper bound for this operator.

## Cost and transport on the given ball collar

Pull the original ambient closed form back by the actual parametrized collar \(F:[-w,w]\times H\to M\) and call it \(\Omega\). Assume it is symplectic with the ambient orientation throughout the collar, \(t\) increases outward, and the collar misses the cap and the zero set. Measure four-dimensional norms in \(dt^2+g\) on this pullback and use the same metric for all slices. Let \(\omega_H=\Omega|_{\{0\}\times H}\), let \(\alpha\) be a primitive of \(\omega_H\), and fix one smooth trial \(\ell\) satisfying \(\ell\wedge d\ell>0\) in the given boundary orientation. Apply the averaged right inverse to \(\tau=d\ell-\omega_H\). Write \(c=4/\pi\), and for a smooth cutoff \(\chi=1\) near zero, supported in \((-w,w)\), set \(\sigma=\chi(t)\pi^*a\). Then
\[
 d\sigma=\chi\pi^*\tau+\chi'\,dt\wedge\pi^*a,
 \qquad
 \|d\sigma(t,x)\|_{\mathrm{comass}}
     \le \sqrt{\chi(t)^2|\tau_x|^2+\chi'(t)^2|a_x|^2}
     \le D\sqrt{\chi(t)^2+c^2\chi'(t)^2}.
\]
For the first bound, decompose a unit simple bivector orthogonally into its horizontal and normal parts and apply Cauchy–Schwarz. Horizontal two-form comass equals the Euclidean coefficient norm in three dimensions. For direct pointwise evaluation in four dimensions, the exact squared comass is \((S+\sqrt{S^2-4P^2})/2\), with \(S=\chi^2|\tau|^2+\chi'^2|a|^2\) and \(P=\chi\chi'\langle *_g\tau,a\rangle\). In the orthogonal two-block form of a real skew operator, \(S\) is the sum of the two squared singular values counted once each, and \(|P|\) is their product by the wedge square. Thus the bound by \(S\) covers all orientations of the two terms, including equality when \(P=0\).

For \(p=(t,x)\), let \(m(p)=\inf_{|v|=1}|\iota_v\Omega_p|\), and let \(m_*\) be its minimum on the compact collar. It is positive. One sufficient condition is
\[
 D C_\chi<m_* ,\qquad
 C_\chi=\max_{[-w,w]}\sqrt{\chi^2+c^2(\chi')^2}.
\]
The pointwise bound with \(m(p)\) can also be checked on the support of \(d\sigma\). The comass of a two-form equals the operator norm of its contraction map. Consequently \(\Omega_s=\Omega+s\,d\sigma\) is closed and symplectic for \(0\le s\le1\), with least singular value at least \(m_*-DC_\chi\). Its orientation follows by continuity. The units are fixed by \(F\) and \(dt^2+g\). Multiplying the original form and trial one-form by the same positive normalization factor multiplies \(D\) and \(m_*\) by that factor.

Solve \(\iota_{V_s}\Omega_s=-\sigma\) on the collar and extend \(V_s\) by zero. It has compact support away from the two collar ends. The ambient flow \(\varphi_s\) exists on \([0,1]\) and obeys \(\varphi_s^*\Omega_s=\Omega\) in the collar by Cartan's formula. In particular \((\varphi_1^{-1})^*\Omega=\Omega_1\). The original ball's inverse image \(B'=\varphi_1^{-1}(B)\) is a genuine embedded parametrized ball with the same enclosed zeros and with the cap fixed. The boundary pullback of the original ambient two-form under this inverse transport is \(d\ell\). Points in the collar move in product distance by at most \(c\|\chi\|_\infty D/(m_*-DC_\chi)\) under either endpoint map, by the speed bound for \(V_s\). The Moser equation and its endpoint direction agree with Cannas da Silva, *Lectures on Symplectic Geometry*, §7.2, Theorem 7.2 and its proof, pp. 43–44. The compactly supported vector field here gives the relative conclusion directly. [Source][moser]

To check the primitive, write \(\Omega=\omega_t+dt\wedge\eta_t\) on the collar. Closedness gives \(\partial_t\omega_t=d_H\eta_t\), so \(b=\pi^*\alpha+\int_0^t\eta_u\,du\) is a primitive of \(\Omega\). The one-form \(\ell-\alpha-a\) is closed on \(S^3\), hence it equals \(df\) for a smooth function \(f\). The primitive
\[
 b+\sigma+d(\chi\pi^*f)
\]
of \(\Omega_1\) restricts exactly to \(\ell\). Transport it to the new collar by \(\varphi_1\) as a pullback. On \(\partial B'\) its contact volume is positive for the transported boundary orientation. Equivalently the corresponding Liouville field points outward, since contraction of the symplectic volume by that field restricts to the contact volume. The exact gauge supplies the prescribed boundary primitive. The deformation bound uses \(a\) and \(\tau\) alone. The original form defines the symplectic geometry on the resulting collar. The argument assumes symplecticity on the given collar and allows zeros in the ball's interior.

## A finite test for one trial

Use a certified geodesic \(\rho_H\)-net on the round \(H\), and a certified \(\rho_C\)-net on the product collar. For instance a round net combined with an interval grid of covering radius \(\rho_t\) gives \(\rho_C=\sqrt{\rho_t^2+\rho_H^2}\). Take upper bounds \(L_\tau\) and \(L_\Omega\) on the induced norms of their covariant derivatives, as maps from unit directions to two-forms with the comass norm. Take upper bounds \(B_1,B_2\) for \(|\ell|,|d\ell|\) and \(L_1,L_2\) for their covariant derivatives. In the oriented round volume let \(q=*_g(\ell\wedge d\ell)\). Parallel transport is an isometry, and the volume form is parallel. Integrating tensor derivatives along geodesics gives Lipschitz constants \(L_\tau\) for \(|\tau|\), \(L_\Omega\) for \(m\), and \(L_1B_2+B_1L_2\) for \(q\). The constant for \(m\) follows by taking the infimum over parallel-transported unit vectors in the definition of \(m\). Product minimizing geodesics stay inside the collar.

At each net point use interval evaluations, with superscripts \(+\) and \(-\) denoting certified upper and lower values. The finite tests are
\[
 \begin{split}
   D^+ &=\max_{H\text{ net}}|\tau|^++\rho_H L_\tau,\\
   m^- &=\min_{C\text{ net}}m^-_{\text{point}}-\rho_C L_\Omega,\\
   q^- &=\min_{H\text{ net}}q^-_{\text{point}}-
                   \rho_H(L_1B_2+B_1L_2),\\
   &q^->0,\qquad D^+ C_\chi^+<m^-.
 \end{split}
\]
Here \(C_\chi^+\) is a verified cutoff bound, obtainable analytically or from an interval net using the Lipschitz bound \(\sup_t\sqrt{(\chi')^2+c^2(\chi'')^2}\). Chart estimates for the tensors use the stated round and product metrics and their covariant derivatives. Certified chart bounds must include the connection terms when deriving the covariant bounds from ordinary component derivatives. The finite tests use regularity bounds to certify sampled values. The sufficient collar inequality uses the sup comass distance. Numerical evaluation of the test requires a trial and derivative bounds for a specified ball.

For the measured distance \(\Delta(H)=\inf_{\ell\wedge d\ell>0}\|d\ell-\omega_H\|_{\infty,\mathrm{comass}}\), the strictly sufficient condition \(\Delta(H)<m_*/C_\chi\) therefore yields an actual enclosing contact boundary inside the given two-sided collar. The result is conditional on the distance bound for a specified ball and collar. Finding a ball and trial on arbitrary smooth type remains open.

[request]: ../research-progress/handoffs/REQUEST_E37_E38_DISTANCE_20261129.md
[collar]: ../research-progress/handoffs/REQUEST_E35_E36_COLLAR_REALIZATION_20261129.md
[moser]: https://math.mit.edu/classes/18.157/S2012/lecturesonsymplecticgeometryanacannas.pdf
