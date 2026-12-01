# A signed residual observation across the original first-cap interface

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance on checkout `6945e9e9c890f5326ae83daf277f01591caeb7c4`. Selected lead GPT-6.2 Astra/ultra and bounded execution GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable. This is an E packet about the fixed oriented smooth Riemannian minus Miller–Schupp puncture, original B08 trial and weight \(-3/2\) correction. It constructs an exact observation through the first seam and gives a tested obstruction for the previous measured directions. [Continuation](../../continuation-notes/WHOLE_FORMALIZATION_AFTER_RELATIVE_BOUNDARY_20261201.md) · [Original B08 trial](../../../../papers/master-2/notes/B08_COUPLED_NATIVE_CAP_20261129.md) · [Lean](../../../SmoothPoincare/MasterTwo/FirstCapInterfaceObservation.lean)

## Transfer of the observed field

Let \(M\) be the closed marked homotopy sphere, \(X=M\setminus\{p\}\), \(g\) its original smooth compact metric and \(h\) its conformal blow-up. Fix the compact-frame unit pole coefficient \(u_1=(dy^{12}-dy^{34})/\sqrt2\), the original trial \(A\), and \(b_0\) at weight \(-3/2\) with \(Lu_1=d(A+b_0)\). Use physical orientation and inner products throughout. Put \(r=P_h^-dA\), \(R=P_h^+db_0\), and \(E=\|r\|_2=\|R\|_2\). In particular \(P_h^-db_0=-r\). Let \(H_\pm=L^2(X,\Lambda^\pm_h)\) for real two-forms. [Original comparison and end decay](../../../../papers/master-2/notes/B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md#a-finite-energy-comparison-on-the-actual-end)

On compact smooth real one-form potentials \(C\), write \(P_\pm C=P_h^\pm dC\). Compact Stokes gives \(\|P_+C\|_2=\|P_-C\|_2\), including equality on differences. Both ranges are dense. To see this, a chiral \(v\in H_\pm\) orthogonal to its range satisfies \(\delta_hv=0\) weakly on \(X\). Indeed \(\langle v,P_\pm C\rangle=\langle v,dC\rangle\). Since \(*_h v=\pm v\), this also gives \(dv=0\). The middle-degree norm and star are conformally invariant, so the same \(v\) is compact-metric \(L^2\) and has the same chirality for \(g\). A cutoff \(\chi_\epsilon\) vanishing within compact normal radius \(\epsilon\) and equal to one beyond \(2\epsilon\) has \(|d\chi_\epsilon|_g=O(\epsilon^{-1})\). Testing weak closedness against \(\chi_\epsilon C\) for a smooth one-form \(C\) on \(M\), the commutator contribution is at most \(\|v\|_{L^2(\epsilon<\rho<2\epsilon,g)} O(\epsilon)\|C\|_\infty\) in dimension four. The principal term converges by \(L^2\) convergence. Thus the extension across the marked point is weakly closed, and by chirality also weakly coclosed for the smooth compact metric. Elliptic interior regularity for the Hodge Laplacian makes it smooth. Smooth real de Rham cohomology \(H^2_{\rm dR}(M)=0\) by the homotopy-sphere hypothesis and classical de Rham theorem. Hence \(v=d a\) on \(M\), and integration by parts with \(\delta_gv=0\) gives \(\|v\|_2^2=0\). The simultaneous compact primitive result now proves this cohomological vanishing in Lean for the same compact carrier. The weak extension and physical density here are written arguments. [Compact Stokes in Lean](../../../SmoothPoincare/MasterTwo/FirstCapLocalizedObservation.lean) · [Checked compact primitive detection](../../../SmoothPoincare/MasterTwo/CompactPeriodPrimitive.lean)

Consequently there is a unique surjective real linear isometry \(T:H_+\to H_-\) with \(T(P_+C)=P_-C\). Apply it to cutoffs of the same \(b_0\) at inverted radius \(T_0\) and \(2T_0\). The commutator norm \(\|d\chi_{T_0}\wedge b_0\|_2=O(T_0^{-1/2})\) and square-integrability of \(db_0\) give \(TR=-r\). For \(z=(\zeta,n)\) on either closed face, let \(k_z=K_zJ\) be the original degrees \(1,\ldots,319\) observation kernel on \(U=D_{1/4}\times S^2\), extended by zero. Its norm \(C_*<40\) and angular normalization are unchanged. Since \(A\) vanishes on \(U\), set \(w_z=T k_z\) to obtain

\[
 F_{319}(z)=\langle k_z,R\rangle=-\int_X\langle w_z,r\rangle_h\,dV_h,
 \qquad \|w_z\|_2=C_*.
\]

This source integral uses the same original trial and correction. The adjoint field satisfies \(d(k_z+w_z)=0\) weakly because \(\int_X dC\wedge(k_z+w_z)=\langle P_+C,k_z\rangle-\langle P_-C,w_z\rangle=0\) for every smooth compactly supported \(C\). The sharp cutoff of \(k_z\) is only used in \(L^2\). On the complement of \(\overline{B_{1/8}(\zeta)}\times S^2\), \(w_z\) is weakly closed and anti-self-dual, so it is weakly coclosed and smooth there by elliptic regularity. [End cutoffs](EXTERIOR_COMPACT_DIRECTION_20261201.md#a-signed-physical-pairing-on-a-fixed-exterior-patch) · [Original kernel and factor](FIRST_CAP_RESIDUAL_MEASUREMENT_20261130.md#exact-volume-observables-on-the-original-cap)

## Green identity on the physical seam

Let \(C_1\) be the original closed first cap. Its actual interface is \(\Sigma=\{s=0\}\) in the marking \(j(t,n)=\Phi_1(t,n)\), with \(s=\tau-1\) in the cap. The outward direction from \(C_1\) is \(+\partial_s\). The physical orientation is \(ds\wedge dt\wedge dA_n\), so the boundary orientation is \(dt\wedge dA_n\). The support of \(k_z\) lies in \(\tau\le1/4\), and \(A=0\) on the whole cap and exterior through \(s=1/8\). In particular both fields currently paired on the seam are smooth there. On \(C_1\), \(db_0=R\) is self-dual and \(k_z+w_z\) is weakly closed. Use a smooth function equal to one near \(\Sigma\) and supported in a collar disjoint from the kernel support. The complement times \(b_0\) is a legitimate compact test for weak closedness. For the collar part classical Stokes leaves exactly the outward boundary term. This yields

\[
 \boxed{\quad F_{319}(z)=\int_{\Sigma} j^*b_0\wedge j^*w_z
       =-\int_{X\setminus C_1}\langle r,w_z\rangle_h\,dV_h.\quad}
\]

The exterior boundary has the opposite orientation. Stokes there with the same cutoff of \(b_0\) gives the second identity directly, since \(db_0\wedge w_z=\langle r,w_z\rangle_h dV_h\) off the cap and the cutoff converges in differential \(L^2\). An exact gauge change on the seam leaves the pairing unchanged because \(j^*w_z\) is closed on the closed seam. Global primitive changes with fixed \(db_0\) are exact since \(H^1_{\rm dR}(X)=0\). The formula connects the exterior source, the seam trace and the retained value on the original first cap. [Signed seam chart](../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#2-cartesian-caps-and-signed-seams) · [First trial through the exterior band](../../../../papers/master-2/notes/E23_COUPLED_COMPACT_20261129.md#scope-and-joining)

There is also an exact marked-point measurement of this exterior field. In the compact metric \(w_z\) extends smoothly across \(p\) by the same local removability argument, since the support of \(k_z\) is separated from \(p\). On the exterior, \(dA\wedge w_z=-\langle r,w_z\rangle_h dV_h\). Stokes on the exterior truncated at inverted radius \(T_0\) gives the boundary integral of \(A\wedge w_z\) there. The seam term is zero because \(A=0\) near \(\Sigma\). The volume integral converges by \(r,w_z\in L^2\). Use the original positive compact normal coordinates \(y=\epsilon n\), \(\epsilon=T_0^{-1}\), \(n\in S^3\). The leading primitive \(\frac12\iota_{x\cdot\partial_x}\beta_{u_1}\) pulls back under inversion to \(\frac12|y|^{-4}\iota_{y\cdot\partial_y}u_1\). On the unit-sphere parameters it becomes \(\frac{1}{2\epsilon^2}\iota_n u_1\). The \(O(T_0^{-1})\) correction to \(A\) in inverted coordinates pulls back tangentially to \(O(1)\), while the tangential pullback of \(w_z\) is \(\epsilon^2 j_n^*w_z(p)+O(\epsilon^3)\). Here \(j_n^*\) denotes restriction of a constant two-form to the tangent space of the unit sphere at \(n\). The exterior exhaustion boundary is opposite to the outward radial orientation of this compact coordinate sphere. For a constant compact-frame anti-self-dual form \(W\), the boundary-star formula with radial normal gives \(*_{S^3}j_n^*W=-\iota_n W\). Therefore

\[
 \lim_{T_0\to\infty}\int_{r_{\rm inv}=T_0} A\wedge w_z
 = \frac12\int_{S^3}\langle\iota_n u_1,\iota_n w_z(p)\rangle\,dS
 = \frac{\pi^2}{2}\langle u_1,w_z(p)\rangle_{g(p)}.
\]

The last equality uses \(\int_{S^3} n_i n_j\,dS=(\pi^2/2)\delta_{ij}\) and \(\sum_i\langle\iota_{e_i}u_1,\iota_{e_i}W\rangle=2\langle u_1,W\rangle\). The marked-frame contraction, angular integral and inner-normal sign are checked in [the pole calculation](../../../SmoothPoincare/MasterTwo/FirstCapPoleSymbol.lean). This number is exactly \(F_{319}(z)\). The signed compact-frame component of \(w_z(p)\) is another possible sample input. [First-column leading and corrected tail](../../../../papers/master-2/notes/B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md#a-finite-energy-comparison-on-the-actual-end) · [End orientation in the atlas](../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#4-marked-chart-and-compact-cover)

### Nonzero transmission and a physical trace bound

For the existing compact degree-one potential \(C_{\rm cap}\), use \(v_-=P_-C_{\rm cap}\) and \(q(z)=\langle k_z,P_+C_{\rm cap}\rangle=\sqrt2e^{\sqrt2\zeta_1}(p_0\cdot n)>1/2\) on both closed faces and their common corner. The norm of \(v_-\) is \(<5000\). Its support has zero interior intersection with \(U\), since \(C_{\rm cap}\) equals the self-dual local primitive there. Its support is contained in \(C_1\), and the boundary of \(U\) has zero volume. Isometry therefore gives the quantitative inequality

\[
 q(z)=\langle \boldsymbol{1}_{C_1\setminus U}w_z,v_-\rangle,
 \qquad \|w_z\|_{L^2(C_1\setminus U,h)}>1/10000.
\]

The seam trace is also nonzero. Suppose \(j^*w_z=0\) on some nonempty open part of \(\Sigma\). On a small collar of that part, extend the exterior restriction by zero to the cap side. It remains anti-self-dual, and the boundary term in its distributional exterior derivative is zero by the assumed tangential vanishing. It is thus weakly closed, coclosed and smooth by elliptic regularity. It vanishes on a cap-side open set. Apply Aronszajn–Krzywicki–Szarski, §2, Theorem 1, in the collar. Its hypotheses hold for a smooth harmonic form on a smooth connected open manifold, with infinite-order vanishing at an interior point of the open zero set. This first gives exterior vanishing on an open set. Apply the same theorem to \(w_z\) on the connected complement of \(\overline{B_{1/8}(\zeta)}\times S^2\) in \(X\). This complement is connected since the smaller closed disk lies strictly inside the whole first-cap disk and the attached outer boundary is connected. It includes all of \(C_1\setminus\overline U\). The resulting vanishing contradicts the quantitative bound there. Thus no open piece of the seam has identically zero trace for any of these centres. The argument also applies when the support disk touches \(\tau=1/4\) at a disk-face or corner centre. [Degree-one profile and support](LOCALIZED_OBSERVATION_20261201.md#evaluation-on-the-original-trial-and-its-local-perturbation) · [Primary continuation theorem and precise import](../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/references/AKS_TRACE_20261127.md)

An explicit upper estimate uses the actual two-sided collar \(|s|<1/16\), where \(h=ds^2+\sinh^2(1-s)d\theta^2+g_{S^2}\) and \(\theta=2\pi t\). In the standard disk-to-upper-half-plane Cayley coordinates use radial variable \(1-s\) and write \(\xi+ib\) for the upper-half-plane coordinate. Set \(Z=(\xi,bn)\); then the Euclidean metric is \(b^2h\). The radial reversal changes the chart orientation. Closed chirality still makes every Cartesian two-form coefficient of \(\widehat w_z\) harmonic on this flat shell. At a seam point \(e^{-1}\le b\le e\). Along a Euclidean segment of length \(<1/64\) from it, \(b>1/4\) since \(e<3\), and the hyperbolic projection to \((\xi,b)\) has length at most four times the segment length. The difference of hyperbolic radial coordinates is less than \(1/16\). Hence the whole Euclidean ball of radius \(1/64\) lies in the stated collar image. The flat mean-value formula and the unit four-ball volume \(\pi^2/2\) give, by conformity of two-form \(L^2\),

\[
 \sup_\Sigma |j^*w_z|_{h_\partial}\le
 \frac{4096\sqrt2 e^2}{\pi} C_* < 18432 C_* < 737280.
\]

The same bound with \(\|w_z-w_{z'}\|_2\) in place of \(C_*\) applies to differences. The translated finite-mode kernels depend continuously on \(z\) in \(L^2\), since translations are continuous in \(L^2\) and there are finitely many angular factors. Thus the traces are continuous in \(z\) for the uniform norm on \(\Sigma\). In particular compactness of the two closed faces gives a positive minimum of the seam trace's \(L^2(\Sigma)\) norm. No numerical lower bound at the seam is evaluated here. [First collar metric](../../../../papers/investigations-1/07_positive_subcritical_entry/notes/MARKED_CONNECTION_ASSEMBLY.md#one-whole-smooth-trial) · [Cayley metric and flat harmonic coefficients](../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E08_CAP_TRACE.md#2-oriented-flat-coordinates-on-the-enlarged-second-cap)

## Computing a signed sample and testing the existing data

A compact smooth dual trial \(C\) for the selected centre can be certified using just the known trial and metric. The centre and its error are

\[
 s_C(z)=-\langle r,P_-C\rangle,
 \qquad |F_{319}(z)-s_C(z)|\le E\,\|k_z-P_+C\|_2.
\]

The error follows from the exact norm identity \(\|w_z-P_-C\|_2=\|k_z-P_+C\|_2\). The centre is integrated over the compact support of \(dC\). Bounds for the mismatch require the physical integrals \(\|P_+C\|_2^2\) and \(\langle k_z,P_+C\rangle\) in addition to \(C_*^2\). Density guarantees convergence of such an approximation for each centre. It does not supply signed samples or a rate. For direct evaluation of the exact exterior integral, independent of dual approximation, the first transition strip has squared source norm \(<5\cdot10^7\) and contributes at most \(\sqrt{5\cdot10^7}\,\|w_z\|_{L^2(1/8<s<3/16)}\) in absolute value. If the exterior integral is truncated at inverted radius \(T_0\ge64\), the omitted tail is bounded by

\[
 \left|\int_{r_{\rm inv}\ge T_0}\langle r,w_z\rangle_h\,dV_h\right|
 \le \frac{7\pi C_*}{100\sqrt2\,T_0^2}<\frac1{640}.
\]

This uses the corrected E24 source bound \(|r|_h\le(7/100)r_{\rm inv}^{-4}\), \(dV_h\le d^4x\), and \(C_*<40\). The spatial truncation charge belongs in the sample error when applicable. [First strip energy](../../../../papers/master-2/notes/E23_COUPLED_COMPACT_20261129.md#field-transitions-and-cap) · [Physical end integration](../../../../papers/master-2/notes/E24_COUPLED_END_20261129.md)

For the actual measured separated pair \(C_{\rm cap},D\), take their normalized negative-chiral derivatives \(c,e\). They are orthonormal, \(\langle c,r\rangle=0\) because \(r=0\) on the cap support, and \(\langle w_z,e\rangle=0\) by transfer because \(k_z\) is disjoint from the positive derivative of \(D\). Their joint sample centre is exactly zero. Set \(w_z'=w_z-\langle w_z,c\rangle c\) and \(r'=r-\langle e,r\rangle e\). Then

\[
 F_{319}(z)=-\langle w_z',r'\rangle,\qquad
 |F_{319}(z)|\le\|w_z'\|_2\|r'\|_2.
\]

The same exterior unused rectangle with source energy \(>10^{-6}\) gives \(\|r'\|_2>10^{-3}\). The derivative of \(C_{\rm cap}\) vanishes on the entire seam collar and \(w_z\) has nonzero trace there. Thus \(\|w_z'\|_2>0\). The projected interval strictly crosses zero on both closed faces, even using exact norms and quadrature, and its remaining dual field still has the nonzero transmission trace. This is an obstruction for those measured data. A signed weighted exterior integral for the actual \(w_z\), or a compact dual trial with certified sufficiently small mismatch, would give a further signed sample. The existing energy ledger, source strip bound and arbitrary finite quadrature of the two measured directions leave this pairing unresolved. [Unused exterior energy and original separation](EXTERIOR_COUPLED_OBSERVATION_20261201.md#exact-centre-and-the-sharp-interval-obstruction)

## Face interpolation and discarded modes

On the original patch use \(V=\{n:p_0\cdot n>1/2\}\), the closed disk face \(\partial D_{1/8}\times\bar V\), the closed angular face \(\bar D_{1/8}\times\partial V\), and their common corner. There is one retained value and one transfer field for each centre. The degree-zero coefficient is exactly zero. The two physical tangential coefficients agree at the corner and equal \(f/\sqrt2\), for \(f=\langle Lu_1,J\rangle_h\). [Physical product and faces](CURVED_PILOT_PROPAGATION_20261130.md#an-observable-on-a-proper-patch)

One may interpolate the actual retained scalar, allowing distinct compact dual trials at each sample. An explicit modulus follows from the product harmonic equation. On \(D_{3/16}\times S^2\), the planar directional derivative of \(f\) has \(L^2\) norm at most \(32 E\). Indeed use the test \(\chi^2 f\) for harmonicity on \(U\), with \(\chi=1\) through radius \(3/16\), decreasing linearly to zero at \(1/4\), and \(|d\chi|\le16\). The test is valid by approximation in \(H^1_0\). Integration by parts yields \(\|\chi\nabla f\|_2\le2\||d\chi|f\|_2\le32E\), using \(\|f\|_{L^2(U)}\le E\). Any fixed unit planar derivative is itself product harmonic. Reproduce it with the same finite-mode formula on the smaller support disks of radius \(1/16\), which fit in \(D_{3/16}\) for all the centres. The smaller kernel norm is bounded by \(\sqrt{102399}/(2\pi(1/16))<854\), using \(w_l\ge\pi(1/16)^2\) and \(\sum_{l=1}^{319}(2l+1)=102399\). This bounds the planar directional derivative by \(27328E\). The angular stereographic derivative is bounded by \(2\sqrt{\lambda_{319}}C_* E<25600E\) by the spherical harmonic addition identity. In the maximum product chart distance, straight segments in each closed chart disk give a common Lipschitz constant \(53000 E\). [Modal normalization and angular derivative](FIRST_CAP_RESIDUAL_MEASUREMENT_20261130.md#interpolation-on-both-faces)

Fix one sign \(\varepsilon\in\{-1,1\}\) on the two faces. On each face let \(m_i\) be the lowest reported signed sample, \(e_i\) its uniform one-sided error including dual mismatch and quadrature, and \(\eta_i\) the covering radius in the chart distance. Take \(L_i\) bounding the preceding modulus. Interpolation of the retained value, the inherited strict \(|f-F_{319}|<1/256\) from the original \(E<1.5\cdot10^9\), and the harmonic minimum principle give throughout the closed patch

\[
 \varepsilon f>\min_{i=d,a}(m_i-e_i-L_i\eta_i)-\frac1{256}.
\]

Each global bound is applied once at a corner point. The actual tested separated projection admits zero before any of these charges. Resolving the sign on these faces needs a signed sample through the unmeasured part of the exterior transfer. Clearance at scalar zeros requires the mixed components, and the rest of the compact core and marked-end overlap still require positive margins for the same member. [Original strict angular tail](PROPER_PATCH_TRACE_20261130.md#finite-angular-modes-suffice-for-a-sharper-signed-measurement)

## Verification scope

Lean checks the linear isometric extension assuming the physical dense ranges and compact norm equality, its action on the two cutoff limits, the signed pairing and dual trial charge, the quantitative norm lower bound outside the product, the strictly positive complementary radius under the physical support and nonzero inputs, the arithmetic for the spatial end charge, and the face interpolation with the strict angular tail. The identification with the physical \(L^2\) spaces, the density proof at the compact pole, the weak differential and Green identities, seam regularity and nonvanishing, and the geometry and spectral estimates for the sample modulus are written arguments. The targeted module build passed. A separate import found only `propext`, `Classical.choice` and `Quot.sound` for all nine public declarations. The toolchain is Lean `v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. [Pinned inputs](../../../lake-manifest.json) · [Lean module](../../../SmoothPoincare/MasterTwo/FirstCapInterfaceObservation.lean)

| Input | SHA-256 prefix |
| --- | --- |
| [Relative-boundary handoff](../../continuation-notes/WHOLE_FORMALIZATION_AFTER_RELATIVE_BOUNDARY_20261201.md) | `dce9ec4e5dd8b17f` |
| [Localized observation](LOCALIZED_OBSERVATION_20261201.md) | `d16b5f293ee15506` |
| [B08 coupled trial](../../../../papers/master-2/notes/B08_COUPLED_NATIVE_CAP_20261129.md) | `dc1c39a9bd557513` |
| [B08 signed residual](../../../../papers/master-2/notes/B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md) | `79989fb63cebb03f` |
| [E24 end](../../../../papers/master-2/notes/E24_COUPLED_END_20261129.md) | `2647d9e3928d43c` |
| [Original connection cap](../../../../papers/investigations-1/07_positive_subcritical_entry/notes/MARKED_CONNECTION_ASSEMBLY.md) | `e27a89ae784451f6` |
