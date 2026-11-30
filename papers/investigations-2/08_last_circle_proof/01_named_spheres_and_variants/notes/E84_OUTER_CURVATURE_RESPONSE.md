# NSV-E84 · Outer curvature response and the product annular cost

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed analytical E packet at checkout `11a908aed71c3aba96fe299eae1ff10991d3ddf7`, frozen request revision 1, originally issued as E80 and remapped to E84 after a concurrent allocation. Dispatch was `gpt-6.2-sol`, effort `ultra`. Independent serving telemetry was unavailable. This is a working derivation for one smooth oriented Riemannian specimen, with replay reserved for E86 and Lean verification outstanding. [Frozen request](../research-progress/handoffs/REQUEST_E80_E83_OUTER_AND_GENUS_20261129.md) · [Allocation crosswalk](../research-progress/handoffs/CROSSWALK_OUTER_GENUS_E84_E87_20261129.md) · [Input hashes](../research-progress/handoffs/RETURN_E84_20261129.md)

The new outer trace makes the four-response matrix rank four. A real outer trace can supply the quadrupole while all three inner amplitudes are refitted to match \(H,F,G\). Exact transmission for every degree-one modified Helmholtz test still fails. On the smaller product domain bounded at \(r_0=209/100\), the quadrupole also gives a quantitative obstruction, independent of the outer amplitudes and their radial profiles. The annular energy adds a positive cost for nonzero outer data.

## Domain and sign

Use planar \(q=(X,V)\), centers \(c_\pm=(\pm1,0)\), inner radii \(a=17/64\), outer radius \(R=255/64\), and \(r=|q|\), \(\theta=\arg q\) increasing counterclockwise with period \(2\pi\). The B18 domain \(D\) is the product of the planar region between the three circles with the unit sphere, with the first marked tube through \(s=3/16\) removed. The restored space \(Y_{\rm rest}\) retains the first cap and restores only the second cradle through that cut. Use \(dX\wedge dV\wedge dA_S>0\) in the product, clockwise inner orientations, counterclockwise outer orientation, and the orientation opposite the filling at the first tube. The residue is the fixed unit \(u_1\) in the original pole frame. The puncture and exact corrected end use the original reflected radius-1/16 marking. The compact and blown-up metrics give the same two-form chirality and energy on their common domain. [B18](B18_PRODUCT_FACE_TRANSMISSION.md) · [B19](B19_CURVATURE_MOMENTS_AND_RIMS.md) · [Atlas](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md)

Write \(Y=z_3\) on the sphere, \(\eta=*_S dY\), \(\lambda=2\), \(k=\sqrt\lambda\), and \(N_Y=\int_{S^2}Y^2\,dA_S=4\pi/3\). Then \(d\eta=-\lambda Y\,dA_S\) and \(\int|dY|^2=\lambda N_Y\). Here \(Y\) in a differential form is the spherical function. Set \(C=16\pi^2/(3\sqrt2)\) and \(T=-\pi^2/2\). For a real smooth planar solution \(\Delta_{\rm div}U=\lambda U\) on a neighborhood of the retained planar face with \(U_0=U(0)\ne0\), take

\[
 \xi_U=\frac{Y*_P dU+U\eta}{\sqrt2\lambda U_0},\qquad \beta_U=d\xi_U.
\]

The diagonal part of \(\beta_U\) is \(UY(dX\wedge dV-dA_S)/(\sqrt2 U_0)\). In a positive orthonormal coframe with \(dU\) and \(dY\) along the first and third axes, its mixed part has direction \(e^{14}-e^{23}\). Thus \(\beta_U\) is physically ASD with \(\beta_U(p)=u_1\). Denote by \(B_U(A;S)\) the sum of \(\int_\Gamma A\wedge\beta_U\) over the oriented boundary cuts of a product subdomain \(S\subseteq D\) containing the pole. For these exact tests each term equals \(\int_\Gamma (d_\Gamma A)\wedge\xi_U\) by Stokes on the closed cut. For a compatible trial, in particular the fixed B11 exact end and a smooth compact correction, the original pole-boundary calculation gives

