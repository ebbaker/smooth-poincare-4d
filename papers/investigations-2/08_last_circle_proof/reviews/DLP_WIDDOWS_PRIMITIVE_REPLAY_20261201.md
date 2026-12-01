# Independent replay of the Widdows flat primitive equation

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Base `d59b9740a3b5`. Actual serving model variant and effort are unavailable. The physical inputs are the [R01 request](../research-progress/handoffs/DLP_R01_REQUEST_20261201.md) (`ff42afbf4ef3`) and [original marked pair](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md) (`e6edd1af3b87`). The quaternionic input is Dominic Widdows, *Quaternion Algebraic Geometry*, Oxford DPhil thesis, equation (1.20) and §6.1, Example 6.1.8. [Equation (1.20)](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=19) · [Example 6.1.8](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=90)

The Euler primitive is right Fueter regular on the full original Euclidean self-dual core. On the positive translated boundary it satisfies a sourced Fueter equation, whose imaginary source is strictly nonzero on the part lying in the active matching shell. A harmonic Dirichlet extension realizes the complete previously certified angular gauge on the affine ball and keeps this source. The extension uses the certified boundary data as input.

## Flat operators and chiral projections

Use the fixed complex orientation and scaled Cartesian coordinates \((x_0,x_1,x_2,x_3)=(x,y,u,v)\), with Euclidean metric \(g_0\). Write \(\Omega=d\alpha\), \(P=\kappa\epsilon^2=2^{-200}\), \(Z=x+iy\), \(W=u+iv\), and \(Q=|Z|^2+|W|^2\). In quaternionic expressions use the fixed units \(i,j,k\), ordered by \(ij=k\). Widdows's sign and multiplication order in Example 6.1.8 are those of \(D_R a=\partial_0 a+\partial_1 a\,i+\partial_2 a\,j+\partial_3 a\,k\). Define \(D_L a=\partial_0 a+i\partial_1 a+j\partial_2 a+k\partial_3 a\). For a real one-form \(\alpha=\sum_\mu\alpha_\mu dx_\mu\) and a real two-form \(B\), put
\[
 a=\alpha_0-i\alpha_1-j\alpha_2-k\alpha_3,\qquad
 I(B)=iB_{01}+jB_{02}+kB_{03}.
\]
Direct multiplication gives
\[
 D_R a=-d_{g_0}^*\alpha-2I(\Omega^-),\qquad
 D_L a=-d_{g_0}^*\alpha-2I(\Omega^+),
\]
where \(\Omega^\pm=(\Omega\pm *_0\Omega)/2\). In the right operator the imaginary components are \(-\Omega_{01}+\Omega_{23}\), \(-\Omega_{02}+\Omega_{31}\) and \(-\Omega_{03}+\Omega_{12}\). The left operator reverses the second sign in each component. Both real parts are \(\sum_\mu\partial_\mu\alpha_\mu\). The commuting left and right quaternion multiplications imply \(D_R D_L=D_L D_R\) on smooth functions. [Widdows, Example 6.1.8](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=90)

