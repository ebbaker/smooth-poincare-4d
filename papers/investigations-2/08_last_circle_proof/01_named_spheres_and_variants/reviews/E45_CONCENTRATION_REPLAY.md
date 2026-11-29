# NSV-E45 · Concentration of mixed holomorphic responses

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Independent non-author reconstruction of R26. The requested setting is gpt-6.2-sol/ultra and the actual serving variant and effort are unavailable. Checkout 7d7a0b949290 with the working inputs linked below. Use the original smooth outward-oriented minus specimen, its pole residue \(u_1\), the original metric and attaching framing, and the single E11/E17 restored solution \(\Omega=dA_Y\). The physical region \(W=W_{3/16}\) is the outer restored cradle with period-one longitude. [Frozen E45 packet](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) · [R26](../research-progress/REGISTER.md#nsv-r26--can-the-passing-mixed-ray-approximate-the-original-restored-field)

Put \(F=\|\Omega\|_{L^2(W)}^2\), \(\delta=2^{-47\cdot5^{80}}\), and \(d=\delta/10^7\). For every real \(k\ge d^{-2}\), the squared overlap of \(\Omega/\sqrt F\) with the real two-dimensional mixed holomorphic response space on \(W\) is strictly below \(1/100\). Equivalently, its squared distance to that space exceeds \(99/100\). Thus every compatible restored trial whose projected field on \(W\) belongs to that space has squared residual greater than \((99/100)F\). The bound applies uniformly in the overall phase and amplitude. This finite threshold is far above the \(k=2^{20}\) center of R25. [E34 same-field flux floor](../notes/E34_SHORTER_PROPAGATION.md) · [E11/E17 common field](../notes/E17_NESTED_CRADLE_MARKS.md)

## Product clearance and a pointwise ceiling for the true field

Write \(a=19/256\), \(\phi_2=2\pi/3\), and \(y=(q-c_2(t),\phi-\phi_2)\), so that \(|y|\le a\) on \(W\). All product balls of radius \(1/4\) centered on \(W\) lie in the physical product region of \(Y\setminus p\). At their points the planar displacement from the corresponding centerline point \(c_2(t)\) is at most \(a+1/4\). That centerline point lies on a unit circle centered at \((\pm1,0)\), and it is at least one unit from either hole center. Thus distance to the hole boundaries is at least \(3/4-a-1/4>1/128\). Also \(|q|\le2+a+1/4\), well away from the outer boundary and its rounding. Colatitude is at least \(2\pi/3-a-1/4\), greater than both \(\pi/3+9/128\) and \(7/10\). This clears the whole first changed band and the support of the B11 trial. The second attaching region has the restored product metric. The positive-chiral error estimate for the exact same \(\Omega\) then gives \(\int_{B_{1/4}(z)}|\Omega|^2<22\) for each \(z\in W\). [E07 physical atlas](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md) · [E27 replay of B11](E27_WIDER_FACE_REPLAY.md#restored-and-native-trace-consequences)

Set \(h=|\Omega|^2\). The smooth closed self-dual \(\Omega\) is Hodge harmonic. In the product \(\mathbb R^2\times S^2\) with unit round sphere, the Weitzenböck curvature term on two-forms is zero on each area-form summand and the identity on the mixed summand. The area forms are parallel and the mixed curvature endomorphism is the sum of the two factor Ricci endomorphisms, with no cross curvature. Thus \(\tfrac12\Delta_{\rm div}h=|\nabla\Omega|^2+\langle\mathcal R\Omega,\Omega\rangle\ge0\). For a product ball centered at \(z\), define \(S(r)=\int_{\partial B_r(z)}h\). The product Hessian of \(r^2/2\) has three unit eigenvalues and one eigenvalue \(v\cot v\ge1-r^2\), with \(v\) the spherical distance from the center. Consequently the scalar mean curvature of \(\partial B_r\) lies in \([3/r-r,3/r]\) for \(r\le1/4\). Since \(\int_{\partial B_r}\partial_rh=\int_{B_r}\Delta_{\rm div}h\ge0\) and \(h\ge0\), one has \(S'(r)\ge(3/r-r)S(r)\). Taking the limit at zero shows \(S(r)\ge 2\pi^2 r^3 e^{-r^2/2}h(z)\). Integration to \(1/4\) gives
\[
 22>\int_{B_{1/4}(z)}h\ge(\pi^2/512)e^{-1/32}h(z),
 \qquad h(z)<1250 .
\]
For the last comparison use \(\pi>31/10\) and \(e^{1/32}<32/31\). [E19 product Hessian](../notes/E19_FLUX_LOWER.md#three-radii-on-the-product-metric)

## A thin slab and a cell near the maximum

The product volume density in \((t,y)\) is \(b=2\pi\sin(\phi_2+y_3)\). It obeys \(3\pi/2<b\le2\pi\) since \(\sin(\phi_2+y_3)\ge\sqrt3/2-a>3/4\). Write \(M=2+a\) for the maximum of \(X\) on \(W\). The slab \(S_d=\{X>M-d\}\) lies in \(\{y_1>a-d\}\) since \(c_2^X(t)\le2\). Its volume is at most \(2\pi^2a^2d<d<30d\), using the cross-sectional area bound \(\pi a^2\) at fixed \(y_1,t\). The corresponding crude upper bound for the whole cradle is \(\operatorname{Vol}(W)\le 2\pi(4\pi a^3/3)<1/50\).

The second slot is the positive \(y\) letter and at \(t_0=3/14\) its midpoint is \(c_2(t_0)=(2,0)\). The actual step has \(H'\le2\), giving speed \(|c_2'|\le28\pi<88\). Consider the cell
\[
 |t-t_0|<d/1600,\qquad
 |y-(a-d/4,0,0)|<d/8 .
\]
It lies in \(W\) since \(0<d<10^{-7}\) and \(a-d/4+d/8<a\). In the cell \(c_2^X(t)>2-d/8\) by the speed bound, and \(y_1>a-3d/8\). Hence \(X>M-d/2\). Its volume is greater than
\[
 (3\pi/2)(2d/1600)(4\pi/3)(d/8)^3
 =(\pi^2/204800)d^4>10^{-5}d^4.
\]
[Original ordered loops](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#1-fixed-boundary-and-angular-indices) · [Flat-step speed](E42_DUAL_MOMENT_REPLAY.md#pointwise-and-integrated-bounds)

## Mixed curvatures in the original product metric

Let \(z=X+iY\), \(\vartheta=2\pi t\) and \(\zeta=\tan(\phi/2)e^{i\vartheta}\). On \(W\) the R25 southern potential is the real part of \(f_k=e^{k(z-3)}\zeta/k\). Consider also its imaginary part. With \(\omega_-=(dX\wedge dY-\sin\phi\,d\phi\wedge d\vartheta)/\sqrt2\), the one-form \(-2d^*((\Re f_k)\omega_-)\) equals \(\sqrt2(*_q d_q\Re f_k-*_s d_s\Re f_k)\). Here the stars are the oriented two-dimensional stars and \(d_q,d_s\) are the exterior derivatives in the two product factors. Factorwise holomorphicity gives \(*_q d_q\Re f_k=d_q\Im f_k\) and \(*_s d_s\Re f_k=d_s\Im f_k\). Since \(d_q,d_s\) anticommute, the curvature for the real potential is \(-2\sqrt2\,\Im\Psi_k\), where \(\Psi_k=e^{k(z-3)}dz\wedge d\zeta\). For the imaginary potential the curvature is \(2\sqrt2\,\Re\Psi_k\). These formulas recover the two real responses with the physical product normalization. [R25 southern potential](../research-progress/REGISTER.md#nsv-r25--change-the-response-after-the-product-ray-exclusion)

In the positively oriented orthonormal coframe \((e^1,e^2,e^3,e^4)=(dX,dY,d\phi,\sin\phi\,d\vartheta)\) one has
\[
 dz=e^1+i e^2,\qquad
 d\zeta=\lambda e^{i\vartheta}(e^3+i e^4),\qquad
 \lambda=(1+\cos\phi)^{-1}.
\]
The real and imaginary parts of \((e^1+i e^2)\wedge(e^3+i e^4)\) are self-dual, have equal squared norm \(2\), and are orthogonal. Multiplication by a complex phase preserves these properties. Consequently every real combination with coefficients \(A,B\) of the two responses has pointwise squared norm \(16(A^2+B^2)\lambda^2 e^{2k(X-3)}\). The factor \(1<\lambda<3\) follows from \(|\cos\phi+1/2|\le a<1/8\). In particular the normalized squared mass distribution is the same for all nonzero real combinations.

For any unit element \(e\) of that two-dimensional real space, compare the energy of the complement of \(S_d\) to the total energy using the cell above as a lower bound on the latter. The exponent differs by at least \(kd\) between those estimates. The common amplitude cancels, so
\[
 \|e\|_{L^2(W\setminus S_d)}^2
 <\frac{9(1/50)}{10^{-5}d^4}e^{-kd}
 <10^9d^{-4}e^{-kd}.
\]
At \(k\ge d^{-2}\), write \(T=d^{-1}>10^7\). Then this last upper bound is at most \(10^9T^4e^{-T}\le10^9\,8!/T^4<10^{-4}\) by the exponential series.

## Uniform overlap and residual

The E34 floor gives \(F>\delta\). Hence for \(u=\Omega/\sqrt F\) the pointwise ceiling and slab bound yield \(\|u\|_{L^2(S_d)}^2<1250\cdot30d/\delta<1/16^2\). Split the inner product over the slab and its complement, and apply Cauchy–Schwarz on each. For every unit \(e\) in the entire real response space,
\[
 |\langle u,e\rangle_{L^2(W)}|<1/16+1/100<1/10 .
\]
The same uniform upper bound holds for the norm of the orthogonal projection onto this space. Thus the true squared distance exceeds \(99F/100\). If a smooth global trial \(B\) has the same corrected end as the E11 field up to the decay needed for Stokes and \(P^+dB|_W\) lies in this span, then its global squared residual equals \(\|\Omega-P^+dB\|_2^2\). The distance on the cradle is a lower bound for that error. This obstruction holds independently of the native cap ratio of any such center. It gives no quantitative comparison at \(k=2^{20}\), for general mixtures across frequencies or for the actual native filling ratio of \(\Omega\). [E11 corrected end](../notes/E11_RESTORED_CRADLE.md#an-exact-self-dual-pole-field-on-y) · [Global residual identity](../notes/E15A_RESTORED_SEED.md#exact-greenhodge-error-and-controls)
