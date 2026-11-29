# NSV-B08 · A wider cutoff on the original product face

29 November 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex assistance. Lead serving details unavailable. Working base 7d7a0b949290. Same original outward smooth Riemannian minus sphere, pole chart, \(u_1\), restored background and two marked fillings as [B10](B10_COLLAR_CURRENT_AND_TRACE_ENCLOSURE.md). This derives a tighter global residual for an actual primitive on both \(Y\) and \(M\).

The initial \(1/4\)-ball specifies the metric blow-up and frame. The product-normal functions \(y=(X,Y,\exp_N^{-1}n)\) continue farther on the unchanged product face. On \(\rho=|y|\le7/10\) the planar distance to either inner boundary of the planar face is at least \(3/4-7/10=1/20>1/128\), the rounding width. The outer circle is farther. The spherical latitude is at most \(7/10<\pi/3-5/64\), below the enlarged first and second bands. Thus the unblown metric is exactly the product on an open neighborhood of this whole ball on both \(Y\) and \(M\). The sphere exponential has no cut there. The original conformal factor, including its specified transition, is used throughout. [Physical geometry](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md) · [Original pole prescription](../../../01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md)

In inverted radius take \(a=10/7,\ b=16,\ \epsilon=10^{-6}\), and multiply the continued E24 corrected primitive \(A_*\) by the smooth step of [E15a](E15A_RESTORED_SEED.md), whose derivative is proportional to \(r^{-5}H((r-a)/\epsilon)H((b-r)/\epsilon)\). It vanishes for \(r\le a\), extends smoothly by zero outside the product region, and equals the original \(A_*\) on the full end above \(b\). Let \(t=a^{-2}=49/100\), \(J_*=(1-t/6)^{-1}\). The E15a exact negative coefficients are now evaluated at \(0\le w\le t\). The alternating sine remainder gives \(0\le\operatorname{sinc}\sqrt w-1+w/6\le w^2/120\). Hence the two brackets without their \(c/2,s/2\) factors have absolute values at most \(J_*w^2/36\), and the uncut negative curvature norm is at most \(J_*r^{-4}/72\). The angular factor for the step stays bounded by the same \(K(t)=1+t/9+t^2(11/12+[4(1-t/6)]^{-1})/144\) by its integrated pointwise inequalities. Put
\[
 d_-=(a^{-4}-b^{-4})/4-\epsilon\{a^{-5}+(b-\epsilon)^{-5}\},\quad
 X=(22/7)^2K(t)/(8d_-),\quad Z=(22/7)^2J_*^2/(2\cdot72^2 a^4).
\]
The two-form energy is conformally invariant in dimension four. Young's inequality for the compact cutoff derivative and the corrected bulk plus tail gives
\[
 E^2=\|P^-dA^0\|^2\le(1+1/300)X+301Z<21.886<22 .
\]
The corrected tail from \(16\) still contributes less than \(1.54\,10^{-8}\) by E15a, already included in this sum. The following rational comparisons reproduce the upper bound.

~~~python
from fractions import Fraction as Q
a, b, eps = Q(10,7), Q(16), Q(1,10**6)
t = a**-2
J = 1/(1-t/6)
K = 1+t/9+(t**2/144)*(Q(11,12)+J/4)
dmin = (a**-4-b**-4)/4-eps*(a**-5+(b-eps)**-5)
X = Q(22,7)**2*K/(8*dmin)
Z = Q(22,7)**2*J**2/(2*72**2*a**4)
assert dmin>0 and (1+Q(1,300))*X+301*Z<Q(21886,1000)
~~~

For the actual restored trace at \(3/16\), [E19](E19_FLUX_LOWER.md) and (1) of [B10](B10_COLLAR_CURRENT_AND_TRACE_ENCLOSURE.md) give the coupled enclosures
\[
 2^{-64\cdot 5^{200000}}<F<22,\qquad F\le D_{\min}\le274000^2 F
 <1\,651\,672\,000\,000 .
\]
In particular the trace lies in the zero-centered ball of radius \(\sqrt{22}\) for \(N_W\) and radius \(274000\sqrt{22}\) for \(N_U\), with a strictly positive lower bound in both norms. The Dirichlet ratio enclosure \([1,274000^2]\) contains the strict threshold. Squaring the seed's boundary value would produce zero, which the lower bound excludes for the actual field.

**Native signed samples.** The very same seed extends on \(M\) by zero over the original two caps. Its physical compact and tail residuals agree exactly with the ones above on \(Y\). The [native error identity and shell functional](../../../../master-2/notes/B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md) therefore give explicit two-sided enclosures for the *true native* values \(m_j=\int_S k_\ell\langle L u_1,\gamma\rangle_{\rm E}\) at every admissible radius and center. The projected trial \(Q=P^+dA^0\) vanishes on the whole native shell, so
\[
 |m_j|<\sqrt{22}\,c_0,\qquad c_0^2=24/(5\pi^2\ell^4).
\]
The trial samples and their shell norm are zero. The trial interpolation allowance \(\eta c_1\|Q\|_S\) is zero for any allowed net. The \(c_0E\) allowance remains and includes both residual contributions. The resulting sign enclosure contains zero. Neither a signed minimum nor a positive physical cap margin follows. The native 223-piece cover still uses this one original coefficient on every piece. The existing sufficient end cutoff depends on the actual column constants; positive lower bounds on the other pieces remain outstanding. No transfer of a native average or a signed lower bound from the independent holomorphic collar control was used.
