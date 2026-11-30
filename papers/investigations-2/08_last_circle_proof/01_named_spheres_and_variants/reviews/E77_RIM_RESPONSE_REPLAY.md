# SP4-NSV-E77 · Replay of the first angular mode on the two inner rims

30 November 2026 UTC. Prepared for Edward B. Baker III with OpenAI Codex assistance. Non-author bounded E replay on \(\texttt{373588c}\). Actual serving model and effort were unavailable. I reconstructed the signed response, regular modified Helmholtz moments, and rank from the fixed inputs before comparing the producer's coefficients. [Frozen request](../research-progress/handoffs/REQUEST_E76_E77_INNER_MODE_20261129.md) · [B19](../notes/B19_CURVATURE_MOMENTS_AND_RIMS.md) · [B20](../notes/B20_AZIMUTHAL_TRANSMISSION.md)

The first scalar angular mode responds to both dipole tests. After refitting the zonal coefficient, the two scalar amplitudes can match the radial measurement and either dipole measurement separately. They cannot match all three with flat tangential curvature on the other two cuts. The \(*_S dY\) polarization gives an invertible three-amplitude response on the same two physical rims. An exact Wronskian decides that rank.

## Signs, reflection, and the spherical polarization

Use the oriented compact Riemannian product cut \(D\) at \(s=3/16\) on the true singly restored \(Y\), with original \(u_1\), holes \(c_\pm=(\pm1,0)\), and radius \(a=17/64\). All four interfaces retain their boundary orientations from \(D\). The prime in this note denotes the ordinary radial derivative of a function of \(r\), except a prime on \(I_1\) or \(K_1\) alone denotes its argument derivative. Set \(Y(z)=z_3\), \(k=\sqrt2\), and \(f(r)=K_0(kr)\). For a planar test function \(v\) solving \((\Delta_{\rm div}-k^2)v=0\) on a neighborhood of \(D\), with \(v_0=v(0)\ne0\), B19 normalizes its exact ASD test \(\beta_v\) by \(\beta_v(p)=u_1\). Its restriction to either rim is
\[
 \beta_v^\top=-\frac{vY\,dA_S}{\sqrt2\,v_0}
   +\frac{d\theta\wedge\big((\partial_\theta v)*_S dY-a(\partial_r v)dY\big)}
          {\sqrt2\,k^2v_0}.
\]
Indeed the planar area term vanishes on a circle, \(dv\) pulls back to \((\partial_\theta v)d\theta\), and the planar Hodge dual of \(dv\) pulls back to \(a(\partial_r v)d\theta\). The orientation is clockwise followed by the positive sphere. [B18 geometry and four interfaces](../notes/B18_PRODUCT_FACE_TRANSMISSION.md) · [B19 ASD coframe and normalization](../notes/B19_CURVATURE_MOMENTS_AND_RIMS.md)

Use positive polar angular coordinates \(\theta_\pm\), so \(X\mapsto-X\) takes \(\theta_+\) to \(\pi-\theta_+\) on the left. Write \(w_+=\cos\theta_+\), \(w_-=-\cos\theta_-\). Take the inner traces of the primitive to be
\[
    A_\pm=Y(b+c w_\pm)d\theta_\pm+p w_\pm *_S dY.
\]
Here \(p\) is the polarized amplitude. For every even \(v\) under \(X\mapsto-X\), both rims give the same reading. For the planar primitive, only the spherical term of \(\beta_v^\top\) contributes. For the polarized primitive, the \(\partial_\theta v\) term vanishes and the remaining factor is \(d\theta\wedge dY\wedge *_S dY\) times \(-apw_\pm\partial_r v/(\sqrt2 k^2v_0)\). The sign flips when integrated clockwise. Use \(\int Y^2\,dA_S=4\pi/3\) and \(\int|dY|^2\,dA_S=k^2(4\pi/3)\). With averages in the positive polar parameter on the right circle, the summed inner reading is
\[
 B_v^{\rm in}(A)=\frac{16\pi^2}{3\sqrt2\,v_0}
 \left[b\langle v\rangle+c\langle v\cos\theta_+\rangle
               +pa\langle (\partial_rv)\cos\theta_+\rangle\right]_{r=a}.
\]
Closed shifts on any cut integrate to zero against \(\beta_v^\top=d\xi_v^\top\). The true field has \(B_v^{\rm in}+B_v^{\rm first}+B_v^{\rm out}=-\pi^2/2\); a closed primitive on the first and outer cuts sets their terms to zero in the comparison family. This statement leaves their actual true-field contributions in the identity.

