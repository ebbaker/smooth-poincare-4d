# DLP-E02 · Independent replay of the primitive controls

1 December 2026, for Edward B. Baker III with OpenAI Codex assistance. Frozen request `ff42afbf4ef3`, base `6945e9e9c890`. The requested helper configuration was GPT-6.2 Sol/ultra. Actual serving variant and effort are unavailable. The marked Gerig input, orbit action bounds and B46 input have SHA-256 prefixes `e6edd1af3b87`, `181d1ba2a4a9` and `21bc152010f4`. I computed the affine and jet results from those inputs and checked E01b's nominated numerical certificate after the independent calculation. [Request](../research-progress/handoffs/DLP_R01_REQUEST_20261201.md) · [Dirac conventions](../brainstorm/notes/DIRAC_EQUATIONS_FOR_THE_LIOUVILLE_PRIMITIVE_20261201.md)

The affine height has strictly positive evaluation on the outward characteristic everywhere on **both** tested boundaries. Its exterior derivative differs from the fixed two-form at an explicit raw-core point on each. The Nijenhuis-image distribution has growth \((2,3,4)\) on a dense open subset of the raw core, so a pure scalar solution on a collar of either boundary is impossible for the prescribed polar \(J\). The mixed and tensor identities specify the extra estimates a solution would have to meet. The negative true-period orbit and both B46 witnesses exclude a strictly outward-positive exact trace on their respective fixed boundaries.

## Orientation, polar prescription and an exact affine defect

