# M2F-03-E · One corner sample with overlapping compact dual trials

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance on checkout 7c644bae2097f30f5104440219840d1a2682b4d7. The lead was selected as GPT-6.2 Astra/ultra. Exact serving model and effort for this bounded E packet are unavailable. The calculation concerns the original oriented smooth Riemannian minus Miller–Schupp puncture, its marked normal pole, the original coupled potential \(A\), and the given correction \(b_0\) at weight \(-3/2\) for the compact-frame unit residue \(u_1=(dy^{12}-dy^{34})/\sqrt2\). [Sole progress register](../research-progress/REGISTER.md) · [Frozen continuation](../../continuation-notes/WHOLE_FORMALIZATION_AFTER_SMOOTH_PRIMITIVE_20261201.md) · [Transfer and physical pole identity](FIRST_CAP_INTERFACE_20261201.md)

For one point \(z_*\) in the common corner, a pair of overlapping compact trials gives a strictly negative projected centre \(m\in(-1/4000,0)\). The exact complementary Cauchy–Schwarz radius is \(>1/25\). A fully numerical outward enclosure for the original retained observable is
\[
-29{,}856{,}500{,}001<F_{319}(z_*)<29{,}856{,}500{,}000.
\]
The enclosure still admits both signs. The projected centre uses the full span of the two trials, and depends on a nonzero Gram entry from their physical overlap.

## Fixed centre and compact trials

