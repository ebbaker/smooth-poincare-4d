# TAM-E26 · Relative action from a critical primitive

2 December 2026. Prepared for Edward B. Baker III with OpenAI Codex
assistance. Independent E reader within the session, with exact serving
variant and effort unavailable. Checkout
`44c0369197dd90aa55b7dd208a9f2394049eaf0e`. Inputs are the
[R08 freeze](../research-progress/REGISTER.md#r08--2-december-2026--pre-execution-test-of-unrestricted-curvature-at-the-critical-primitive-size)
(frozen-entry SHA-256 prefix `a696652073be672a`) and
[E13](E13_RELATIVE_ACTION_20261202.md) (SHA-256 prefix
`d6a647c31b188e14`). The evidence is a local paper proof, using E13 for the
quadratic current mass and relative separation.

**Verdict.** Let \(J\) be a fixed smooth positive almost complex structure
on an oriented real coordinate four-ball. Suppose \(F=dP\) is real, smooth
and strictly tames \(J\) off the centre, and one smooth primitive \(P\)
satisfies \(|P(y)|\le M/|y|\) throughout a punctured neighborhood. Then every
E13 relative test has strictly positive wall action. Its punctured trace
action is finite and bounded above by its wall action. The integrated
annular primitive contribution is nonnegative at each admissible scale.
The relative replacement can have arbitrarily small support and match the
original primitive on the wall collar. The proof places no size or
derivative hypothesis on \(F\).

## Positive distribution and derivative transfer

Choose positive linear coordinates with \(J(0)=J_0\) Euclidean Hermitian,
and put \(\omega_*(v,w)=\langle J_0v,w\rangle\). Take \(K=\overline B_R\)
sufficiently small that \(\omega_*\) tames \(J\) on a neighborhood of \(K\).
Write \(D=dP\) as a distribution on the whole ball. This is defined since
\(\int_{B_s}|P(y)|\,dy=O(s^3)\), and \(dD=0\). For a fixed coordinate vector
\(v\) and nonnegative smooth compactly supported \(\phi\), take a cutoff
\(\chi_s\) zero on \(B_s\), one outside \(B_{2s}\), and with first derivative
\(O(s^{-1})\). The distribution evaluated on
\(\chi_s\phi\,v\wedge J(y)v\) is nonnegative by taming off zero. The difference
from evaluation on \(\phi\,v\wedge J(y)v\) is at most \(O_\phi(s^2)|v|^2\):
the derivative in \(dP\) falls on the test and contributes at most
\(O_\phi(1+s^{-1})|v|^2\int_{B_{2s}}|P|\). Thus the scalar distribution
\(D(v,J(\cdot)v)\) is positive on the full ball.

Let \(\rho\) be a nonnegative smooth probability kernel supported in \(B_1\).
Set \(\rho_\epsilon(z)=\epsilon^{-4}\rho(z/\epsilon)\),
\(P_\epsilon=\rho_\epsilon*P\) in coordinates and
\(H_\epsilon=dP_\epsilon=\rho_\epsilon*D\). Use these formulas in the
interior of the convolution domain. For \(x\) there and a Euclidean unit
vector \(v\), put \(w_x(y)=(J(x)-J(y))v\) and
\(B_x^{ij}(y)=v^i w_x^j(y)-v^j w_x^i(y)\). With
\(Q_v=D(v,J(\cdot)v)\) the exact signed identity is

\[
 H_\epsilon(x)(v,J(x)v)
 =\langle Q_v,\rho_\epsilon(x-\cdot)\rangle
   -\sum_{i,j}\int P_j(y)\,
      \partial_{y^i}\!\left(\rho_\epsilon(x-y)B_x^{ij}(y)\right)\,dy.
\]

Indeed, subtracting the first term on the right pairs \(dP\) with
\(\rho_\epsilon(x-y)v\wedge w_x(y)\). In components this is the pairing of
\(\partial_iP_j\) with \(\rho_\epsilon(x-y)B_x^{ij}\).
The first term of the identity is nonnegative. If \(L\) bounds \(|dJ|\)
on the chart ball, then \(|B_x(y)|\le CL|x-y|\) and
\(|\partial_{y^i}B_x(y)|\le CL\). On the kernel support this bounds the
absolute value of the signed error by

\[
 CL\epsilon^{-4}\int_{B_\epsilon(x)}|P(y)|\,dy
 \le \frac{CLM}{|x|+\epsilon}.
\]

For \(|x|\le2\epsilon\), the ball is in \(B_{3\epsilon}(0)\) and the
primitive integral is \(O(M\epsilon^3)\). For \(|x|>2\epsilon\),
\(|y|\ge |x|/2\) throughout the sampled ball, giving
\(O(M\epsilon^4/|x|)\). Both estimates require the sampled radii to lie inside
the punctured neighborhood carrying the bound. Every oriented \(J(x)\)-plane
is represented by \(v\wedge J(x)v\) with such a unit \(v\). Dividing by
\(\omega_*(v,J(x)v)\), which is uniformly bounded below on \(K\), gives the
same lower bound \(-C/(|x|+\epsilon)\) for the E13 normalized evaluation.

## Collar agreement and the current action

If the prescribed outer primitive is called \(A\), then \(A-P\) is closed
on the annular collar and hence equals \(dh\) there by \(H^1(S^3;\mathbb
R)=0\). Adding \(d(\sigma h)\) to \(P\), with \(\sigma\) zero near the inner
edge of that collar and one near the wall, makes \(P=A\) on a two-sided
wall collar and preserves the bound near zero. Write \(A_b\) for a smooth
extension of this primitive germ to \(K\). Choose a fixed smooth radial
\(\gamma\) that is zero on a small \(B_a\) and one on the wall collar, and
put

\[
 G_\epsilon=d\bigl(\gamma P+(1-\gamma)P_\epsilon\bigr).
\]

The product with \(P\) extends smoothly by zero near the centre. The
convolution is used only where its domain contains the support of
\(1-\gamma\). One can choose \(\epsilon\) smaller than the fixed distance
of that support from the chart boundary. This smooth closed form equals
\(H_\epsilon\) on \(B_a\) and \(F\) on the wall collar. It converges smoothly
to \(F\) on every fixed compact subset away from zero, including through
the interpolation band. Its primitive differs from \(A_b\) by a compactly
supported interior variation. Consequently \(T(G_\epsilon)=T(dA_b)\)
for every E13 current, including tests with mass on the wall.

Let \(\nu\) be the normalized E13 probability on oriented \(J\)-planes,
\(e\) the plane evaluation divided by the \(\omega_*\) evaluation, and
\(\mu\) its basepoint marginal. E13 gives \(\mu(\overline B_s)\le C_Ks^2\)
for all sufficiently small \(s\), uniformly over the normalized currents.
In particular the centre has zero mass. For \(\delta<a\) small enough that
the primitive bound applies through radius \(2\delta\), and
\(0<\epsilon\le\delta/2\), the integrated negative part on
\(\overline B_\delta\) is at most \(C\delta\). The core
\(|x|\le2\epsilon\) costs \(O(\epsilon)\). On the shells
\(\delta 2^{-j-1}<|x|\le\delta 2^{-j}\) the integrated bound from
\(C/|x|\) is \(O(\delta 2^{-j})\). This shell estimate also gives a common
integrable lower envelope \(-C/|x|\) in the inner ball, and smooth
convergence gives a constant lower envelope on its compact complement.

Apply Fatou's lemma with this lower envelope to \(e(G_\epsilon)\).
Pointwise convergence holds over every \(x\ne0\) and the centre has zero
basepoint mass. It follows that

\[
 T(dA_b)\ \ge\ \int_{x\ne0} e(F)\,d\nu.
\]

This proves finiteness of the integral, whose integrand is strictly
positive. For a uniform strict margin, fix \(s_0>0\) with
\(C_Ks_0^2<1/2\), independently of the inner loss radius \(\delta\).
At least half of every test's mass lies on \(s_0\le |x|\le R\). The
minimum \(c_0\) of \(e(F)\) on the plane bundle over this compact annulus
is positive. The action is therefore at least \(c_0/2\) for every test.
Equivalently, a direct two-scale proof fixes this annulus first, then
chooses \(\delta\ll s_0\) so the inner \(C\delta\) loss is small relative
to \(c_0\), and then uses smooth convergence on \(|x|\ge\delta\). The
commutator bound yields a rate in the inner spatial radius. Smooth
convergence on fixed outer annuli uses the given smoothness there.

The cutoff identity in E13 now implies, for every admissible \(s\),

\[
 T(d\chi_s\wedge A)
 =T(dA_b)-T(\chi_s F)
 \ge T(dA_b)-\int_{x\ne0}e(F)\,d\nu\ge0.
\]

Here \(0\le\chi_s\le1\), \(\chi_s=1\) near the wall, and the primitive
contribution is invariant under exact gauges on its annulus. For a fixed
nondecreasing radial cutoff profile, the annular contribution converges
as \(s\downarrow0\) to the nonnegative difference in the last display by
monotone convergence. The bound and sign use the full plane measure,
including singular radial marginals.

## Consequence and scope

E13 separation produces a smooth primitive \(A_b+\beta\), with
\(\beta\) compactly supported in the interior of \(K\), whose curvature
strictly tames the same \(J\). The collar agreement pastes this primitive
to \(A\) outside \(K\). The argument works in every sufficiently small
ball in the chosen chart. Its input is one primitive obeying the
\(O(1/r)\) bound throughout the punctured neighborhood. For the frozen
formulation in terms of annular infima at all small radii, this replay
uses the single-gauge conclusion of [E25](E25_CRITICAL_GAUGES_20261202.md).
A bound on separate annuli along one sequence alone does not supply the
hypothesis of the convolution estimate.

This is a local implication on both group controls, the spin of the
Poincaré homology sphere and the homology sphere with Higman's group.
For a globally marked member with this local input the replacement would
give the marked filling, which on either control would contradict its
nontrivial fundamental group. Native existence on an unknown smooth
type remains the open input.

**Signed** OpenAI Codex, independent reader for TAM-E26, 2 December 2026.
