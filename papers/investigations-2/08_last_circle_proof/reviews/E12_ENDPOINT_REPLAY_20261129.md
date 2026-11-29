# LCP-E12 · Independent replay of the Gerig endpoint obstruction

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen E12 request][request] specifies `gpt-6.2-sol` at ultra effort for bounded execution. Actual serving model and effort are unavailable. Checkout `fe5ddadc2805`, request SHA-256 prefix `dd750a80d021`. Reconstructed from Gerig's arXiv v3 Example 1.7 and the corresponding equations in Taubes's matching construction.

**Verdict.** On the original matched Gerig control, any smooth closed positive endpoint agreeing with the original on a collar of, and outside, the radius-\(\sqrt{2\epsilon}\) ball must have a negative planar coefficient somewhere on the fixed planar disk. At each zero of that coefficient the mixed pairing of the coordinate planes must be invertible with negative determinant. Consequently no endpoint invariant under \(\iota(z,w)=(z,-w)\) on the core can meet those relative conditions. For a general endpoint this is a necessary condition on its mixed pairing. The existence of a nonsymmetric endpoint on this support remains open in this test.

## The disk flux fixed by the seam

Write \(z=x+iy\), \(w=u+iv\), use the complex orientation with positive volume \(\mathrm{vol}=dx\wedge dy\wedge du\wedge dv\), and set \(r_*=\sqrt{2\epsilon}\) for the admissible small \(\epsilon>0\) of the birth model. Let \(B\) be the closed centered radius-\(r_*\) ball, \(S=\partial B\), \(D=B\cap\{w=0\}\), and \(\Gamma=\partial D\) in the counterclockwise orientation of \(D\). Gerig's matched form \(\Omega\) equals a positive multiple \(\kappa\omega_\epsilon\) of the birth form on \(B\), including its boundary by smoothness. The diagonal coefficient of the birth form is \(|z|^2-|w|^2-\epsilon\), and its mixed coefficient is proportional to \(R_Gw-\bar z\bar w\) for the large birth parameter \(R_G\). Hence at every point of the fixed plane in \(B\), as an ambient tensor,
\[
\Omega_{(z,0)}=\kappa(|z|^2-\epsilon)(dx\wedge dy+du\wedge dv).
\]
The original core is invariant under \(\iota\) because each mixed differential product and its coefficient change sign and the diagonal term is invariant. The exact planar integral and the coefficient on the circle \(\Gamma\) are
\[
\int_D\Omega=2\pi\kappa\int_0^{r_*}(r^2-\epsilon)r\,dr
 =\pi\kappa r_*^2(r_*^2/2-\epsilon)=0,
\qquad \Omega(\partial_x,\partial_y)|_\Gamma=\kappa\epsilon>0.
\]
The disk used here ends at the core seam, at radius \(r_*\), with the original zero circle at the smaller radius \(\sqrt\epsilon\). [Gerig, Example 1.7, p. 3][gerig] · [Taubes, §2, (2.2), (2.5), (2.16)][taubes]

Let \(\Theta\) be any smooth closed endpoint with \(\Theta^2/2>0\) in the complex orientation and the specified agreement. Choose independently any smooth primitives \(d\lambda=\Theta\) and \(d\alpha=\Omega\) on \(\mathbb C^2\). On a collar of \(S\) and the connected exterior the difference \(\lambda-\alpha\) is closed, and this region retracts onto \(S^3\). Thus \(\int_\Gamma(\lambda-\alpha)=0\), and Stokes gives \(\int_D\Theta=\int_D\Omega=0\). Moreover, on that region write \(\lambda-\alpha=dF\) and cut off \(F\) towards the core interior. Subtracting the differential of the resulting smooth function gives a primitive of \(\Theta-\Omega\) supported in \(\operatorname{int} B\). The flux computation requires no initial agreement of the primitives.

## The mixed pairing at the sign change

Write the restriction of \(\Theta\) to \(TD\) as \(a\,dx\wedge dy\). Since \(a=\kappa\epsilon\) on \(\Gamma\), it is uniformly positive on a thin inner annulus. The integral of \(a\) is zero, so \(a<0\) at some point in the interior. A path from such a point to the boundary gives at least one interior zero of \(a\). Smoothness and the sign change suffice for this deduction.

