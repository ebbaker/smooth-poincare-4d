# DLP-E10 · Independent replay of the adapted height

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded packet requested GPT-6.2 Sol/ultra. Actual serving variant and effort are unavailable. Base \(6945e9e9c890\). Inputs are the [frozen request](../research-progress/handoffs/DLP_R07_ADAPTED_HEIGHT_REQUEST_20261201.md) (SHA-256 prefix b25969add554), the [matched Gerig control](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md) (e6edd1af3b87), [Dirac conventions](../brainstorm/notes/DIRAC_EQUATIONS_FOR_THE_LIOUVILLE_PRIMITIVE_20261201.md) (270ea4780016), and the [fixed-polar adjoint estimate](DLP_MIXED_GAP_REPLAY_20261201.md) (41f121466ede).

On a collar of the same marked sphere \(H\), there is a compatible \(J\) and a smooth height \(h\) with \(dd^c_Jh=\Omega\) and \(H\) a regular outward-increasing level exactly when there is an outward-positive primitive of \(\Omega|_H\). The correspondence recovers the positive translated control from its previously certified primitive and excludes a regular outward-increasing level on the negative control. Compatibility of \(J\) is allowed to vary in this equivalence.

## Contact trace and adapted height

Let \(H=\partial V\) with the outward orientation of its parametrized smooth ball in the oriented puncture, and let \(\Omega=d\alpha\) be the original smooth form, symplectic on the collar with \(\Omega^2/2>0\). Fix the original positive physical volume \(\nu\) on \(H\) and \(\iota_K\nu=\Omega|_H\). Suppose \(d_H\gamma=\Omega|_H\) and \(\gamma(K)>0\). The closed difference \(\gamma-\alpha|_H\) is \(d_H f_H\), since \(H\cong S^3\). Extend \(f_H\) to a smooth \(f\) supported in a collar away from the marked end. Then \(\beta=\alpha+df\) extends \(\gamma\) as a trace and \(d\beta=\Omega\). The same argument applies to a specified collar carrying a primitive with that trace, since its first real cohomology also vanishes.

Define \(Y\) by \(\iota_Y\Omega=\beta\). On \(H\) the identity
\[
  (\iota_Y(\Omega^2/2))|_H=\gamma\wedge d_H\gamma
      =\gamma(K)\nu
\]
proves outward transversality. Since \(\beta(Y)=0\), Cartan's formula gives \(\mathcal L_Y\beta=\beta\). On a sufficiently small two-sided collar the flow map \((t,x)\mapsto\phi_Y^t(x)\) exists and is an embedding, by transversality and compactness of \(H\). In these coordinates \(\beta=e^t\gamma\) and \(\Omega=d(e^t\gamma)\), where \(\gamma\) is pulled back from \(H\). The \(dt\) component of \(\beta\) vanishes by \(\beta(Y)=0\).

