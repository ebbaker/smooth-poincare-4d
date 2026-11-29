# Two exterior cutoffs and a necessary annular moment on the marked first column

29 November 2026, America/New_York. For Edward B. Baker III with OpenAI Codex assistance. Selected lead retained, exact serving variant and effort unavailable. Base `7088ed5` with the [issued specifications](../research-progress/handoffs/REQUEST_M2_EXTERIOR_AND_INTERLEAVED_JOIN_20261129.md), the [original signed comparison](B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md) and its [all-radius replay](../reviews/E27_ALL_RADII_REPLAY_20261129.md). The metric, puncture, framed cap identifications, physical orientation and pole coefficient $u_1$ are those of the smooth Riemannian B04 pilot.

## Exterior and native cap

On the retained product face write $(\rho,\alpha)$ for planar polar coordinates, $(\phi,\vartheta)$ for the unit sphere, $D=\rho^2+2(1-\cos\phi)$, and $R^2=\rho^2+\phi^2$. Let $S$ be the flat-ended normalized step of the preceding trial. Put
\[
 \begin{split}
 K&=\rho^2d\alpha-\sin^2\phi\,d\vartheta,\qquad
 f=-1/(4\sqrt2D),\\
 d^c g&=\rho g_\rho d\alpha-\sin\phi\,g_\phi d\vartheta,\qquad
 d^c f=K/(2\sqrt2D^2),\\
 \chi&=1-S(8\rho-1),\quad \kappa=1-S(8\rho-4),\quad
 M=\kappa K/(2\sqrt2).
 \end{split}
\]
The exterior on $R\ge1/2$ is
\[
 A_{\lambda,\tau}=\chi d^c f + \lambda f d^c\chi+\tau M,
 \qquad \lambda,\tau\in\mathbb R .
\]
At $\lambda=1$ the first two terms are the scalar potential cutoff $d^c(\chi f)$. At $\lambda=0$ only the primitive is cut off. The mode $M$ reaches the incoming mark and changes its boundary integral. Both parameters are global constants. On $R\le1/4$ use exactly the corrected first-column primitive $A_*$; on $1/4<R<1/2$ use $(1-S(4R-1))A_*+S(4R-1)A_{\lambda,\tau}$. The explicit sphere exponential coordinates of the marked chart extend to that ball on the original product face, disjoint from tubes and corners. The support elsewhere lies in $\rho\le5/8$, so the primitive extends by zero across the other exterior faces. These cutoffs preserve the exact corrected asymptotic field on the full end, including $r\ge32$. There its squared chiral residual is bounded above by $49\pi^2/(20000\cdot32^4)$. [Pole formulas and normalization](E24_COUPLED_END_20261129.md) · [Atlas](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md)

For an explicit smooth trial, on the first cap and band keep zero through $s=1/8$ and blend to the new exterior by $s=3/16$. On the second cap use the Cayley primitive $C=F^*(\iota_Z\gamma/2)$ through $s=1/16$ and join smoothly to the pulled-back exterior by $s=1/8$, with the original steps. It has signed trial moments exactly one on the native shell, and it retains their covering allowance $\eta c_1\|Q\|_{L^2(S_0)}$. The following rejection also allows every smooth filling with the same tangential boundary primitive up to exact gauge. Write $E^2=\|P_h^-dA\|_2^2$, $Q=P_h^+dA$. The comparison subtracts $c_0 E$ with the compact and tail energies **added inside its square root**, as well as the covering allowance. A lower bound on the compact part alone can disqualify the whole trial.

Let $s=1/8$ or $3/16$, and $U_s$ be the actual second cap through this exterior mark. Restore the solid cradle $W_s$ using the same framed parametrization. Their outward orientations agree. Write $\mathcal F_s=\int_{\partial U_s} A\wedge dA=\int_{W_s} dA_{\lambda,\tau}\wedge dA_{\lambda,\tau}$. For every admissible radius $0<\ell<e^{-1}(1-e^{-1/16})$, finite seam net with verified covering radius, and constant unit flat self-dual test form, a strictly positive charged bracket would require
\[
             \mathcal F_s >44{,}799 E^2 \ \ge\ 44{,}799 E_{\rm ext}^2 .
\]
Here $E_{\rm ext}^2$ may use just the two disjoint exterior patches below. Translation of the trial kernel, paid for with the actual net allowance, gives the bound at arbitrary seam points. The 44,800 disjoint balls inside $U_s$ would each carry more than $E^2$ of $Q$-energy. Stokes subtracts at most $E^2$ in $U_s$. This also applies when the trial is freely replaced inside the larger mark. [Packing and translation](../reviews/E27_ALL_RADII_REPLAY_20261129.md)

