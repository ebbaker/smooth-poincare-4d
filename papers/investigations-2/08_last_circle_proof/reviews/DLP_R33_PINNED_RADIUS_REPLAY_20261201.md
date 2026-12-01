# E76 · Independent replay of the pinned-radius action bound

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Analytical non-author reconstruction at input HEAD 726be8d23549b549f8fafc3fc5456986183eab08. The [frozen R33 request](../research-progress/handoffs/DLP_R33_PINNED_RADIUS_20261201.md) inspected has SHA-256 e3968514c5f0ebc4a1d6cc9c51ab8b4cb444be7f77c305899582c0f579cbe17d. It specifies Sol 6.2/ultra. Actual serving variant and effort are unavailable. Shared inputs are [R32 revision 2](../research-progress/handoffs/DLP_R32_OFFSET_RETURN_20261201.md), the [fold and central disk](../notes/DLP_B17_FOLDED_DISK_20261201.md), the [R29 radial identity](../notes/DLP_B17_ANNULAR_TWIST_20261201.md#a-whole-radial-band-and-one-turn-returns) and [E66's section and attachment](DLP_B17_ATTACHMENT_GEOMETRY_REPLAY_20261201.md). The argument below was reconstructed without the lead's R33 calculation. This check is the pinned radial comparison on the given smooth oriented Riemannian preparation.

The marked disk and outer edge force a strictly negative physical-time probability with full mass in the open offset annulus. Its mean is controlled by the flux of the physical marked disk, the ratio of the two radial levels and the new true roof. The intermediate inner wall can move under an end loop. The probability follows that wall throughout the turn.

## Edge values after closing each end loop

Let \(I=|y-e|^2/2\), \(I_-=I_e=|e|^2/2>0\), \(I_+=r_2^2/2\) and \(C=\ell(p_*-a)+\Gamma\), \(\Gamma=\ell p_*/8+\pi\delta^2\). The known outward orientation traverses decreasing material \(s\). Write \(\widehat H(s,I)\) for the prescribed radial height away from the end loops, extended on their intervals by \(v(I)\), and put \(U(I)=\int_0^\ell\widehat H(s,I)\,ds\) in increasing limits. The full graph on each end interval has height \(v+l(h-v)\). In the region where \(h\) varies, \(v\) is constant, while outside the support of \(h\) the end Hamiltonian \(h-v\) equals \(-v\). These Hamiltonians commute with \(v\). A complete end interval therefore contributes the \(v\) rotation and a flow of \(h-v\) for time \(\int l=0\). In partial intervals the latter can move a radius. The intermediate maps remain exact area-preserving diffeomorphisms. Over the whole turn the increasing return is rotation by \(U'(I)\) about \(e\), so the actual outward first-hit return in these labels rotates by \(-U'(I)\). The fixed attachment Hamiltonian conjugates this to the physical seam return, preserving the outward direction and section area. The existing embedded first-hit domain and seam clearance apply by the graph hypothesis in R33. At either seam checkpoint both radial edges return to themselves.

The original disk rim at \(y=0\) lies on the displaced radius \(I_-\). Fixing its physical height at \(\delta^4\) along the marked rim pins the radial value \(\widehat H(s,I_-)=\delta^4\) whenever the height is radial. During end intervals the effective replacement is \(v(I_-)=\delta^4\), and the full height at the marked point is also \(\delta^4\) there. The actual characteristic can move away from that point. The fixed marking and Stokes give
\[
 U(I_-)=\ell\delta^4,\qquad U(I_+)=0,\qquad
 \Phi'=\int_{\Delta'}\Omega=-C-\ell\delta^4>0 .
\]
The outer value follows from vanishing near \(I_+\) and from the support of both end terms strictly inside that edge. The inner value uses pointwise preservation of the marked rim and radiality during the non-echo intervals. Knowing only the integrated disk flux without these premises would give no such pointwise statement.

## Physical measure and two wall contributions

Denote by \(Q_s\) the increasing material characteristic map from the seam at 0 to \(s\), and by \(E_s=Q_s(\{I_-\le I\le I_+\})\) the full moving annular section before attachment conjugation. Let \(D(s,y)>0\) be the Gram density of the actual composed embedding in material coordinates, including the same metric on the changed graph and the attachment map. The outward volume there is \(-D\,ds\wedge d^2y\), and the physical outward generator is minus the unit material generator divided by \(D\). Give the seam annulus weight \(I^{-2}\,dI\,d\theta\) and transport it by the characteristic maps. It is invariant under the first-hit map because that map preserves \(I\) and rotates each circle. In unswept graph coordinates the physical suspension is
\[
 D(s,y)\,I(Q_s^{-1}y)^{-2}\,\mathbf 1_{E_s}(y)\,|ds\,d^2y|
\]
divided by its finite positive mass. The area-preserving maps transport the weight in a partial end loop, where the stationary Eulerian density \(I(y)^{-2}\) could fail to be invariant. Equivalently the delay-weighted denominator in launch labels is
\[
 \mathcal T=\int_{I_-}^{I_+}\int_0^{2\pi} I^{-2}T_{\rm phys}(I,\theta)\,d\theta\,dI,\qquad
 T_{\rm phys}(y)=\int_0^\ell D(s,Q_sQ_\ell^{-1}y)\,ds.
\]
Compactness of the embedded graph gives positive finite bounds on \(D\) for the chosen graph. The formula uses the Gram time through both halves, the folds and the attachment transport. Its measure gives zero mass to both edge suspensions, and all its mass to the open moving annulus.