\[
 \int_S\langle P^-dA,\beta_U\rangle\,dV=T-B_U(A;S).
\tag{1}
\]

Indeed \(dA\wedge\beta_U=-\langle P^-dA,\beta_U\rangle\,dV\) and the boundary of the small removed pole ball contributes \(+\pi^2/2\) with its inward normal. The flat first curvature cut has zero reading for \(\beta_U\). [Pole sign and exact test](B19_CURVATURE_MOMENTS_AND_RIMS.md) · [E79](../reviews/E79_FINITE_ANGULAR_REPLAY.md)

For \(U(0)=0\), use the unnormalized definitions with the factor \(U_0\) omitted from the denominator. This gives \(\beta_U^{\rm raw}(p)=U_0u_1\), and the raw versions of (1) and (2) replace \(T\) by \(T U_0\) and omit \(U_0\) from the response denominator. This also gives an equivalent formulation for arbitrary real \(U\) in the same modified Helmholtz class.

## Signed outer response

On the physical outer cut put \(A^\top=x_1Y\,d\theta+x_2\eta\), where \(x_1=u(R)\) and \(x_2=v(R)\). The pullback of \(*_P dU\) is \(R\partial_rU\,d\theta\). Therefore \(d_\Gamma A=x_1dY\wedge d\theta-\lambda x_2Y\,dA_S\), and

