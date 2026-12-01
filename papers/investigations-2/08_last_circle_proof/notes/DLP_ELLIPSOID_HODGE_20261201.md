# DLP-E03 · The boundary Hodge equation on the marked Gerig ellipsoid

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E work on the [frozen DLP-B02 request](../research-progress/handoffs/DLP_R03_ELLIPSOID_REQUEST_20261201.md), SHA-256 prefix `5b3230a9d8e5`, at base `6945e9e9c890`. The [matched control](TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md) has SHA-256 prefix `e6edd1af3b87`. The request specifies `gpt-6.2-sol`/ultra. Actual serving variant and effort are unavailable. This is the producer calculation on one fixed standard puncture.

**Result.** The unique smooth round-co-closed primitive on the specified ellipsoid is the trace of the original physical radial primitive. Its evaluation in physical time is strictly greater than \((21/20480)P\kappa\sqrt\epsilon\) over the entire prescribed two-sided collar, with the same co-closure on each leaf for its transported round metric. In particular this exceeds the requested \(P\kappa\sqrt\epsilon/1024\). The exact leaf minimum is attained on \(W=0\) and is given below.

## Fixed input and geometric clearance

Use the complex orientation and coordinates \((z,w)=\sqrt\epsilon(Z,W)\), with \(\epsilon=2^{-60}\), \(R_G=2^{50}\), \(\lambda=R_G/\sqrt\epsilon=2^{80}\), \(\kappa=2^{-80}\), and \(P=\kappa\epsilon^2\) as in the request. The fixed matching is Euclidean symplectic at the marked end. Its only zero is the twisted circle \(\{W=0,|Z|^2=1\}\), and the pole is \(\infty\), with the signed residue \(dy_1\wedge dy_2-dy_3\wedge dy_4\) in the positive compact chart. The core is Euclidean self-dual. The Euclidean star used below continues to define the characteristic in the matching region. [Gerig, Example 1.7](https://arxiv.org/html/1905.10938v3) · [Taubes, §2, (2.2), (2.5)–(2.7), and (2.16)](https://doi.org/10.4310/MRL.2006.V13.N4.A6) · [Pole marking](E01_MARKED_SCALE_20261129.md)

Let \(a=257/128\), \(r\in[1023/1024,1025/1024]\), and \(F_r(\zeta,\eta)=r(\sqrt a\,\zeta,\eta)\). The leaf \(H_r=F_r(S^3)\) bounds the smooth ball \(F_r(D^4)\) in the normalized chart. Write
\[
u=|Z|^2,\quad v=|W|^2,\quad Q=u+v,\quad s=r^2=u/a+v,\quad L=as.
\]
On \(H_r\), \(Q=L-(a-1)v\) ranges over \([s,L]\). At the zero circle the ellipsoidal radius \(\sqrt{u/a+v}\) is \(a^{-1/2}<1023/1024\), so every leaf encloses the full zero circle. This radius is a Euclidean 1-Lipschitz norm. The distance from the zero circle to the collar is at least \(\sqrt\epsilon(1023/1024-a^{-1/2})\) in the physical chart. The distance from \(H_1\) to either endpoint leaf is exactly \(\sqrt\epsilon/1024\), with equality realized on the \(W\)-axis complex plane. Along the whole collar,
\[
2+\frac3{1024}<\frac{268957953}{134217728}\le L\le
\frac{270010625}{134217728}<\frac94.
\]
Thus its largest physical Euclidean radius is below \((3/2)\sqrt\epsilon\), with more than \(\sqrt\epsilon/2\) of radial clearance to the first cutoff plateau at \(Q=4\). The marked cap cut is in the standard end, at radius at least \(32\sqrt{2\epsilon}\), and is disjoint from the balls and collar. The pair of collars on either side of \(H_1\) is the single smooth parametrization \((r,\zeta,\eta)\mapsto F_r(\zeta,\eta)\).

## Exactness and round co-closure

Let \(E=(Z,W)\) be the Euler field, \(J\) multiplication by \(i\), \(\sigma\) the standard Kähler two-form, and \(\alpha_0=\iota_E\sigma/2\). Set \(T_m=\Re(i m\,dZ\wedge dW)\) for a complex coefficient \(m\). The normalized form and primitive on this region are
\[
\begin{aligned}
 f&=\lambda W-\bar Z\bar W, &h&=\lambda W/3-\bar Z\bar W/4,\\
 C&=(u-v-2)/4+b(Q)/2, &D&=u-v-1+b(Q),\\
 \omega_G&=D\sigma+T_f+b'(Q)\,dQ\wedge\alpha_0,
 &\lambda_G&=\iota_E(C\sigma+T_h),
\end{aligned}
\]
where \(b(Q)=\epsilon^{-1}B(Q/2)\) and \(B\) is the fixed monotone cutoff of the matched control. Each homogeneous coefficient piece of the closed raw polynomial is closed. Its Euler homotopy weights in degrees 0, 1 and 2 are \(1/2,1/3,1/4\), respectively. The primitive of the matching term is exactly \(b\alpha_0\). Consequently \(d\lambda_G=\omega_G\) on the whole region, with all derivatives agreeing at \(Q=2\) by smooth flatness of the cutoff. The original two-form and primitive pull back under the physical dilation with factor \(P\). [Defining matched formula](TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres) · [Taubes, (2.2), (2.6) and (2.7)](https://doi.org/10.4310/MRL.2006.V13.N4.A6)

To compute co-closure, pull \(\lambda_G\) back by the ambient linear extension of \(F_r\), for fixed \(r\). This commutes with Euler contraction. In source coordinates \(\zeta,\eta\), the Euclidean dual \(Y\) of the pulled-back ambient one-form has pure-plane part
\[
r^2(C\circ F_r)(ai\zeta,i\eta).
\]
Each of the two plane rotations is divergence-free and annihilates the multiplier, which depends only on the squared plane radii. The mixed part has complex components
\[
 (i\overline{\widetilde h}\,\bar\eta,-i\overline{\widetilde h}\,\bar\zeta),
 \qquad \widetilde h=r^3\sqrt a\,\lambda\eta/3-r^4 a\bar\zeta\bar\eta/4.
\]
For complex vector components \((Y_\zeta,Y_\eta)\), Euclidean divergence is \(2\Re(\partial_\zeta Y_\zeta+\partial_\eta Y_\eta)\). For the mixed part the sum inside \(\Re\) is \(i(r^4a/4)(|\zeta|^2-|\eta|^2)\). Both parts thus give zero divergence. The ambient \(Y\) is tangent to every centered round sphere because the one-form annihilates the Euler vector. Its radial derivative has zero normal component by differentiating this tangency along a ray. The round divergence of its restriction to \(S^3\) therefore equals the ambient divergence, and the round codifferential of the trace is zero. This applies to the full matching multiplier.

Equip each physical leaf with the metric transported from unit round \(S^3\) by \(\sqrt\epsilon F_r\). The resulting trace \(\beta_r\), represented by \(P\lambda_G|_{H_r}\) in normalized coordinates, solves \(d_H\beta_r=(P\omega_G)|_{H_r}\) and \(d^*_{\rm round}\beta_r=0\). The difference between any two smooth solutions is closed and co-closed. Since \(H^1(S^3;\mathbb R)=0\), the difference is \(dg\), and integration by parts gives \(\int_{S^3}|dg|^2=0\). This proves uniqueness with the prescribed metric.

## Signed contraction and first matching estimate

Let \(N=(Z/a,W)\), \(n=N/|N|\), and \(\nu=\iota_n dV|_{TH_r}\) for the normalized Euclidean volume, oriented outward. Define \(X\) by \(\iota_X\nu=\omega_G|_{TH_r}\). The orientation identity \(\iota_n(*_4\omega_G)=*_H(\omega_G|_{TH_r})\) gives \(X^\flat=\iota_n(*_4\omega_G)\). Here \(*_H\) uses the induced Euclidean metric. Both \(\sigma\) and \(T_f\) are Euclidean self-dual. For the remaining term,
\[
dQ\wedge\alpha_0=E^\flat\wedge(JE)^\flat,
\qquad *_4(dQ\wedge\alpha_0)=Q\sigma-E^\flat\wedge(JE)^\flat.
\]
The star identity follows by choosing a unitary frame whose first plane contains \(E\). As \(E\cdot N=s\) and \(JE\cdot N=0\), the Euclidean dual of \(\iota_N(*_4(dQ\wedge\alpha_0))\) is \(QJN-sJE\).

The complex components of \((\iota_E T_h)^\sharp\) are \((i\bar h\bar W,-i\bar h\bar Z)\), and those of \((\iota_N T_f)^\sharp\) are \((i\bar f\bar W,-i\bar f\bar Z/a)\). Their real inner product is \(s\Re(\bar h f)\). Their cross contractions with \(JN\) and \(JE\) are, respectively, \(-(1-1/a)\Re(hZW)\) and \((1-1/a)\Re(fZW)\). Also \((\iota_E T_h)^\sharp\cdot JE=0\), while \(JE\cdot(QJN-sJE)=0\). Thus the full signed evaluation is
\[
\boxed{\quad |N|\lambda_G(X)=s\bigl(CD+\Re(\bar h f)\bigr)
 +(1-1/a)\Re\!\left((C f-(D+Qb')h)ZW\right).\quad} \tag{1}
\]
In particular the tangential effect of \(db\wedge\alpha_0\) is the term involving \(Qb'h\) on this nonround leaf.

For the fixed cutoff let \(p_0(x)=e^{-1/(x(1-x))}\) on \((0,1)\), zero elsewhere, and \(I=\int_0^1p_0(x)\,dx\). On \(1<y<2\), \(B(y)=I^{-1}\int_0^{y-1}p_0(x)\,dx\). The middle half of \((0,1)\) gives \(I\ge e^{-16/3}/2\), hence \(I^{-1}<2^{13}\) using \(e<4\). For the entire collar, \(Q/2-1\le L_{\max}/2-1=1575169/268435456<1/170\). When \(Q>2\), the integral and endpoint derivative use only \(0<x<1/170\), where \(p_0(x)\le e^{-1/x}<2^{-170}\). For \(Q\le2\) both matching coefficients vanish. With \(\epsilon^{-1}=2^{60}\) and the extra factor \(1/2\) in the derivative with respect to \(Q\), we obtain
\[
0\le b(Q)<2^{-97},\qquad 0\le b'(Q)<2^{-98}.
\]
These bounds include the target's whole actual matching region \(2<Q\le a\) and the outer collar's larger range.

On a fixed leaf define \(C_0=(L-2)/4+b(L)/2\), \(D_0=L-1+b(L)\). These are strictly positive and satisfy \(C_0<9/16\), \(D_0<9/4\). Since \(0\le b'\le1\), the difference \(b(L)-b(Q)\) lies in \([0,(a-1)v]\). Thus
\[
0\le C_0-C\le \tfrac32 v,\qquad 0\le D_0-D\le\tfrac92v,\qquad
CD\ge C_0D_0-6v.
\]
The last inequality follows by expanding the product around \(C_0,D_0\) and retaining its nonnegative quadratic term. For the mixed product, \(|Z|<3/2\) yields
\[
\Re(\bar h f)
= (\lambda^2/3+u/4)v-(7\lambda/12)\Re(ZW^2)
\ge (\lambda^2/3-7\lambda/8)v\ge (\lambda^2/4)v.
\]
Throughout the collar \(|C|<2\), \(|D+Qb'|<8\), \(|f|\le 2\lambda|W|\), and \(|h|\le\lambda|W|\). Hence the absolute value of the cross term in (1) is at most \(18\lambda v\), including the full cutoff derivative. We conclude
\[
 |N|\lambda_G(X)\ge sC_0D_0+\bigl[s(\lambda^2/4-6)-18\lambda\bigr]v.
\]
The square bracket exceeds 1 since \(s>1/2\) and \(\lambda=2^{80}>256\). Meanwhile
\[
\sqrt L\,|N|=s\sqrt{1+(a-1)v/s}\le s+(a-1)v/2,
\qquad \frac{a-1}{2}C_0D_0<1.
\]
It follows that \(\lambda_G(X)>\sqrt L\,C_0D_0\) for \(v>0\). For \(v=0\) equation (1) gives equality, so \(\sqrt L\,C_0D_0\) is the exact leaf minimum. In particular on \(H_1\) this minimum is \(\sqrt a\bigl(1/512+b(a)/2\bigr)\bigl(129/128+b(a)\bigr)\). On the entire collar the bound is
\[
\lambda_G(X)\ge \frac{\sqrt L(L-2)(L-1)}4>
\frac{7}{5}\frac{3}{4096}=\frac{21}{20480}>\frac1{1024}.
\]

## Physical time and scope

On the normalized leaf the physical Euclidean surface volume pulls back by the dilation to \(\epsilon^{3/2}\nu\). For comparison its further pullback by \(F_r\) is
\[
\epsilon^{3/2}ar^3\sqrt{|\zeta|^2/a+|\eta|^2}\,\nu_{S^3},
\]
from the surface Jacobian of the linear map. The round co-closure used the unit round metric. The clock uses the physical volume above and the same defining two-form. Therefore the physical characteristic pulls back to \(K=\kappa\sqrt\epsilon\,X\) on the normalized leaf. In particular
\[
\beta_r(K)>\frac{21}{20480}P\kappa\sqrt\epsilon>2^{-320},
\qquad
\beta_r\wedge d_H\beta_r=\beta_r(K)\nu_{\rm phys}>0.
\]
Here \(P\kappa\sqrt\epsilon=2^{-310}\).

The equality set \(\{W=0,\ |Z|^2=L\}\) is one simple characteristic. There \(f=0\) and \(QJN-sJE=0\), so \(X=D_0(iZ,0)/\sqrt L\). For \(Z=\sqrt L e^{i\theta}\) the physical angular speed is \(\kappa\sqrt\epsilon\,D_0/\sqrt L\), with period \(2\pi\sqrt L/(\kappa\sqrt\epsilon\,D_0)\). The uniform angular probability is invariant and attains the minimum \(P\kappa\sqrt\epsilon\sqrt L\,C_0D_0\). Every minimizing invariant probability is supported on this equality set because the evaluation is strictly larger off it. Invariance under its constant-speed flow makes the angular probability unique. Thus the exact pointwise minimum is also the sharp least physical-time invariant mean. The action over one period of the minimizing orbit is \(2\pi P L C_0\).

The result certifies the prescribed Hodge solution on this enclosing ball of the marked Gerig control, with a quantitative neighborhood of the boundary. Extending the estimate to other smooth types would require a corresponding construction of the enclosing ball and a signed estimate there. Independent verification belongs to DLP-E05.