Write \(\omega_p=P\omega_G\) for the physical pullback and \(c=\kappa\sqrt\epsilon\). Denote the Euclidean representative of \(\omega_G\) by \(A\), with \(\langle Av,w\rangle=\omega_G(v,w)\), put \(S=(-A^2)^{1/2}\) and \(J=AS^{-1}\), and write \(\widehat g=P\langle S\cdot,\cdot\rangle\). The two-form is positive symplectic in the complex orientation along both spheres. The outward \(X\) for the scaled Euclidean volume is \((*_4\omega_G)^{\sharp}n\), where the notation means the representative of the starred two-form applied to the outward Euclidean unit normal \(n\). The physical volume pulls back with factor \(\epsilon^{3/2}\), hence \(K=cX\). The positive four-dimensional normal form \(A=\lambda_1J_0\oplus\lambda_2J_0\), \(\lambda_i>0\), gives
\[
(*_4\omega_G)^{\sharp}=\operatorname{pf}(A)J S^{-1},\qquad
\operatorname{pf}(A)=\lambda_1\lambda_2>0 .
\]
Here \(\operatorname{pf}(A)\) is the coefficient of \(\omega_G^2/2\) in the oriented Euclidean volume. The identity holds across the first matching shell. In particular it uses the whole \(d(b\alpha_0)=b\sigma+b'\,dQ\wedge\alpha_0\). [Gerig, Example 1.7](https://arxiv.org/pdf/1905.10938#page=3) · [Taubes, (2.2) and (2.5)–(2.7)](https://archive.intlpress.com/site/pub/files/_fulltext/journals/mrl/2006/0013/0004/MRL-2006-0013-0004-a006.pdf#page=3) · [Marked pair](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres)

Let \(a_d=(0,0,d,0)\), \(s_0=\sqrt{2+h_\pm}\), \(Y=x-a_d\) in real coordinates \(x=(x_1,x_2,u,v)\), and \(h_{\rm aff}=P|Y|^2/4\). Globally on the boundary \(Y=s_0 n\), so
\[
\beta_h=-dh_{\rm aff}\circ J=\frac P2(JY)^\flat,\qquad
\beta_h(K)=\frac{Pc s_0}{2}\operatorname{pf}(A)\langle n,S^{-1}n\rangle>0 .
\]
The formula includes the poles of both angular charts, because it is expressed in ambient Euclidean tensors. The actual tensor and its first derivative can be computed without a choice of eigenvectors. With \(p=\operatorname{pf}(A)>0\) and \(\ell=-\frac12\operatorname{tr}(A^2)\), one has \(S=(pI-A^2)/\sqrt{\ell+2p}\). Differentiation of \(J=AS^{-1}\) uses \(\partial J=(\partial A)S^{-1}-J(\partial S)S^{-1}\). Thus evaluation of \(d\beta_h\) in the matching band differentiates \(b\), \(b'\) and the other factors of \(b'dQ\wedge\alpha_0\), including the \(b''\) contribution. [Original cutoff](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres)

An exact derivative test uses \(Z=0, W=u=d-s_0\) on each sphere. The frozen \(d<1/256\) and \(0\le h_\pm<2d^2\) imply \(-2<u<-1\), \(u-d=-s_0>-2\), and \(Q=(s_0-d)^2<2\). The matching and its derivatives vanish on a neighbourhood of this point. In the raw core let
\[
t=|Z|^2-|W|^2-1,\quad M=\lambda W-\overline{Z}\,\overline W,\quad
L=\sqrt{t^2+|M|^2},\qquad J=A/L .
\]
At the point \(t=-1-u^2\), \(M=\lambda u\), \(\partial_{x_1}\Re M=-u\), \(\partial_{x_2}\Im M=u\), and \(\partial_{x_1}L=-\lambda u^2/L\). For example, \(A_{21}=t\), \(A_{2u}=\Re M\) and \(A_{1u}=\Im M\), with matrix rows indexed by output coordinates. Differentiating \((JY)^\flat/2\) gives
\[
\frac{(d\beta_h-\omega_p)_{12}}P
=1+u^2-\frac{1+u^2+u(u-d)}L
 +\frac{(u-d)\lambda^2u^3}{2L^3}
>2-9/\lambda>0 .
\]
The first two coordinate directions are tangent there, so it is also a tangential defect. The positive evaluation on \(H_-\) cannot be accepted as a primitive test.

## Exact Nijenhuis jet and its domain

In the raw core use the Euclidean self-dual basis
\(\sigma=dx_1\wedge dx_2+du\wedge dv\), \(dx_1\wedge du-dx_2\wedge dv\), \(dx_1\wedge dv+dx_2\wedge du\). The coefficients are \(t,f=-\Im M,g=-\Re M\). Thus \(-A^2=qI\), \(q=t^2+f^2+g^2\). With \(N_J(U,V)=[JU,JV]-J[JU,V]-J[U,JV]-[U,V]\), its coordinate columns are polynomial after multiplying by \(q^2\). Define \(C_{k,ij}=q\partial_k A_{ij}-A_{ij}\partial_kq/2\). The output component \(l\) of \(q^2N_J(e_i,e_j)\) is
\[
\sum_k \left(A_{ki}C_{k,lj}-A_{kj}C_{k,li}
       +A_{lk}(C_{j,ki}-C_{i,kj})\right).
\]
This follows by substituting \(J=A/\sqrt q\) in the coordinate bracket and requires no finite differencing. Use \(U=q^2N_J(e_1,e_2)\), \(V=q^2N_J(e_1,e_u)\). A Taylor calculation at \((1/2,1/3,1/4,1/5)\) reduces the polynomial jets modulo \(1009\). Point denominators and denominator 2 are units, \(\lambda=2^{80}\equiv355\), and \(q\equiv82\). The point has \(Q<2\) and is off the zero circle. The columns \((U,V,[U,V],[U,[U,V]])\) are
\[
\begin{pmatrix}
353&913&328&562\\
6&693&1008&906\\
370&270&269&323\\
827&100&557&499
\end{pmatrix}\pmod{1009}.
\]
The successive top-left minors have residues \(18,780,973\). Degree-three truncation of the input polynomials suffices, since forming \(N_J\)'s numerator takes one derivative and the last bracket two further derivatives. [Independent checker](../numerics/dlp_controls_replay.py)

For the milestone comparison, I also evaluated the same formula at E01b's nominated \((0,0,1,0)\) modulo \(101\). There \(\lambda\equiv84\), \(q\equiv91\), and my four columns are \((0,65,0,34)\), \((62,0,32,0)\), \((0,39,0,98)\), \((18,0,25,0)\). E01b's sections use \(2q^2N_J\), so the column multipliers are \(2,2,4,8\), respectively. This reproduces \((0,29,0,68)\), \((23,0,64,0)\), \((0,55,0,89)\), \((43,0,99,0)\), and determinant \(75\), modulo \(101\).

In complex dimension two, \(N_J\) on \(\Lambda^2T^{0,1}\) has complex rank at most one and is type \((1,0)\), with conjugate statement on \(\Lambda^2T^{1,0}\) and zero mixed component. Its real image therefore has rank at most two. Where the four-column determinant is nonzero, \(U,V\) span this rank-two image locally, and its first derived distribution is their span plus \([U,V]\). The determinant proves growth \((2,3,4)\). It is a nonzero real-analytic function on the connected ball \(Q<2\) with the zero circle removed. On that domain the form is nonzero: \(M=0\) implies \(W=0\) since \(\lambda>|Z|\), and \(t=0\) then requires \(|Z|=1\). The determinant's nonvanishing set is open and dense there. Each actual collar contains an open raw-core subset near the point \(Z=0,W=d-s_0\). The propagation argument uses only that raw domain.

A nowhere-zero pure scalar spinor gives locally \(s=e^{-h+i\theta}\), \(\alpha-d\theta=-dh\circ J\). Commuting two twisted \((0,1)\) derivatives has zero curvature contribution on those inputs because \(\omega_p\) is \((1,1)\). It forces \(\nabla^{\alpha}_{[V_1,V_2]^{1,0}}s=0\). Since \(\nabla^\alpha s/s=-2\partial_J h\) for a pure solution, the real differential \(dh\) annihilates the real Nijenhuis image. Its annihilation persists under brackets of smooth sections. Consequently \(dh=0\) on a full-growth patch, in contradiction to \(dd_J^ch=\omega_p\) there. This test only needs local phases. It excludes a nowhere-zero pure scalar solution on either full collar with this \(J\). The flat-standard end itself has the scalar solution specified below.

## Flat calibration and the remaining equations

On the actual flat end use physical Euclidean coordinates \(z\), \(\omega=d\alpha=\sigma\), \(\alpha=\tfrac12\iota_{r\partial_r}\sigma\), \(h=r^2/4\), \(s=e^{-h}\) and \(\chi=0\). This gives \(\alpha=d^c_{J_0}h\), \(D_\alpha(s,0)=0\), \(U=-r\partial_r/2\), and physical inward Liouville transit time \(2\log(R_0/R_1)\). That elapsed time is for the Liouville flight. For outward boundary action the flat sphere of physical radius \(R_1\) has \(K=J_0n\) and \(\alpha(K)=R_1/2\). [Canonical scalar-line convention](https://www.intlpress.com/site/pub/files/_fulltext/journals/mrl/1994/0001/0006/MRL-1994-0001-0006-a015.pdf#page=2) · [Chiral convention](https://doi.org/10.1098/rspa.1978.0143)

On the fixed nonflat shell, if \(s\ne0\) in a smooth mixed solution, write \(s=|s|e^{i\theta}\), \(h=-\log|s|\), \(e=\beta-d_J^ch\) with \(\beta=\alpha-d\theta\). The phase lifts on the shell in this comparison by attaching its two balls along simply connected spheres. The mixed equation reads \(\bar\partial_{J,\alpha}s/s=-ie^{0,1}\), so
\[
i s e^{0,1}=\bar\partial_{J,\alpha}^*\chi,\qquad
|e|_{\widehat g}=\frac{\sqrt2|\bar\partial_{J,\alpha}^*\chi|_{\widehat g}}{|s|},\qquad
dh(U)=-|\nabla h|_{\widehat g}^2-e(J\nabla h) .
\]
Here \(U=J\beta^\sharp\), and \(d\beta=\omega_p\) exactly. For a boundary which is a regular level of \(h\) with outward gradient, \(K\) is a positive multiple of \(J\nabla h\), hence positive trace is the strict positive sign of \(|\nabla h|^2+e(J\nabla h)\). General boundary geometry requires checking \(\beta(K)\) directly. For the affine trial on the frozen boundaries the multiple would be \(2c\operatorname{pf}(A)/s_0\). The norm inequality \(|e|<|\nabla h|\) suffices on a regular level, while a shell also requires interior descent and physical transversality at both prescribed boundaries. The flat open-collar germ and the free inner trace leave the existence and nonvanishing questions for this linear system open.

For \(E=\Lambda^+_{\widehat g}\), the symbol of \((d_\nabla^*,\sqrt2(d_\nabla)^+)\) has squared norm \(|\xi|^2|\mathcal B|^2\). Indeed \(|(\xi\wedge\mathcal B)^+|^2=|\xi\wedge\mathcal B|^2/2\) before summing the bundle index. The physical projection \(\beta_{\mathcal B}=\langle\omega_p,\mathcal B\rangle\) obeys the exact identity
\[
d\beta_{\mathcal B}-\omega_p=
\langle\nabla\omega_p\wedge\mathcal B\rangle
+\langle\omega_p,(d_\nabla\mathcal B)^-\rangle
+\langle\omega_p,(d_\nabla\mathcal B)^+-\Sigma\rangle .
\]
The last term vanishes for a solution of the positive projection equation. A tensor trial also has a codifferential residual against the full prescribed system. The first two terms must be tested together for any solution. The flat radial tensor is \(\mathcal B=\tfrac12\iota_{r\partial_r}\Sigma\) for the parallel flat frame. It has \(d^*\mathcal B=0\), \(d\mathcal B=\Sigma\) and projects to the same radial primitive. On a known enclosing ball, a different mechanism would need a positively oriented contact trace relative to its own differential and the measured two-sided collar budget of the graph realization proposition. A positive evaluation on the target's \(K\) alone supplies neither its exact derivative nor that budget. [Tensor equation](../brainstorm/notes/DIRAC_EQUATIONS_FOR_THE_LIOUVILLE_PRIMITIVE_20261201.md#an-equation-directly-on-a-quaternionic-valued-one-form) · [Appendix D, Prop. D.1](../manuscript/last_circle_and_smooth_recognition.tex)

For example, the local curved radial tensor \(\mathcal B=\tfrac12\iota_Y\Sigma\) is a trial with \(\beta_{\mathcal B}=\tfrac12\iota_Y\omega_p\). Its evaluation on the target characteristic is \((Pcs_0/2)\operatorname{pf}(A)\) on each whole sphere, whereas \(d\beta_{\mathcal B}-\omega_p=(P/2)(Y\cdot\partial)\omega_G\) in the affine Cartesian chart. Its \(12\) component at \(Z=0,W=d-s_0\) is \(-P u(u-d)\ne0\). At this raw-core point \(\widehat g=PLg_{
m Eucl}\), and \(\nabla Y=(1+YL/(2L))I+T\) where \(T=(Y\otimes dL-\nabla_{
m Eucl}L\otimes Y^\flat)/(2L)\) is skew. Parallelness of the identification \(\Sigma\) gives \(d_\nabla\mathcal B(v,w)=\frac12[\Sigma(\nabla_vY,w)+\Sigma(v,\nabla_wY)]\). The skew term preserves the exterior chirality, giving \((d_\nabla\mathcal B)^-=0\) at this point. Its positive source defect has a nonzero scalar part \(YL/(2L)\) as an endomorphism on \(E\), since \(YL=(u-d)u(2+2u^2+\lambda^2)/L>0\). The term \(\langle\nabla\omega_p\wedge\mathcal B\rangle\) and the positive source defect must both be retained to obtain the explicit total derivative defect. The codifferential is \(-\frac12\sum_i\Sigma(\nabla_{e_i}Y,e_i)\) in a \(\widehat g\)-orthonormal frame. This local calculation checks the source and derivative tests without a tensor extension claim.

For the real benchmark, \((d+d^*)\beta=\omega_p\) with \(\beta=\alpha+df\) gives the scalar Dirichlet problem \(d^*df=-d^*\alpha\), \(f=0\) on both boundaries. On the compact connected shell these boundary values fix the harmonic kernel. The inner tangential trace is \(\alpha|_{TH}\), since \(d_Hf=0\). The normal derivative and the outer radial germ are separate tests. Solving the boundary equation \(d_H^*d_Hf_H=-d_H^*\alpha_H\) with zero mean instead selects a tangential Coulomb representative for the specified boundary metric. That gauge still has the same integrals on closed characteristics. For the mixed and tensor equations, prescribing an open flat outer germ and free inner trace defines an extension problem. Any difference lies in the homogeneous zero-germ problem, and the specified orthogonality convention applies if a minimum-norm solution exists.

## Matched Gerig clocks and action

In the forward chart \(Z=r e^{i\vartheta}\), \(W=u+iv\), the outward Euclidean volume is \(s_0d\vartheta\,du\,dv\). On the translated sphere \(Q=2+h_\pm+2d\,u-d^2\). In differential form notation the pullback of \(db\wedge\alpha_0\) is \(d\,b'(r^2du\wedge d\vartheta+u\,du\wedge dv)\), with \(d\) outside the parentheses denoting the displacement. Its \(X^\vartheta\) and \(X^v\) contributions are respectively \(d\,u b'/s_0\) and \(-d\,r^2b'/s_0\). For the continued graph the positive speed at the center is \(X^\vartheta=1/R\) with \(R=\sqrt2\). The linearized transverse angular equation is
\[
W'=3iW-ik e^{-i\vartheta}\overline W-id,qquad k=R\lambda .
\]
The rotating frame \(W=e^{-i\vartheta/2}Y\) gives multipliers \(-e^{\pm2\pi\sqrt{k^2-49/4}}\). The first-order graph is \(W=dV+O_{C^1}(d^3)\), \(V=c_0+q_0 e^{-i\vartheta}\), where \(c_0=-4/(k^2-12)\), \(q_0=-k/(k^2-12)\). It solves \(3c_0-kq_0=1\), \(4q_0-kc_0=0\). Smooth matching and parity give the stated odd remainder along each \(h_\pm=H d^2\). Inserting \(W=dV\) and \(Z=e^{i\vartheta}\sqrt{2+h_\pm-|dV-d|^2}\) in the original primitive and retaining its evaluation on the full angular tangent gives
\[
j_*(\vartheta)=d^2[(H-a)/2-B\cos\vartheta]+O(d^4),\qquad
a=1-c_0,\quad B=\frac{k(k^2-10)}{3(k^2-12)^2}.
\]
For the mean the pure part is \(H/2-1/2+c_0-c_0^2-q_0^2\), and the mixed part \(k c_0 q_0-(c_0^2+2q_0^2)/2\). The coefficient of \(\cos\vartheta\) is \(q_0-7c_0q_0/2+k(c_0^2+2q_0^2)/3=-B\). The cutoff terms are retained in the actual equations and have zero jets at the centered seam. [Orbit, angular equation and bounds](../notes/E30_TRANSLATED_CRITICAL_RETURN_20261129.md) · [Half-step action bounds](../notes/ACTION_ORBIT_STEPS_20261130.md)

The physical period of each orbit is \(\mathcal T=c^{-1}\int_0^{2\pi}(X^\vartheta)^{-1}\,d\vartheta\). Its normalized action \(\int_0^{2\pi}j_*\,d\vartheta\) multiplies by \(P\) to give physical action. On \(H_-\) the upper bound from the common dyadic rule is \(-\pi P(a-\delta/8)d^2<0\), where \(\delta=1/(100k)\). Its time probability has mean this orbit action divided by its own \(\mathcal T>0\). The observation time \(\tau=\pi R/c\) used for the two spheres is the centered half-period. For actual raw steps the endpoint displacement is \(\pi+O(d^2)\), yielding coefficients \(\pi(H-a)/2+2B\sin\vartheta\) in units \(Pd^2\). The positive boundary's frozen trial-tube correction has corrected action at least \(\pi P\delta d^2/4>P\delta d^2/2\) over \(\tau\) everywhere. Dividing into potential slabs of width \(P\delta d^2/8\) gives a corrected lower cycle weight \(3P\delta d^2/8\) per step, and mean at least \(3P\delta d^2/(8\tau)\) over the full set of invariant probabilities. [Frozen tube and slab bounds](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#signed-graph-genuine-adverse-passages-and-the-negative-control)

The two consecutive raw losses on \(H_+\) have an independent endpoint check. Let \(F=\Phi_\tau\), move along a transverse stable ray as in the marked input, and let \(E_j\) be its primitive integral after \(F^j\) in normalized action units. Cartan's formula gives the change in the \(j\)-th action as \(P(E_{j+1}-E_j)\), with the second launch at the first step's actual endpoint. Put \(s_*=1/(2k)\), \(\gamma=\sqrt{k^2-49/4}\) and \(\rho=e^{-\pi\gamma}\). Expanding \(E_j=d^2 e_j+O(d^4)\) along the scaled straight ray propagated by the stable first variation gives \(e_j=C_j s_*\rho^j-\gamma s_*^2\rho^{2j}/6\). At initial angle \(1/32\), the transport of the stable eigenvector has \(C_0>11/50\), \(|C_j|<1/2\) and \(\rho<1/1000\). Hence \(ke_0>11/100-1/24\), \(k|e_j|<1/3900\) for \(j=1,2\). In units \(Pd^2/k\), the coefficients
\(\pi/200+2k B\sin(1/32)+k(e_1-e_0)\) and \(\pi/200-2k B\sin(1/32)+k(e_2-e_1)\) are below \(-3/100\) and \(-9/2000\) respectively, using \(1/3<kB<17/50\) and \(1/32-(1/32)^3/6\le\sin(1/32)\le1/32\). The frozen error bound \(1/2000\) in these units leaves both strictly negative. Exact gauges can change these open-step actions and integrate to zero on invariant probabilities. [Two-step construction and fixed remainder](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#two-successive-losses-on-the-positive-sphere)

## B46 physical clocks and negative witnesses

Here \(P=\int_Z\alpha\) denotes the B46 core period. Retain the B46 ball, marked original section and passage labels. In the tube graph \(f=F(b,\phi,h)\), the primitive is \((F-P/\ell)db-h\,d\phi\). The characteristic with unit \(b\)-speed is \(\partial_b+F_h\partial_\phi-F_\phi\partial_h\). In the local Euclidean model, normal gradients of \(f,h\) are orthogonal with squared lengths \(D_N,\rho^2D_N\), where \(D_N=\rho^2+4z_{\rm ax}^2\). The induced metric is the diagonal \((1,\rho^2,1/(\rho^2D_N))\) plus \(dF\otimes dF/D_N\), so the actual roof integrates
\[
J_F db = \frac{\sqrt{D_N+F_b^2+F_\phi^2/\rho^2+\rho^2D_NF_h^2}}{D_N}\,db
\]
along both true visits and their prefix and suffix. The matched-region maximum \(T_{\max}<\infty\) follows from the fixed compact charts, positive \(\rho,D_N\) bounds and uniform \(C^1\) graph control. [B46 marked two-passage construction](../notes/INTERFACE_EXCHANGE_20261130.md) · [Physical passage calculation](../notes/ROUNDED_JOINT_PASSAGE_20261130.md#passage-dwell-and-raw-action-on-a-slab)

The exact area-preserving return is \(S\Phi^1B\) with raw action \(p+I\circ B+q\circ\Phi^1\circ B\), \(I=\int_0^1(H_d-h\partial_hH_d)\circ\Phi^\theta\,d\theta\). On the widened invariant annulus \([l,v]\), the two added passage regions have area \(2\pi d\) each. Integrating the interaction vertically across the moving lower boundary \(g_\theta\) gives \(2\int H_d-\int vH_d(\phi,v)+\int g_\theta H_d(\phi,g_\theta)\). The cosine has zero net contribution, the pedestal contributes \(2\pi(v-l)c_d\), and the lower matching term contributes \(-\int gM\) because \(\int M=0\) and \(\int (j-g)M=-\int M'M=0\). Thus the normalized action numerator converges to the fixed strict B45 value below \(-943P/960\) and retains that bound at the prescribed small edit. The invariant crossing layer \([l,k]\) has positive raw action on every pair. Subtracting its positive numerator leaves a negative numerator on the invariant complement \([k,v]\). Suspending the latter's section area over its own positive physical roof yields an invariant probability. For a flow test function the integral of its derivative telescopes between section endpoints and vanishes by invariance of their area. The complementary mean is at most \(-943P/(960T_{\max})\), because the complementary area is bounded by the full annulus area. [B45 sign and interface](../notes/SCALAR_INTERFACE_20261130.md) · [B46 area and roof bounds](../notes/INTERFACE_EXCHANGE_20261130.md#primitive-moving-boundary-terms-and-physical-time)

The original disk \(D_r\) uses the separate marked launch with cancelling kicks and residual increment \(0<\xi\le5/8\), met by the late tail derivative \(S'_{\rm late}(h_D)=-\xi\). Its first lift is \((-2\ell,-2\pi n)\); it misses the B46 fresh edit because its original return stays in the \(L\) guard. Evaluating the actual tail at the reached height gives \(A_{\rm in}+S_{\rm late}(h_D)-h_DS'_{\rm late}(h_D)\). The upper action bound is \((-495/512+1/8+1/512+5/(24\pi n))P<-3P/4\) for the prescribed positive integer \(n\). Dividing the actual closed-orbit action by its own positive roof gives the second negative invariant probability. Both B46 signs and the Gerig negative orbit persist under every exact boundary gauge since the boundaries are three-spheres. [Original disk construction](../notes/SECTION_DISK_AND_FINITE_RETURN_20261130.md) · [Guarded action](../notes/TWO_GUARD_SUPPORT_20261130.md) · [B46 retained launch](../notes/INTERFACE_EXCHANGE_20261130.md#other-marked-trajectories)