The normalized raw Euler primitive is \(\lambda_{\rm raw}=\iota_E \omega_*\), where \(E=\sum_\mu x_\mu\partial_\mu\) and \(\omega_*\) weights the degree \(m\) pieces of the raw two-form by \(1/(m+2)\). Each homogeneous piece is closed and self-dual, hence also coclosed for \(g_0\). The divergence of the contraction vanishes since \(\sum_j\partial_j(x^k\omega_{*kj})=\sum_j\omega_{*jj}+x^k\sum_j\partial_j\omega_{*kj}=0\). The first matching adds \(P b(Q)\alpha_{\rm std}\), where \(\alpha_{\rm std}=(J_0p)^\flat/2\), \(p=(x,y,u,v)\), \(J_0p=(-y,x,-v,u)\), and \(b(Q)=\beta(Q/2)/\epsilon\). This term also has zero divergence because \(J_0\) is a constant skew map and \(\langle p,J_0p\rangle=0\). Thus \(d_{g_0}^*\alpha=0\) throughout the raw core and first matching shell. On \(Q<2\) the physical raw curvature has \(\Omega^-=0\), and \(F=I(\Omega)\) obeys
\[
 D_R a=0,\qquad D_L a=-2F,\qquad D_R F=0.
\]
The last equation follows by commutation. These are identities on the whole plateau, including its zero circle. [Original Euler primitive and matching](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres) · [Gerig, Example 1.7](https://arxiv.org/pdf/1905.10938#page=3) · [Taubes, §2, equations (2.2), (2.5)–(2.7)](https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806605523900329985-1806605523900329985-9fa5106dca972fdc95f65c34eac2bf03.pdf#page=3)

The codifferential here is that of Widdows's flat metric. For the compatible metric \(\widehat g=P\sqrt{S}\,g_0\) on the zero-free plateau, \(S\) is the sum of squares of the normalized raw self-dual coefficients. The conformal divergence formula instead gives \(d_{\widehat g}^*\alpha=-\langle\nabla_{g_0}S,\lambda_{\rm raw}^\sharp\rangle/(2S^{3/2})\). At \((0,1/2,1/2,0)\) the pairing equals \(-\lambda(133+16\lambda^2)/192\), with \(\lambda=2^{80}\), so this codifferential is nonzero there. [Core coefficients and compatible metric](../notes/DLP_CORE_BRACKETS_20261201.md#the-unmodified-core-and-its-polynomial-fields)

## Exact matching source on the translated sphere

Write \(\sigma=dx\wedge dy+du\wedge dv\) and \(T=p^\flat\wedge(J_0p)^\flat\). The matching term in \(\Omega\) is exactly \(P[b(Q)\sigma+b'(Q)T]\). The self-dual part of \(T\) is \(Q\sigma/2\), so the left equation acquires the additional term \(-P(2b+Qb')i\) relative to the raw left equation. The right equation becomes
\[
 D_R a=-P b'(Q)\left[i(|Z|^2-|W|^2)+2j(yu-xv)+2k(xu+yv)\right].
\]
Its quaternion norm is \(P Q b'(Q)\), since the squared bracket norm is \((|Z|^2+|W|^2)^2\) and the chosen cutoff is nondecreasing. These are scaled-coordinate component identities. In original Euclidean Cartesian coordinates their differential expressions carry the common additional factor \(\epsilon^{-1}\). [Matched cutoff](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres) · [First-shell tensor](../notes/E22_FIRST_SHELL_PATH_20261129.md#the-square-throughout-the-first-shell)

The actual \(H_+\) is \(|Z|^2+|W-d|^2=2+h_+\), with \(0<h_+<2d^2\) and \(0<d<1/256\). Its extrema of \(Q\) occur at the two real \(W\)-axis endpoints and equal \((\sqrt{2+h_+}\pm d)^2\). The minimum is below 2 and the maximum is strictly between 2 and 4. Consequently the defect is zero where \(Q\le2\) and strictly nonzero on the entire open cap \(Q>2\), since the fixed cutoff satisfies \(b'(Q)>0\) for \(2<Q<4\). This tests the whole boundary with the original matching. On the matched region the projected fields obey \(D_R I(\Omega^+)=D_L I(\Omega^-)\) by the same commutation identity. [Displacement rule and marked boundary](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres)

## Harmonic gauge and its boundary data

For real \(u\) the shift \(\alpha\mapsto\alpha+du\) adds \(\Delta_{g_0}u\) to both Fueter expressions. Thus the imaginary source is invariant under every real exact gauge. Harmonic gauges preserve the complete sourced equations and the Euclidean coclosed condition.

Let \(B=B(c,\rho)\) be the actual affine ball bounded by \(H_+\), with \(c\) the translation along the real \(W\)-axis and \(\rho=\sqrt{2+h_+}\). Let \(f_p\) be the complete physical smooth angular potential used in the signed ball certificate, including its transverse linear term and cutoff. The flat Dirichlet solution is
\[
 u_B(x)=\frac{\rho^2-|x-c|^2}{|S^3|\rho}
 \int_{H_+}\frac{f_p(y)}{|x-y|^4}\,dS_y,\qquad x\in B.
\]
It is smooth up to the boundary and has trace \(f_p\). The physical characteristic \(K\) is tangent, so the corrected boundary action equals \(\alpha(K)+Kf_p\) at every point. Its strict sign is exactly the previously verified sign, with the prescribed field and physical time. The freedom to use arbitrary smooth Dirichlet data leaves the boundary gauge to be supplied independently. The certified cutoff potential is nonconstant, as the original raw primitive has a strictly negative step, and it vanishes on an open subset of \(H_+\). A single harmonic gauge across the whole analytic sphere would have analytic boundary trace, which rules out this trace by the identity theorem. A connected exterior harmonic gauge fixed to the radial one-form on an open end also must have constant potential. The Dirichlet construction is therefore an interior realization of the given tangential action. [Angular potential](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#estimate-to-try-on-the-original-puncture) · [Physical signed certificate and raw adverse step](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#signed-graph-genuine-adverse-passages-and-the-negative-control)

## Real projection on a fixed parametrized ball

Pull back a smooth real closed two-form \(\omega\) to the unit closed four-ball by a fixed smooth ball parametrization. With \(x\) the auxiliary Euclidean coordinates there, the radial primitive is \(\alpha_x(v)=\int_0^1t\,\omega_{tx}(x,v)\,dt\). The homotopy formula gives \(d\alpha=\omega\), including smoothness up to the boundary. Any previously prescribed smooth primitive on the ball may serve as \(\alpha\). Let \(e_1=i,e_2=j,e_3=k\) and encode the coefficients of \(\alpha\) by \(b=\alpha_0+\sum_j\alpha_j e_j\). For \(\mathcal H=h_0+\sum_jh_j e_j\), Widdows's projection is
\[
 4\operatorname{Re}\bar\delta\mathcal H=dh_0+\sum_j I_jdh_j.
\]
In the convention \(I_jdx_0=dx_j\), \(I_jdx_k=-\delta_{jk}dx_0+\sum_\ell\varepsilon_{jk\ell}dx_\ell\), the positive-sign coefficient encoding of this real one-form is exactly \(D_R\mathcal H\). Its scalar coefficient is \(\partial_0h_0-\sum_j\partial_jh_j\), and its \(e_\ell\) coefficient is \(\partial_\ell h_0+\partial_0h_\ell+\sum_{j,k}\varepsilon_{jk\ell}\partial_kh_j\). [Widdows, (6.4)](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=90) · [Widdows, (6.7)](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=92)

Define \(D_R^-U=\partial_0U-\sum_j(\partial_jU)e_j\). The products of distinct quaternion units cancel in pairs, giving \(D_R D_R^-U=\sum_\mu\partial_\mu^2U\). The componentwise Dirichlet solve \(\Delta U=b,\ U|_{S^3}=0\) yields a unique \(U\) smooth up to the boundary. Therefore \(\mathcal H=D_R^-U\) has \(D_R\mathcal H=b\) and projects to the prescribed \(\alpha\) everywhere up to the boundary. The auxiliary flat metric and hypercomplex triple come from the parametrization. This argument works for arbitrary pullback \(\omega\), with the physical boundary, orientation, characteristic and clock taken from the original data. If the marking extends over a two-sided collar, one may solve on a slightly larger concentric ball so the original sphere lies in the interior of the solution domain. The zero Dirichlet data then lie on the larger sphere. [Evans, §6.3.2, Theorem 6](https://www.cs.mcgill.ca/~akroit/math/diffeq/Evans%20Partial%20Differential%20Equations.pdf#page=336)

Let \(\beta_H\) be any real primitive of the induced two-form on the original boundary \(H\). Since \(H^1(S^3;\mathbb R)=0\), write \(\beta_H=\alpha|_H+d_Hg\). Extend \(g\) as a real smooth scalar into the marked collar, constant along the collar coordinate near \(H\) and cut off farther away. Adding that scalar to \(h_0\) realizes exactly \(\beta_H\), because the change in the projection is its ordinary differential. The projected primitive has positive pointwise action precisely when the corresponding real boundary primitive does. As an existence criterion this is equivalent to a strictly positive least invariant mean of \(\alpha(K)\) on this same sphere. Thus the zero-Dirichlet construction with its real slot unaltered retains the original primitive and its raw action. On \(H_-\) even redistribution by the real slot preserves the negative closed-orbit integral, because \(\int_\gamma d_Hg=0\). The same argument applies to every projected primitive satisfying the prescribed real derivative there. [Fixed-boundary signed action criterion](../notes/DLP_HEIGHTS_AND_BOUNDARY_HODGE_20261201.md#selecting-an-exact-primitive-once-the-boundary-is-given) · [Negative orbit with its own period](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#signed-graph-genuine-adverse-passages-and-the-negative-control)
