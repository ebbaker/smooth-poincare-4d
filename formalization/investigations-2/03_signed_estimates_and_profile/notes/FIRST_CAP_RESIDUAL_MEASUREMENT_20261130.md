# M2F-03-E-RIM · Volume measurements of the original first-cap response

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead GPT-6.2 Astra/ultra. Bounded writer configured GPT-6.2 Sol/ultra. Exact serving settings are unavailable. Input checkout 31ec30b9b93e4963db1010ce09ed86c673137164 and the working handoff below. [Punctured degree-one handoff](../../continuation-notes/WHOLE_FORMALIZATION_AFTER_PUNCTURED_DEGREE_ONE_20261130.md) · [Prior first-cap enclosure](RETAINED_ANGULAR_ENCLOSURE_20261130.md) · [Lean module](../../../SmoothPoincare/MasterTwo/FirstCapResidualMeasurement.lean)

## The exact residual for a changed trial

On the original oriented smooth Riemannian minus Miller–Schupp puncture, keep the north pole, metric, B08 trial $A$ and fixed unit residue $u_1=(dy^{12}-dy^{34})/\sqrt2$ in the compact negative-chiral frame. Let $b_0=D_h^{-1}(0,-\sqrt2 P_h^-dA)$ at weight $-3/2$, and let $\Omega=Lu_1=d(A+b_0)$. For a smooth compactly supported one-form $B$ on this puncture use the trial $A+B$ with positive projection $Q_B=P_h^+d(A+B)$ and negative defect $E_B=\|P_h^-d(A+B)\|_{L^2(h)}$. The exact correction difference is $c=b_0-B$. The changed trial agrees with $A$ on the original end and $c$ has the original bounds $O(r^{-3/2})$, $dc=O(r^{-5/2})$. Stokes gives $\int dc\wedge dc=0$ because $\int_{r=T}c\wedge dc=O(T^{-1})$. Its two chiral energies are finite and equal. Since $P_h^-dc=-P_h^-d(A+B)$ and $P_h^+dc=\Omega-Q_B$, this yields

\[
\|\Omega-Q_B\|_{L^2(h)}=E_B .
\]

