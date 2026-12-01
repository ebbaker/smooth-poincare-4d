# QAF-E16 · Independent replay of the second puncture and one-shell criterion

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The request designates bounded GPT-6.2 Sol/ultra. The executing Codex helper has no independently exposed serving variant or effort. Baseline **ec84b4dcc674**, native atlas **e50de55e90f5**. This is an independent reconstruction in the smooth oriented category, followed by comparison with the two frozen returns. [Replay request](REQUEST_E16_PUNCTURE_PINCH_REPLAY_20261201.md) · [E14 request](REQUEST_E14_SECOND_POINT_20261201.md) · [E15 request](REQUEST_E15_SHELL_20261201.md) · [One-ended target](../../research-overview/OVERVIEW.md)

## Original end and one additional point

Fix a closed smooth oriented homotopy four-sphere \(M\), an oriented coordinate marking at \(p\), and the real primitive \(\lambda_\infty=\iota_E\beta/2\) for the chosen physically positive constant form \(\beta\) in inverted coordinates. Let \(X=M\setminus\{p\}\). Choose any ordinary point \(q\) away from a slightly enlarged held tail at \(p\) and write \(V=X\setminus\{q\}\). If only the end germ is fixed, sufficiently far tails avoid any specified \(q\ne p\).

Paths and nullhomotopies in \(M\) can be made to miss the excised points by smooth general position in dimensions one and two. Thus \(X,V\) are connected and simply connected. Local homology for \((M,X)\) has only \(\mathbb{Z}\) in degree four, with the fundamental class mapping to the oriented generator. In the exact sequence of the pair this makes \(X\) acyclic. Together with simple connectivity and CW type this gives contractibility and a smooth oriented cotangent trivialization. For \((M,V)\) there are two local generators in degree four, and the fundamental class maps to \((1,1)\). The exact sequence gives \(H_3(V;\mathbb{Z})=\mathbb{Z}^2/\langle(1,1)\rangle\) and no other positive-degree homology. The linking sphere at \(p\) maps to the image of its local generator, so its inclusion is a homology equivalence and hence a homotopy equivalence between simply connected spaces of CW type.

Choose a physically oriented constant coframe at infinity with \(\beta=e_p^{12}+e_p^{34}\). In the native raw inverted coordinates of B04 this can be \(2^{-1/4}(dx^1,dx^2,dx^3,-dx^4)\). The negative coordinate sign corrects the orientation of inversion. A slightly enlarged closed tail \(B_0\) retracts onto its linking sphere and includes in \(V\) by a collared cofibration and homotopy equivalence. This inclusion admits a retraction by homotopy extension. In a global oriented coframe on \(X\), the transition to \(e_p\) is a \(GL^+(4,\mathbb R)\)-valued map on \(B_0\). Compose it with the retraction and smooth it relative to a smaller closed tail containing the held tail \(B\) in its interior. The approximated map stays in \(GL^+\) and agrees with the smooth transition near \(B\). This produces a global smooth coframe \(e\) on \(V\) with \(\Omega=e^{12}+e^{34}=\beta\) near \(B\).

Let \(a\) be the global one-form obtained from the end primitive by cutoff, with cutoff one near \(B\), and use a torsion-free connection \(\nabla\) to split \(J^1(T^*V)\) into values and bilinear derivatives. The section
\[
 (a,D),\qquad D=\operatorname{Sym}(\nabla a)+\tfrac12\Omega
\]
is a formal smooth first jet with \(D(v,w)-D(w,v)=\Omega(v,w)\). Near \(B\) we have \(da=\beta\), so this is exactly \(j^1\lambda_\infty\), including its covector values. The relation of jets with nondegenerate exterior-derivative symbol is open and invariant under every diffeomorphism for the natural cotangent bundle. Its full relation includes both signs. Starting in the positive-square component fixes that sign throughout a homotopy in the relation.