Keep the signed transfer on the original puncture \(X=M\setminus\{p\}\) with the blow-up metric \(h\) of the compact metric \(g\). Set \(r=P_h^-dA\), \(E=\|r\|_2\), \(k=k_{z_*}\), and \(w=Tk\), where \(T(P_h^+dC)=P_h^-dC\). All Hilbert pairings use the real physical \(L^2\) inner product. Thus \(F_{319}(z_*)=-\langle w,r\rangle\) is the same retained observation of \(d(A+b_0)\) that the seam and pole identities measure. Let \(p_0\) be the patch axis, and take \(p_1\) to be the normalized projection to \(p_0^\perp\) of the first standard marked fibre vector with a nonzero projection. Fix
\[
  z_*=\left((-1/8,0),\,\frac12p_0+\frac{\sqrt3}{2}p_1\right).
\]
Then \(z_*\) lies in the intersection of the closed disk face \(\partial D_{1/8}\times\bar V\) and closed angular face \(\overline D_{1/8}\times\partial V\), with \(V=\{n:p_0\cdot n>1/2\}\). [Kernel definition](FIRST_CAP_RESIDUAL_MEASUREMENT_20261130.md#exact-volume-observables-on-the-original-cap)

Use the signed radius \(s=\tau-1\) on the first cap and its actual continuation \(s=|w_{\mathrm{tube}}|-1\) on the first exterior tube. The angle \(\theta=2\pi t\) has period \(2\pi\). Use the smooth step \(H\) of the metric construction and \(\jmath(x)=e^{-1/x}\) for \(x>0\), zero for \(x\le0\). Let \(C_{\rm cap}\) be the existing degree-one potential \((1-H(4\tau-1))\lambda_{\rm loc}\), with \(p_0\cdot n\) as the spherical factor of \(\lambda_{\rm loc}\). Set
\[
\begin{aligned}
\alpha&=10^{-15},&
C&=C_{\rm cap}+\alpha H(8(s+5/8))(1-H(8s+1))\,d\theta,\\
D_0&=H(8s+1)(1-H(16s-2))\,d\theta,&
D_1&=\jmath(s-1/8)\jmath(3/16-s)\,\delta_g dA.
\end{aligned}
\]
Extend the displayed supported parts by zero. The radial term of \(C\) is supported in \(-5/8\le s\le0\), away from the polar axis, and overlaps the support of \(C_{\rm cap}\) through the interval \(-5/8<s<-1/2\). The radial term \(D_0\) is supported in \(-1/8\le s\le3/16\). The first exterior strip \(1/8<s<3/16\) contains the nontrivial part of \(D_1\) and the descending step of \(D_0\). The smooth flat jets of the steps give global compact smooth potentials, including at the endpoints and across the actual seam. The exterior tube in this formula extends to radius \(1+3/16<5/4\) within the original marking. [Signed atlas](../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#2-cartesian-caps-and-signed-seams) · [Metric and step](../../../../papers/investigations-1/07_positive_subcritical_entry/notes/MARKED_CONNECTION_ASSEMBLY.md#one-whole-smooth-trial) · [Cap primitive](LOCALIZED_OBSERVATION_20261201.md#evaluation-on-the-original-trial-and-its-local-perturbation)

For \(j=0,1\), let \(I_j=\langle r,P_h^-dD_j\rangle\). These are exact finite integrals of explicit fields. Compact mixed Stokes and middle-form conformal invariance give
\[
I_j=\frac12\int_X\langle\delta_gdA,D_j\rangle_g\,dV_g,\qquad
I_1=\frac12\int_{1/8<s<3/16}\jmath(s-1/8)\jmath(3/16-s)|\delta_gdA|_g^2\,dV_g .
\]
In this first transition \(g=g_0\), \(A=W(s)\widetilde B\), \(W(s)=S(16s-2)\), and \(\widetilde B\) is the original chordal primitive in the tube coordinates. To see \(I_1>0\) directly, take the points \(t=0,n=e_3\) of this strip. They have \(q_{\rm plane}=0\), \(\phi=\pi/3+\epsilon(1+s)\), and \(ds=\epsilon^{-1}d\phi\) in the exterior product variables, with \(\epsilon=1/16\). In particular \(ds(\partial_\theta)=0\), and \(\widetilde B(\partial_\theta)=-\sin^2\phi/(2\sqrt2[2(1-\cos\phi)]^2)<0\) at these points. For the formal adjoint \(\delta_g\) the product rule for \(\delta_g d(W\widetilde B)\), evaluated on \(\partial_\theta\), gives
\[
  (\delta_g dA)(\partial_\theta)
   =-W''|ds|_g^2\widetilde B(\partial_\theta)+O(W')+O(W) .
\]
Indeed, the \(W''\) terms are \(-\iota_{\nabla s}(ds\wedge\widetilde B)\,W''\). The term proportional to \(ds\) vanishes on \(\partial_\theta\). All other coefficients are bounded along these points through \(s=1/8\), by smoothness of the exterior product metric, \(s\) and the chordal primitive away from the pole. For \(v=16s-2\to0^+\) the normalized step derivative \(S'(v)\) is a positive constant times \(e^{-1/(v(1-v))}\). Thus
\[
\frac{W''}{W'}=\frac{16(1-2v)}{v^2(1-v)^2}\longrightarrow+\infty,
\qquad
\frac{W}{W'}\le\frac v{16}\quad(0<v<1/2).
\]
The second inequality follows from the increase of \(S'\) on this interval. The leading term is strictly positive and dominates for \(s\) sufficiently close to \(1/8\) from above. Smoothness and positivity of the two bump factors on the strip therefore give \(I_1>0\). Set
\[
    D=D_0+\frac{1+|I_0|}{I_1}D_1,\qquad
    I=\langle r,P_h^-dD\rangle=I_0+1+|I_0|\ge1 .
\]
This normalization uses only the known \(A\) and \(g\), and applies without evaluating the unknown \(b_0\) or \(w(p)\). [Frozen field step and chordal coefficients](../../../../papers/master-2/notes/E23_COUPLED_COMPACT_20261129.md#scope-and-joining) · [Compact polarized Stokes](../../../SmoothPoincare/MasterTwo/FirstCapLocalizedObservation.lean)

## The full Gram projection

Put \(v_C=P_h^-dC\), \(v_D=P_h^-dD\), and set
\[
a=\|v_C\|_2^2,\qquad b=\langle v_C,v_D\rangle,\qquad
c=\|v_D\|_2^2,\qquad \Delta=ac-b^2.
\]
The Gram matrix is the same in positive chirality by compact polarized Stokes. For its off-diagonal entry one can use \(b=\frac12\langle dC,dD\rangle\). The only common derivative support is \(-1/8<s<0\), where the actual metric is \(ds^2+\sinh^2(1-s)d\theta^2+g_{S^2}\). There the two derivatives are opposite multiples of \(ds\wedge d\theta\), with factors \(-\alpha\,8H'(8s+1)\) and \(8H'(8s+1)\), respectively. With the full circle and sphere measure, the result is
\[
 b=-4\pi^2\alpha\int_{-1/8}^{0}
         \frac{(8H'(8s+1))^2}{\sinh(1-s)}\,ds<0 .
\]
Also \(r\) is zero on the support of \(C\), and \(k\) is disjoint from the support of \(D\). On \(U=D_{1/4}\times S^2\), the positive derivative of \(C\) equals the original self-dual degree-one control. Transfer and kernel reproduction give
\[
\big(\langle w,v_C\rangle,\langle w,v_D\rangle\big)=(q,0),
\quad q=\frac{1}{\sqrt2}\exp(-\sqrt2/8)\in(1/2,1),\qquad
\big(\langle r,v_C\rangle,\langle r,v_D\rangle\big)=(0,I).
\]
Since \(I>0\), \(c>0\). In positive chirality \(P_h^+dD=0\) on \(U\). The Gram identity and the unit scalar test \(J\) on \(U\) imply
\[
 a-\frac{b^2}{c}
 =\left\|P_h^+dC-\frac bc P_h^+dD\right\|_2^2
 \ge 2\int_{D_{1/4}}\exp(2\sqrt2 x)\,dx\,dy
        \int_{S^2}(p_0\cdot n)^2\,dA
 \ge \frac{\pi^2}{6}>1 .
\]
The last inequality uses the planar reflection \(x\mapsto-x\) and the spherical second moment \(4\pi/3\). This proves \(\Delta>0\). Let \(P\) be the orthogonal projection on \(\operatorname{span}(v_C,v_D)\) in negative chirality. Inverting its Gram matrix gives
\[
\begin{aligned}
m&=-\langle Pw,Pr\rangle=\frac{qIb}{\Delta}<0,\\
\|Pw\|_2^2&=\frac{q^2c}{\Delta},&
\|Pr\|_2^2&=\frac{I^2a}{\Delta},\\
|F_{319}(z_*)-m|&\le e,&
e&=\sqrt{C_*^2-q^2c/\Delta}\,\sqrt{E^2-I^2a/\Delta}.
\end{aligned}
\]
The compact dual potential for \(Pw\) is \(q(cC-bD)/\Delta\). The error uses its exact dual mismatch and the complementary source norm. The projection and the resulting centre and error are unchanged under an invertible change of basis in this two-dimensional span. The nonzero full-span centre would be zero for a span with the orthogonal cap/exterior splitting of the previous test. [Separated-span calculation](EXTERIOR_COMPACT_DIRECTION_20261201.md#arbitrary-mixtures-of-separated-directions)

## The certified interval at \(z_*\)

On the overlap, the \(L^2\) norm of the negative projection of \(d[(1-H(8s+1))d\theta]\) is at most \((4\pi^2\cdot64^2/8)^{1/2}<150\), using \(H'\le8\) and \(\sinh(1-s)>1\). Cauchy–Schwarz there gives \(|b|/\sqrt c<150\alpha\). Since \(I/\sqrt c\le E<1.5\cdot10^9\) and the Schur complement exceeds one,
\[
 |m|=\frac{q (I/\sqrt c)(|b|/\sqrt c)}{a-b^2/c}
 < \frac{1}{4000}.
\]
[Step bound](../../../../papers/master-2/notes/E23_COUPLED_COMPACT_20261129.md#metric-and-coordinate-constants-on-the-bands) · [Original residual bound](PROPER_PATCH_TRACE_20261130.md#an-enclosure-from-the-recorded-residual)

For \(1\le l\le4\), write \(\lambda_l=l(l+1)\) and \(d=1/8\). The Bessel series \(I_0(t)\le \exp(t^2/4)\) gives \(I_0(\sqrt{\lambda_l}r)^2\le e^{5/32}<2\) for \(0\le r\le d\). Hence \(w_l=2\pi\int_0^d r I_0(\sqrt{\lambda_l}r)^2\,dr<\pi/32\). The four degrees give \(C_*^2>192/\pi^2>19\). Since \(q^2c/\Delta<1\), this proves \(\|(1-P)w\|_2>4\).

The whole original north chordal rectangle \(J=\{3/32<\rho<1/8,\ 1/12<\phi<1/8\}\), with both angles unrestricted, is outside the tested support. The first exterior tube in these trials has \(\phi\ge\pi/3-19/256>1/8\). The original B08 negative diagonal coefficient has magnitude at least \(12/25\) on \(J\), in the original product metric \(g\). The product volume there is at least \(7\pi^2/131072\), using \(\sin\phi\ge9\phi/10\). The residual energy there is greater than \(10^{-4}\) since \((12/25)^2(63/131072)>10^{-4}\). Middle-form conformal invariance carries the integral to \(h\). Therefore \(\|(1-P)r\|_2>1/100\) and \(e>1/25\). The exact projected interval strictly contains zero even with exact physical integrations. [Original negative diagonal](../../../../papers/master-2/notes/B08_COUPLED_NATIVE_CAP_20261129.md#allowing-arbitrary-changes-inside-the-outer-trace)

For an outward numerical bound, the same angular weights give
\[
 \frac{w_l}{\pi d^2}>
 S_l=\sum_{j=0}^{8}
 \frac{\binom{2j}{j}}{(j+1)(j!)^2}
       \left(\frac{l(l+1)}{256}\right)^j.
\]
Indeed the square of the power series for \(I_0(\sqrt{\lambda_l}r)\) has coefficient \(\binom{2j}{j}/(j!)^2\) at \((\lambda_l r^2/4)^j\) by the binomial convolution. Radial integration supplies \(1/(j+1)\). Dropping terms gives the displayed lower bound for \(w_l\). With \(\pi>157/50\), termwise upward rounding to multiples of \(10^{-6}\) gives the exact finite comparison
\[
 C_*^2=\sum_{l=1}^{319}\frac{2l+1}{4\pi w_l}
 <\sum_{l=1}^{319}\frac{16(2l+1)(50/157)^2}{S_l}
 \le\frac{445142476}{10^6}<\left(\frac{211}{10}\right)^2 .
\]
The accompanying Python replay uses rational arithmetic for this sum and for \(157/50<16(1/5-1/375)-4/239<\pi\) from Machin's identity and the alternating arctangent series. The original compact and end ledgers give \(E^2<2\cdot10^{18}+1<(1415000000)^2\). A certified outward radius computed from the same trial integrals is
\[
\bar e=\sqrt{(211/10)^2-q^2c/\Delta}\,
        \sqrt{(1415000000)^2-I^2a/\Delta}.
\]
It is less than \(29{,}856{,}500{,}000\) even if one drops the two positive projection subtractions. Together with the certified centre range, this gives the displayed numerical enclosure for \(F_{319}(z_*)\). No omitted exterior integral or solution-based fit enters this test. [Exact finite replay](../numerics/first_cap_kernel_bound_20261201.py) · [Compact residual ledger](../../../../papers/master-2/notes/E23_COUPLED_COMPACT_20261129.md) · [End ledger](../../../../papers/master-2/notes/E24_COUPLED_END_20261129.md)

## Both faces and the remaining sign

There is one retained observation at the common corner, with both actual tangential coefficients equal to \(f/\sqrt2\), \(f=\langle db_0,J\rangle_h\). Degree zero vanishes. The inherited angular estimate gives the strict allowance \(|f-F_{319}|<1/256\) both on the faces and throughout the closed patch. Given sample floors \(m_d,m_a\), errors \(e_d,e_a\), and separate face covering radii \(\eta_d,\eta_a\), a common sign \(\varepsilon\) would give
\[
\varepsilon f>
\min_{i=d,a}\bigl(m_i-e_i-L_i\eta_i\bigr)-\frac1{256},\qquad
L_i=53000 E
\]
in the maximum product chart distance. These errors and radii refer to complete closed faces. The corner sample enters either face's net with the same normalization and no duplicate discarded-mode charge. The present sample alone leaves zero inside its own enclosure before interpolation. Thus it supplies no common signed face floor. Mixed-component clearance at scalar zeros, the rest of the original compact core and the marked-end overlap remain open for the same \(u_1\). [Face interpolation and common corner](FIRST_CAP_INTERFACE_20261201.md#face-interpolation-and-discarded-modes)

The compact source, overlap, projection and analytic norm bounds are written calculations on the frozen marked metric. The kernel sum has an exact arithmetic replay. No quadrature of the Gram entries or of an unknown field, and no Lean verification of these physical identifications, is claimed.
