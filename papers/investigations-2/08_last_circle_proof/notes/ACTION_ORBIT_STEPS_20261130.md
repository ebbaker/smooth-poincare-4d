# LCP-action-control · Signed half-steps on the original matched spheres

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E packet on base `4ff25d1426b5`, with the [frozen request][request] and [E30][return], [E32][primitive] and [E33][replay] as inputs. The request specifies Sol 6.2/ultra. Actual serving model and effort are unavailable. The result is a symbolic enclosure for one fixed pair in the standard smooth puncture.

On the positive sphere, the radial primitive has fixed-physical-time steps with both signs even on the orbit minimizing the invariant action. In the units \(U=\kappa\epsilon^2\delta d^2\), one step has action at most \(-64U\) and the opposite starting phase has action at least \(64U\). The full orbit action is positive there and strictly negative on the same-radius control. The E32 correction makes every step on the positive sphere gain at least \(49\pi U/128\).

## Fixed completion and clock

Use Gerig's smooth marked completion of the Luttinger birth on \(\mathbb C^2\) with complex orientation, outward Euclidean boundary volume, and Taubes's core (2.5) and first annulus (2.6)–(2.7). Fix the lead's values \(\epsilon=2^{-60}\), \(R_G=2^{50}\), \(T=2^{80}\), \(\kappa=T^{-1}\), and \(\lambda=R_G/\sqrt\epsilon=2^{80}\). Use the same matching profile \(\beta\) in both members. It is zero for \(t\le1\), one for \(t\ge2\), and for \(1<t<2\) is
\[
 \beta(t)=\frac{\int_1^t \exp[-1/((v-1)(2-v))] \,dv}
                 {\int_1^2 \exp[-1/((v-1)(2-v))] \,dv}.
\]
It is smooth, monotone and flat at the two joins. Fix the outer completion with its original constants and matching. The comparisons below only use the unchanged core and its first matching term, where the entirety of each sphere lies. The same sufficient inequalities work with constants recomputed for any one genuine completion with finite \(\lambda\ge100\). [Gerig, Example 1.7][gerig] · [Taubes, §2][taubes] · [Original marks][marks]

