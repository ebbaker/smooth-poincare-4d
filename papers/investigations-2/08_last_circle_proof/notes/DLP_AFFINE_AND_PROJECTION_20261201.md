# DLP-E01a · Affine trace and projection errors on the matched Gerig pair

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E calculation at `6945e9e9c890`. The handoff requests Sol 6.2/ultra. Actual serving variant and effort are unavailable. The [frozen request](../research-progress/handoffs/DLP_R01_REQUEST_20261201.md), [marked pair](TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres) and [equations (1)–(5)](../brainstorm/notes/DIRAC_EQUATIONS_FOR_THE_LIOUVILLE_PRIMITIVE_20261201.md) have SHA-256 prefixes `ff42afbf4ef3`, `e6edd1af3b87` and `270ea4780016`. The derivations concern smooth fields in positive Riemannian signature on the fixed standard puncture, with its complex orientation and outward physical boundary clock. The original invariant-action signs are imported from the matched-control calculation.

The affine trial satisfies a strict positive trace bound on **both** full spheres. On each sphere its residual has a strictly positive tangential component at an explicit core point. A radial tensor trial also has positive evaluation against the prescribed characteristic on both spheres and has a nonzero full tangential error. The exact negative-period control forces a mixed-spinor correction to spend the entire affine sign margin somewhere on that orbit if the amplitude is the prescribed height.

## Conventions and flat calibration

Write \(\omega=d\alpha\) for the physical symplectic form and \(\widehat g(Jv,w)=\omega(v,w)\). The inward velocity defined by \(\iota_U\omega=-\beta\) is \(U=J\beta^\sharp\). For a real one-form \(\eta\), take \(\eta^{0,1}=(\eta+i\eta\circ J)/2\), so \((d^c_Jh)^{0,1}=i(dh)^{0,1}\) for \(d^c_Jh=-dh\circ J\). In the prescribed positive spinor module \(\Lambda^{0,0}\oplus\Lambda^{0,2}\), use the operator in the proposal, with twist \(d-i\alpha\) and type projection. The positive chirality uses the complex orientation and the Riemannian Hodge star. The scalar-line background is Taubes's compatible spinor construction. The equations here use the specified type-projection operator. [Chiral conventions](https://doi.org/10.1098/rspa.1978.0143) · [Taubes, §1, Lemma 1](https://intlpress.com/site/pub/files/_fulltext/journals/mrl/1994/0001/0006/MRL-1994-0001-0006-a015.pdf#page=3)

For a nonvanishing scalar \(s_0=e^{-h+i\vartheta}\), set \(\beta=\alpha-d\vartheta\) and \(e=\beta-d^c_Jh\). Then
\[
 \bar\partial_{J,\alpha}s_0=-is_0e^{0,1},\qquad
 is_0e^{0,1}=\bar\partial_{J,\alpha}^*\chi-\frac1{\sqrt2}D_\alpha(s_0,\chi).
\]
These identities hold with local phase lifts and patch as real one-forms. The shell in this comparison is simply connected. In the pure equation \(e=0\) and \(dd^c_Jh=\omega\). On an actual mixed solution,
\[
 d\beta=\omega,\qquad de=\omega-dd^c_Jh,\qquad
 |e|_{\widehat g}=\frac{\sqrt2\,|\bar\partial_{J,\alpha}^*\chi|_{\widehat g}}{|s_0|},
 \qquad dh(U)=-|\nabla h|_{\widehat g}^2-e(J\nabla h).
\]
Indeed \((d^c_Jh)^\sharp=J\nabla h\) and \(dh(Je^\sharp)=-e(J\nabla h)\). The derivative of the second spinor component enters even when the component itself is small.

On the actual standard end take physical Euclidean coordinates, the standard \(J_0\), and physical radius \(r_{\rm phys}\). The actual outer germ has \(h=r_{\rm phys}^2/4\), scalar \(e^{-h}\) of unit constant phase, and \(\chi=0\). Then \(d^c h=\iota_{r_{\rm phys}\partial_{r_{\rm phys}}}\omega/2=\alpha\), \(U=-r_{\rm phys}\partial_{r_{\rm phys}}/2\), and the inward flight from \(R_0\) to \(R_1\) takes \(2\log(R_0/R_1)\). For a sphere with outward Euclidean volume, \(K=J_0 n\) and \(\alpha(K)=r_{\rm phys}/2\). This inward Liouville flight time is distinct from the characteristic elapsed time of the marked pair. On the flat end \(\mathcal B=\iota_{r_{\rm phys}\partial_{r_{\rm phys}}}\Sigma/2\) satisfies \(d_\nabla^*\mathcal B=0\), \(d_\nabla\mathcal B=\Sigma\), and its projection is the same radial primitive. These follow by differentiating the linear Euclidean radial field in a parallel self-dual frame. The real benchmark also has \(f=0\) on a flat radial shell since the radial primitive is co-closed.

