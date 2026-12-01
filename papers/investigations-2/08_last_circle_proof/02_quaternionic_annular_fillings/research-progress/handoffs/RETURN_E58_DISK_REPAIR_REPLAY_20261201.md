# QAF-E58 · Independent replay of the disk repair

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded non-author E58 under B22, checkout **a87852fc3b6c**. The [R20 request](REQUEST_R20_E57_E58_20261201.md), blob **a6e27922b912**, designates gpt-6.2-sol/ultra. Exact serving variant and effort are unavailable. This replay uses the actual E38 held geometry, **472a0bb38806**, and the uniform-band agreement proposed in R20 as a hypothesis. The [lead's disk repair](../../manuscript/disk_repair.tex), inspected at blob **e308f36f89bb**, has the correct curvature sign, support for the original held sets, endpoint gauge and sufficient positivity estimates. The support-based gauge estimate below gives a smaller sufficient constant and a version supported in the original disk.

## Angular gauge

In the original smooth oriented comparator marking, use the physical radius \(r\) and positive angular normal coordinates \(u\in\mathbb R^3\) at the selected free point. Use Euclidean form norms in the \(u\)-frame. Write \(D=A'-B=q\,dr+\alpha_r\) on \(s-e\le r\le s\), with \(D=0\) for \(|u|\ge\epsilon\). A larger angular coordinate disk of radius \(3\epsilon\) lies in the free cone. Let \(F_i=dr\wedge p_i+b_i\) for \(i=0,1\), \(A_0=B,\ A_1=A'\), and set
\[
 \beta_r=b_1-b_0=d_u\alpha_r,\qquad
 M=\sup|\beta_r|,\qquad L=\max_i\sup|b_i|.
\]
These sups use the common band and angular chart. Both \(D\) and \(\beta_r\) have the stated support since equality is of full primitives on the band.

With \(r\) fixed, integrate along the straight rays of the angular coordinates:
\[
 f_0(r,u)=\int_0^1\alpha_r(tu)(u)\,dt,\qquad
 k_r(u)=\alpha_r(u)-d_u f_0(r,u)
       =\int_0^1t\,\beta_r(tu)(u,\cdot)\,dt .
\]
For a constant angular vector \(v\), the difference of \(\alpha_r(u)(v)\) and \(d_u f_0(v)\) comes from integrating the derivative of \(t\alpha_r(tu)(v)\) minus the derivative in \(v\) of the integral for \(f_0\). Their leftover is precisely \(t\,d_u\alpha_r(tu)(u,v)\), giving the displayed sign. With \(\rho=|u|>0\), the \(\beta_r\) support bounds the integral by
\[
 |k_r(u)|\le \tfrac12 M\min(\rho,\epsilon^2/\rho)
       \le \tfrac12\epsilon M.
\]
This uses \(t\le\min(1,\epsilon/\rho)\). Also \(k_r(u)(u)=0\), so \(f_0(r,\cdot)\) is radially constant along each angular ray outside the disk, since \(\alpha_r=0\) there.

Take \(c(r)=f_0(r,2\epsilon e_1)\) for the reference unit direction \(e_1\). The reference point and the argument may be brought to the sphere of radius \(2\epsilon\) by ray constancy for \(|u|\ge\epsilon\). A shortest spherical arc has length at most \(2\pi\epsilon\), and \(|d_u f_0|=|k_r|\le\epsilon M/4\) there. Thus \(|f_0-c|\le(\pi/2)\epsilon^2 M\) on the relevant outer annulus. Let \(\zeta\) equal one on \(|u|\le3\epsilon/2\) and zero for \(|u|\ge5\epsilon/2\), with \(|d\zeta|\le2/\epsilon\). A smooth one-variable cutoff with this derivative bound fits the available interval. The smooth gauge \(f=\zeta(f_0-c)\) extends by zero in the angular coordinates. Since \((1-\zeta)\alpha_r=0\),
\[
 \alpha_r-d_u f=\zeta k_r-(f_0-c)d\zeta,\qquad
 |\alpha_r-d_u f|\le(\tfrac12+\pi)\epsilon M<4\epsilon M
\]
when \(M>0\), with zero bound for \(M=0\). This also implies the lead's \(24\epsilon M\) estimate. The reference value can vary with the physical radius, and no estimate for \(\partial_r f\) is needed.

For a repair whose support must stay in the original disk, define \(G(r,\omega)=f_0(r,2\epsilon\omega)-c(r)\) on the unit angular sphere. Use \(f=f_0-c-\gamma(\rho)G(r,u/\rho)\), with the last term zero for \(\rho\le\epsilon/2\). Take \(\gamma=1\) for \(\rho\ge3\epsilon/4\) and \(|\gamma'|\le8/\epsilon\). Ray constancy gives \(f=0\) for \(\rho\ge\epsilon\); the common literal agreement neighborhood of the rim gives zero on an open collar there for this comparator. The expression is smooth, including at the origin and after extension by zero. The angular differential of the homogeneous extension of \(G\) has norm at most \(\epsilon^2 M/(2\rho)\) because the differential on the radius-\(2\epsilon\) sphere has norm at most \(\epsilon M/4\). Hence
\[
 |\alpha_r-d_u f|
   \le |k_r|+|\gamma'|\,|G|+\gamma\,|d_uG|
   \le (\tfrac32+4\pi)\epsilon M <15\epsilon M
\]
for \(M>0\), again with zero bound for \(M=0\). This version spends more in the uniform estimate and leaves the off-disk radial band literal throughout.

## Interpolation and endpoint gauge

Choose a radial \(\chi\) that changes from zero near \(s-e\) to one near \(s\), with \(\|\chi'\|_\infty\le2/e\). The actual repaired primitive is
\[
 \widetilde A=B+\chi(D-df)+d(\chi f)=B+\chi D+\chi'f\,dr .
\]
It is literally \(B\) at the lower plateau and \(A'\) on the upper plateau, including their radial components. Since \(d(D-df)=dD=F_1-F_0\), its curvature is
\[
 d\widetilde A=dr\wedge\bigl(p_\chi+\chi'(\alpha_r-d_u f)\bigr)+b_\chi,
 \quad
 p_v=(1-v)p_0+vp_1,\quad b_v=(1-v)b_0+vb_1 .
\]
The same sign follows by differentiating \(\chi'f\,dr\), which contributes \(-\chi'\,dr\wedge d_u f\). Positive orientation is \(dr\wedge du_1\wedge du_2\wedge du_3\), and the half-square coefficient is
\[
 [p_\chi\wedge b_\chi]+\chi'[(\alpha_r-d_u f)\wedge b_\chi],
\]
where brackets denote the angular volume coefficient. There are no other terms because four angular covectors or two factors of \(dr\) vanish. The second term has absolute value at most \(8(\epsilon/e)ML\) with the outer cutoff and \(30(\epsilon/e)ML\) with the same-disk gauge. In particular \(\inf_{r,u,v}[p_v\wedge b_v]>48(\epsilon/e)ML\) as proposed suffices for either. The actual product can be evaluated at \(v=\chi(r)\) for a specified ramp and the pointwise norm of \(b_\chi\) used in the error.

The endpoint-only test follows from
\[
 p_v\wedge b_v=(1-v)p_0\wedge b_0+v p_1\wedge b_1
             -v(1-v)(p_1-p_0)\wedge(b_1-b_0).
\]
Thus if \(m=\min_i\inf[p_i\wedge b_i]\), the mixed infimum is at least \(m-\tfrac14\sup|p_1-p_0|\,M\). One may subtract only the supremum of the positive part of the difference wedge divided by four when that coefficient is available. Positive endpoints by themselves allow a negative convex product. In a positively oriented angular frame, \(p_0=du_1,\ b_0=du_2\wedge du_3,\ p_1=-3du_1,\ b_1=-du_2\wedge du_3\) give positive endpoints but a negative mixed coefficient at \(v=3/8\). These are only pointwise data for the algebraic check.

The outer-cutoff gauge may add a radial one-form on \(\epsilon<|u|<5\epsilon/2\) inside the transition band even though \(D=0\) there. Its entire angular support lies inside the larger free cone, which misses the rounded \(C\) at every physical radius. The same-disk variant also retains the entire matched shell off \(U\) during interpolation. Both constructions miss the held central \(J\) by \(e<s/8\) in R20. They preserve \(B\) below the band and recover \(A'\) through the cut. All these agreements are literal on open collars. The original exterior can therefore paste on without changing the original native end, attaching or cap germs. The cut integral is that of \(A'\), equal to the prescribed E38 value. All positivity and agreement conclusions apply to the fixed member if its comparison satisfies the bounds.

## Uniformity on shrinking disks

Use R20's common \(e>0\) and angular coordinates centered at one fixed free point. Suppose the comparison \(p_0,b_0\) are uniformly bounded and their square densities have a uniform positive lower bound there. Suppose also \(b_0\) has a common angular modulus of continuity, uniformly in \(r\). At fixed \(r\) compare \(b_0\) and the smooth fixed \(b_1\) at each \(|u|<\epsilon\) to a rim point within \(2\epsilon\), where the tensors agree in the same frame. This bounds \(M\) by the sum of their moduli at \(2\epsilon\). Consequently \(M\to0\), \(\sup|p_1-p_0|\) stays bounded, and the error in the endpoint test tends to zero while \(m\) stays positive. The repair then succeeds at a finite stage. Alternatively a uniform positive lower bound on the entire mixed coefficient together with bounded \(M,L\) makes the outer-cutoff or same-disk direct error tend to zero without a modulus.

Smoothness for each comparator and flux equality impose no uniform modulus. As a local control on the standard positive ball, pull back its primitive by a radius-preserving angular diffeomorphism \(u\mapsto\epsilon\phi(u/\epsilon)\), with \(\phi\) the identity off the unit ball and a rotation by \(\pi\) near its center. Such \(\phi\) is the flow of a smooth radially cut off rotation field. Put a fixed radial plateau in its flow parameter to keep the map the identity away from the band. At the center of the disk the rotation axis can be perpendicular to both \(p_1\) and the angular metric dual of \(*b_1\). The pullback then reverses \(p_1,b_1\) there while preserving positivity, and the map preserves the cut integral as an orientation-preserving change of coordinates on the cut. The angular derivatives on the band have bounds independent of \(\epsilon\), as do their inverse derivatives. The positive half-square densities of these pullbacks have a common positive lower bound, yet the distance between the affected center and the literal rim tends to zero with a fixed tangential discrepancy. This control tests uniformity of the stated hypotheses and does not evaluate the R20 comparison sequence.

For the fixed native \(A'\), this replay assumes the individual comparators and scalar flux agreement of the R20 construction. The relative extension and relocation estimates supply no bounds on the free-jet data or on the pullback derivatives in the shrinking disk. No common modulus, uniform mixed positivity or finite-stage strict inequality has been measured there. The result is an independent conditional repair test. The [sole register](../REGISTER.md) owns release status.