Set \(R=\sqrt2\), \(k=R\lambda\), \(D=k^2-12\), \(a=1+4/D\), \(\delta=1/(100k)\), and \(H=a+\delta\). Use \(h=H d^2\) and \(h=0\), with the same \(d>0\) on
\[
 H_{d,h}=\{|Z|^2+|W-d|^2=2+h\},\qquad (z,w)=\sqrt\epsilon(Z,W).
\]
These are actual Euclidean sphere boundaries and enclose the full zero circle \(\{W=0, |Z|=1\}\). The E30 ambient extension of the translation and dilation preserves the marked cap, line and pole. Write \(Z=r e^{i\theta}\), \(W=u+iv\), \(s=\sqrt{2+h}\), \(r^2=s^2-|W-d|^2\), \(Q=2+h+2du-d^2\), and \(b=\epsilon^{-1}\beta(Q/2)\). Let \(\sigma\) be the standard two-form in the scaled complex coordinates and \(E\) the Euler field. Use the normalized E30 radial primitive
\[
 \alpha=\iota_E\bigl(P\sigma+\operatorname{Re}(iN\,dZ\wedge dW)\bigr)
        +\frac b2\iota_E\sigma,\qquad
 P=\frac{r^2-|W|^2-2}{4},\quad N=\frac{\lambda W}{3}-\frac{\bar Z\bar W}{4}.
\]
Denote the angular and transverse components of the normalized field by \(f_{\rm ang}\) and \(g\). The outward normalized volume in this chart is \(s\,d\theta\wedge du\wedge dv\). With \(A=r^2-|W|^2-1\), contraction with this volume gives
\[
\begin{aligned}
 s f_{\rm ang}&=A+b+du-|W|^2
       +\frac{\lambda}{r}\operatorname{Re}\bigl(e^{i\theta}(W^2-dW)\bigr)+du\,b',\\
 s g&=-i\lambda r e^{-i\theta}\bar W+i r^2 W+i(A+b)(W-d)-i d r^2 b'.
\end{aligned}
\]
Indeed \(dr=[(d-u)du-vdv]/r\), so the \(du\wedge dv\) coefficient of the mixed form is \(\operatorname{Re}[e^{i\theta}(\lambda W-\bar Z\bar W)(W-d)]/r\). The matching term \(d_H b\wedge\iota_E\sigma/2\) contributes \(d b'(r^2du\wedge d\theta+u\,du\wedge dv)\). Hence the angular and transverse seam terms have the displayed signs. The physical primitive and field pull back with factors \(\kappa\epsilon^2\) and \(\kappa\sqrt\epsilon\), respectively. Take the fixed physical elapsed time \(\tau=\pi R/(\kappa\sqrt\epsilon)\) on both spheres; each actual orbit has the physical period \(\mathcal T(d,h)\) of E30. [Exact angular field and ball transport][return]

## Angular action density and phase

The E30 simple continued characteristic \(\gamma_{d,h}\) is a forward graph with \(W_{d,h}=dV+O_{C^1}(d^3)\) on the two chosen paths, where
\[
 V=c+q e^{-i\theta},\qquad c=-4/D,\quad q=-k/D,\qquad
 3c-kq=1,\quad 4q-kc=0.
\]
The graph remainder is bounded by \(E_2|dh|+E_3 d^3/6\) with the E30 constants. Define its normalized angular density \(j_*(\theta,d,h)=\alpha(\partial_\theta\gamma_{d,h})\). The ambient Euler contraction on the graph is exactly
\[
 j_*=(P+b/2)(r^2+\operatorname{Im}(\bar W W'))
       +\operatorname{Re}\bigl[iN(ZW'-W Z')\bigr].
\]
Here primes on graph coordinates mean angular differentiation and \(b'\) in the field means differentiation in \(Q\). Since \(r^2=2+h+d^2(-1+2\operatorname{Re}V-|V|^2)+O(d^4)\), the first summand contributes \(h/2+d^2(-1/2+\operatorname{Re}V-|V|^2)\) through order two. The mixed summand contributes
\[
 d^2\operatorname{Re}\left[\left(\frac{k}{3}e^{i\theta}V-\frac12\bar V\right)
                                     (c+2q e^{-i\theta})\right].
\]
Its mean coefficient is \(kcq-(c^2+2q^2)/2\), and its cosine coefficient is \((k/3)(c^2+2q^2)-3cq/2\). Adding the pure term gives mean coefficient \(-a/2\), and cosine coefficient
\[
 q-\frac72 cq+\frac{k}{3}(c^2+2q^2)=-B,\qquad
 B=\frac{k(k^2-10)}{3D^2}.
\]
Flatness kills all matching jets at the centered orbit. The symmetry \((d,W)\mapsto(-d,-W)\) preserves the primitive and angular field and makes both graph evaluations even in \(d\). Thus for \(h=H'd^2\) with \(H'\in\{0,H\}\),
\[
 j_*=d^2\left(\frac{H'-a}{2}-B\cos\theta\right)+\mathcal R_j,
 \qquad |\mathcal R_j|\le C_j d^4.
\]
The physical angular density multiplies this by \(\kappa\epsilon^2\). The physical time-mean along a whole orbit is the normalized angular mean times \(2\pi\kappa\epsilon^2/\mathcal T(d,h)\). The leading time-mean is \(\kappa^2\epsilon^{5/2}(H'-a)d^2/(2R)\). The two paths share the same first-order graph and harmonic.

## Actual endpoint and signed step

Write \(f_*(\theta,d,h)=f_{\rm ang}(\theta,W_{d,h},d,h)\). Expansion of \(s^{-1}\) and the exact angular field yields
\[
 R f_*=1+d^2 L_{H'}(\theta)+\mathcal R_F,
 \quad L_{H'}=C_0+\frac34H'+C_1\cos\theta,
 \quad |\mathcal R_F|\le C_F d^4,
\]
where
\[
 C_0=-\frac12-\frac5D-\frac{36}{D^2},\qquad C_1=-\frac{k(k^2+8)}{2D^2}.
\]
For the coefficient independent of \(H'\), the unsimplified expression is \(-1+3\operatorname{Re}V-3|V|^2+(k/2)\operatorname{Re}[e^{i\theta}(V^2-V)]\). Its matching jets vanish for the same reason as those of \(j_*\).

Let \(\Theta(t)\) be the continuous lift along the orbit through initial angle \(\theta\). In dimensionless time \(\xi=\kappa\sqrt\epsilon\,t/R\), the flow equation is \(d\Theta/d\xi=R f_*(\Theta,d,h)\) with \(\xi=\pi\) at \(t=\tau\). Set \(M=|C_0|+3H/4+|C_1|\) and \(D_t=\pi(M+C_F)\). For \(d\le1\), integration gives \(|\Theta(t)-\theta-\xi|\le (M+C_F)\xi d^2\). A second integration using the Lipschitz constant \(|C_1|\) of \(L_{H'}\) gives
\[
 \Theta(\tau)-\theta-\pi
   =d^2\left[\pi(C_0+3H'/4)-2C_1\sin\theta\right]+\mathcal R_\theta,
 \quad |\mathcal R_\theta|\le
  \left[\pi C_F+\tfrac{\pi^2}{2}|C_1|(M+C_F)\right]d^4.
\]
In particular the endpoint error relative to \(\theta+\pi\) is at most \(D_t d^2\). The radial action on the physical step is \(S_\tau(\theta)=\kappa\epsilon^2\int_\theta^{\Theta(\tau)}j_*\,d\varphi\). Put \(J=(a+\delta)/2+B\) and \(C_S=\pi C_j+D_t(J+C_j)\). The integrated density error on the angular half-circle is at most \(\pi C_jd^4\). The remaining short interval has length at most \(D_td^2\) and density bounded by \((J+C_j)d^2\). Therefore
\[
 \left|\frac{S_\tau(\theta)}{\kappa\epsilon^2}
    -d^2\left[\frac{\pi}{2}(H'-a)+2B\sin\theta\right]\right|\le C_S d^4.
\]
For \(k\ge100\sqrt2\), \(100\delta/3<B<1/k\). The lower inequality follows from \(k^2(k^2-10)-D^2=14k^2-144>0\); the upper follows from \(D>9k^2/10\). With \(C_S d^2\le\delta/4\), the positive sphere has \(S_\tau(-\pi/2)\le-64U\) and \(S_\tau(\pi/2)\ge64U\). At \(h=0\) the same bound on the error gives a negative raw step for every phase, since \(-\pi a/2+2B+\delta/4<0\).

## A common upper bound for both controls

Let \(r_0>0\) be the minimum of the E30 radius \(r_*\) and an E32 parameter radius on which both global correction estimates hold, using the common norm \(|d|+|h|\). Take the following derivative suprema over \(\theta\in\mathbb R/2\pi\mathbb Z\) and \(|d|+|h|\le r_0\). For \(v=j_*\) or \(v=Rf_*\), use
\[
 \mathcal C(v)=\frac{H^2}{2}\sup|\partial_h^2 v|
               +\frac H2\sup|\partial_h\partial_d^2 v|
               +\frac1{24}\sup|\partial_d^4 v|.
\]
Take \(C_j=\mathcal C(j_*)\) and \(C_F=\mathcal C(Rf_*)\). These constants are finite because the graph and the matching are jointly smooth through the seam. Taylor in \(d\) at fixed \(h\), followed by Taylor in \(h\) at \(d=0\), proves the two stated remainders using \(|h|\le H d^2\). E30's graph derivative bounds through order four also bound these suprema by differentiating the composite functions. Keep the E30 full-action bound with \(C_A=C_2H^2+C_3H+C_4\).

For both paths put \(C_Q=2E_2 H+E_3/3\) and \(m_Q=\min\{1-2\|V\|_\infty,\,|q|-|c|-\delta\}>0\). Define the symbolic upper bound
\[
 d_{\rm orb}=\frac12\min\left\{\frac14,\ \frac{r_0}{2},\ \sqrt{\frac{r_0}{2H}},\
 \sqrt{\frac{1}{8(1+M+C_F)}},\
 \sqrt{\frac{\delta}{4(1+C_S)}},\
 \sqrt{\frac{\pi\delta}{8(1+C_A)}},\
 \sqrt{\frac{m_Q}{2(1+C_Q)}}\right\}.
\]
Here \(|q|-|c|-\delta>0\) follows from \(|c|/|q|=4/k\) and \(\delta/|q|=D/(100k^2)\). Every \(0<d\le d_{\rm orb}\) satisfies the orbit estimates. For the shared pair, take the first dyadic satisfying this bound and the trial-tube and global inequalities in the [integrated displacement selection][selection].

This range keeps both spheres in the transported smooth family, with \(1<Q<3\) everywhere on their boundaries, since \(Q\) is between \(s^2+d^2-2ds\) and \(s^2+d^2+2ds\), and \(s\le3/2\), \(d\le1/8\). At \(h=0\), \((Q-2)/d^2=2\operatorname{Re}V-1+O_{C^1}(C_Qd^2)\) on the orbit, so this entire orbit is in the raw core. On the positive sphere the corresponding profile is \(c+\delta+2q\cos\theta+O_{C^1}(C_Qd^2)\). On \(|\cos\theta|\ge1/2\) the leading sign is separated from zero by \(|q|-|c|-\delta\). On each intervening interval its derivative has a fixed sign and magnitude at least \(\sqrt3|q|\). The remainder bound therefore gives exactly two seam crossings on the actual positive orbit.

For the genuine \(h=0\) orbit, integrating the angular density over its entire circuit gives normalized action \(-\pi a d^2+O(d^4)\). E30 bounds the absolute remainder by \(C_4d^4\), and the common choice of \(d\) gives physical action at most \(-\pi(a-\delta/8)\kappa\epsilon^2d^2<0\). Dividing by its positive actual period gives a strictly negative invariant time-mean. The symmetry, the forward graph and the two seam conclusions use the same matching as the positive input.

On the positive sphere, the physical action on its minimizing orbit is at least \((7\pi/8)U\) by the E30 bound. With \(\eta=(M+C_F)d^2\le1/8\), the period integral and \(1-\eta\le R f_*\le1+\eta\) give \(\tau/\mathcal T\ge(1-\eta)/2\). E32's global correction then gives
\[
 \int_0^\tau (\alpha_{\rm phys}+df_{\rm corr})(K)(\Phi_t x)\,dt
 \ge \frac{\tau}{\mathcal T}\int_{\gamma_{d,h}}\alpha_{\rm phys}
 \ge \frac{49\pi}{128}U
\]
for every starting point \(x\) of the positive boundary. The first inequality is an equality on the continued orbit. In the E32 convention \(f_{\rm corr}(\gamma_{d,h}(0))=0\), its orbit value has leading term \(\kappa\epsilon^2 B d^2\sin\theta\), because its angular derivative is the corrected constant time evaluation divided by the physical angular speed, minus \(\kappa\epsilon^2 j_*\). Thus the leading endpoint correction across the fixed physical step is \(-2\kappa\epsilon^2 B d^2\sin\theta\). Full-boundary transition and signed weight verification belongs to the separate replay. [Taylor and graph constants][return] · [Global exact correction][primitive] · [Prior full-boundary replay][replay]

[request]: ../research-progress/handoffs/REQUEST_ACTION_STEPS_20261130.md
[return]: E30_TRANSLATED_CRITICAL_RETURN_20261129.md
[primitive]: E32_GLOBAL_PRIMITIVE_20261129.md
[replay]: ../reviews/E33_GLOBAL_PRIMITIVE_REPLAY_20261129.md
[marks]: E01_MARKED_SCALE_20261129.md
[selection]: TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#testing-the-geometric-estimate-without-an-exact-return-map
[gerig]: https://arxiv.org/pdf/1905.10938v3#page=3
[taubes]: https://doi.org/10.4310/MRL.2006.V13.N4.A6
