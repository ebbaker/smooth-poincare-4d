# DLP-E39 · Independent replay of the quaternionic frame trial

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Actual serving variant and effort unavailable. Base `d59b9740a3b5` with the R19 release. This bounded E packet uses the [frozen frame request, `d291be5e821f`](../research-progress/handoffs/DLP_R17_R19_SPIN_AND_FRAME_20261201.md), [R01, `ff42afbf4ef3`](../research-progress/handoffs/DLP_R01_REQUEST_20261201.md) and the [marked Gerig pair, `e6edd1af3b87`][pair], before comparison with E38. The auxiliary physical factor is \(P\) in the normalized Cartesian basis.

The prescribed rotation fails the tangential curvature equation. Every smooth frame depending only on \(Q\) that passes this equation on \(H_+\) is a phase rotation about the first quaternion axis over the entire boundary range of \(Q\). Each such phase gives strictly negative pointwise action at the frozen real point, in the original outward physical clock.

## Full curvature and the real component

Use complex-oriented coordinates \(Z=x+iy,\ W=u+iv\) and the ordered flat self-dual forms
\[
 \sigma_1=dx\wedge dy+du\wedge dv,\qquad
 \sigma_2=dx\wedge du-dy\wedge dv,\qquad
 \sigma_3=dx\wedge dv+dy\wedge du.
\]
Let \(E\) be the Euler field of these coordinates, \(Q=x^2+y^2+u^2+v^2\), and \(\eta_j=\iota_E\sigma_j/2\), so \(d\eta_j=\sigma_j\). The fixed auxiliary one-forms are \(\gamma_j=P\chi(Q)\eta_j\) for \(j=2,3\), with the prescribed cutoff equal to one through \(Q=3\) and zero from \(Q=4\). The formulas for the auxiliary forms and the classification below also hold with any fixed nonzero factor \(\mu\) replacing the two auxiliary factors \(P\). For example the Euclidean unit-coefficient forms in the unscaled \((z,w)\) chart pull back with factor \(\epsilon\). The physical pole form and its primitive in this packet have factor \(P=\kappa\epsilon^2\) throughout. [Original marked scaling and matching][pair]