\[
 B_U^{\rm out}(x)=-\frac{C}{2 U_0}
           \left[x_1\overline U(R)+x_2 R\overline U'(R)\right],
 \qquad \overline U(r)=\frac{1}{2\pi}\int_0^{2\pi}U(r,\theta)\,d\theta .
\tag{2}
\]

The scalar term has a minus sign from \(dY\wedge d\theta\wedge\eta=-|dY|^2d\theta\wedge dA_S\). In the spherical term \(dA_S\wedge d\theta=d\theta\wedge dA_S\), and the minus sign comes from \(d\eta\). These are the counterclockwise outer signs. For even \(U\) under \(X\mapsto-X\), the reflected E76 inner traces instead give \(C(m_U b_0+j_U(a)b_1+p_U b_2)/U_0\), with \(m_U=\langle U\rangle_{+,a}\), \(j_U(r)=\langle U\cos\theta_+\rangle_{+,r}\) and \(p_U=a j_U'(a)\). Their common factor \(C\) sums the two clockwise cuts. [E76 oriented traces](E76_FIRST_ANGULAR_MODE.md)

Write \(f(r)=K_0(kr)\), \(I_\nu=I_\nu(k)\) when the argument is omitted, and retain \(H=f_++f_-\), \(L=\partial_X f_+-\partial_X f_-\), \(F=L-\tau H\), and \(G=L-d\cosh(kV)\), \(d=-f'(2)>0\), in the E76 normalization. Put \(W(r)=f(r)-f'(r)/r\). The E79 quadrupole is \(\psi=Q_++Q_-+C_X\cosh(kX)+C_V\cosh(kV)\), where \(Q_\pm=W(r_\pm)\cos(2\theta_\pm)\), \(C_X=-W'(2)/(k\sinh k)\), and \(C_V=-W(2)-C_X\cosh k\). For these four tests the outer mean has the form \(\overline U(r)=\alpha_U I_0(kr)+\gamma_U K_0(kr)\) for \(r>1\). The table gives the two coefficients and the pole value used in (2).

| Test | \(\alpha_U\) | \(\gamma_U\) | \(U_0\) |
| --- | ---: | ---: | --- |
| \(H\) | \(0\) | \(2I_0\) | \(2f(1)\) |
| \(F\) | \(0\) | \(-2kI_1-2\tau I_0\) | \(-2f'(1)-2\tau f(1)\) |
| \(G\) | \(-d\) | \(-2kI_1\) | \(-2f'(1)-d\) |
| \(\psi\) | \(C_X+C_V\) | \(2I_2\) | \(2W(1)+C_X+C_V\) |

For the translated monopoles, average \(f(|re^{i\theta}-c|)\) in \(\theta\) and regard it as a function of \(c\) on \(|c|<r\). It is regular, radial and solves the modified Helmholtz equation in \(c\), with center value \(f(r)\). The regular radial equation therefore gives \(f(r)I_0(k|c|)\). Uniqueness follows by integrating \((s m')'=k^2sm\) twice from zero. The dipole differentiations in \(q\) are the negatives of the source derivatives in \(c\), giving the mean \(-2kI_1 f(r)\) for \(L\). For the quadrupoles \(Q_\pm=(\partial_X^2-\partial_V^2)f_\pm/2\), so the two differentiations act with a positive sign on the source variable. At \(c=(\pm1,0)\) this operator on \(I_0(k|c|)\) is \(k^2I_2/2=I_2\). Each entire hyperbolic cosine has radial mean \(I_0(kr)\). In (2) the derivative vector for the regular mean is \(kR I_1(kR)\), and for the decaying mean it is \(-kR K_1(kR)\). [Modified Bessel equation and series](https://dlmf.nist.gov/10.25) · [Derivative and recurrence](https://dlmf.nist.gov/10.29) · [Real integrals](https://dlmf.nist.gov/10.32)

## Four readings and the directional family

The \(H,F,G\) inner block is invertible. For example, use \(J(r)=I_1(kr)/k\) and \(m_H=f(a)+f(2)I_0(ka)>0\). The zeroth means for \(F,G\) vanish. The first-moment functions differ by \(j_F-j_G=\tau dJ\), and \(j_G=f'/2-f''(2)J\). The determinant in the last two raw columns is

\[
 j_F(a)p_G-j_G(a)p_F
   =\frac{\tau d a}{2}\big[J(a)f''(a)-J'(a)f'(a)\big]>0,
\]

using the positive \(I_1\) series and the \(K_0\) integral. The three pole values are positive by E76. The E79 quadrupole has zero radial and first Fourier moments and the same vanishing for their normal derivatives at each inner cut. Its local singular term is pure angular order two. The cross and entire terms have zero value and gradient at the corresponding center, so the regular zeroth and first Fourier ODEs have zero initial leading data. Thus the new row has no inner contribution. Its pole value is positive by E79. Its outer row is nonzero since \(\gamma_\psi=2I_2>0\), and the two solutions \(I_0(kr)\) and \(K_0(kr)\) have independent value-derivative vectors at \(R\). Indeed both values are positive, while the first derivative is positive for \(I_0\) and negative for \(K_0\). Consequently the four-by-five map has rank four. The equation \(B_\psi^{\rm out}(x)=T\) selects a real affine line of outer data. For every \(x\) on that line the inner block fixes a unique triple \(b=(b_0,b_1,b_2)\) with inner readings \(T-B_U^{\rm out}(x)\) for \(U=H,F,G\). [E76 inner determinant and signs](E76_FIRST_ANGULAR_MODE.md) · [E79 quadrupole](../reviews/E79_FINITE_ANGULAR_REPLAY.md)

For the E78 directional waves \(U_\alpha=e^{k(X\cos\alpha+V\sin\alpha)}\), put \(t=\cos\alpha\). Their outer response is one constant in \(\alpha\), the one supplied by the regular mean \(I_0(kr)\). The inner pair contributes

\[
 C\big[b_0 I_0(ka)\cosh(kt)
      +(b_1 I_1(ka)+b_2ka I_1'(ka))t\sinh(kt)\big].
\tag{3}
\]

The first cosine moment on the right is \(e^{kt}I_1(ka)t\). On the left the factor is \(-e^{-kt}I_1(ka)t\) because the trace uses \(-\cos\theta_-\), and the first derivative moments follow by differentiating at fixed direction. A linear combination of \(\cosh(kt)\) and \(t\sinh(kt)\) can be constant on \([-1,1]\) only with both coefficients zero. Extend the identity to real \(t\) and divide by \(e^{kt}\) as \(t\to+\infty\) to see this. Exact directional matching would force \(b_0=0\) and \(b_1 I_1(ka)+b_2ka I_1'(ka)=0\). These relations make the inner response to \(H\) zero as well, since its only first moments are the regular other-center ones \(j_H=-d I_1(kr)/k\).

With these relations imposed, define \(D_I,D_K\) as the values of the linear functional in the numerator of (2), including \(-C/2\), on the means \(I_0(kr),K_0(kr)\), respectively. The directional and \(H\) equations give \(D_I=T\) and \(D_K=T f(1)/I_0(k)\). The quadrupole equation, whose inner response is always zero, would then imply \(W(1)=I_2(k)f(1)/I_0(k)\). This is impossible because \(W(1)>f(1)>0\) and \(0<I_2(k)<I_0(k)\). Thus the two new outer columns remedy the particular finite quadrupole discrepancy and leave a separate exact obstruction across the full degree-one family. [E78 directional tests](E78_FINITE_ANGULAR_OBSTRUCTION.md) · [Circular Bessel integral](https://dlmf.nist.gov/10.32.E3)

## Product-annulus ASD energy and its sharp lower bound

Let \(\mathcal A=[r_0,R]\times S^1\times S^2\), \(r_0=209/100\), with the genuine product metric \(dr^2+r^2d\theta^2+g_{S^2}\). Take arbitrary smooth real \(u,v\), zero near \(r_0\), with \(u(R)=x_1, v(R)=x_2\). The first two entries of the positive orthonormal coframe are \(dr,r\,d\theta\). The diagonal curvature coefficients are \(u'Y/r,-\lambda vY\). The mixed part is \(-(u/r)e^2\wedge dY+v'e^1\wedge\eta\). The Hodge star takes \(e^2\wedge dY\) to \(e^1\wedge\eta\), so the relative sign in the ASD mixed coefficient is \(v'+u/r\). Integrating the resulting diagonal and mixed squares gives the actual degree-one component of the physical ASD energy on \(\mathcal A\).

\[
\begin{aligned}
 E_{\mathcal A}(u,v)&=\pi N_Y\int_{r_0}^R
     \left[\frac{(u'+\lambda rv)^2}{r}+\lambda r(v'+u/r)^2\right]dr\\
 &=\pi N_Y\left[\int_{r_0}^R\left(
        \frac{u'^2+\lambda u^2}{r}+\lambda r(v'^2+\lambda v^2)
       \right)dr+2\lambda x_1x_2\right].
\end{aligned}
\tag{4}
\]

The cross term in the integral is \(2\lambda(uv)'\). In particular the ASD cost differs from half the full curvature norm at nonzero mixed boundary data. The cut lies wholly in the product face and the two-form formula is conformally invariant. In the stated trial, a degree-zero longitude or other spherically orthogonal product modes cannot cancel (4). The sphere integrals of the cross pairings reduce to orthogonality of functions and of their differentials.

Let \(h_u,h_v\) solve

\[
 (h_u'/r)'=\lambda h_u/r,\qquad (rh_v')'=\lambda r h_v,
 \qquad h_u(r_0)=h_v(r_0)=0,\quad h_u(R)=h_v(R)=1.
\]

For instance \(h_u,h_v\) are obtained by normalizing at \(R\) the functions

\[
 r[I_1(kr)K_1(kr_0)-K_1(kr)I_1(kr_0)],\qquad
 I_0(kr)K_0(kr_0)-K_0(kr)I_0(kr_0),
\]

respectively. The normalizing denominators are nonzero by the Dirichlet Green identity, which forces a solution vanishing at both ends to vanish identically. Integration by parts after writing \(u=x_1h_u+\delta u, v=x_2h_v+\delta v\) cancels the mixed terms in each diagonal integral. The two remainders have zero boundary values. Thus the exact fixed-trace bound is

\[
 E_{\mathcal A}(u,v)\ge \pi N_Y x^{\mathsf T} Mx,\qquad
 M=\begin{pmatrix} h_u'(R)/R & \lambda\\ \lambda & \lambda R h_v'(R)\end{pmatrix}.
\tag{5}
\]

The matrix is positive definite. Vanishing of (4) for its Dirichlet minimizers would solve \(u'=-\lambda rv,\ v'=-u/r\) with the initial pair zero, forcing \(x=0\). For nonzero \(x\), ODE uniqueness forces the Dirichlet minimizers to depart from zero in every neighborhood of \(r_0\). Cutting them off smoothly within a shrinking collar of \(r_0\) changes the weighted derivative energies by a quantity tending to zero, since both solutions are \(O(r-r_0)\) with bounded derivative there. Thus (5) is a sharp infimum for the stated smooth start condition. If \(\ell_\psi^{\mathsf T}x=B_\psi^{\rm out}(x)\), the least possible degree-one annular cost with the quadrupole fixed to \(T\) is exactly

\[
 \inf_{\ell_\psi^{\mathsf T}x=T} E_{\mathcal A}
   =\frac{\pi N_Y T^2}{\ell_\psi^{\mathsf T}M^{-1}\ell_\psi}>0.
\tag{6}
\]

This follows by Cauchy–Schwarz in the \(M\) inner product, attained in trace space at \(x=T M^{-1}\ell_\psi/(\ell_\psi^{\mathsf T}M^{-1}\ell_\psi)\). Equations (5)–(6) bound the actual global squared residual from below for these profiles. They evaluate the product interval only.

## A lower bound independent of the choice of outer data

Use the smaller domain \(D_0=D\cap\{r\le r_0\}\) in (1). Its outer circle has zero quadrupole reading in the specified class. The degree-one profile is zero there by hypothesis. The B11 seed is supported in compact pole radius \(\rho\le7/10\) together with the end, the E55 inner profiles miss this circle, and the constant outer longitude and higher zonal degrees have zero degree-one reading. More generally the argument admits other corrections whose total quadrupole reading there is zero. The inner cuts have Fourier order at most one in degree one, so \(\psi\) annihilates them as above. The first curvature trace is flat. Consequently \(B_\psi(A;D_0)=0\), even if all four readings at the original cuts are matched exactly. With \(e^2=\|P^-dA\|_{L^2(Y_{\rm rest})}^2\), (1) and the disjoint interiors of \(D_0,\mathcal A\) give

\[
 e^2\ge\frac{\pi^4}{4\|\beta_\psi\|_{D_0}^2}+ E_{\mathcal A}(u,v)
     >\frac{\pi^4}{4\cdot43000}+E_{\mathcal A}(u,v).
\tag{7}
\]

The last comparison uses the rigorous E79 bound on \(D\), hence also on \(D_0\). In particular \(e^2>0.000566>22/44799>F_o/44799\) for every trial in this class, including approximate fits and arbitrary smooth allowed profiles. This obstruction uses a physical compact region with the unchanged residue; the nonproduct pieces are irrelevant to the lower bound. A nonzero degree-one reading at the intermediate cut or a first-tube contribution changes the argument's hypotheses. [E79 norm enclosure](../reviews/E79_FINITE_ANGULAR_REPLAY.md#quantitative-test-at-angular-order-one) · [B11 true restored flux](B11_WIDER_PHYSICAL_FACE.md)

## Other degrees and extension on the original geometry

The degree-one additions give zero in the constant period because \(\int Y=0\), and zero in each higher zonal test by orthogonality of \(Y_\ell=P_\ell(z_3)\) and integration by parts for \(dY_\ell\). On the product cuts the other mixed wedge for zonal functions vanishes, since their differential factors are parallel. The E55 shared coefficients for \(\ell\ge2\) still match the two radial readings per degree, and the E55 constant outer longitude still contributes exactly \(-4\sqrt2\pi^2 c(R)\) for trace \(c(R)d\theta\). With the other constant traces of this trial zero, matching the constant period requires \(c(R)=1/(8\sqrt2)\). A zero-start constant profile on this annulus has squared ASD cost \(4\pi^2\int c'^2/r\,dr\ge8\pi^2c(R)^2/(R^2-r_0^2)\) by weighted Cauchy–Schwarz. This cost adds to (7) for the E55 longitude on the B11-centered assembly, by degree orthogonality. The longitude's outer trace is closed and thus pairs to zero with each exact test. The higher-degree assertion is for the E55 two-center zonal readings only. [E55](E55_TWO_RIM_EXTENSION.md) · [E52](E52_OUTER_RIM_MODE.md) · [Legendre normalization](https://dlmf.nist.gov/18.3#T1)

The entire \(\mathcal A\) has clearance from the enlarged attaching charts, which satisfy \(|q|\le2+5/64<209/100\), and from every rounding. The outer rounding begins no earlier than \(4-1/128>R\) and joins the vertical face \(r=4\). Extend \(u,v\) smoothly past \(R\) to a neighborhood of the vertical face, using the same profiles on overlaps. Smooth here means smooth up to the interval endpoints in the manifold-with-boundary sense, with smooth one-sided extensions. For an explicit realization of any trace \(x\), smooth profiles may be chosen constant near \(R\). Restrict the single smooth ambient form

\[
 u(r)z_3\,d\arg q+v(r)(z_2dz_1-z_1dz_2)
\]

to the rounded boundary of \(F\times D^3\). The second term restricts to \(v\eta\) on the sphere. On both exact rounded graphs the restriction uses the same ambient variables \(q,z\), and the positive lower bound on \(r\) removes any angular singularity. The Cartesian formula covers the whole vertical ball, including \(z=0\). Its vertical curvature is \(u(4)dz_3\wedge d\theta-2v(4)dz_1\wedge dz_2\), generally nonzero even with profiles constant beyond \(R\). Cutoff or continuation choices beyond \(R\) can change that actual energy. The outer mode vanishes on neighborhoods of both marked seams, so extends by zero through both original caps of \(M\) and the first cap and second restored cradle of \(Y_{\rm rest}\). The same is true of the E55/E76 inner additions, whose planar supports have \(r_\pm<71/256\) and use the ambient solid harmonics and Cartesian one-form of E76. The original seam maps and coordinate framings are used throughout, and all corrections vanish on the reflected puncture neighborhood and exact end. Inversion \(x=y/|y|^2\) reverses the raw coordinate orientation, and the end retains the original \(u_1\) with its physical chirality and exact correction. The two opposite prism framings remain distinct cases. [CERT E06 geometry](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md) · [Exact atlas and rounding](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#3-exterior-faces-and-rounded-charts) · [B11 exact end](B11_WIDER_PHYSICAL_FACE.md)

The global energy upper bound for an optimized assembled trial remains unevaluated. It would include the cost past \(R\), the inner extensions, the other compact contributions and the corrected end. With the B11 seed and just the stated additions the trial trace on the restored cradle is zero, so its trial flux there is zero even when the four outer and inner readings are fitted jointly. The spectral comparisons leave other angular or nonzonal tests, other degree-one profiles at the intermediate cut, first-tube transmission and the true cradle trace untested. The native infimum, its ratio to the positive true flux, the signed shell moments and a common-pole certificate over the complete marked atlas remain unresolved. The exclusion concerns the restored approximation within the fixed trial supports.
