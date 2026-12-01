# E48 · The degree-two selector on the positive translated control

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. Bounded E48 calculation under [the frozen B23 packet](../research-progress/handoffs/DLP_R25_PRESELECTED_GAUGE_20261201.md), revision 1, base `4e6f07a49976`. Sol 6.2/ultra requested. Actual serving variant and effort unavailable. Use the [numbered functional](../research-plan/02_DIRAC_LIOUVILLE_PRIMITIVES.md#quaternionic-potentials-on-a-supplied-ball) and the original smooth matched Gerig form, first dyadic displacement and positive ball \(H_+\) from [R01](../research-progress/handoffs/DLP_R01_REQUEST_20261201.md).

The unique real harmonic minimizer through degree two has a strictly negative rate at the real point \(W=-d/(4\lambda)\), \(Z>0\) of \(H_+\). Its complete physical rate there is below \(-P c\lambda d^2/(192\rho)\), with the constants below. This rejects pointwise positivity for the stated selector in the fixed unit-ball marking.

## Variation on the marked unit ball

Write \(F(\xi)=\rho\xi+d e_u=(x,y,u,v)\), \(Z=x+iy\), \(W=u+iv\), \(\rho^2=2+h_+\), and \(h_+=(1+\eta)d^2\), where \(\eta=4/(2\lambda^2-12)+1/(100\sqrt 2\lambda)<1/(16\lambda)\). Use \(\lambda=2^{80}\), \(\epsilon=2^{-60}\), \(\kappa=2^{-80}\), \(P=\kappa\epsilon^2\), and \(c=\kappa\sqrt\epsilon\). The actual primitive in the functional is \(\alpha=P A\), with \(A=F^*\lambda_G\), where \(\lambda_G\) is the normalized ambient Euler primitive. Divide the objective by \(P^2\) and write the normalized gauge as
\[
 p/P=\ell\cdot\xi+\tfrac12\xi^{\mathsf T}S\xi,
 \qquad S=S^{\mathsf T},\qquad \operatorname{tr}S=0.
\]
This is the entire real harmonic space through degree two with zero spherical mean. Identify covectors and vectors in the marked Euclidean metric. Use the oriented Euclidean triple \(I_j\) for which \(\sigma_j(v,w)=\langle I_jv,w\rangle\) and \(I_j\gamma=-\gamma\circ I_j\) on one-forms. The signs follow the Cartesian forms in [B19](DLP_B19_RADIAL_FRAMES_20261201.md#end-framed-connection). The three interior costs come from the lower cotangent quaternionic components of [Widdows, Lemma 6.2.3 and (6.6)–(6.7)](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=92).

For a symmetric trace-free test \(T\), the two-form \(d(I_j d(\xi^{\mathsf T}T\xi/2))\) has constant skew representative \(D_j(T)=I_jT+TI_j\). The four vectors \(\xi,I_1\xi,I_2\xi,I_3\xi\) are an orthogonal basis of equal length when \(\xi\ne0\), so \(\sum_j I_jTI_j=T\). The squared two-form norm is half the squared Frobenius norm of its skew representative. It follows by expanding \(\sum_j-\operatorname{tr}(D_j(T)^2)/2\) that the sum of squared norms is \(2\operatorname{tr}(T^2)\). With \(dV,dS\) the unnormalized Euclidean measures, \(\int_{B^4}dV=\pi^2/2\) and \(\int_{S^3}dS=2\pi^2\), this contributes \(\tfrac12\operatorname{tr}(ST)\) to the bilinear form after dividing the variation by the area. The affine interior variation vanishes.

Let brackets denote averages on the unit sphere. The boundary moment formulas
\[
 \langle\xi_i\xi_j\rangle=\delta_{ij}/4,\qquad
 \langle\xi_i\xi_j\xi_k\xi_l\rangle
 = (\delta_{ij}\delta_{kl}+\delta_{ik}\delta_{jl}+\delta_{il}\delta_{jk})/24
\]
give \(3/4\) for the affine block and \(1/6\) for the trace-free quadratic block. The cross block vanishes by antipodal parity. For the interior linear functional, integration by parts against the constant two-form gives
\[
 \sum_j\int_{B^4}\langle d(I_j A),D_j(T)\rangle\,dV
 =\int_{S^3}\Big\langle A,\sum_j(-I_j)D_j(T)\xi\Big\rangle\,dS
 =2\int_{S^3}\langle A,T\xi\rangle\,dS .
\]
This applies to the smooth matched primitive. The derivative of the cutoff contributes through this boundary identity. If \(\Pi_\xi=1-\xi\otimes\xi\), the complete normal equations are
\[
 \frac34\ell=-\langle\Pi_\xi A\rangle,\qquad
 \frac23\operatorname{tr}(ST)
 =-3\langle A\cdot T\xi\rangle
   +\langle(A\cdot\xi)(\xi^{\mathsf T}T\xi)\rangle
 \qquad\text{for all symmetric trace-free }T.
 \tag{1}
\]
The two positive blocks prove existence and uniqueness from the given primitive alone.

## Raw moments and the full matching error

Let \(A_0\) be the pullback of the part of \(\lambda_G\) with \(b=0\). In the moment calculation its Euclidean representative on the unit ball is
\[
 A_0=\rho(a_0 I_1z+b_2 I_2z+b_3 I_3z),\qquad z=F(\xi),
\]
\[
 a_0=(x^2+y^2-u^2-v^2-2)/4,\qquad
 b_2=-(\lambda/3+x/4)v-yu/4,\qquad
 b_3=-(\lambda/3-x/4)u-yv/4 .
\]
Simultaneously reflecting \(y,v\) makes \(A_0\) odd as a one-form. Thus only the \(y,v\) affine entries and the \(xy,xv,yu,uv\) symmetric entries can survive. In the affine moments, \(A_{0,y}\) and \(A_{0,v}\) have means \(\rho\lambda d^2/3\) and \(-\rho(d/2+d^3/4)\). The corresponding averages of \((A_0\cdot\xi)\xi_i\) equal one quarter of those values. For \(T=E_{ij}+E_{ji}\), expansion in the four coordinates of \(F(\xi)\) gives the following moments.

| \(ij\) | \(\langle A_0\cdot T\xi\rangle\) | \(\langle(A_0\cdot\xi)(\xi^{\mathsf T}T\xi)\rangle\) |
| --- | --- | --- |
| \(xy\) | \(0\) | \(0\) |
| \(xv,yu\) | \(\rho^2\lambda d/12\) | \(\rho^2\lambda d/36\) |
| \(uv\) | \(-\rho^2 d^2/8\) | \(-\rho^2 d^2/24\) |

For these moments one can reduce the radial factor using \(A_0\cdot\xi=-d (A_0)_u/\rho\), because the ambient primitive contracts the Euler field. The coefficients from (1) for \(A_0\) are
\[
 \ell_{0,y}=-\rho\lambda d^2/3,\qquad
 \ell_{0,v}=\rho(d/2+d^3/4),\qquad
 (S_0)_{xv}=(S_0)_{yu}=-\rho^2\lambda d/6,\qquad
 (S_0)_{uv}=\rho^2d^2/4 ,
 \tag{2}
\]
with symmetry and all other entries zero.

Set \(b_*=\sup_{F(S^3)}b(Q)\), where \(Q=|z|^2\). The original dyadic rule gives \(0<d<1/256\), and \(Q-2\le(\rho+d)^2-2<4d\) by \(\rho<3/2\) and \(h_+<2d^2\). For \(t=Q/2-1>0\), the cutoff is \(\beta(1+t)=I^{-1}\int_0^t e^{-1/[s(1-s)]}\,ds\), with \(I\ge e^{-16/3}/2\). Thus
\[
 b_*\le2^{70}d\,e^{-1/(2d)}<2^{-102}d^2 .
 \tag{3}
\]
Indeed \(e^{-1/(2d)}/d\) increases for \(0<d<1/2\) and is bounded here by \(256e^{-128}<2^{-172}\). For \(Q\le2\) the matching term vanishes. The normalized unit-ball covector difference is \(A-A_0=F^*(b(Q)\iota_E\sigma_1/2)\), so \(M:=\sup_{S^3}|A-A_0|<2b_*\) from \(\rho|z|/2<2\). Linearity of (1) gives the actual coefficient error
\[
 |\ell-\ell_0|\le 4M/3,\qquad \|S-S_0\|_F\le6M .
 \tag{4}
\]
The quadratic bound uses \( |T\xi|, |\xi^{\mathsf T}T\xi|\le\|T\|_F\) for unit \(\xi\). Equations (1) and (3)–(4) incorporate the full smooth match on the original displaced ball with its fixed \(d\).

## A strict physical sign on the real locus

Take \(u=-d/(4\lambda)\), \(x=\sqrt{\rho^2-(u-d)^2}>0\), \(y=v=0\). Here \(Q=2+(\eta-1/(2\lambda))d^2<2\) so \(b=b'=0\) in a neighborhood of the evaluation point. In the normalized ambient Euclidean metric write \(n=(x,0,u-d,0)/\rho\) and \(X^\flat=\iota_n(*_4\omega_G)|_{TH_+}\). The physical rate is measured with \(\iota_K\nu=\omega|_{H_+}\). In scaled coordinates \(K=cX\), since the physical area factor is \(\epsilon^{3/2}\). On the unit marking the outward physical volume is \(\epsilon^{3/2}\rho^3dS\), and the field is represented by \(cX/\rho\).

Let \(t_0=1/(4\lambda)\), \(m=1+t_0\), \(B=(1-x/\lambda)/4\), \(f=x^2-u^2-1\). At this real point \(1<x<3/2\), \(7/8<f<1\) and \(1/8<B<1/4\). The raw form is self-dual with coefficients \(f,0,-(\lambda-x)u\) in the triple. The \(y,v\) components of the contraction with \(n\) are the only nonzero ones.
\[
 \rho X^y=x f+d^2mB,\qquad \rho X^v=-d(mf-xB) .
\]
The ambient covector components of the gauge from (2), divided by \(P\), are \(-\lambda d^2(1-t_0)/6\) and \(-\lambda d x/6+dD\) in these directions, with \(D=1/2-t_0d^2/4>0\). This uses the unit-ball gradient divided by \(\rho\). Its contribution to the physical rate in units \(Pc/\rho\) is
\[
 \frac{\lambda d^2}{6}\big[2t_0 x f-x^2 B-(1-t_0)d^2mB\big]
 -d^2D(mf-xB)<-\frac{\lambda d^2}{96}.
 \tag{5}
\]
Indeed \(2t_0xf<1/16\), \(x^2 B>1/8\), and \(mf-xB>1/2\).

The uncorrected Euler primitive contributes a negative rate at this point. In the same directions its normalized coefficients are \(xa_0-ub_3<0\) and \(ua_0+xb_3>d/16\), using \(a_0<-7d^2/(64\lambda)\), \(b_3>d/16\) and \(-ub_3\le d^2/(48\lambda)\). Since \(X^y>0\) and \(\rho X^v<-d/2\), the uncorrected rate is below \(-Pc\,d^2/(32\rho)\), agreeing with the [fixed real-point test](DLP_B19_RADIAL_FRAMES_20261201.md#a-point-where-every-surviving-radial-phase-has-negative-action).

At the evaluation point \(|X|=\sqrt{f^2+d^2 B^2}<2\). By (4) the change in rate from the matching term, in units \(Pc/\rho\), is at most \(2(4/3+6)M<30b_*\). The inequality \(30b_*<\lambda d^2/192\) follows from (3). Thus (5) yields the stated strict negative rate for the actual minimizer. The positive E46 trial and the established positive invariant mean give affirmative comparisons on the same sphere. The exclusion concerns this functional through harmonic degree two.