In the fold chart the primitive, up to a single-valued exact function, is
\[
 (a-p_*-H-g+[q,q']/2)\,ds+[y-e,dy]/2 .
\]
The exact term collects the chart gauge, the fold and offset terms, and the primitive change of the attachment Hamiltonian as in R32. On the decreasing-material flight the nonexact integral is \(C+U(I)-I U'(I)\). On a radial interval this follows from \([y-e,J\nabla H]/2=I H_I\). On the inner end-loop region \(v\) is constant and the contribution of \(l(h-v)\) is the integral from zero back to zero in the echo time \(\int l\), including the planar primitive term along that flow. In the \(v\) taper, \(h=0\), the radius is fixed and \(\int l=0\) gives the same cancellation. Thus the calculation keeps the whole moving inner wall through every partial echo. The exact term contributes the actual terminal-minus-initial endpoint for every open arc, including across the two material halves. Its net weighted integral vanishes by the seam measure's invariance.

The signed wall identity in \(I\) is \((U-IU')/I^2=-(U/I)'\). The inner wall has outward normal toward decreasing radius and contributes \(+U(I_-)/I_-\), while the outer wall has outward normal toward increasing radius and contributes \(-U(I_+)/I_+\). To check this against the physical wall, on a radial interval multiply the nonexact height integrand by \(I^{-2}\):
\[
 \big(H-\tfrac12 (y-e)\cdot\nabla H\big)I^{-2}
 =-\tfrac12\operatorname{div}_y\!\big((y-e)H I^{-2}\big).
\]
The signs follow by the two outward planar normals. In a partial end loop the actual transported label weight and actual front must be used. Integrating the complete loop by its signed echo parameter yields the same radial edge formula after retracing. There is no inference from an untransported stationary inner cylinder. The exact normalized mean is
\[
 \int \alpha_{\rm prim}(K)\,d\mu
 =\frac{2\pi}{\mathcal T}
 \left[C\left(\frac1{I_-}-\frac1{I_+}\right)
          +\frac{U(I_-)}{I_-}-\frac{U(I_+)}{I_+}\right] .
\]

## Strict bound and what would change it

Write \(\eta=I_-/I_+\), and let \(\overline T=\mathcal T/[2\pi(1/I_--1/I_+)]\) be the true weighted mean flight time. With the physical edge values this gives
\[
 \int \alpha_{\rm prim}(K)\,d\mu
 =\frac{-\Phi'+\ell\delta^4\,\eta/(1-\eta)}{\overline T}.
\]
The sign is negative precisely when \(\eta<\Phi'/(\Phi'+\ell\delta^4)\), or \(I_+/I_->1+\ell\delta^4/\Phi'\). On the frozen member \(|e|<\delta/512\), \(r_2>R_L=17\delta/32\) give \(\eta<(1/272)^2<1/2\). The thin member has \(\delta^4\le p_*/32\), and the R26 resonance gives \(C/\ell\le13p_*/8-a\). Therefore the signed quantity per weighted turn satisfies
\[
 C+\frac{\ell\delta^4}{1-\eta}\ \le\ \ell(27p_*/16-a)\ <0
\]
since \(p_*\le a/128\). The physical mean divides this bound by \(\overline T>0\). A bound independent of the graph's maximum slope for the magnitude of the physical-time mean is unnecessary. For each graph with the required compact smooth embedding the bound is strictly negative. The argument is independent of the sign of the ordinary uniform-area mean.

With the geometry and weighted rotation argument retained, escaping this witness requires the changed edge values to satisfy \(U(I_-)-\eta U(I_+)\ge -C(1-\eta)\). The fixed disk pins the first term and the cleared outer plateau pins the second. Alternatively the comparison would have to change the annular radius ratio or lose the invariant weighted suspension, for example by genuine mixing across its seam radii. Those possibilities require a new calculation. The present result concerns the end-echo and radial family on the prepared marked ball, with neither a claim for general nonradial mixing nor a recognition statement for an arbitrary smooth homotopy sphere.
