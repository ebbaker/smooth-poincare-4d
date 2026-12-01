# Inverse on the full frozen logarithmic cylinder

1 December 2026, UTC. Prepared for Edward B. Baker III with OpenAI Codex assistance on frozen baseline 7c644ba. Exact serving model and effort are unavailable. This written M2F-01 E calculation uses the original signed flat gauge rows and the cylinder norms of their completed comparison. The fundamental solution and its use for pointwise Euclidean decay already appear in the A1 scientific proof. Here the kernel gives a bounded two-sided inverse on the entire weighted logarithmic cylinder. [Scientific A1 §3](../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md#3-the-endpoint-estimate-and-exhaustion) · [Marked coefficient comparison](B02_SMOOTH_END_PENCIL_20261130.md) · [Marked norms and formal transpose](B02_ATLAS_JETS_AND_GREEN_20261130.md)

## The signed kernel

Use the raw Cartesian coordinates of the orientation-reversing marked inversion. With the scalar codifferential followed by the three physical negative coefficients, the symbol before the Fourier factor is

\[
\sigma_0(\xi)=
\begin{pmatrix}
-\xi_0&-\xi_1&-\xi_2&-\xi_3\\
-\xi_1&\xi_0&-\xi_3&\xi_2\\
-\xi_2&\xi_3&\xi_0&-\xi_1\\
-\xi_3&-\xi_2&\xi_1&\xi_0
\end{pmatrix}.
\]

Put \(A_j=\sigma_0(e_j)\). The normalized rows of \(D_0=(d^*,\sqrt2P^-d)\) are \(D_0=\sum_j A_j\partial_j\), and the Euclidean formal adjoint is \(D_0^*=-\sum_jA_j^{\mathsf T}\partial_j\). The pinned checks of both products of \(\sigma_0\) with its transpose give \(\sigma_0(\xi)^{\mathsf T}\sigma_0(\xi)=\sigma_0(\xi)\sigma_0(\xi)^{\mathsf T}=|\xi|^2I\). Polarization and commutation of constant partial derivatives give \(D_0^*D_0=D_0D_0^*=\Delta_+ I\) distributionally, where \(\Delta_+=-\sum_j\partial_j^2\). This applies to complex columns by extension of the real matrices. [Signed rows and both products](../../../SmoothPoincare/MasterTwo/WeightedFlatSymbol.lean) · [Identification with the original frozen rows](../../../SmoothPoincare/MasterTwo/WeightedMarkedPencil.lean)

The locally integrable \( \Gamma(x)=1/(4\pi^2|x|^2)\) satisfies \(\Delta_+\Gamma=\delta_0\). For a compact test, integrate by parts on the complement of an \(\epsilon\)-ball. Its inward small-sphere normal derivative of \(\Gamma\) is \(1/(2\pi^2\epsilon^3)\), so the term against the test tends to its value at zero by the sphere area \(2\pi^2\epsilon^3\). The term with the derivative of the test is \(O(\epsilon)\). The distributional first derivatives of \(\Gamma\) equal the pointwise derivatives away from zero, with no additional term because the boundary integrals at radius \(\epsilon\) are \(O(\epsilon)\). Thus the two kernels are

\[
K(x)=D_0^*\Gamma(x)=\frac{\sigma_0(x)^{\mathsf T}}{2\pi^2|x|^4},
\qquad
K^\sharp(x)=D_0\Gamma(x)=-\frac{\sigma_0(x)}{2\pi^2|x|^4}.
\]

Each kernel has operator norm \(1/(2\pi^2|x|^3)\). In particular it is locally integrable. The sign in \(K^\sharp\) also follows from \(K^\sharp(x)=K(-x)^{\mathsf T}\). For \(K\) the two matrix differential identities are \(D_{0,x}K=\delta_0I\) and \(\sum_j(\partial_j K)A_j=\delta_0I\), by the displayed operator products. For \(K^\sharp\), interchange \(D_0,D_0^*\) and use the signed matrices \(-A_j^{\mathsf T}\) of \(D_0^*\). These identities imply left and right convolution inverse laws on smooth compact Cartesian columns by integration by parts in the argument of convolution. [Existing scalar normalization and pointwise use](../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md#3-the-endpoint-estimate-and-exhaustion)

## Weighted cylinder integral

Write \(x=e^t\theta\), \(\theta\in S^3\), and put \(\mathcal D=rD_0\) with the Cartesian coefficient column unchanged. The volume on the full product cylinder is \(d\mu=dt\,d\sigma\), so \(dx=r^4d\mu\). Denote the weighted norms in target and source by

\[
\|f\|_{L^2_\delta}^2=\int e^{-2\delta t}|f|^2\,d\mu,\qquad
\|u\|_{H^1_\delta}^2=\int e^{-2\delta t}
\bigl(|u|^2+|\partial_tu|^2+|\nabla_{S^3}u|^2\bigr)\,d\mu .
\]

All coefficients are complex, and the norms are on the completions of smooth compact cylinder columns. They use the sum of the squares for the real and imaginary columns. Since the differential and kernel have real matrices, this gives the same operator and inverse under the standard identification with the Riesz complexification. In the unscaled Cartesian target the same weight label is \(\delta-1\), since the cylinder target is \(f=rF\). The marked angular formula identifies the last two squared terms exactly with \(|r\nabla_xu|^2\). Choosing a different positive origin for \(t\) multiplies both norms by the same fixed constant. [Checked cylinder derivative](../../../SmoothPoincare/MasterTwo/WeightedCylinderComparison.lean) · [Polar transformation](../../../SmoothPoincare/MasterTwo/WeightedCylinderMeasure.lean) · [Completed complex realization](../../../SmoothPoincare/MasterTwo/WeightedAtlasRealization.lean)

For a smooth compact cylinder target \(f\), set \(F(y)=|y|^{-1}f(\log|y|,y/|y|)\) off zero and extend by zero near zero. The proposed inverse is \(u=K*F\). In cylinder variables the factor from \(dy=|y|^4\,ds\,d\sigma(\omega)\) and \(F=|y|^{-1}f\) is \(e^{3s}\). The degree \(-3\) of \(K\) removes it and gives

\[
u(t,\theta)=\int_{\mathbb R\times S^3}K(e^{t-s}\theta-\omega)f(s,\omega)
\,ds\,d\sigma(\omega).
\]

Conjugate this formula by multiplication by \(e^{-\delta t}\). The absolute kernel is \(e^{-\delta\eta}/(2\pi^2|e^\eta\theta-\omega|^3)\) for \(\eta=t-s\). Both Schur integral bounds are uniform for a fixed \(-3<\delta<0\). Let \(a=\log 2\). For \(\eta\ge a\), \(|e^\eta\theta-\omega|\ge e^\eta/2\), giving a bound \(4\pi^{-2}e^{-(3+\delta)\eta}\). For \(\eta\le-a\), the distance is at least \(1/2\), giving \(4\pi^{-2}e^{-\delta\eta}\). The \(S^3\) angular integral multiplies these bounds by \(2\pi^2\). The two tail bounds after integration in \(\eta\) are \(8e^{-(3+\delta)a}/(3+\delta)\) and \(8e^{\delta a}/(-\delta)\), respectively.

For \(|\eta|\le a\),

\[
|e^\eta\theta-\omega|^2=(e^\eta-1)^2+e^\eta|\theta-\omega|^2
\ge \tfrac14(\eta^2+|\theta-\omega|^2).
\]

The lower bound on the first term follows from \((e^\eta)'=e^\eta\ge1/2\) throughout the interval. Fix either angular direction and write \(\alpha\in[0,\pi]\) for the geodesic angle to the other one. Then \(|\theta-\omega|=2\sin(\alpha/2)\ge2\alpha/\pi\), and the rounded sphere measure is \(4\pi\sin^2\alpha\,d\alpha\) after integrating over the other angular directions. Since \(e^{-\delta\eta}\le8\), the middle piece costs a fixed multiple of

\[
\int_{-a}^{a}\int_{0}^{\pi}\frac{\alpha^2}{(\eta^2+\alpha^2)^{3/2}}\,d\alpha\,d\eta .
\]

This is finite by comparison with the integral of \((\eta^2+\alpha^2)^{-1/2}\) on a bounded two-dimensional half disk. Either integration direction gives the same bounds since \(\eta\) runs over the entire line and the distance expression is symmetric in \(\theta,\omega\). Cauchy–Schwarz in the kernel measure bounds the squared output by the row integral times the integral of the same nonnegative kernel against squared input. Integrating the output and using the column bound gives a bounded operator on the unweighted \(L^2\) space after conjugation. Hence \(\|K*F\|_{L^2_\delta}\le M_\delta\|f\|_{L^2_\delta}\) for some finite \(M_\delta\). These constants are bounded on any fixed closed subinterval of \((-3,0)\), since the two positive denominators have uniform lower bounds there. The same proof with \(K^\sharp\) uses exactly the same absolute kernel.

## First derivatives and the inverse laws on completions

Smooth compact cylinder inputs correspond to smooth compact Cartesian inputs supported away from zero. For these inputs \(K*F\) is smooth, by moving each derivative onto \(F\) in the convolution against the locally integrable kernel. It satisfies \(D_0u=F\) distributionally, and therefore pointwise. Recover a first derivative from this equation by interior estimates on actual Euclidean annuli. Put \(R_j=2^j\) for \(j\in\mathbb Z\), \(u_j(X)=u(R_jX)\), and \(f_j(X)=f(\log R_j+\log|X|,X/|X|)\). The equation there is \(D_0u_j=|X|^{-1}f_j\). Take a fixed smooth radial cutoff \(\chi\) equal to one on \(1\le|X|\le2\), supported in \(1/2<|X|<4\). On the compact column \(\chi u_j\) the exact constant-coefficient energy is \(\|\nabla(\chi u_j)\|_2=\|D_0(\chi u_j)\|_2\), by integration by parts and \(D_0^*D_0=\Delta_+ I\). The product rule bounds the right side by a fixed constant times \(\|f_j\|_{L^2(1/2<|X|<4)}+\|u_j\|_{L^2(1/2<|X|<4)}\). The value part of the local \(H^1\) norm has the same bound. The argument for \(D_0^*\) uses the other product in the same energy identity. [Comparison with the fixed physical annuli](../../../SmoothPoincare/MasterTwo/WeightedRescaledInteriorEstimate.lean)

In this annular comparison \(dt\,d\sigma=|X|^{-4}dX\), \(r\nabla_xu=|X|\nabla_Xu_j\), and \(e^{-2\delta t}=R_j^{-2\delta}|X|^{-2\delta}\). The powers of \(|X|\) are uniformly comparable to constants on the fixed larger annulus. Square the local estimate, multiply by \(R_j^{-2\delta}\), and sum over \(j\in\mathbb Z\). The inner annuli cover the full punctured space up to measure-zero boundaries, and the outer annuli have uniformly bounded overlap. This gives

\[
\|u\|_{H^1_\delta}\le C_\delta(\|f\|_{L^2_\delta}+\|u\|_{L^2_\delta})
\le C_\delta(1+M_\delta)\|f\|_{L^2_\delta}.
\]

Multiply \(u\) by smooth logarithmic cutoffs equal to one for \(|t|\le N\), vanishing for \(|t|\ge N+1\), with derivative bounds independent of \(N\). Weighted integrability of the value and first derivatives implies convergence in \(H^1_\delta\), including the derivative of the cutoff times \(u\). Thus the output belongs to the specified test completion. The kernel construction extends boundedly from smooth compact targets by this estimate. The operator \(\mathcal D\) is bounded \(H^1_\delta\to L^2_\delta\) by its cylinder expression with bounded angular coefficients. The right inverse law follows on each compact target by \(D_0K=\delta_0I\). The left inverse law follows on each compact source by integrating \(K*(D_0u)\) by parts and using \(\sum_j(\partial_jK)A_j=\delta_0I\). The multiplication by \(r\) in the cylinder operator and the division by \(r\) in the convolution input cancel exactly in this application. Both identities hold against every compact cylinder test, which in Cartesian variables has support away from zero. Local convergence in the weighted spaces implies distributional convergence on each such compact set. Continuity on the two completions gives the two inverse laws there.

The inverses at two weights in the strip agree on the intersection of their target spaces as distributions. Truncate a common target in \(t\) to approximate it in both \(L^2\) norms. On each truncated support both weights are bounded from above and below. Smooth approximation on a slightly larger bounded cylinder domain therefore yields a single sequence of compact smooth targets converging in both norms. The inverse images of these common compact targets are the same convolution. Each of their limits in weighted \(H^1\) has the same distribution on compact cylinder tests. This comparison also applies to \(rD_0^*\) with \(K^\sharp\).

For the formal product-volume adjoint, \(d\mu=r^{-4}dx\) gives on compact tests

\[
\mathcal D^\dagger w=r^4D_0^*(r^{-3}w).
\]

Multiplication by \(r^{-3}\) conjugates \(\mathcal D^\dagger\) to \(rD_0^*\) at the complementary physical weight \(\delta^\dagger=-3-\delta\) when the cylinder adjoint uses \(-\delta\). The multiplication is an isometry of the respective \(L^2\) norms and a bounded equivalence of \(H^1\) norms, since the radial derivative of \(r^{\pm3}\) contributes only the constant \(\pm3\) after factoring out the multiplier. The interval \((-3,0)\) is invariant under \(\delta\mapsto-3-\delta\). Applying the \(K^\sharp\) argument therefore gives the isomorphism for this product-volume adjoint on the complementary completion as well. [Product-density comparison](../../../SmoothPoincare/MasterTwo/WeightedCylinderAdjoint.lean)

The full frozen cylinder supplies the exact model inverse required by the checked local-parametrix interface. Realizing the curved compact-core inverse, passing the coefficient perturbation and cutoff terms to the original completed spaces, proving compactness of the commutators, and comparing represented nullspaces across weights are separate obligations. [Single-weight gluing interface](../../../SmoothPoincare/MasterTwo/MarkedSingleWeight.lean)

Lean checks integrability and the exact values of both scalar radial tail integrals with the indicated strict weight inequalities. The lower tail uses the closed ray \( (-\infty,-a]\), whose endpoint has zero Lebesgue measure. The targeted build passed all 2,799 jobs. A separate import checked both signatures and found exactly the axioms propext, Classical.choice and Quot.sound in each. The matrix fundamental kernel, middle Schur bound, annular gain and inverse laws on completions are established by the written calculation above. The pinned versions are Lean v4.35.0-rc3, mathlib c55e6e786f49471c72fbddbec5415808896aec1e and DifferentialGeometry 788efe97894474c032de6dfb1289d515f613d15a. [Scalar tail proof](../../../SmoothPoincare/MasterTwo/FrozenCylinderSchur.lean) · [Pins](../../../lake-manifest.json)