Eliashberg–Mishachev, Theorem 7.2.4, printed p. 64, applies to this open invariant relation on the open base with a closed held subset, when every component of the complement has an exit to infinity. Section 6.2C, printed p. 59, fixes a neighborhood of the held set for the relative deformation of a section initially holonomic there. Section 4.5, printed p. 42, describes the exit condition by removing a neighborhood of the held set. These passages were checked in the original 2002 book text. In this application \(V\setminus B\) is connected by rerouting paths around the \(p\)-ball along its connected boundary collar and behind \(q\) in a coordinate ball. Its unique component contains a punctured coordinate ball at \(q\), and a ray to \(q\) leaves every compact subset of \(V\). The same argument holds after slightly enlarging \(B\). This yields \(j^1 A_e\) for a global smooth \(A_e\) on \(V\), with \(F_e=dA_e\) and \(F_e^2>0\) everywhere and literal equality \(A_e=\lambda_\infty\) on the held tail. Upon restoring \(q\), the free component has compact closure in \(X\) within the compact exterior of the \(p\)-ball, and there is no exit. The relative theorem supplies no estimate near \(q\). [Primary book, §§4.5, 6.2C and Theorem 7.2.4](https://www.nzdr.ru/data/media/biblio/kolxoz/M/MD/MDdg/Eliashberg%20Y.%2C%20Mishachev%20N.%20Introduction%20to%20the%20h-Principle%20%28AMS%2C%20Graduate%20Studies%20in%20Math.%2C%20vol.%2048%2C%202002%29%28216s%29_MDdg_.pdf#page=78) · [Book DOI](https://doi.org/10.1090/gsm/048)

## Optional fixed native cap germs

In the original minus Miller–Schupp exterior, \(q=((0,3),e_3)\) is a point of the product sphere face, clear of the rounding and both attaching bands. Its planar outer clearance is one and the distance to each hole circle is greater than \(3/4\). The native marked tail at \(p\) and both enlarged native caps can be chosen disjoint from \(q\) and mutually disjoint. On each cap prescribe the pullback model \(J_i((a,b),n)=((2+a)n,b)\). Its volume Jacobian is \((2+a)^2>0\) in positive Cartesian disk coordinates followed by outward sphere area. The map extends over a signed exterior collar by \((a,b)=(1+s)m(t)\) with \(2+a>0\). Its pullback coframe and primitive of a standard positive constant form there are smooth and exact.

The transition from the previous global \(e\) to each prescribed coframe on an enlarged cap is a map to \(GL^+(4,\mathbb R)\). The enlarged cap retracts onto \(S^2\); the target is connected and \(\pi_2(GL^+)=\pi_2(SO(4))=0\) from the \(S^3\times S^3\) double cover. Each transition is nullhomotopic to the identity. Apply its smooth nullhomotopy with parameter zero near the cap and one near the edge of the enlargement, so the corrections vanish outside their disjoint supports. Cut off each local primitive and add it to the end primitive to obtain the underlying \(a\). The same formula for \(D\) gives actual prescribed jets near all the held pieces.

Each cap has a connected boundary \(S^1\times S^2\). A transverse path crossing one of the compact held pieces can be replaced on the run through that piece by a path along its boundary pushed into its exterior collar. These collars are disjoint from the other held pieces and \(q\). This works also for the linking sphere of the held tail. After removing \(q\) the free region remains connected and has the previous exit across the puncture. The same assertions hold when the held neighborhoods are thickened slightly. With \(q\) restored the free region again has compact closure and fails the exit hypothesis. With \(q\) removed the relative theorem fixes the three entire primitive germs. This argument uses the chosen global positive pullback coframes on the enlarged caps and holds the three disjoint pieces alone. The connecting exterior is free, including the incoming trace away from the prescribed charts. It is an existence argument for that exterior. [Original cap, seam and product charts, atlas §§1–4](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md) · [Fixed-trace obstruction](RETURN_E07_CAP_REPLAY_20261201.md)

## Euclidean shell estimate and literal gluing

Use positive Cartesian coordinates at \(q=0\). Put \(r=|x|\), take a closed shell \(s\le r\le2s\) in the coordinate ball, and put \(\Omega=F_e-F_0\) for a positive constant two-form \(F_0\). The norm below is the Euclidean operator norm of a two-form's skew map. Assume \(\|\Omega\|_{\rm op}\le\varepsilon\) on the shell.

On \(S_s^3\) let \(\omega\) be the restriction of \(\Omega\). The Haar probability average of \(R^*\omega\) for \(R\in SO(4)\) vanishes, since the isotropy group \(SO(3)\) at each point has no nonzero invariant tangential two-form. For almost every \(R\) the real skew principal logarithm \(L_R\) exists and has operator norm at most \(\pi\). The omitted locus \(\det(R+I)=0\) has Haar measure zero as the zero locus of a nonzero analytic function on the connected group. It is harmless to define the integrand arbitrarily on that null set, or to extend the logarithm measurably there by pairing an orthonormal basis of the even-dimensional \(-1\) eigenspace in rotation planes. Use \(R_\tau=\exp(\tau L_R)\) and \(X_R(x)=L_R x\). Cartan's formula for a closed form gives
\[
 R^*\omega-\omega
 =d\int_0^1 R_\tau^*(\iota_{X_R}\omega)\,d\tau .
\]
The integrand is measurable in \(R,\tau\) and smooth in \(x\). All \(x\)-derivatives are bounded uniformly on the compact sphere for rotations and \(\|L_R\|\le\pi\). Thus taking the negative average of the right-hand homotopy integrals gives a smooth \(a_s\) with \(da_s=\omega\) and \(\|a_s\|\le\pi s\varepsilon\) in the radius-\(s\) sphere metric.

Pull back by \((r,n)\mapsto rn\) and decompose \(\Omega=b(r)+dr\wedge c(r)\) in unit-sphere coordinates. Closedness gives \(\partial_r b=d_{S^3}c\). The norm of \(c(r)\) in that metric is at most \(r\varepsilon\), since the tangential input vector is scaled by \(r\). Pull \(a_s\) back to the unit sphere and extend as
\[
 a(r)=j_s^*a_s+\int_s^r c(t)\,dt,\qquad a(\partial_r)=0 ,
\]
where \(j_s(n)=sn\). Then \(da=\Omega\) including the radial component. Returning to physical Cartesian norms divides the tangential covector norm by \(r\), yielding
\[
 \|a(r)\|\le
 \varepsilon\left(\frac{\pi s^2}{r}+\frac{r^2-s^2}{2r}\right)
 \le\pi s\varepsilon .
\]
The last inequality follows by factoring the difference as \(\varepsilon(r-s)(\pi s-(r+s)/2)/r\) and using \(r+s\le3s\).

Let \(\lambda_0=\iota_E F_0/2\), with \(d\lambda_0=F_0\). The smooth shell one-form \(A_e-\lambda_0-a\) is closed, including its radial component. Since the shell retracts onto \(S^3\), this is \(df\) for a smooth single-valued \(f\). Choose a smooth monotone cutoff \(\chi(r)\) equal to zero near \(s\) and one near \(2s\), with \(\sup|\chi'|\le2/s\). For example smooth a linear ramp of width \(3s/4\) contained strictly inside the shell. The primitive
\[
 A=\lambda_0+\chi a+d(\chi f)
\]
is literally \(\lambda_0\) on the inner plateau and \(A_e\) on the outer plateau. Extend it by those same primitives. The exact term contributes no curvature, so \(dA=F_0+\chi\Omega+d\chi\wedge a\). A wedge of two covectors has skew operator norm equal to their parallelogram area, hence bounded by the product of their norms. Therefore \(\|dA-F_0\|_{\rm op}\le(1+2\pi)\varepsilon\). If this is strictly less than \(m=s_{\min}(F_0)\), then the segment from \(F_0\) to \(dA\) has each least singular value at least \(m-(1+2\pi)\varepsilon>0\). The positive sign persists throughout the shell and its square density is at least \(2[m-(1+2\pi)\varepsilon]^2\) in positive Cartesian volume. The Cartesian center carries the constant \(F_0\), and the literal outside primitive, including any held end or disjoint cap, is preserved.

For the scaled collapse map \(P_\mu(x)=\mu |x|^2x,\ \mu>0\), take \(A_e=P_\mu^*(\iota_E\sigma/2)\) with \(\sigma=dx^{12}+dx^{34}\). The derivative has radial and transverse eigenvalues \(3\mu r^2\) and \(\mu r^2\). Thus \(F_e^2=6\mu^4 r^8 d^4x>0\) off the center, with zero curvature at the center. In these Cartesian coordinates \(F_e(2x)=16F_e(x)\) as coefficient matrices. For a dyadic shell and any constant \(F_0\ne0\), the two points \(x,2x\) with \(|x|=s\) force
\[
 15\|F_0\|_{\rm op}\le
 16\|F_0-F_e(x)\|_{\rm op}+\|F_e(2x)-F_0\|_{\rm op}
 \le17\varepsilon .
\]
This contradicts \((1+2\pi)\varepsilon<s_{\min}(F_0)\le\|F_0\|_{\rm op}\). Even allowing \(F_0\) and \(s\) to vary, this positive punctured field has no shell satisfying the sufficient test in the fixed coordinates.

## Equivalence with the original end alone held

Fix \(M,p\), the original end marking and specified radial primitive on the held end, and any \(q\) with a positive coordinate ball disjoint from that held set. The following two existence conditions are equivalent for these fixed data.

1. There is a smooth global primitive \(A\) on \(X=M\setminus\{p\}\), with positive curvature square everywhere and literal equality to \(\lambda_\infty\) on the held end.
2. There exist a smooth primitive \(A_e\) on \(V=M\setminus\{p,q\}\) with positive curvature square everywhere and the same held end, a constant positive \(F_0\) in the \(q\) coordinates, and \(s,\varepsilon\) satisfying the shell inequality above in that ball.

The shell interpolation proves \(2\Rightarrow1\). For \(1\Rightarrow2\), take \(A_e=A|_V\) and take \(F_0=dA(q)\) as a constant in the chosen coordinates. Uniform continuity at \(q\) gives the pinching inequality for sufficiently small shells, with \(s_{\min}(F_0)>0\). These arguments work for any eligible prescribed \(q\); allowing an existential \(q\) gives the same equivalence. The form and shell are existential in condition 2. The relative theorem proves only the twice-punctured field existence and places no pinching requirement on its germ. A claim that its output satisfies the inequality from positivity alone is false even locally in fixed coordinates.

If the two native cap primitives are also prescribed and held, and the shell is disjoint from them, the same equivalence holds with those *same* prescribed cap germs included in both conditions. A one-ended witness for the original end alone need not carry the additional cap data. In particular preservation of the explicitly forbidden transported trace from the native second seam is a different requirement from fixing a positive pullback primitive on that cap.

## Frozen return comparison

The two author-final SHA-256 prefixes are **48603ce34c79** (E14) and **56c1e2aeefc62** (E15). E14 agrees on both homotopy calculations, formal and genuine jet comparison, exact preservation of the held germ, and connected-complement exits with and without the optional chosen cap data. E15 agrees on the rotation estimate, radial norm, gauge and curvature transition, strict square, and failure of the sufficient pinching test for the collapse example. The alternative ray estimate above is homogeneous under the scale \(\mu\). The precise fixed-input equivalence follows by combining the shell lemma with restriction of a one-ended witness. No material discrepancy or sign correction was found. [E14](RETURN_E14_SECOND_POINT_20261201.md) · [E15](RETURN_E15_SHELL_20261201.md)