The curvature formulation gives the same polarized coefficient directly. The \(p\)-term has curvature \(p w_\pm' d\theta_\pm\wedge *_S dY-p k^2 w_\pm Y\,dA_S\). Its first term wedges to zero with \(\xi_v^\top\), because the spherical component there is proportional to \(*_S dY\). Its second term pairs with the \(Ya\partial_r v\,d\theta_\pm\) term, with the same clockwise sign as above.

## First moments, incompatibility, and exact rank

Put \(f_\pm(q)=f(|q-c_\pm|)\), \(H=f_++f_-\), \(L=\partial_Xf_+-\partial_Xf_-\), \(F=L-\tau H\), \(G=L-d\cosh(kV)\), and \(d=-f'(2)>0\), with \(V\) the second planar coordinate. For any regular modified Helmholtz solution near the right disk, its circular mean at radius \(r\) is its value at \(c_+\) times \(I_0(kr)\). Its mean weighted by \(\cos\theta_+\) is its \(X\)-derivative at \(c_+\) times \(I_1(kr)/k\). The weighted mean solves the order-one modified Bessel equation by twice integrating the angular derivative by parts. Its leading coefficient as \(r\to0\) is \(r\partial_X v(c_+)/2\), and \(I_1(kr)\sim kr/2\). Regular uniqueness, or the Taylor recursion of the equation, gives the expression. The self dipole is \(f'(r)\cos\theta_+\) with weighted mean \(f'(r)/2\). The weighted mean of \(\cosh(kr\sin\theta_+)\) vanishes by \(\theta_+\mapsto\pi-\theta_+\). [Modified Bessel equation and regular series, DLMF 10.25.1–2](https://dlmf.nist.gov/10.25)

Define the functions and the cutoff-radius constant
\[
 M(r)=f(r)+f(2)I_0(kr),\qquad
 C(r)=-\frac{d}{k}I_1(kr),\qquad
 D_1(r)=\frac{f'(r)}2-\frac{f''(2)}k I_1(kr),\qquad
 \tau=\frac{dI_0(ka)}{M(a)}.
\]
In particular, \(\tau\) is held fixed when differentiating the trace functions. Put \(H_0=2f(1)\), \(L_0=-2f'(1)\), \(F_0=L_0-\tau H_0\), and \(G_0=L_0-d\). The response matrix on \((b,c,p)\), divided by the common factor \(16\pi^2/(3\sqrt2)\), is as follows. Values and derivatives without a displayed argument are taken at \(a\).

| Test | \(b\) | \(c\) | \(p\) |
| --- | ---: | ---: | ---: |
| \(H\) | \(M/H_0\) | \(C/H_0\) | \(aC'/H_0\) |
| \(F\) | \(0\) | \((D_1-\tau C)/F_0\) | \(a(D_1'-\tau C')/F_0\) |
| \(G\) | \(0\) | \(D_1/G_0\) | \(aD_1'/G_0\) |

The radial row is equally the individual normalized \(f_+\) or \(f_-\) measurement on the reflected trial. Indeed, for such a trial the sum of its two rim responses to \(f_+\) equals the sum to \(f_-\), and \(H/H_0=(f_++f_-)/(2f(1))\). Both zero mean entries follow from the regular order-zero solution. In the \(G\) row the subtraction kills the mean on each radius.

Elementary inequalities determine the signs without a numerical Bessel bound. The \(K_0\) integral gives \(f(a)/f(1)\ge e^{k(1-a)}>5/2\) since \(k(1-a)>1\). The \(I_0\) series gives \(I_0(ka)\le e^{a^2/2}<5/4\) since \(a^2/2<1/16\). Thus \(M(a)>H_0 I_0(ka)\), so \(\tau H_0<d\) and \(F_0>G_0>0\), the last by strict decrease of \(-f'(r)\). We have \(C<0\) and \(D_1<0\). Strict Cauchy–Schwarz for the positive \(K_0\) integral gives \(f''(2)f(2)>d^2\). Since \(\tau<d/f(2)\), also \(D_1-\tau C<0\). The difference of the two scalar dipole coefficients has positive numerator
\[
 G_0(D_1-\tau C)-F_0D_1=(G_0-F_0)D_1-\tau G_0C>0.
\]
To fit either negative dipole reading requires \(c>0\). The nonzero radial coefficient on \(b\) can then refit the radial reading. A fit to \(F\) makes the \(G\) reading more negative than \(-\pi^2/2\), whereas fitting \(G\) leaves \(F\) less negative. [Positive-real \(K\) integral, DLMF 10.32.9](https://dlmf.nist.gov/10.32.E9)

The minor of the last two rows in \(c,p\) is
\[
 \frac{\tau a}{F_0G_0}(D_1C'-CD_1')=\frac{\tau d}{2F_0G_0}>0 .
\]
Indeed the terms proportional to \(I_1\) cancel in the Wronskian, and \(f'(r)=-kK_1(kr)\) gives \(D_1C'-CD_1'=(kd/2)(K_1I_1'-I_1K_1')=d/(2r)\). The full determinant without the common row factors is \(M(a)\tau d/(2H_0F_0G_0)>0\). One can also recover the unique amplitudes explicitly. Define \(t=-3\sqrt2/32\), the common target after removing the row factor, \(u=t(G_0-F_0)/\tau\), and \(v=tG_0\). Then
\[
 b=\frac{t}{I_0(ka)},\qquad
 \begin{pmatrix}C&aC'\\D_1&aD_1'\end{pmatrix}
 \begin{pmatrix}c\\p\end{pmatrix}=\begin{pmatrix}u\\v\end{pmatrix},
 \qquad \det\begin{pmatrix}C&aC'\\D_1&aD_1'\end{pmatrix}=-\frac d2 .
\]
Thus \(c=-2a(uD_1'-vC')/d\) and \(p=-2(Cv-D_1u)/d\). These signs use the displayed \(*_S dY\) polarization. In particular \(p<0\) because \(u>0\), \(v<0\), and \(Cv-D_1u>0\). [DLMF 10.28.2, Wronskian](https://dlmf.nist.gov/10.28.E2)

## Physical extensions and remaining measurements

The perturbations use the same E55 flat cutoff in \(r_\pm\) with the same support. The planar terms use the ambient scalar \(z_3\) and the smooth angular functions for \(r_\pm\ge1/4\). In the outward-oriented sphere, \(*_S dY=z_2\,dz_1-z_1\,dz_2\) restricted to the unit sphere. This polynomial one-form provides the smooth continuation of the new polarization over the rounded and vertical pieces. The forms vanish near the two attaching charts and the pole, so the original field normalization and the first tube term are unaltered in this trial family. Their constant-period readings vanish, and their degree \(\ell\ne1\) radial readings vanish by scalar and spherical gradient orthogonality. The E55 higher radial corrections and the outer period can therefore be retained. Changing the first or outer cut curvature remains a separate way to supply the signed degree-one data. [E55 fixed cutoff and supports](../notes/E55_TWO_RIM_EXTENSION.md#all-order-extension-through-the-physical-faces)

## Comparison with E76

E76's \(j_H,j_F,j_G\) agree with \(C,D_1-\tau C,D_1\), and its \(p_U\) is the row's first radial derivative times \(a\). Its additional derivative signs follow from \(J'(a)=I_1'(ka)=\langle \cos^2\theta\,e^{ka\cos\theta}\rangle>0\), \(J'(a)\le e^{ka}/2\), and \(f''(a)\ge e^{k(2-a)}f''(2)>e^{ka}f''(2)\). Thus \(p_H<0<p_G<p_F\) in that notation. Its raw minor is \(\mathcal D=\tau d/2\) by the Wronskian above, and its solution agrees by uniqueness. Its scalar-only compatibility equation with the other two cut contributions also passes. In detail, let \(T=-\pi^2/2\), \(\rho=(D_1/G_0)/((D_1-\tau C)/F_0)>1\), and \(E_U=B_U^{\rm first}+B_U^{\rm out}\). The scalar-only inner responses satisfy \(B_G^{\rm in}=\rho B_F^{\rm in}\) exactly, so the adjusted targets can both be fitted precisely when \(E_G-\rho E_F=(1-\rho)T\). The error pairing with \(\beta_G-\rho\beta_F\) bounds its discrepancy by Cauchy–Schwarz on \(D\). The primed expressions here use the fixed \(\tau\) throughout. [E76 producer note](../notes/E76_FIRST_ANGULAR_MODE.md)

The three matched pairings leave the global ASD residual, actual normalized trace, native cap ratio, signed shell margins, and complete cover comparison to separate checks. Reopen on those certified quantities for a concrete trial, or on measured curvature from the first tube or outer rim in the fixed marks.

The frozen request, B18, B19, B20, E55, and the compared E76 had SHA-256 prefixes \(\texttt{7c53693f6dd5feec}\), \(\texttt{33d83807ffbfe849}\), \(\texttt{5a88a98db39eeed6}\), \(\texttt{c91b88550e33e842}\), \(\texttt{0b896f185d4d5db3}\), and \(\texttt{95191ac902c1174f}\). DLMF 10.25.1–2, 10.28.2 and 10.32.9 were inspected for the stated normalization, Wronskian and integral.
