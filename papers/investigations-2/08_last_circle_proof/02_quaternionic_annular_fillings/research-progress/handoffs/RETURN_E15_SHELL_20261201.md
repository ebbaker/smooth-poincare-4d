# QAF-E15 · Curvature pinching on one coordinate shell

1 December 2026, America/New_York. For Edward B. Baker III with OpenAI
Codex assistance. The E request designates GPT-6.2 Sol/ultra. The exact
serving variant and effort are unavailable to the executing helper.
Geometry baseline **ec84b4dcc674** and E15 rev. 1. This is an exact
local sufficient condition in positive smooth Cartesian coordinates
about the proposed second puncture. [Request](REQUEST_E15_SHELL_20261201.md)
· [Second-puncture scope](REQUEST_E14_SECOND_POINT_20261201.md)
· [Register](../REGISTER.md)

## Hypotheses and conclusion

Let \(x=0\) denote the Cartesian center. Choose \(s>0\) with the closed
ball of radius \(2s\) in the coordinate ball. Let \(A_e\) be the given
smooth real primitive on the punctured ball, \(F_e=dA_e\), and let
\(F_0\) be a constant two-form with positive square for the given
orientation. Take \(\lambda_0=\tfrac12\iota_{E}F_0\), where \(E\) is
the Euler vector field. Use the Euclidean metric of these coordinates.
The operator norm of a two-form is the norm of its skew linear map,
equivalently \(\|F\|_{\mathrm{op}}=\sup_{|v|=|w|=1}|F(v,w)|\).
Write \(m=s_{\min}(F_0)>0\).

On \(s\le r=|x|\le2s\), assume
\[
 \|F_e-F_0\|_{\mathrm{op}}\le\varepsilon,\qquad
 (1+2\pi)\varepsilon<m.
\]
There is a smooth primitive equal to \(\lambda_0\) on an open
neighborhood of \(r\le s\), literally equal to the original \(A_e\)
on an open neighborhood of the outer rim and beyond, and with
positive curvature square on \(r\le 2s\). Any preexisting exterior
positivity and the original outer marking are preserved by that
literal equality.

## Tangential primitive at the inner rim

Let \(\Omega=F_e-F_0\), which is closed, and let \(\omega_s\) denote
its pullback to \(S_s^3\), with the sphere metric induced from the
coordinates. The Haar probability average
\(\int_{SO(4)} R^*\omega_s\,dR\) is rotation invariant by right
invariance of Haar measure. At any point, its value is invariant
under the full isotropy \(SO(3)\) acting on the tangent space.
The Hodge star on that oriented three-space identifies invariant
two-forms with invariant covectors, and the standard \(SO(3)\) action
has no nonzero fixed covector. Hence the average is zero.

For each \(R\) choose a Borel measurable skew logarithm \(B_R\) with
\(\|B_R\|_{\mathrm{op}}\le\pi\) and \(\exp B_R=R\). One construction
uses \(P_-(R)\), the orthogonal projection onto \(\ker(R+I)\), which
is Borel as the limit of
\((I+j(R+I)^{\mathsf T}(R+I))^{-1}\) for integers \(j\to\infty\).
The rotation \(R(I-P_-)+P_-\) has no eigenvalue \(-1\), so it has
its real skew principal logarithm with rotation angles in
\((-\pi,\pi)\), obtained by the continuous principal matrix logarithm
on this domain. This logarithm is zero on \(\operatorname{ran}P_-\).
The latter space has even dimension because \(\det R=1\). Use
Gram–Schmidt on the projected standard basis, retaining the first
nonzero remainder at each step, to choose a Borel orthonormal frame
of \(\operatorname{ran}P_-\). Pair its vectors consecutively in
two-planes and add the skew operator of angle \(\pi\) on each plane.
Both the logarithm and the bound follow on the orthogonal
decomposition.

For \(R_\tau=\exp(\tau B_R)\) and \(X_R(x)=B_Rx\), differentiation
and Cartan's identity give
\[
 R^*\omega_s-\omega_s
 =d_{S_s^3}\int_0^1 R_\tau^*(\iota_{X_R}\omega_s)\,d\tau .
\]
The vector field is tangent to \(S_s^3\) and \(|X_R|\le\pi s\).
The integrand is Borel in \((R,\tau)\), smooth in the sphere variable,
and uniformly bounded with each sphere derivative. This follows
from smooth dependence on the bounded skew operators \(B_R\) and
the compact sphere, with \(\tau\in[0,1]\). Thus differentiation
under the integral is valid to every order. Put
\[
 a_s=-\int_{SO(4)}\int_0^1
            R_\tau^*(\iota_{X_R}\omega_s)\,d\tau\,dR.
\]
The vanishing average gives \(d_{S_s^3}a_s=\omega_s\). Since
rotations are isometries of \(S_s^3\), the curvature bound yields
\(\|a_s\|\le\pi s\varepsilon\) pointwise.

## Radial gauge and literal matching