## Primitive cutoff

At $\lambda=0$ the signed flux is quadratic in $\tau$. At the native outer mark the independently computable coefficient upper bounds are $13/64000,19/8000,3/500$, respectively. Their signs and a positive lower bound on the quadratic coefficient are derived by averaging over the actual marked slots. On $1/8\le\rho\le1/4, 1/2\le\phi\le3/4$, the mixed negative-chiral coefficient is $-\chi'\sin\phi/(4D^2)$, independent of $\tau$. On $1/3\le\rho\le1/2$ in the same latitude band only the mode remains, with diagonal coefficient $\tau(1+\cos\phi)/2$. The two integrals give $E_{\rm ext}^2>(1+\tau^2)/8$, while even the larger-mark absolute flux is below $14(1+\tau^2)$. Every amplitude fails the preliminary test. This test changes the whole field on the former northern diagnostic patch. [Signed flux](E28_NORTH_BLEND_CRADLE_FLUX_20261129.md) · [Independent proof](../reviews/E29_NORTH_CUTOFF_AND_EXTERIOR_MODE_REPLAY_20261129.md)

## Scalar cutoff and arbitrary interpolation between the two

For an axisymmetric primitive $a\,d\alpha+b\,d\vartheta$ on the product face the diagonal ASD coefficient is
\[
 L=\frac{1}{\sqrt2}\left(\frac{a_\rho}{\rho}
                    -\frac{b_\phi}{\sin\phi}\right).
\]
The scalar cutoff at $\lambda=1$ cancels the preceding mixed defect exactly, because the mixed derivatives of $\chi f$ commute. Its planar correction contributes to $a$ alone and vanishes at both ends of the annulus $A\le\rho\le B$, $A=1/8, B=1/4$. For $\tau=0$ one has $a(B)-a(A)=-A^2/(2\sqrt2 D(A,\phi)^2)$ and $b=-\chi\sin^2\phi/(2\sqrt2D^2)$. Hence
\[
 \int_A^B \rho L\,d\rho =
 -\frac{A^2}{4D(A,\phi)^2}
 +\frac12\int_A^B\frac{\rho\chi\,[\rho^2\cos\phi-2(1-\cos\phi)]}{D^3}\,d\rho .
\]
Throughout $1/2\le\phi\le5/8$ the second term is nonpositive since $2(1-\cos(1/2))>1/16$ by the cosine series. Since $D(A,\phi)\le 13/32$, dividing by $m=(B^2-A^2)/2=3/128$ gives a mean $\le-512/507<-1$. The mode adds $\tau(1+\cos\phi)/2$. Thus, for $|\tau|\le1/4$, Cauchy–Schwarz with measure $\rho\,d\rho$ and integration over both angles bound
\[
 E_{\rm ext}^2\ge 4\pi^2 m\,(3/4)^2\int_{1/2}^{5/8}\sin\phi\,d\phi > 1/50.
\]
Use $\sin\phi>2/5$ and $\pi>3$ in the last comparison. For every $\tau\ne0$, the second patch with $1/3\le\rho\le1/2, 1/2\le\phi\le3/4$ contributes more than $\tau^2/8$, using $\sin\phi>2/5, \cos\phi>1/2$. The planar correction has zero support there. These inequalities for the patches depend on the endpoint values of $a$ and the specified spherical coefficient $b$, and therefore allow arbitrary smooth changes of $a$ inside the first annulus with those endpoints.