## Polar formulas on both charts of each sphere

In the scaled Cartesian chart \(\xi=(x,y,u,v)\), let \(Z=x+iy\), \(W=u+iv\), \(Q=|\xi|^2\), \(E=\xi\), \(E_d=\xi-d\partial_u\), \(P=\kappa\epsilon^2\), and \(c_{\rm time}=\kappa\sqrt\epsilon\). For either frozen shift \(h_\pm\) put \(s=\sqrt{2+h_\pm}\), \(n=E_d/s\) on \(H_\pm\) and \(h=P|E_d|^2/4\) in its collar. Define \(\sigma=dx\wedge dy+du\wedge dv\) and \(\alpha_0=\iota_E\sigma/2\). With \(q=|Z|^2-|W|^2-1\), \(M=\lambda W-\bar Z\bar W\), and the *actual* \(b(Q)=\epsilon^{-1}\beta(Q/2)\), the normalized two-form and physical tensors are
\[
 \Omega=(q+b)\sigma+\Re(iM\,dZ\wedge dW)+b'\,dQ\wedge\alpha_0,
 \qquad \omega=P\Omega,\qquad \alpha=P\lambda_G.
\]
Write \(A\), \(A_*\) for the Euclidean skew maps of \(\Omega\), \(*_0\Omega\) with convention \(\langle Av,w\rangle_0=\Omega(v,w)\), and let \(S=(-A^2)^{1/2}\), \(p=\Omega^2/(2\,dV_0)>0\), \(m=\sqrt{-\tfrac12\operatorname{tr}(A^2)+2p}\). In a positive Euclidean frame of symplectic singular planes, \(\Omega=a_1 e^{12}+a_2 e^{34}\), \(a_1,a_2>0\). The star interchanges the coefficients, \(p=a_1a_2\) and \(m=a_1+a_2\). Thus
\[
 S=\frac{-A^2+pI}{m},\qquad J=\frac{A+A_*}{m},\qquad
 A_*=pJS^{-1},\qquad \widehat g=P\langle S\,\cdot,\cdot\rangle_0.
\]
The wedge calculation is particularly simple since \(dQ\wedge\alpha_0=E^\flat\wedge(J_0E)^\flat\) is a simple \((1,1)\) form and wedges to zero with the mixed form. It gives \(p=(q+b)^2+Qb'(q+b)+|M|^2\). The construction of the fixed completion and the matching term use Gerig's core and Taubes's defining first-shell equation. [Gerig, Example 1.7](https://arxiv.org/pdf/1905.10938#page=3) · [Taubes, §2, (2.2), (2.5)–(2.7)](https://doi.org/10.4310/MRL.2006.V13.N4.A6) · [Project wedge calculation](E22_FIRST_SHELL_PATH_20261129.md#the-square-throughout-the-first-shell)

For reproducible first derivatives, set \(Q_i=2\xi_i\) and take the following ordinary Cartesian derivatives before restricting to the sphere:
\[
\begin{aligned}
 \partial_i\Omega={}&(\partial_iq+b'Q_i)\sigma+\Re(i\partial_i M\,dZ\wedge dW)
        +b''Q_i dQ\wedge\alpha_0\\
        &+b'(2d\xi_i\wedge\alpha_0+\tfrac12 dQ\wedge\iota_{\partial_i}\sigma),\\
 \partial_i p&=(\Omega\wedge\partial_i\Omega)/dV_0,\qquad
 \partial_i m=\frac{\langle\Omega,\partial_i\Omega\rangle_0+\partial_i p}{m},\\
 \partial_i J&=\frac{\partial_i A+*_0\partial_i A}{m}-\frac{\partial_i m}{m}J .
\end{aligned}
\]
Here the star on a matrix denotes taking the star of its corresponding two-form. The affine trace and ambient residual \(\mathcal R=dd^c_Jh-\omega\) follow from
\[
 \beta_h=d^c_Jh=\frac P2(JE_d)^{\flat_0},\qquad
 \frac{\mathcal R_{ij}}{P}=
 \frac12\left(\langle(\partial_iJ)E_d,\partial_j\rangle_0
              -\langle(\partial_jJ)E_d,\partial_i\rangle_0\right)+\langle(J-A)\partial_i,\partial_j\rangle_0.
\]
The formulas depend on \(Z,W\) directly. On the first solid torus use \(Z=s e^{i\theta}\sqrt{1-|w'|^2}\), \(W=d+sw'\), and on the second use \(Z=sz'\), \(W=d+s e^{i\varphi}\sqrt{1-|z'|^2}\). Here \(z'=Z/s\) and \(w'=(W-d)/s\). The chart domains are \(|z'|\ge1/2\) and \(|w'|\ge1/2\). Substitute these ambient coordinates, pull back the one- and two-forms by differentiating the parametrizations, and either chart returns the same tensors on the overlap. On both charts \(Q=2+h_\pm+2d\Re W-d^2\) along the sphere. Thus the derivative contribution of the actual matching is retained through the seam as well as its full \(b''\) derivative in the ambient residual. All three quantities \(b,b',b''\) vanish on the raw plateau. [Full chart cover and physical scaling](TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres)

In scaled coordinates the normalized outward volume is \(\iota_n dV_0\) on the tangent space. The physical volume has factor \(\epsilon^{3/2}\), and the physical characteristic is \(K=c_{\rm time}A_*n\), since \(\iota_{A_*n}(\iota_n dV_0)|_{TH}=\Omega|_{TH}\). Consequently, on each entire sphere,
\[
 \boxed{\ \beta_h(K)=\frac{P c_{\rm time}s}{2}\,p\langle n,S^{-1}n\rangle_0>0.\ }
\]
For an explicit uniform lower bound, the dyadic rule gives \(d<1/256\) and the fixed coefficients give \(h_\pm<2d^2\). Thus \(3/2<Q<3\). Put \(l=q+b\). If \(|W|^2\le 1/8\), then \(l\ge 1/4\), so \(p\ge1/16\). For \(|W|^2>1/8\) and \(l\ge0\), use \(|M|^2\ge(\lambda-2)^2|W|^2\). If \(l<0\), then \(-l\le2|W|^2\) and \(Qb'\le12/\epsilon\), from the fixed cutoff bound \(\|\beta'\|_\infty<8\), where this \(\beta\) is the cutoff profile. Hence \(p\ge[(\lambda-2)^2-24/\epsilon]|W|^2>1/16\) in that case. Also \(\|S\|_{op}\le |q+b|+|M|+Qb'< 4+\epsilon^{-1}+2(\lambda+2)+12/\epsilon<3\lambda\) for the fixed parameters. In particular \(\beta_h(K)>P c_{\rm time}s/(96\lambda)\) on either complete sphere.

## A tangential residual in the open core

On either sphere take the point \(Z=0\), \(W=u=d-s\) real. Then \(s-d>1\) and \(s-d<\sqrt2\), since \(s-\sqrt2=h_\pm/(s+\sqrt2)<d\). Thus \(Q=u^2<2\), with the actual \(b,b',b''\) zero on a neighborhood. Write \(t=u-d=-s\), \(q=-1-u^2\) at the point and \(\rho=(q^2+\lambda^2u^2)^{1/2}\). The form is Euclidean self-dual on this raw neighborhood, so there \(J=A/(q^2+|M|^2)^{1/2}\). Before substituting the point, the \(x,y\) components of \(AE_d\) in the core are
\[
 (AE_d)_x=-qy+\Im(M)(u-d)+\Re(M)v,
 \qquad (AE_d)_y=qx+\Re(M)(u-d)-\Im(M)v.
\]
At the point \(M=\lambda u\), with \(\partial_x\Re M=-u\), \(\partial_y\Im M=u\), \(\partial_x\rho=-\lambda u^2/\rho\), \(\partial_y\rho=0\). The vectors \(\partial_x,\partial_y\) are tangent to \(H_\pm\) there. Differentiation gives the exact value
\[
 \boxed{\ \frac{\mathcal R(\partial_x,\partial_y)}{P}
 =\frac{q-ut}{\rho}+\frac{\lambda^2u^2}{\rho^2}\frac{ut}{2\rho}-q
 >2-\frac{9}{\lambda}>0.\ }
\]
For the bound use \(1<|u|<2\), \(1<s<2\), so \(-5<q<-2\), \(0<ut<4\) and \(\rho>\lambda\). The same fixed displacement works. This excludes an exact primitive even at the level of the tangential affine trace on either sphere. A phase change adds an exact form and cannot remove this residual.

## Mixed, tensor and real comparisons

On either affine level \(\nabla h=(s/2)S^{-1}n\) and \(K=(2c_{\rm time}p/s)J\nabla h\). For an exact primitive from a mixed solution with this amplitude, the exact signed test is
\[
 \beta(K)=\frac{2c_{\rm time}p}{s}\bigl(|\nabla h|^2+e(J\nabla h)\bigr).
\]
The original characteristic time step is \(\tau=\pi\sqrt2/c_{\rm time}\). On the negative control the continued orbit has its own positive physical period \(\mathcal T(d,0)\) and exact action \(\int_0^{\mathcal T(d,0)}\alpha(K)\,dt=P[-\pi a d^2+O(d^4)]<0\) with the marked remainder allowance. Exact gauge integrals vanish over that period. Hence \(\int_0^{\mathcal T(d,0)}e(K)\,dt<-\int_0^{\mathcal T(d,0)}\beta_h(K)\,dt\) for any such mixed solution. Somewhere on that orbit \(e(J\nabla h)<-|\nabla h|^2\). On the positive sphere the previously certified invariant-measure sign leaves the pointwise mixed error on an actual solution to be determined. [True periods and signed actions](ACTION_ORBIT_STEPS_20261130.md)

For the tensor use \(E^+=\Lambda^+_{\widehat g}\) with its induced metric connection \(\nabla\). In \((d_\nabla\mathcal B)^\pm\) the exterior index alone is projected. The source \(\Sigma\) is the evaluation tensor for \(E^+\), so \(\langle\omega,\Sigma\rangle=\omega\). The principal symbol of \((d_\nabla^*,\sqrt2(d_\nabla)^+)\) has squared norm \(|\xi|^2\) on a unit input, because each \(\xi\wedge\mathcal B^a\) is simple in an orthonormal coefficient frame and its two chiral projections have equal squared norm. For an arbitrary trial let \(F=(d_\nabla\mathcal B)^+-\Sigma\). The full projection error is
\[
 d\beta_{\mathcal B}-\omega
 =\langle\nabla\omega\wedge\mathcal B\rangle
   +\langle\omega,(d_\nabla\mathcal B)^-\rangle
   +\langle\omega,F\rangle,
 \qquad \beta_{\mathcal B}=\langle\omega,\mathcal B\rangle .
\]
The first term evaluates on \((v,w)\) as \(\langle\nabla_v\omega,\mathcal B(w)\rangle-\langle\nabla_w\omega,\mathcal B(v)\rangle\). Compatibility makes \(\omega\) self-dual for \(\widehat g\) and gives \(|\omega|_{\widehat g}=\sqrt2\). The first term can still be nonzero because the direction can vary. For a solution \(F=0\), exactness requires cancellation of the first two terms. The divergence equation is an additional part of the solution condition.

A local radial tensor trial \(\mathcal B_d=\iota_{E_d}\Sigma/2\) tests the combined formula directly. The field used in this algebraic trial can be cut off to the actual radial field near the outer germ. Near the chosen sphere, \(\nabla\Sigma=0\) for the total induced connection, so
\[
 d_\nabla\mathcal B_d(v,w)=\tfrac12\left[\Sigma(\widehat\nabla_v E_d,w)-\Sigma(\widehat\nabla_w E_d,v)\right].
\]
If \(C(v,w)=\tfrac12[\Sigma(\widehat\nabla_v E_d-v,w)-\Sigma(\widehat\nabla_w E_d-w,v)]\), its source defect is \(F=C^+\), and its exterior negative part is \(C^-\). Its projection is \(\beta_{\mathcal B_d}=\iota_{E_d}\omega/2\). The full residual, including the source defect, is \(\tfrac12\mathcal L_{E_d}\omega-\omega\). In scaled Cartesian components this is \((P/2)\,E_d(\Omega_{ij})\). At the same core point the \(xy\) tangential component is \(-Put<0\). Yet \(\beta_{\mathcal B_d}(K)=P c_{\rm time}s p/2>0\) on both full spheres, by \(\langle A n,A_* n\rangle_0=p\). Positivity against the prescribed field here measures \(\beta_{\mathcal B_d}\wedge\omega|_H\). A contact test for the trial uses \(\beta_{\mathcal B_d}\wedge d_H\beta_{\mathcal B_d}\). A nearby-boundary conclusion also requires the measured two-sided collar bound. [Manuscript, Proposition D.1](../manuscript/last_circle_and_smooth_recognition.tex)

For the real benchmark, \(d^*df=-d^*\alpha\) with zero Dirichlet potential on both shell boundaries gives the raw tangential trace there. The normal derivative of \(f\) and its radial matching remain separate from that tangential identity. On the positive member a genuine negative open step of the original primitive implies a negative pointwise value somewhere along the step. On the negative member its own-period witness likewise forces a negative value. Thus the raw inner trace of this Dirichlet benchmark is insufficient for a strictly positive boundary certificate on either sphere. Independently making the boundary trace Coulomb in a specified boundary metric changes it by a tangential exact form. Its pointwise trace may differ, and its closed-orbit integral is the same. [Marked open steps and whole-period sign](ACTION_ORBIT_STEPS_20261130.md)

These calculations exclude the affine height and the radial tensor trial as exact constructions on the specified pair. Existence of a mixed, tensor or real shell solution with the frozen outer germ and the required positive trace remains an extension and estimation problem. The bracket packet tests the larger local class of pure heights separately.