For \(j_r(n)=rn\) with \(n\in S^3_1\), decompose the pullback
of \(\Omega\) in polar coordinates as \(dr\wedge\eta(r)+\gamma(r)\).
Here \(\eta(r)=j_r^*(\iota_{\partial_r}\Omega)\) and
\(\gamma(r)=j_r^*\Omega\), with \(\partial_r\) the Euclidean unit
radial vector. Closedness gives \(\partial_r\gamma=d_{S^3_1}\eta\)
and \(d_{S^3_1}\gamma=0\). Define the shell one-form \(a\) in
polar coordinates by
\[
 a(r)=j_s^*a_s+\int_s^r\eta(t)\,dt,\qquad a(\partial_r)=0 .
\]
Then \(da=\Omega\), including both tangential and radial components.
In the unit-sphere metric
\(\|j_s^*a_s\|\le\pi s^2\varepsilon\) and \(\|\eta(t)\|\le t\varepsilon\).
Returning to the Cartesian metric at radius \(r\) divides the
tangential covector norm by \(r\), giving
\[
 \|a(r)\|\le\frac{\pi s^2\varepsilon}{r}
       +\frac{\varepsilon(r^2-s^2)}{2r}\le\pi s\varepsilon .
\]
For the last inequality the difference of the two bounds is
\(\varepsilon(r-s)(\pi s-(r+s)/2)/r\ge0\), because \(r+s\le3s\).

The difference \(A_e-\lambda_0-a\) is a smooth closed one-form on
the shell. The shell retracts onto \(S^3\), so its first real
cohomology vanishes and there is a smooth single-valued
\(f\) with \(df=A_e-\lambda_0-a\). Equivalently, integration of
this difference from a fixed point is path independent. This
includes its radial component.

Choose a smooth \(\chi(r)\in[0,1]\), identically zero near \(s\)
and one near \(2s\), with \(0\le\chi'\le2/s\). For example take
\(\chi'\) to be a smooth function valued in \([0,1]\), supported in
\((s,2s)\), equal to one on the central half of the shell, then
normalize by its integral and take the integral from \(s\).
On the shell put
\[
 A=\lambda_0+\chi a+d(\chi f).
\]
It equals \(\lambda_0\) on the inner plateau and
\(\lambda_0+a+df=A_e\) on the outer plateau. Extend with these
same primitives on the two complementary regions. The plateaus
give equality on open collars and a smooth glued primitive. In
particular the prescribed original gauge is recovered on the
outer collar. The center is covered by the Cartesian linear one-form
\(\lambda_0\).

The curvature of this interpolated primitive is
\[
 dA=F_0+\chi\Omega+d\chi\wedge a .
\]
The exact gauge term has zero exterior derivative. For covectors
\(p,q\), the operator norm of \(p\wedge q\) is their parallelogram
area, at most \(|p||q|\), by restricting the skew map to their span.
Hence \(\|d\chi\wedge a\|_{\mathrm{op}}\le(2/s)\pi s\varepsilon\),
and \(\|dA-F_0\|_{\mathrm{op}}\le(1+2\pi)\varepsilon<m\) throughout
the shell. Every skew map on the segment from \(F_0\) to \(dA\)
has smallest singular value at least
\(m-(1+2\pi)\varepsilon>0\). The curvature square therefore keeps
the positive sign of \(F_0^2\). In standard real skew normal form,
the square coefficient is twice the product of the two plane
singular values with the orientation sign. In particular its
coefficient relative to positive Cartesian volume is at least
\(2[m-(1+2\pi)\varepsilon]^2\) on the closed shell.

## Positive punctured control with no pinched shell

Use the inherited local radial-collapse map \(P(x)=|x|^2x\) on
ordinary positive Euclidean coordinates and
\(\sigma=dx^{12}+dx^{34}\). Set \(A_e=P^*(\tfrac12\iota_E\sigma)\).
The map has derivative \(r^2I+2xx^{\mathsf T}\), with radial
eigenvalue \(3r^2\) and three tangential eigenvalues \(r^2\).
Consequently \(F_e=P^*\sigma\) has square \(6r^8d^4x>0\) for
\(r>0\), and its smooth limit at the center is the zero form.

The same control fails the pinching criterion on every dyadic shell,
even if the positive constant \(F_0\) may change with the shell.
Along the ray \(x=re_1\),
\[
 F_e(re_1)=r^4(3dx^{12}+dx^{34}).
\]
The two shell endpoints thus differ by \(45s^4\) in operator norm.
Any \(\varepsilon\) bounding their distances to one \(F_0\) satisfies
\(\varepsilon\ge 45s^4/2\). The value at \(se_1\) also gives
\(m\le\|F_0\|_{\mathrm{op}}\le3s^4+\varepsilon\). The strict
criterion would require \(2\pi\varepsilon<3s^4\), which is
incompatible with the preceding lower bound. This example concerns
the sufficient quantitative test and the limit of its given field.
[Radial-collapse source control](../../research-plan/PLAN.md#the-first-contest-on-a-real-overlap)

The implication is local and gauge independent in its hypothesis.
It presupposes the bound on one physical shell in a positive smooth
coordinate ball about the second puncture. Arranging that bound for
the output of E14 is a further existence problem.
