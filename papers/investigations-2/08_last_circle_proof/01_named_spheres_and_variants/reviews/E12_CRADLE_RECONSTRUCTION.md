# NSV-E12 · Independent replay of the restored second cradle

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen request designates `gpt-6.2-sol`/ultra. Exact serving variant and effort are unavailable. Base `fe5ddadc2805` plus the working-tree inputs below. This is a non-author reconstruction on the original smooth oriented Riemannian minus pilot with its coordinate framing, unchanged first cap and marked unit coefficient \(u_1\). For each of the two outer cuts the conclusion is a variational equivalence for a preliminary inequality. [Main request](../research-progress/handoffs/REQUEST_E11_E12_RESTORED_CRADLE_20261129.md) · [Longitude addendum](../research-progress/handoffs/REQUEST_E11_E12_LONGITUDE_20261129.md)

## The marked background and the two restriction maps

Fix \(s\in\{1/8,3/16\}\). Use \(U=U_s\) for the actual second cap and its retained band up to that cut, \(V=\overline{M\setminus U}\) for the common exterior, and \(\Gamma\) for the cut. In particular \(V\) includes the entire original first cap and its band. Replace \(U\cong D^2\times S^2\) by \(W=\Phi_2(S^1\times\overline B^3_{1+s})\) using the mark, obtaining the compact closed background \(Y=V\cup_\Gamma W\). The complements are connected. All cohomology below has real coefficients. The original two-handle presentation has exponent rows \((0,-1),(-1,0)\), so its five-dimensional handlebody is a homology ball by its handle chain complex. The original boundary \(M\) is a homology sphere by Poincaré–Lefschetz duality. The original marked geometry and homotopy-sphere identification also enter via E06. [E06 attaching maps and named sphere](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md#framed-handles-and-the-two-collar-identifications) · [E07 signed seams](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#2-cartesian-caps-and-signed-seams)

Apply Mayer–Vietoris with collar thickenings. In \(M=V\cup U\), the segment \(H^1(M)\to H^1(V)\oplus H^1(U)\to H^1(\Gamma)\to H^2(M)\) shows that \(H^1(V)\to H^1(\Gamma)\) is an isomorphism, since \(H^1(U)=0\). The injective map \(H^2(V)\oplus H^2(U)\to H^2(\Gamma)\) and the isomorphism on the \(U\) summand give \(H^2(V)=0\). For the restored side \(H^1(W)\to H^1(\Gamma)\) is an isomorphism because the marked longitude is the product circle on both sides. Also \(H^2(W)=0\). In \(Y=V\cup W\), the difference of the two restrictions in degree one is onto, yielding \(H^2(Y)=0\). The degree-zero difference map is onto by connectedness. Hence \(H^1(Y)\) maps isomorphically to the matching pairs of classes in \(H^1(V)\oplus H^1(W)\), and restriction to \(H^1(\Gamma)\) is itself an isomorphism. Removing \(p\) changes neither group in degrees one and two by excision and the relative sequence at a smooth point.

Use the physical compact metric \(g\) on \(V\), including its original first-cap tensor, and the original sphere-face product \(g_0=|dq|^2+d\phi^2+\sin^2\phi\,d\vartheta^2\) on the restored \(W\). At \(s=1/8\), the physical band meets \(g_0\) with all derivatives by flatness of its switching function at 1. At \(3/16\) the tensors already agree on an open band. The signed coordinate \(s\) therefore gives a smooth positive definite metric \(\tilde g\) on \(Y\). It agrees with \(g\) in the pole chart and has the physical Hodge star on the common exterior because \(*\) on two-forms in dimension four is conformally invariant. This gives one admissible background at each cut. The proof also applies to any smooth background extension with the prescribed germ and exterior star, using the trace that its field actually induces. \(U\) keeps its separate physical metric throughout. [E07 metric and pole chart](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#4-marked-chart-and-compact-cover)

## Exact pole and its admissible truncations

Choose an auxiliary smooth oriented \(S^4\) carrying precisely the marked compact metric germ in a ball around its pole. A cutoff convex combination with any smooth positive metric away from the prescribed smaller ball gives such a metric. Use the same normal frame and inverted-end conformal factor in that ball. The raw \(x\)-orientation reverses the physical one. Thus \(u_1\) gives the same leading constant physically self-dual two-form throughout the construction. On the auxiliary sphere apply A1 and the E20 weighted correction to a seed agreeing with the fixed corrected \(A_*\) sufficiently far out. This gives a smooth auxiliary primitive \(A_*+b_{\rm aux}\) there with
\[
b_{\rm aux}=O_\infty(r^{-3/2}),\qquad db_{\rm aux}=O_\infty(r^{-5/2}).
\]
Here the weight \(-3/2\) is inside A1's invertible interval, and the source \(P^-dA_*\) decays as \(O_\infty(r^{-4})\). The E20 choice supplies the faster primitive matching to \(A_*\). Merely knowing the leading pole and an \(O(r^{-1})\) correction would give only an \(O(1)\) bound for the norm of the cutoff commutator on a dyadic annulus. [A1 §§2–3](../../../01_chiral_transfer_and_pole_forms/notes/E01_A1.md#2-weighted-invertibility) · [E20 corrected-end replay](../../../../master-2/reviews/E20_SIGNED_RESIDUAL_REPLAY_20261129.md#global-trials-and-exact-error) · [Lockhart–McOwen, Theorem 6.2 and Lemma 7.1](https://www.numdam.org/article/ASNSP_1985_4_12_3_409_0.pdf#page=26)

Transplant a cutoff of that primitive into the pole ball of \(Y\), writing the resulting one-form on \(Y\setminus\{p\}\) as \(L\). The cutoff is one near \(p\), and \(dL\) is self-dual there. Thus the source \(-\sqrt2P^-_{\tilde g}dL\) extends smoothly by zero across \(p\), even though \(L\) itself has a pole. Solve on compact \(Y\)
\[
Db=(0,-\sqrt2P^-_{\tilde g}dL),\qquad D=(d^*_{\tilde g},\sqrt2P^-_{\tilde g}d).
\]
The identities \(D^*D=\Delta_1\) and \(DD^*=\Delta_0\oplus\Delta_{\Lambda^-}\) follow as in A1 using \(d^2=0\) and the chirality of the second component. The square first-order operator is elliptic. Compact elliptic Fredholm theory and regularity identify the smooth cokernel with constants and harmonic ASD two-forms, and the kernel with harmonic one-forms. The ASD harmonic summand vanishes by \(H^2(Y)=0\) and Stokes. The scalar component of the source is zero, so it is orthogonal to the constants. The one-dimensional \(H^1(Y)\) kernel amounts to a closed primitive ambiguity. No Coulomb condition on the singular seed is needed. [A1 operator identities and local estimates](../../../01_chiral_transfer_and_pole_forms/notes/E01_A1.md#2-weighted-invertibility) · [Lockhart–McOwen, introduction and §2, (2.4)](https://www.numdam.org/article/ASNSP_1985_4_12_3_409_0.pdf#page=12)

Then \(A=L+b\) gives the exact closed self-dual form \(dA\) on \(Y\setminus\{p\}\). A smooth \(y\)-one-form contributes \(O_\infty(r^{-2})\) in \(x\)-coefficients and its differential contributes \(O_\infty(r^{-4})\), using \(D_xy=r^{-2}R_x\). Thus near the end \(A=A_*+B\) with \(B=O_\infty(r^{-3/2})\). Closedness and chirality of the difference of two fields in A1's pole class imply removability by A1's cutoff argument at order \(O(\rho^{-2})\), and \(H^2(Y)=0\) then gives uniqueness of the field for the chosen background and residue. Both local primitives and their global exactness are accounted for by the explicit construction.

For smooth radial \(\chi_T\) equal to one at \(r\le T\), zero at \(r\ge2T\), with \(|d\chi_T|_h\le C/T\), use \(A_*+\chi_T B\) on the far end. Its residual is exactly
\[
(1-\chi_T)P_h^-dA_*+P_h^-(d\chi_T\wedge B).
\]
The squared integral of the first term is \(O(T^{-4})\) by integrating \(r^{-8}\) against \(O(r^3)dr\). The second term is \(O(T^{-5/2})\) on an annulus of volume \(O(T^4)\), so its squared integral is \(O(T^{-1})\). The total far-end squared residual is \(O(T^{-1})\). These changes leave the field and primitive on the finite exterior, including the first cap, intact. The residual measured here is the physical one on \(M\setminus\{p\}\), and the final primitive agrees exactly with \(A_*\) for large \(r\). [E20 cutoff calculation](../../../../master-2/reviews/E20_SIGNED_RESIDUAL_REPLAY_20261129.md#global-trials-and-exact-error) · [E24 explicit corrected-tail bound](../../../../master-2/notes/E24_COUPLED_END_20261129.md)

## Signed flux and the sharp infimum

Identify the two traces via the physical mark and put \(\alpha=j^*A\). In the sphere-face orientation \(dX\wedge dY\wedge d\phi\wedge\sin\phi\,d\vartheta\), pulling back under the specified \(\Phi_2\) gives \(-2\pi\epsilon^3\sin\phi\,dt\wedge d^3w\). The longitudinal derivative of \(c_2\) drops from the determinant because \(d\vartheta=2\pi dt\). In \(w=(1+s)n\) coordinates the sign is \(+ds\wedge dt\wedge dA_n\). Both \(U\) and \(W\) have outward boundary sign \(+dt\wedge dA_n\) under the mark. Stokes and physical self-duality therefore give
\[
F=\int_\Gamma \alpha\wedge d\alpha=\int_W dA\wedge dA=\int_W |dA|_{\tilde g}^2dV_{\tilde g}>0.
\]
There is no factor of two in this identity. If the last integral were zero, the smooth form would vanish on the open interior of \(W\). It is closed and coclosed on the connected smooth boundaryless punctured \(Y\). Aronszajn–Krzywicki–Szarski §2, Theorem 1 applies since the local metric is smooth, the first derivatives are locally square integrable, the derivative inequality has zero left side, and vanishing in a ball gives the required infinite-order zero. The resulting global vanishing contradicts the nonzero fixed pole. [E06 orientation](E06_BOUNDARY_RECONSTRUCTION.md) · [Primary unique continuation, §2](https://archive.ymsc.tsinghua.edu.cn/pacm_download/116/6988-11512_2007_Article_BF02591624.pdf#page=5)

For \(Z=U,W\) let \(D_Z(\gamma)=\inf_{j^*C=\gamma}\int_Z |dC|^2\,dV\) over smooth one-forms on \(Z\), using its own metric. The extension class is nonempty by a collar cutoff. For every extension and its own oriented Hodge splitting,
\[
\int_Z |dC|^2\,dV=\int_\Gamma \gamma\wedge d\gamma+2\int_Z |P^-dC|^2\,dV.
\]
In particular \(D_W(\alpha)=F\) because the restriction of \(A\) attains the lower bound there. For \(U\) the lower bound on the full global squared residual is \((D_U(\alpha)-F)/2\). Exact changes of trace are absorbed by extending the boundary function smoothly and adding its differential. The same equality holds with the trace fixed up to exact gauge.

For the reverse inequality, take any smooth extension \(C\) on \(U\). In a common smooth signed collar carry the exterior primitive inward from \(W\) to a smooth form \(A_{\mathrm{in}}\) on a short part of \(U\). On an inward layer of width \(\delta\), use \(C+\zeta_\delta(A_{\mathrm{in}}-C)\), where \(\zeta_\delta=1\) next to \(\Gamma\), zero before the layer and \(|\partial_s\zeta_\delta|\le C_0/\delta\). Equality of tangential traces gives tangential difference \(O(\delta)\). The normal difference drops from \(d\zeta_\delta\wedge(A_{\mathrm{in}}-C)\). All other first derivative terms are uniformly bounded for this fixed \(C\). The change of squared ASD energy is therefore \(O_C(\delta)\), since the layer has volume \(O(\delta)\). This matches all jets to the original exterior, with no exterior seam modification. A sequence approaching the infimum can use a different \(\delta\) for each \(C\). Letting \(T\) grow in the far-end splice then proves
\[
\inf E^2 =\frac{D_U(\alpha)-F}{2},\qquad E=\|P_h^-dA_{\rm trial}\|_2.
\]
The squared residual contains the whole physical punctured manifold. Contributions from the cap and far end have disjoint interiors. This equality requires neither a minimizing smooth cap extension nor matching of its a priori normal trace.

## Longitude variation and the strict test

Pick a smooth closed one-form \(\kappa\) on \(Y\) restricting to the degree-one generator of the mark. It is exact locally near \(p\). Subtract the differential of a cutoff local potential so it vanishes near \(p\). Its trace has the form \(dt+d\psi\) because \(t\in\mathbb R/\mathbb Z\) in this mark. A smooth function extending \(\psi\), supported near the marked collar away from \(p\), gives a further exact change to achieve trace exactly \(\theta=dt\). Thus adding \(\lambda\kappa\) realizes every trace \(\alpha+\lambda\theta\) up to exact gauge while keeping the same curvature and end. Conversely differences of primitives of the fixed field are closed, and the restriction calculation exhausts their boundary classes. The variation is of the actual longitude period, with the residue and metric held fixed. On \(W\), \(\theta\) extends closed as the product-circle form. In every trace the flux is \(F\), since \(\int_\Gamma \theta\wedge d\alpha=-\int_\Gamma d(\theta\wedge\alpha)=0\). The same self-dual filling curvature shows \(D_W(\alpha+\lambda\theta)=F\).

In the physical \(L^2\) space of two-forms on \(U\) let \(K\) be the closure of the derivatives of smooth one-forms with zero tangential trace. For a trace \(\gamma\) choose any smooth extension \(C_\gamma\) and set \(v_\gamma=\operatorname{proj}_{K^\perp}dC_\gamma\). This is independent of extension and linear in \(\gamma\). The affine infimum gives \(D_U(\gamma)=\|v_\gamma\|^2\) with polarization \(D_U(\gamma,\xi)=\langle v_\gamma,v_\xi\rangle\). Pull a closed sphere area form of integral one back to \(U\cong D^2\times S^2\) and call it \(\nu\). The cap product identification extends through the signed band and the boundary orientation gives \(\int_\Gamma dt\wedge \nu=1\). Consequently every smooth extension of \(\theta\) satisfies
\[
1=\int_U dC_\theta\wedge\nu\le\|dC_\theta\|_2\|\nu\|_2.
\]
This gives \(D_U(\theta)\ge\|\nu\|_2^{-2}>0\), so a closed longitude shift cannot be treated as an exact cap gauge. In particular the energy grows unboundedly for large \(|\lambda|\) at the same flux. Minimizing the quadratic gives
\[
\lambda_{\min}=-\frac{D_U(\alpha,\theta)}{D_U(\theta)},\qquad
D_{\min}=D_U(\alpha)-\frac{D_U(\alpha,\theta)^2}{D_U(\theta)}\ge F.
\]

For fixed \(\alpha\), the class contains a smooth trial with \(F>44{,}799E^2\) exactly when \(D_U(\alpha)/D_W(\alpha)<1+2/44{,}799\). The lower bound on \(E^2\) rules out equality at the threshold, even if the infimum is attained. With a strict margin the seam and far-end approximations realize the inequality by taking their squared errors inside that margin. After optimizing the longitude the corresponding condition is \(D_{\min}/F<1+2/44{,}799\), with equality again excluded. For either cut the packing uses the 44,800 disjoint radius-\(\ell\) balls inside the native shell, which is contained in \(U_s\). Positivity of the charged finite-net bracket makes the positive-chiral energy in those balls exceed \(44{,}800E^2\), and Stokes subtracts at most \(E^2\) on the cap. That implication supplies the constant. A ratio at or above the threshold rules out a positive charged native-shell bracket for this background field and the indicated fixed trace or longitude family. A ratio below the threshold settles feasibility of the preliminary inequality. Its value on the actual induced trace, the signed moments and net allowance, and the nonvanishing of the actual pole field on the physical cover all require further evidence. [E27 packing](../../../../master-2/reviews/E27_ALL_RADII_REPLAY_20261129.md#packing-at-all-admissible-radii) · [B08 two-cut test](../../../../master-2/notes/B08_EXTERIOR_FLUX_AND_SCALAR_CUTOFF_20261129.md)

## Native exterior error and cap energy bounds

Write \(\Omega=dA\) for the restored field and \(Lu_1\) for the native physical pole field. The approximating trials at the optimizing longitude can be chosen as above so that on each compact subset of \(\operatorname{int}V\setminus\{p\}\) the projected positive-chiral curvature equals \(\Omega\) for all sufficiently large cutoffs. The longitudinal shift is closed, the seam layer is inside \(U\), and the end splice leaves any such compact set eventually unchanged. Apply the native E20 identity to each smooth trial with its exact far-end model \(A_*\) and then restrict its error integral to the compact subset. Taking the limit of trial energies and exhausting the common exterior gives
\[
\|Lu_1-\Omega\|_{L^2(V\setminus\{p\},h)}^2\le\frac{D_{\min}-F}{2}.
\]
If \(D_{\min}=F\), smoothness gives equality of the fields on the common exterior, including the trace at \(\Gamma\). Conversely, equality on the exterior gives a closed difference between the native global pole primitive from A1 and \(A\) on the common exterior. Its trace differs from \(\alpha\) by \(\lambda\theta+d\psi\), so the native self-dual curvature gives a smooth cap extension at that period after absorbing the exact gauge. Its energy equals \(F\), hence \(D_{\min}=F\). In particular a strict optimized preliminary inequality yields a strict squared exterior error bound \(F/44{,}799\). [B07 comparison](../notes/B07_EXTERIOR_ERROR.md) · [Native E20 identity](../../../../master-2/reviews/E20_SIGNED_RESIDUAL_REPLAY_20261129.md#global-trials-and-exact-error)

For every smooth exact two-form \(dC\ne 0\) on \(U\), Stokes applied to a trial extension \(B\) of \(\alpha+\lambda\theta\) gives
\[
\int_U dB\wedge dC=\int_\Gamma \alpha\wedge j^*dC.
\]
The added term from \(\lambda\theta\) integrates to zero because \(\theta\) is closed and \(j^*dC=d(j^*C)\). This property also removes a boundary exact gauge change of \(\alpha\). The Hodge star is isometric, so Cauchy–Schwarz and the double infimum over extensions and periods give
\[
D_{\min}\ge \frac{\left|\int_\Gamma\alpha\wedge j^*dC\right|^2}{\|dC\|_{L^2(U)}^2}.
\]
A single smooth cap extension at any period supplies an upper bound by its full derivative energy. Both tests use the actual induced trace and physical cap metric.

## Check against E11

The topology, compact solvability, pole and cutoff rates, positive flux, fixed-trace infimum and longitude minimization agree with E11 at both cuts. E11 arranges equality of the normal components in the seam by a gauge potential with zero boundary value. The direct splice above gives the same bound with just tangential matching because the cutoff derivative is radial. I also checked the two controls in E11. Using the restored filling itself makes the unshifted energy equal to the positive flux, so the strict preliminary inequality becomes feasible after a sufficiently far cutoff. With zero residue the compact construction gives zero flux, and the strict inequality fails even for zero residual. The ratio for that degenerate control is undefined. The final B07 comparison also agrees with the two field equality implications and the exact-two-form lower bound above. [E11 derivation](../notes/E11_RESTORED_CRADLE.md) · [B07 comparison](../notes/B07_EXTERIOR_ERROR.md)

## Input fingerprints

| Input | SHA-256 prefix |
| --- | --- |
| [Main request](../research-progress/handoffs/REQUEST_E11_E12_RESTORED_CRADLE_20261129.md) | `5fcdb3df6526dd37` |
| [Longitude addendum](../research-progress/handoffs/REQUEST_E11_E12_LONGITUDE_20261129.md) | `29f272112bf48a36` |
| [CERT E06](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md) | `0718114604f51a00` |
| [Pole E07](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md) | `ea60a02278bd296a` |
| [A1](../../../01_chiral_transfer_and_pole_forms/notes/E01_A1.md) | `db13563024da1a55` |
| [Master E20](../../../../master-2/reviews/E20_SIGNED_RESIDUAL_REPLAY_20261129.md) | `93ba501b20bc03b0` |
| [Master E27](../../../../master-2/reviews/E27_ALL_RADII_REPLAY_20261129.md) | `9c692b67c41b9b00` |
| [E11 derivation](../notes/E11_RESTORED_CRADLE.md) | `76ca9452e6342b52` |
| [B07 comparison](../notes/B07_EXTERIOR_ERROR.md) | `9db319cef89296f5` |