This compares the same original marked member with the changed trial. It uses the physical negative defect of the whole changed trial, including its original far tail. Lean applies the checked marked residual theorem to $(A+B,b_0-B)$ with explicit vanishing of $B,dB$ on the marked end. For a physical unit self-dual $J$, $R\wedge J=\langle R,J\rangle_h\,dV_h$. The squared norm of this scalar on any observation domain is at most the global squared norm of $R=\Omega-Q_B$. [Original end identity and decay](../../../../papers/master-2/notes/B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md#finite-energy-comparison-on-the-actual-end) · [Physical Stokes and projection theorems](../../../SmoothPoincare/MasterTwo/FirstCapResidualMeasurement.lean)

## Exact volume observables on the original cap

On $U=D_{1/4}\times S^2$, $A=0$, the physical metric is the oriented Euclidean disk times the unit round sphere, and $J=(dx\wedge dy+\sigma)/\sqrt2$. Write $f=\langle db_0,J\rangle_h$, $q_B=\langle Q_B,J\rangle_h$ and choose real harmonics $Y_{lm}$ orthonormal for the full area $dA$. Put $\lambda_l=l(l+1)$, $d=b=1/8$ and $v_l(r)=I_0(\sqrt{\lambda_l}r)$. For $\zeta\in\overline D_b$ the full open centred support $B_d(\zeta)$ lies in the flat product base. The physical measure on this observation domain is $d^2\xi\,dA(n')$. For $l\ge1$, the circular mean of the actual planar coefficient $g_{lm}$ at radius $r$ is $v_l(r)g_{lm}(\zeta)$. Consequently the following test reproduces the exact signed coefficient:

\[
\begin{split}
w_l&=2\pi\int_0^d r v_l(r)^2\,dr,\\
k_{\zeta,lm}(\xi,n')&=\frac{\boldsymbol{1}_{|\xi-\zeta|<d}\,
          v_l(|\xi-\zeta|)Y_{lm}(n')}{w_l},\\
g_{lm}(\zeta)&=\int_U k_{\zeta,lm} f\,dV_h,\qquad
\|k_{\zeta,lm}\|_{L^2(h)}^2=\frac1{w_l}.
\end{split}
\]

The first identity follows by angular projection, the circular mean and the defining radial integral. The norm identity follows by product integration. Thus the true coefficient is in the signed interval centred at $\int_U k_{\zeta,lm}q_B\,dV_h$ with radius $E_B/\sqrt{w_l}$. The trial need not solve the planar mode equation. A validated fit to a homogeneous reconstruction can use these values and the prior full-rim comparison. Equivalently use the following aggregate directly on each face. [Original harmonic equation and projection](CURVED_PILOT_PROPAGATION_20261130.md) · [Circular-mean and weight derivation](PROPER_PATCH_TRACE_20261130.md#finite-angular-modes-suffice-for-a-sharper-signed-measurement)

For $z=(\zeta,n)$ define $K_z=\sum_{l=1}^{319}\sum_mY_{lm}(n)k_{\zeta,lm}$, $T_B(z)=\int_U K_z q_B\,dV_h$. Orthogonality and the addition identity give

\[
F_{319}(z)=\int_U K_z f\,dV_h,\qquad
\|K_z\|_2^2=\sum_{l=1}^{319}\frac{2l+1}{4\pi w_l}
\le\frac{51973504}{3675\pi^2}<40^2 .
\]

The bound uses $w_l\ge\pi d^2$ through degree 20 and $w_l\ge\pi\lambda_l^2d^6/48$ above it. Hilbert space Cauchy–Schwarz gives the retained interval $T_B(z)\pm40E_B$, with the same error constant for the complete disk face, angular face and corner. The observable has one definition at the corner. The first-cap tangential coefficients on the sphere plane and the disk plane both equal $f/\sqrt2$ there by self-duality. The strict angular tail $|f-F_{319}|<1/256$ still uses the original bound $E=\|P_h^-dA\|_2<1.5\cdot10^9$. [Finite weight ledger](RETAINED_ANGULAR_ENCLOSURE_20261130.md#what-the-current-measurements-imply) · [Physical trace and corner](PROPER_PATCH_TRACE_20261130.md#the-measured-scalar-on-both-faces)

### Interpolation on both faces

For a finite face net, first take the lower bound for the signed trial samples, subtract the signed quadrature allowance and subtract the observation modulus times the net radius. Use a common sign for both faces. A Lipschitz modulus for $T_B$ follows by moving the base integration to the fixed coordinates $\xi=\zeta+w$, $|w|<d$, before comparing the centres. If $M_0\ge\sup|q_B|$ and $M_1\ge\sup|\nabla_\zeta q_B|$ on the closed product, the base contribution is bounded by $40(2\pi d)M_1|\zeta-\zeta'|$, using Cauchy–Schwarz and $\operatorname{vol}(B_d\times S^2)=4\pi^2d^2$. For the angular derivative in a round unit direction, the squared norm of the differentiated kernel is at most $\lambda_{319}\sum_{l=1}^{319}(2l+1)/(4\pi w_l)$. Indeed the identity $\sum_m |\nabla_{S^2}Y_{lm}|^2=\lambda_l(2l+1)/(4\pi)$ follows by applying the sphere Laplacian to $\sum_mY_{lm}^2$. The stereographic chart differential has operator norm at most two. Since $\sqrt{\lambda_{319}}<320$, one modulus in the maximum product chart distance is $80\pi d(M_1+640M_0)$. The bounds use the straight segments between base centres and between stereographic angular points in their respective closed disks. Translating a sharp cutoff in a fixed-domain $L^2$ norm would require a separate support-change term.

Let $M_d$ and $M_a$ be the signed lower bounds for the trial observation on the two complete faces after both quadrature and interpolation. The propagated strict inequality on the closure is

\[
\varepsilon f>\min(M_d,M_a)-40E_B-\frac1{256},
\qquad \varepsilon\in\{-1,1\}\ \text{fixed}.
\]

The two-face strict bound certifies only this scalar on the proper patch for this member. In an existence argument one can take $B_T=\chi_T b_0$, equal to $b_0$ on the first cap and zero outside a compact region. Then $T_{B_T}=F_{319}$ on the first cap, and $E_{B_T}\to0$ by tail square integrability and the original cutoff estimate. This approximating sequence uses the unknown solution. [Cutoff approximation](../../../../papers/master-2/notes/B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md#finite-energy-comparison-on-the-actual-end) · [Lean face and net implications](../../../SmoothPoincare/MasterTwo/FirstCapResidualMeasurement.lean)

## Test on the available data

The signed degree-zero observation for the actual field is exactly $[0,0]$ on every full sphere fibre, including the rim. The pullback of the exact $\Omega$ is $(f/\sqrt2)\sigma$, so Stokes gives zero integral. Against the normalized constant $Y_{00}=1/\sqrt{4\pi}$ the coefficient is zero, as is its integral against any integrable independent base weight by Fubini. This is an actual signed vanishing datum outside the retained degrees.

For the original B08 trial, $T_0=0$ on every first-cap test support, so the retained intervals are centred at zero. The newer B08 primitive/scalar cutoff family also has vanishing trial throughout the first cap. Its signed flux pairs a trial on the restored second cradle and its annular necessary identity concerns the exterior. The named-sphere latitude computations use the singly restored background, with a separate signed cut test outside this local product. Their first-cap modification is zero on $\tau\le3/4$. The original numerical directories contain the standard-sphere certificate, DEC arithmetic, and named-sphere trial or topological checks. I found no compatible coefficient data, mesh or global trial response archive by inspecting those directories, the current source register, repository archive markers and the unset external archive lookup. These records supply no signed intervals for any nonzero actual first-cap mode. [B08 changed exterior and actual supports](../../../../papers/master-2/notes/B08_EXTERIOR_FLUX_AND_SCALAR_CUTOFF_20261129.md#exterior-and-native-cap) · [Named latitude replay](../../../../papers/investigations-2/08_last_circle_proof/01_named_spheres_and_variants/reviews/E98_LATITUDE_CUTOFF_REPLAY.md#actual-gate-cuts-and-source) · [Master source register](../../../../papers/master-2/research-progress/REGISTER.md) · [Numerical index](../../../../papers/master-2/numerics/README.md)

There is a nonzero centre test with a smooth compactly supported $B$ on the original metric. Use the exact local degree-one primitive $\lambda_{\rm loc}$ from the product calculation with $p_0\cdot n$ in place of $n_3$. Multiply it by $1-H(4\tau-1)$ and extend by zero. This cutoff equals one through $\tau=1/4$ and vanishes from $\tau=1/2$ onward inside the first cap. On all the observation supports the positive trial projection equals the old local profile $q(\xi,n')=\sqrt2\exp(\sqrt2\,\xi_1)(p_0\cdot n')$. The normalized retained observation therefore gives the exact signed centre $T_B(\zeta,n)=q(\zeta,n)$ on both faces and corner. It is positive there and $|T_B|<2$, since $\sqrt2<3/2$ and $\exp(3/16)\le16/13$ from the power series. Because the support of $dB$ is disjoint from that of $dA$, $E_B^2=E^2+\|P_h^-dB\|_2^2>191$ by the original second-cap calculation. Hence $40E_B>520$. The signed test fails everywhere on both faces and their corner before any quadrature, interpolation or tail allowance. [Exact local control](CURVED_PILOT_PROPAGATION_20261130.md#zero-period-and-the-remaining-two-components) · [B08 squared residual floor](../../../../papers/master-2/notes/B08_COUPLED_NATIVE_CAP_20261129.md#how-much-energy-can-the-exterior-trace-support)

The same trial gives a numerical interval on these complete faces. On $\tau\le1/2$ the radial factor equals $\tau$, and the connection shear from the product coframe has norm at most four because its coefficient is a product of two factors in $[0,1]$ and it is supported at $\tau\ge1/4$. Thus the original physical norm on two-forms costs at most $(1+4)^2=25$ times the product norm. The triangular coframe change has determinant one, so the volume of this part of the cap is $\pi^2<16$. On it the local formula gives product bounds $|\lambda_{\rm loc}|<9/2$ and $|d\lambda_{\rm loc}|<6$, using $\exp(\sqrt2/2)<3$. The cutoff derivative has magnitude at most eight from $|H'|\le2$. The product rule gives $|dB|_{\rm prod}<50$ and hence $|dB|_h<1250$. In particular $\|P_h^-dB\|_2<5000$. The original B08 upper ledger gives $E^2<2\cdot10^{18}+1$, so

\[
E_B^2<2\cdot10^{18}+1+25{,}000{,}000<(1{,}415{,}000{,}000)^2 .
\]

The actual retained value on the full rim times the full sphere and on the angular face lies strictly between $q-56{,}600{,}000{,}000$ and $q+56{,}600{,}000{,}000$. This signed-centred interval contains zero on both faces and their corner. It uses a pointwise analytic observation of the stated trial at every centre, giving zero quadrature and interpolation allowances in this test. [Original metric and connection](../../../../papers/investigations-1/07_positive_subcritical_entry/notes/MARKED_CONNECTION_ASSEMBLY.md#one-whole-smooth-trial) · [Original compact and tail energy upper ledger](../../../../papers/master-2/notes/B08_COUPLED_NATIVE_CAP_20261129.md#signed-samples-and-the-residual) · [Step derivative bound](../../../../papers/investigations-2/08_last_circle_proof/01_named_spheres_and_variants/notes/E96_LATITUDE_CUTOFF.md#actual-smooth-profile-and-support)

The same obstruction holds for any smooth $B$ supported inside the first cap where $A=0$. For every normalized test of norm $C_z$, compact Stokes gives $\|P_h^+dB\|_2=\|P_h^-dB\|_2$. Then $|T_B(z)|\le C_z\|P_h^+dB\|_2\le C_z E_B$, so either signed lower endpoint is nonpositive even using that test's exact norm.

For a general compact trial $B$, $|T_B(z)|\le C_z\|P_h^-dB\|_2$ still holds since all observations are in the first cap where $A=0$. A positive interval at any point requires $E_B<\|P_h^-dB\|_2$. Expanding the actual squared residual shows the necessary signed coupling

\[
\int_X\langle P_h^-dA,P_h^-dB\rangle_h\,dV_h < -\tfrac12 E^2.
\]

This is a test on the whole original metric. It requires overlap with the old residual outside the first cap and a signed response in the cap. A strict patch result would still leave the mixed components at scalar zeros, other core pieces and the marked-end overlap to test. [Checked residual charge and coupling implications](../../../SmoothPoincare/MasterTwo/FirstCapResidualMeasurement.lean)

## Inputs and proof scope

The Lean proof uses the previously checked physical Stokes theorem and verifies the error projection, scalar pairing, normalization identities, period consequence, net interpolation and two-face bound. The product identification with the original B08 field, circular-mean law, finite angular norm estimate for $K_z$, derivative modulus and local trial construction enter by the written calculations above and their cited sources.

The module builds on Lean v4.35.0-rc3, mathlib c55e6e786f49471c72fbddbec5415808896aec1e and DifferentialGeometry 788efe97894474c032de6dfb1289d515f613d15a. A separate importer checked the ten measurement theorems and the two final numerical applications. All twelve public declarations use only propext, Classical.choice and Quot.sound. [Pins](../../../lake-manifest.json) · [Public statements](../../../SmoothPoincare/MasterTwo/FirstCapResidualMeasurement.lean)

| Input | SHA-256 prefix |
| --- | --- |
| [Prior handoff](../../continuation-notes/WHOLE_FORMALIZATION_AFTER_PUNCTURED_DEGREE_ONE_20261130.md) | f8630b61826b1a04 |
| [Retained enclosure](RETAINED_ANGULAR_ENCLOSURE_20261130.md) | 6fbee615d22db9ce |
| [B08 coupled trial](../../../../papers/master-2/notes/B08_COUPLED_NATIVE_CAP_20261129.md) | dc1c39a9bd557513 |
| [B08 signed residual](../../../../papers/master-2/notes/B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md) | 79989fb63cebb03f |
| [B08 changed exterior](../../../../papers/master-2/notes/B08_EXTERIOR_FLUX_AND_SCALAR_CUTOFF_20261129.md) | b33b3b100f87c2ad |
| [Named latitude replay](../../../../papers/investigations-2/08_last_circle_proof/01_named_spheres_and_variants/reviews/E98_LATITUDE_CUTOFF_REPLAY.md) | 71c0bb6221d15213 |