Let \(R_\gamma\) be the Reeb field, and choose a smooth complex structure on \(\xi=\ker\gamma\) compatible with \(d_H\gamma|_\xi\), for example by the polar construction with an auxiliary metric on that plane bundle. Choose \(J\partial_t=R_\gamma\), \(JR_\gamma=-\partial_t\), and use the preceding complex structure on \(\xi\) along the flow. The two summands \(\langle\partial_t,R_\gamma\rangle\) and \(\xi\) are symplectically orthogonal, with \(\Omega(\partial_t,R_\gamma)=e^t>0\). Hence \(J\) is \(\Omega\)-compatible and gives \(g_J(u,v)=\Omega(u,Jv)\). For \(h=e^t\),
\[
 d^c_Jh=-dh\circ J=e^t\gamma=\beta,\qquad dd^c_Jh=\Omega .
\]
In particular \(H=\{h=1\}\) is regular with \(dh(Y)>0\). The construction chooses \(J\) from the already signed primitive. The underlying contact-type criterion is classical. [McDuff, §5, Thm. 5.2 and Note 5.3](https://www.numdam.org/article/AIF_1987__37_1_107_0.pdf#page=18)

Conversely, let \(dd^c_Jh=\Omega\) for any \(\Omega\)-compatible \(J\) on the collar, and set \(\beta=d^c_Jh\). The outward Liouville field is \(\nabla_{g_J}h\), by \(\Omega(\nabla h,v)=-dh(Jv)\). Write \(n_J\) for the outward \(g_J\)-unit normal. Direct contraction gives
\[
 \beta(K)=dh(n_J)\,\frac{(\iota_{n_J}(\Omega^2/2))|_H}{\nu}.
\]
The ratio of the two oriented volume forms is positive. An outward-increasing regular level gives strict positivity, and a regular level with outward-decreasing height gives strict negativity. For a general \(h\), the normal derivative is the sign to check. The equation by itself permits normal derivatives of either sign at a prescribed point. For example in a Euclidean flat collar with standard \(J\), adding a linear function to \(r^2/4\) leaves \(dd^c_Jh\) fixed and can reverse its normal derivative at a point of the sphere.

## Scalar phase, original clock and the two controls

For the specified operator \(D_\alpha=\sqrt2(\bar\partial_{J,\alpha}+\bar\partial^*_{J,\alpha})\), the scalar equation is \(\bar\partial_{J,\alpha}q=0\) with \(\bar\partial_{J,\alpha}=(d-i\alpha)^{0,1}\) on functions. In the chosen gauge \(\beta=\alpha+df\), take \(q=e^{-h-if}\). Indeed \((d-i\alpha)q/q=-dh-i\beta\), whose \((0,1)\) projection is zero since \((d^c_Jh)^{0,1}=i(dh)^{0,1}\). Conversely, for \(q=e^{-h+i\theta}\) the real identity is \(\beta=\alpha-d\theta=d^c_Jh\). A nowhere-zero scalar on the whole collar has a real phase lift because its \(H^1\) with integer coefficients is zero. The same holds on the specified shell if it is capped by the given two balls to a simply connected homotopy sphere. This concerns the projected Dirac-type operator given in the proposal, using its scalar component and the fixed twist.

On \(H\), the original physical field satisfies \(K=\gamma(K)R_\gamma\), since \(K\) and \(R_\gamma\) are positively collinear and \(\gamma(R_\gamma)=1\). The parameter \(t\) above is Liouville flow time off \(H\). The contact normalization and \(g_J\) define the scalar equation while the original \(\nu,K\) define every boundary mean and period used in the comparison.

On the fixed outward translated \(H_+\), the certified trial-loop gauge gives \(\gamma(K)>0\) on its whole physical boundary. It supplies the input for the construction even though the fixed polar structure excludes a pure scalar solution on its core patch. On the matched \(H_-\), any trace differing from \(\alpha|_H\) by an exact gauge has the original negative action on the same closed physical characteristic. Its negative integral contradicts any everywhere-positive trace of an adapted defining height. The obstruction concerns that outward boundary condition on the fixed sphere. [Positive gauge and negative physical orbit](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md) · [Independent controls and fixed-polar calculation](DLP_CONTROLS_REPLAY_20261201.md)

## Extension of compatible structure and extension of the equation

The gauge \(f\) can be kept supported away from the end so that the prescribed radial \(\alpha\) there remains fixed. On the end, \(J_{\rm std}\) and \(h_{\rm flat}=r^2/4\) give \(d^c h_{\rm flat}=\alpha_{\rm radial}\), a positive outward Liouville field \(r\partial_r/2\), and the positive real scalar \(e^{-r^2/4}\). The adapted inner and standard outer germs of compatible \(J\) extend to a common compatible structure on the symplectic shell. Glue the corresponding positive metrics using smooth cutoffs, with a shell background metric where needed. For the resulting metric \(g\), take \(A\) defined by \(g(Au,v)=\Omega(u,v)\) and \(A(-A^2)^{-1/2}\); the polar construction returns the prescribed \(J\) on both germs. Smooth functions with the prescribed height germs can also be extended, using cutoffs and additive constants if desired. These extensions guarantee \(d^c_Jh=\alpha+df\) on the two germs. Equality on the intervening shell is a further differential requirement.

A compact shell with such an exact height, no critical points, regular constant values \(c_{\rm in}<c_{\rm out}\) on its two boundaries, and no other boundary is parametrized by the flow of \(\nabla h/|\nabla h|^2\) from its inner level. Compactness gives existence up to the actual boundary levels, and \(dh(\nabla h/|\nabla h|^2)=1\) makes the resulting parametrization a product. The same uniform nonvanishing gives finite inward gradient passage. A short contact collar supplies this control only over its own width. Within the prescribed Riemannian conformal class, the normalized self-dual direction fixes the compatible polar \(J\), since conformal rescaling multiplies \(A\) and \((-A^2)^{1/2}\) by the same factor. The adaptation uses auxiliary metric freedom while keeping the marked form and end.

## Separation from the fixed polar structure

Take the fixed polar structure \(J_0\) and its compatible reference metric in a common symplectic patch \(U\). Let \(K_\rho\Subset U\) be the compact adjoint test support and \(c_\rho>0\) the bound from E04, valid for all smooth \(h\) and \(\beta\) with \(d\beta=\Omega\) on \(U\). If \(dd^c_{J_{\rm new}}h=\Omega\) on the same patch, insert \(\beta=d^c_{J_{\rm new}}h\) into that test. Since \(d^c_{J_{\rm new}}h-d^c_{J_0}h=-dh\circ(J_{\rm new}-J_0)\), this gives
\[
 c_\rho\le \|dh\|_{C^0(K_\rho)}
              \|J_{\rm new}-J_0\|_{C^0(K_\rho)}
\]
with both norms taken in the fixed reference metric, using its operator norm for the second factor. A numerical bound on \(\|dh\|\) would turn this into a uniform difference bound for \(J\). [Adjoint estimate and its hypotheses](DLP_MIXED_GAP_REPLAY_20261201.md#the-compactly-supported-test)

There is a separate finite-jet exclusion. At a chosen full-rank interior point, select two smooth sections \(X(J),Y(J)\) of the real Nijenhuis image from fixed coordinate-field pairs. They may be multiplied by fixed nonzero smooth factors to agree with the reference calculation. The Nijenhuis tensor depends on the first jet of \(J\); the determinant formed from \(X,Y,[X,Y],[X,[X,Y]]\), or the corresponding length-three bracket with \(Y\), depends continuously on the third jet. Nonzero determinant persists at the specified point under a sufficiently small \(C^3\) perturbation, and then on an open neighborhood for the smooth new structure. For a compatible \(J\), the \((0,2)\) equation forces \(dh\) to kill the Nijenhuis image. It therefore kills those brackets as well, so a pure height on that neighborhood would have \(dh=0\) and hence \(dd^c_Jh=0\), contradicting \(\Omega\). This jet condition depends on the chosen point and reference data and is independent of any bound on the height. [Rank and scalar obstruction](../notes/DLP_CORE_BRACKETS_20261201.md#consequence-for-the-scalar-equation)