For a separate flux bound on either restored cradle, $D>11/4$, $\operatorname{vol}(W_s)<11/1000$, and $|d(\chi d^cf)|<4, |dM|<12$. For $M$ use $|\kappa'|<24, |K|<6/5, |dK|<3$ on its support. Put $T=d(f\rho\chi' d\alpha)$. It is decomposable and $T\wedge T=0$. In the orthonormal product coframe its two coefficients have absolute values bounded by
\[
 |f|(|\chi''|+|\chi'|/\rho)+|f_\rho\chi'|,\qquad
 |f_\phi\chi'| .
\]
Here $S'<3$ by the verified cutoff normalization. Writing $z=1/(v(1-v))\ge4$ gives $|S''(v)|\le 3 z^2 e^{4-z}\le48$. Thus $|\chi''|\le3072$. In this annulus $|f|<1/15, |f_\rho|<1/64, |f_\phi|<1/20$ by the displayed formula and $D>11/4, \rho\le1/4$. Consequently $|T|<220$. Outside its support $T=0$. On the whole family this proves
\[
 |\mathcal F_s| < \frac{11}{1000}
  \left[(4+12|\tau|)^2+440|\lambda|(4+12|\tau|)\right].
\]
First consider $|\lambda|\le2$. For $|\tau|\le1/4$ the flux bound is below 69, whereas $44{,}799E_{\rm ext}^2>44{,}799/50$. For $|\tau|>1/4$ use $4+12|\tau|\le28|\tau|$ to bound the flux by $1094\tau^2$, while the necessary right side exceeds $44{,}799\tau^2/8$.

For $|\lambda|>2$, linearity and the exact mixed cancellation at $\lambda=1$ give mixed coefficient $(1-\lambda)$ times the primitive-cutoff coefficient on the first patch. Its squared norm exceeds $(1-\lambda)^2/8$ by the independent E29 integral. The disjoint mode patch gives
\[
 E_{\rm ext}^2>\lambda^2/32+\tau^2/8 .
\]
Use $4\le2|\lambda|$ and $2|\lambda\tau|\le\lambda^2+\tau^2$ in the flux bound. Its right side is at most $40(\lambda^2+\tau^2)$, well below $44{,}799E_{\rm ext}^2$. Thus no real pair survives, at either mark. This calculation allows the flux to increase with the change of incoming trace and tests against the resulting residual. It makes no inference about the sign of the true pole field. [Non-author scalar-cutoff replay](../reviews/E30_SCALAR_CUTOFF_INTERPOLATION_REPLAY_20261129.md)

## An annular period test for other exterior solvers

For any smooth trial one-form on this product annulus, including one with angular dependence in all four components, define \(a(\rho,\phi)\) and \(b(\rho,\phi)\) as the normalized two-angle averages of \(A(\partial_\alpha)\) and \(A(\partial_\vartheta)\). For any latitude interval \(I\) in the retained product patch set
\[
 J(\phi)= a(B,\phi)-a(A,\phi)
       -\int_A^B\frac{\rho}{\sin\phi}\,\partial_\phi b(\rho,\phi)\,d\rho.
\]
Both angle derivatives appearing in the diagonal component of \(dA\) have zero average by periodicity. Averaging its negative-chiral coefficient and integrating with weight \(\rho\) therefore gives \(J/\sqrt2\). Cauchy–Schwarz in the angles and in \(\rho\) yields the gauge-independent defect bound
\[
       E_{\rm ann}^2 \ \ge\ \frac{2\pi^2}{m}
           \int_I |J(\phi)|^2\sin\phi\,d\phi,\qquad m=(B^2-A^2)/2 .
\]
It is invariant under adding a single-valued exact form. For the true self-dual pole field any primitive must have \(J(\phi)=0\) at every latitude in the patch. The derivation also applies to any nested pair of radial endpoints in that patch. The previous family fixes a nonzero moment at small \(|\tau|\) even after the mixed defect is canceled. [Independent integral check](../reviews/E30_SCALAR_CUTOFF_INTERPOLATION_REPLAY_20261129.md)

**Next exterior data.** The integral formula gives a specific target for a coupled correction. For an exterior with small defect, its planar endpoint difference $a(B,\phi)-a(A,\phi)$ must nearly equal $\int_A^B\rho b_\phi/\sin\phi\,d\rho$ across this band. Changing $b$, or giving $a$ a freely matched outer value, can alter that balance. A solve for both components should also minimize the mixed defect and allow the trace at the actual second tube to vary. Any surviving exterior still needs the compact and corrected-tail upper enclosures, signed moments, and net allowance. A successful second cap would leave the strip, other cap, both bands, exterior and pole overlap to verify on the same $u_1$ over all 223 compact pieces and the end.