Let \(\mathbf i,\mathbf j,\mathbf k\) be the fixed unit-quaternion basis with \(\mathbf i\mathbf j=\mathbf k\). With \(d\alpha=\omega\), set \(\mathcal A=\mathbf i\alpha+\mathbf j\gamma_2+\mathbf k\gamma_3\). For \(F=d\mathcal A+\mathcal A\wedge\mathcal A=\mathbf i F_1+\mathbf jF_2+\mathbf kF_3\), the components are
\[
 \begin{aligned}
 F_1&=\omega+2\gamma_2\wedge\gamma_3,\\
 F_2&=P(\chi\sigma_2+\chi' dQ\wedge\eta_2)+2\gamma_3\wedge\alpha,\\
 F_3&=P(\chi\sigma_3+\chi' dQ\wedge\eta_3)+2\alpha\wedge\gamma_2 .
 \end{aligned}
\]
The coefficients \(2\) are the brackets of the quaternion generators. In the complex two-dimensional representation with \(\mathbf i=\operatorname{diag}(i,-i)\) and \(\mathbf j=\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)\), the full curvature matrix is \(\left(\begin{smallmatrix}iF_1&F_2+iF_3\\-F_2+iF_3&-iF_1\end{smallmatrix}\right)\). On the marked end the transverse forms vanish and \(F=\mathbf i\omega\).

For any smooth unit-quaternion frame \(q=q(Q)\), write
\[
 \mathcal A^q=q^{-1}\mathcal A q+q^{-1}dq
    =\mathbf i a_1+\mathbf j a_2+\mathbf k a_3,\qquad
 n=q\mathbf i q^{-1}=(n_1,n_2,n_3).
\]
Conjugation invariance of the Euclidean imaginary-quaternion inner product gives
\[
 a_1=n_1\alpha+n_2\gamma_2+n_3\gamma_3+\zeta(Q)dQ,\qquad
 \zeta=\langle\mathbf i,q^{-1}q'\rangle .
\]
The real derivative is \(da_1=(q^{-1}Fq)_1-2a_2\wedge a_3\). In particular \(d(\zeta(Q)dQ)=0\). The full tangential residual on \(H_+\) is the restriction of
\[
 (n_1-1)\omega+n_2d\gamma_2+n_3d\gamma_3+
   dQ\wedge(n_1'\alpha+n_2'\gamma_2+n_3'\gamma_3).
\]
Here the exact physical matching in \(\omega/P\) is \(b(Q)\sigma_1+b'(Q)dQ\wedge\eta_1\), and \(\alpha/P\) includes \(b(Q)\eta_1\). These are the original completed forms. [Original matching][pair]

## Tangential classification on the translated sphere

Let \(\rho=\sqrt{2+h_+}\). The sphere is \(x^2+y^2+(u-d)^2+v^2=\rho^2\) and \(Q=2+h_++2du-d^2\) on it. With the original \(0<d<1/256\) and \(0<h_+<2d^2\), the maximum \(Q=2+h_++d^2+2d\rho\) is below 3. Hence all of \(H_+\) uses \(\chi=1\). At each interior value of its \(Q\)-range, \(u\) is fixed and the slice in \((x,y,v)\) is a round two-sphere of radius \(\ell=\sqrt{Q-u^2}>0\).

The normalized original core coefficients are
\[
 f=x^2+y^2-u^2-v^2-1,\qquad r=-(\lambda+x)v-yu,\qquad
 s=(\lambda-x)u+yv,\qquad \lambda=2^{80},
\]
with \(\omega/P=(f+b)\sigma_1+r\sigma_2-s\sigma_3+b' dQ\wedge\eta_1\). On a slice \(du=dQ=0\). Under contraction with \(dx\wedge dy\wedge dv\), the restricted ambient two-form \(\omega/P\) has vector \((-r,s,f+b)\), and \(\sigma_2,\sigma_3\) have vectors \((-1,0,0),(0,-1,0)\). Their restrictions to the tangent two-plane are tested by dotting with the radial normal \((x,y,v)\). For \(\omega/P\) this dot product is
\[
 G(x,y,v)=
   [\lambda x+2\ell^2-u^2-1+b(Q)-3v^2]v+\lambda u y .
\]
The residual must therefore satisfy
\[
 (n_1-1)G(x,y,v)-n_2 x-n_3 y=0
\]
everywhere on that two-sphere. With arbitrary common auxiliary amplitude \(\mu\), the last two terms instead have their common multiplier \(\mu/P\).

Take \(y=0\) and \(x=\pm x_0,\ v=\pm v_0\) with \(x_0,v_0>0,\ x_0^2+v_0^2=\ell^2\). The sum of these four equations weighted by the product of the two coordinate signs is \(4(n_1-1)\lambda x_0v_0=0\). Thus \(n_1=1\), and \(|n|=1\) forces \(n_2=n_3=0\). This includes slices in the matching shell even when the coefficient of a pure \(v\) term happens to vanish. The \(b'\) term vanishes on the slice because its factor \(dQ\) pulls back to zero, and the full \(b\) term is included. By continuity the conclusions extend to the two degenerate endpoint levels.

Consequently the necessary condition is \(q\mathbf i q^{-1}=\mathbf i\) on the whole closed interval \(Q(H_+)\). This is also sufficient for the full tangential equation. Write \(q=e^{\mathbf i \theta(Q)}\) there with a smooth real lift \(\theta\); then \(a_1|_{H_+}=(\alpha+d(\theta(Q)))|_{H_+}\), so \(d_H a_1=\iota_{H_+}^*\omega\). Off that interval the path has the original smoothness and end framing. For a surviving frame the transverse pair is the rotation of \((\gamma_2,\gamma_3)\) in its own plane, with \(a_2\wedge a_3=\gamma_2\wedge\gamma_3\). This agrees with the curvature correction formula.

For the prescribed \(q=e^{\mathbf j\pi/4}\) on \(H_+\), one has \(q\mathbf i q^{-1}=-\mathbf k\) and \((a_1,a_2,a_3)=(-\gamma_3,\gamma_2,\alpha)\). The first conjugated curvature is \(-F_3\), so
\[
 (q^{-1}Fq)_1-2a_2\wedge a_3
     =-d\gamma_3-2\alpha\wedge\gamma_2-2\gamma_2\wedge\alpha
     =-d\gamma_3 .
\]
This frame fails the classification on every regular slice. The first failed condition is the required physical tangential derivative.

## Exact trace at the frozen real point

Set \(u=-d/(4\lambda),\ y=v=0,\ x>0\) on \(H_+\). Write the prescribed shape parameter as \(a=1+4/(2\lambda^2-12)\) and \(\delta=1/(100\sqrt2\lambda)\), so \(h_+=(a+\delta)d^2\). Then
\[
 Q=2+d^2\bigl(a-1+\delta-1/(2\lambda)\bigr)<2.
\]
Indeed \(a-1\le 4/\lambda^2\) and \(\delta<1/(100\lambda)\) at the specified \(\lambda\ge16\). Also \(Q>2-d^2/(2\lambda)\). In particular the test point uses the raw plateau, with \(1<x<2,\ x^2<2,\ f=Q-2u^2-1>3/4\).

The normalized outward characteristic is \(X^\flat=\iota_n(*_4(\omega/P))|_{TH_+}\) for the outward Euclidean unit normal, here \(n=(x,0,u-d,0)/\rho\). As \(r=0\) and \(b=0\), the original self-dual form gives \(X^x=X^u=0\) and
\[
 \rho X^y=fx+s(u-d),\qquad \rho X^v=-sx+f(u-d),\qquad
 s=(\lambda-x)u<0 .
\]
Thus \(dQ(X)=0\). The radial phase changes the action by \(\theta'(Q)dQ(K)=0\) at this point.

At the same point the original Euler primitive is
\[
 \alpha/P=\iota_E(f_H\sigma_1-s_H\sigma_3),\qquad
 f_H=(Q-2u^2-2)/4<0,\qquad s_H=(\lambda/3-x/4)u<0 .
\]
It follows directly that
\[
 \frac{\rho\,\alpha(X)}{P}
 = f_H\bigl[f(Q-du)-sxd\bigr]
   -s_H\bigl[s\{u(u-d)-x^2\}+fx(2u-d)\bigr].
\]
The first bracket is positive because \(Q-du=x^2+u(u-d)>0\) and \(s<0\). The positive contribution to the second bracket is at most \((-s)x^2<d/2\), since \(u(u-d)>0,\ -s<d/4\). Its other summand satisfies \(fx(2u-d)<-3d/4\). Thus the second bracket is less than \(-d/4\), and \(-s_H>d/16\) follows from \(x<2,\ \lambda>6\). In the physical clock \(K=\kappa\sqrt\epsilon X\) this gives, for every admissible radial phase,
\[
 a_1(K)=\alpha(K)<-\frac{P\kappa\sqrt\epsilon}{64\rho}\,d^2<0 .
\]
The known strictly positive least invariant mean is consistent with this pointwise failure. The exact term \(d(\theta(Q))\) integrates to zero against every invariant probability when evaluated on \(K\). The trial concerns the radial frame prescription and its pointwise trace on the fixed \(H_+\), using the original physical time. [Original characteristic and clock][pair] · [Positive least mean](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#testing-the-geometric-estimate-without-an-exact-return-map)

[pair]: ../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres
