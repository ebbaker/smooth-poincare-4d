# NSV-E42 · A normalized dual-moment exclusion at the outer mark

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Independent non-author review of the product-center dual and proposed normalized exclusion, requested gpt-6.2-sol/ultra, actual serving variant and effort unavailable. Checkout 7d7a0b949290 with the linked working-tree inputs. E32 input SHA-256 begins ffd51f064a8f1549. We use the original smooth oriented Riemannian metric, native second cap \(U=U_{3/16}\), restored cradle \(W=W_{3/16}\), common outward boundary \(T\), and original period-one longitude and framing. The true field is the same restored \(u_1\) field of E11/E17. [Frozen review](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) · [E32 native dual](../notes/E32_NATIVE_PAIR.md#exact-native-dual) · [E11 outward marks](../notes/E11_RESTORED_CRADLE.md#closed-background-and-its-orientation)

**Result.** The restored extension of the E32 native dual satisfies \(\|P^+dC_W\|_{L^2(W)}<\sqrt2\). If the normalized true field at the outer mark lies within \(1/20\) of either sign of the normalized product response in \(L^2(W)\), its true native filling-energy ratio exceeds \(1+2/44{,}799\). A strict pass requires squared energy transverse to the product-response line greater than \((1599/640000)F\), where \(F=\|\Omega\|_{L^2(W)}^2\) is the true flux. The location of the true field relative to the two balls remains open.

## Restored dual in the physical coframe

Use \(a=19/256\), \(v=c_2'(t)\), \(J(v_1,v_2)=(-v_2,v_1)\), \(K=14\pi\), and \(h=-Jv/K\) with \(v,h\) regarded as horizontal three-vectors. Write \(y=(q-c_2(t),\phi-\phi_2)\), \(|y|\le a\), \(\phi_2=2\pi/3\), \(b=2\pi\sin\phi\), and \(\xi=(dX,dY,d\phi)\). The physical orthonormal coframe is \((\xi,b\,dt)\), with the positive orientation \(dX\wedge dY\wedge d\phi\wedge dt\). Its unsigned volume measure in \((t,y)\) is \(b\,dt\,d^3y\). The metric is product throughout \(W\). Since \(\sin\phi\ge\sqrt3/2-a>3/4\), one has \(3\pi/2<b\le2\pi\). Fill the original native dual trace by \(C_W=(h\times y)\cdot dy/2\) on \(W\). This expression is smooth at \(y=0\) and across slot joins because the original step is smooth and flat. In \((t,y)\) its derivative is the two-form \(\iota_h(dy^1\wedge dy^2\wedge dy^3)+dt\wedge(h'\times y)\cdot dy/2\). On substituting \(dy=\xi-v\,dt\), it becomes
\[
 dC_W=\iota_h(\xi^1\wedge\xi^2\wedge\xi^3)
       +dt\wedge\big[(h'\times y)/2-h\times v\big]\cdot\xi. \tag{1}
\]
Here \(h,v\) and the cross products use the Euclidean metric in the physical transverse coordinates. The \(dX\wedge dY\) coefficient is zero and the \(d\phi\wedge b\,dt\) coefficient is \(((h\times v)_3-(h'\times y)_3/2)/b\). [E07 tube map and orientation](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#2-cartesian-caps-and-signed-seams)

For \(e_0=\sqrt2(dX\wedge dY+d\phi\wedge b\,dt)\), one has \(F_0=\|e_0\|^2=4\operatorname{Vol}(W)\). Independent integration of \(b\) at fixed \(y_3\) uses cross-sectional disk area \(\pi(a^2-y_3^2)\) and reflection of \(\sin(\phi_2+y_3)\), giving \(F_0=16\sqrt3\,\pi^2(\sin a-a\cos a)\). The positive dual moment \(m_0=\int_W\langle e_0,dC_W\rangle\) follows directly from (1): the \(h'\) term integrates to zero under \(y_\parallel\mapsto-y_\parallel\), and \((h\times v)_3=|v|^2/K\). In each of the seven slots \(|v(t)|=K H'(7t-k)\) for \(k=0,\ldots,6\). Therefore \(m_0=\sqrt2(4\pi a^3/3)K I_2\), where \(I_j=\int_0^1(H')^j\). This reconstructs the sign and normalization of E32. The certified bounds there are \(m_0>.1736\), \(F_0<.03726\), and \(E_C:=\|dC\|_{L^2(U)}^2<.671\). I re-executed E32's numerical enclosure checks and use its native-metric energy estimate for \(E_C\). [E32 certified inputs](../notes/E32_NATIVE_PAIR.md#certified-comparisons-and-scope)

## Pointwise and integrated bounds

For the fixed step put \(z=u^{-1}-(1-u)^{-1}\), \(p=u^{-2}+(1-u)^{-2}\). Since \(H=(1+e^z)^{-1}\) and
\[
 p=z^2+4+2\sqrt{4+z^2},
\]
one has \(H'=p/(2+2\cosh z)\le(8+3z^2/2)/(4+z^2)\le2\), using the square-root tangent inequality and \(\cosh z\ge1+z^2/2\). Also \(H''=H(1-H)[(1-2H)p^2+p']\). On \([1/4,3/4]\), \(p\le16+16/9\) by convexity and \(|p'|\le128\), giving \(|H''|\le[(16+16/9)^2+128]/4<400\). For \(u\le1/4\), put \(\zeta=1/u\ge4\) and use \(H(1-H)\le e^{4/3-\zeta}\), \(p\le\zeta^2+16/9\), \(|p'|\le2\zeta^3\). Each \(\zeta^j e^{-\zeta}\), \(0\le j\le4\), decreases there, so \(|H''|\le e^{-8/3}[(16+16/9)^2+128]<400\). Symmetry gives the estimate on the right endpoint interval, and the endpoints themselves have zero derivatives.

Thus \(|h|\le2\), \(|v|\le28\pi\), and \(|h'|\le7(400)+56\pi<2976\). The latter follows by differentiating \(h\) in each slot, with \(H''\) contributing the speed derivative and \(H'^2\) contributing the turning derivative. In (1), the spatial and mixed pieces are orthogonal, and
\[
 |dC_W|^2<4+\left(\frac{112}{3}+\frac{2976a}{9}\right)^2<62^2 .
\]
The shear uses \(b>3\pi/2\); the turning estimate uses \(2b>9\). Therefore \(K_W=\|P^+dC_W\|_2\le\|dC_W\|_2<62\sqrt{.03726/4}<6\). This pointwise estimate already certifies radius \(1/100\) with the frozen coarse native bounds.

A sharper estimate follows by integrating (1). In the mixed squared norm the cross term vanishes under \(y_\parallel\mapsto-y_\parallel\): \(h\times v\) is vertical and the vertical coefficient of \(h'\times y\) is odd in \(y_\parallel\). The factor \(b^{-1}\) depends only on \(y_3\). The exact identities
\[
 \int_0^1|h|^2\,dt=I_2,\qquad
 \int_0^1|h\times v|^2\,dt=K^2 I_4,\qquad
 \int_0^1|h'|^2\,dt=D_1=49 I_d+K^2 I_4
\]
use \(I_d=\int_0^1(H'')^2\) and orthogonality of the speed and direction derivatives of the unit tangent of each round letter. With \(V_3=4\pi a^3/3\), the full product energy is bounded by
\[
 \|dC_W\|_2^2
 \le V_3\left[2\pi I_2+\frac{K^2 I_4+a^2 D_1/4}{3\pi/2}\right]<4. \tag{2}
\]
For the strict bound substitute \(I_2<1.65,\ I_4<5.26,\ I_d<29.2\) from E32, \(K<44\), \(2\pi<44/7\), \(3\pi/2>9/2\), and \(V_3<(4/3)(22/7)a^3\). This gives a rational upper bound less than \(3.901\). [E32 interval checks](../notes/E32_NATIVE_PAIR.md#reproducible-bounds)

In adapted coordinates \(dC_W\wedge dC_W\) is twice the mixed wedge product. Its density is proportional to \(h\cdot(h'\times y)\) because \(h\cdot(h\times v)=0\). This density is odd in \(y\) and integrates to zero against the coordinate volume of the centered transverse ball. The two chiral squared norms on \(W\) are consequently equal. By (2), \(K_W<\sqrt2<10/7\).

## Transfer of the dual test and transverse energy

Use \(F=\int_W|\Omega|^2\) and \(\alpha=A_Y|_T\) for the true trace. Its boundary moment \(m=\int_T\alpha\wedge dC\) equals \(\int_W\Omega\wedge dC_W=\langle\Omega,P^+dC_W\rangle_{L^2(W)}\) by Stokes and physical self-duality. Exact gauges and the allowed closed longitude shift leave \(m\) unchanged because \(dC|_T\) is exact on the closed \(T\). For every admissible smooth native primitive \(P\) with that trace, Stokes on \(U\) gives \(\int_U dP\wedge dC=m\), so \(D_{\min}(\alpha)\ge m^2/E_C\). These use the outward trace orientation on each filling. [E11 trace and infimum](../notes/E11_RESTORED_CRADLE.md#fixed-trace-and-the-smooth-filling-infimum)

Put \(u=\Omega/\sqrt F\) and \(w=e_0/\sqrt{F_0}\). If \(\|u-\sigma w\|_{L^2(W)}\le d_0\) for \(\sigma\in\{-1,1\}\), then
\[
 \frac{|m|}{\sqrt F}
 \ge\frac{m_0}{\sqrt{F_0}}-K_Wd_0 .
\]
For \(d_0=1/20\) the right hand side is strictly greater than \(.1736/.194-1/14>.82\). The cutoff threshold is \(\kappa=1+2/44{,}799\), so \(\sqrt{\kappa E_C}<.82\) follows from \(\kappa\cdot.671<.82^2\). Thus both closed \(L^2(W)\) balls of radius \(1/20\) are excluded for a true preliminary pass. This uses the actual E32 certified native dual bounds. With the coarse \(K_W<6\), the weaker bounds \(m_0>.173\) and \(E_C<.68\) already give the radius \(1/100\) since \(.173/.194-.06>.83>\sqrt{\kappa\cdot .68}\). [E11 strict threshold](../notes/E11_RESTORED_CRADLE.md#fixed-trace-and-the-smooth-filling-infimum)

Write \(d=\min(\|u-w\|,\|u+w\|)\). Then \(d^2=2-2|\langle u,w\rangle|\), so \(d^2\in[0,2]\) and \(\operatorname{dist}(u,\mathbb Rw)^2=d^2(1-d^2/4)\), an increasing function of \(d^2\) on that interval. Any true strict pass therefore implies
\[
 \operatorname{dist}_{L^2(W)}(\Omega,\mathbb R e_0)^2
 >d_0^2(1-d_0^2/4)F
 =\frac{1599}{640000}F>\frac{F}{44{,}799}.
\]
For any restored trial \(A\) with the compatible E11 corrected end and \(P^+dA|_W\) on this line, the global squared negative-chiral residual equals the global squared positive-chiral error by Stokes at infinity. It bounds this distance from above. Such a trial with squared residual \(<F/44{,}799\) therefore cannot coexist with a true strict pass. [E15a global error identity](../notes/E15A_RESTORED_SEED.md#exact-greenhodge-error-and-controls)

The actual outer flux satisfies \(2^{-(93/2)(5^{80}-1)}<F<21.886\) from E34 and B11 on the same restored field. The E32 value \(F_0\) belongs to the product response. An enclosure for the actual normalized moment \(|m|/\sqrt F\), or a certified placement of \(u\) in either of the excluded balls, is still missing. [E34 true lower bound](../notes/E34_SHORTER_PROPAGATION.md) · [B11 true upper bound](../notes/B11_WIDER_PHYSICAL_FACE.md)