Let \(b=\Theta(\partial_u,\partial_v)\), and use the oriented frames \((\partial_x,\partial_y)\), \((\partial_u,\partial_v)\) for the mixed matrix \(M=(m_{ij})\), where a row is indexed by the \(z\)-plane and a column by the \(w\)-plane. The expansion
\[
\Theta=a\,dx\wedge dy+b\,du\wedge dv+
 m_{11}dx\wedge du+m_{12}dx\wedge dv+
 m_{21}dy\wedge du+m_{22}dy\wedge dv
\]
gives \(\Theta^2/2=(ab-m_{11}m_{22}+m_{12}m_{21})\mathrm{vol}=(ab-\det M)\mathrm{vol}\). At every \(a=0\), therefore, \(\det M<0\). This means the mixed pairing identifies one oriented coordinate plane with the other's oriented dual by an orientation-reversing isomorphism.

On the fixed plane, \(d\iota\) is \(+I\) on its tangent and \(-I\) on the \(w\)-plane. Invariance of \(\Theta\) on the core makes the mixed block identically zero on \(D\), which contradicts the required determinant at a zero of \(a\). Pointwise vanishing of the mixed block on the fixed disk is already sufficient. Positivity refers to the ambient four-dimensional volume. Away from the indicated symmetry the restriction to the planar disk may vanish even though the ambient form remains symplectic.

## Which assumptions the proof uses

The flux and positive boundary sign already follow if only the tangential two-form on \(S\) matches. Indeed, primitives taken on a neighborhood of \(B\) then have closed difference on \(S\), so the flux still agrees. Along \(\Gamma\), the \(z\)-plane frame of outward radial and counterclockwise unit tangents is positive, and \(TS\) is spanned by the counterclockwise tangent and the \(w\)-plane. Tangential matching sets \(b=\kappa\epsilon>0\) and forces the counterclockwise row of \(M\) to vanish in that frame. Ambient positivity gives \(ab>0\) there and recovers the needed sign of \(a\). No choice of contact form, chamber current, or path of endpoint forms enters the argument.

Closedness is essential to the flux step. For instance, choose a smooth nonnegative radial bump \(\beta\) supported in \(\operatorname{int} B\) and equal to one on a ball with radius between \(\sqrt\epsilon\) and \(r_*\). Adding \(c\beta(dx\wedge dy+du\wedge dv)\) to \(\Omega\) for \(c>\kappa\epsilon\) gives a smooth positive invariant form on the core with exactly the same seam, when closedness is dropped. The addition makes the diagonal coefficient positive on the fixed disk. Elsewhere in the core the original mixed coefficient is nonzero, since \(R_G>|z|\) and \(w\ne0\). Both the original raw core and the added term belong to the Euclidean self-dual subspace, so nonvanishing gives positive square there. The unchanged exterior is positive.

The zero flux and sign-changing coefficient themselves are compatible with closed ambient positivity in the absence of symmetry. For example, \(\kappa(|z|^2-\epsilon)dx\wedge dy+du\wedge dv+K(dx\wedge du-dy\wedge dv)\) is closed and positive for \(K^2>\kappa\epsilon\), and it has exactly the original planar restriction on \(D\). Its mixed term prevents full seam matching. This checks the scope of the planar argument and leaves the nonsymmetric relative construction undecided. The matching radius also matters for an actual endpoint. Gerig's exterior agrees with \(dx\wedge dy+du\wedge dv\) for radii beyond \(32r_*\), so the latter form itself is an invariant positive closed endpoint if the allowed support extends into that exact exterior. [Gerig, Example 1.7][gerig] · [Taubes, (2.16)][taubes]

[request]: ../research-progress/handoffs/REQUEST_E12_ENDPOINT_REPLAY_20261129.md
[gerig]: https://arxiv.org/pdf/1905.10938v3#page=3
[taubes]: https://doi.org/10.4310/MRL.2006.V13.N4.A6
