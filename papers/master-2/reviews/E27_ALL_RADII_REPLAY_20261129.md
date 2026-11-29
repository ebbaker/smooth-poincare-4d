# M2-E27 · Replay for every admissible native-shell radius

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance as a bounded independent E replay. Exact serving variant and effort are unavailable. Base 7088ed5 with [E26](E26_COUPLED_REPLAY_20261129.md), SHA-256 prefix 3af416da58a780ee, the [B08 comparison](../notes/B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md), prefix 79989fb63cebb03f, and the [E08 shell and kernel](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E08_SIGNED_COLLAR_MOMENTS.md), prefix 46e7747882aab77f.

On the original smooth oriented Riemannian B04 pilot, retain the hypotheses of E26 on the trial for \(u_1\). The outer tangential primitive agrees with the frozen incoming trace up to exact gauge on the second cap enlarged through \(s=1/8\), denoted by \(U\). The differential \(dA\) agrees with \(dB\) on the prescribed exterior patch \(J\). The E26 flux and patch estimates give \(|\mathcal F|<3\) for \(\mathcal F=\int_U dA\wedge dA\) and \(E^2>1/10000\) for \(E=\|P_h^-dA\|_{L^2(X,h)}\). These bounds rule out a positive B08 bracket at **every** admissible E08 radius and every finite seam net with its verified covering-radius allowance.

## Moving the estimate to arbitrary seam centers

Work in the oriented Euclidean Cayley coordinates on \(S=D_{17/16}\setminus\overline D_{15/16}\). Fix any \(0<\ell<d=e^{-1}-e^{-17/16}\), a finite seam net \(\{z_j\}\subset\Gamma_1\) of covering radius at most \(\eta\), and a constant Euclidean unit self-dual form \(\gamma\). Let \(Q=P_h^+dA\), regarded as a two-form in these coordinates, and \(H=\|Q\|_{L^2(S,h)}\). By conformal invariance of four-dimensional two-form energy, the zero extension \(g=1_S\langle Q,\gamma\rangle_{\rm E}\) satisfies \(\|g\|_{L^2(\mathbb R^4)}\le H\). Write \(t(z)=\int_{\mathbb R^4} k_\ell(v-z)g(v)\,d^4v\). For \(z\in\Gamma_1\) both its kernel and that of a nearest node \(z_j\) are supported in \(S\), since their closed radius-\(\ell\) balls lie inside the clearance \(d\). Their difference has norm at most \(c_1|z-z_j|\) in \(L^2(\mathbb R^4)\), by integrating the directional derivative of the translated kernel on the straight segment. The support of the intermediate translates may cross the shell boundary because the estimate is on the whole Euclidean space.

Consequently \(t(z)\ge\min_j t(z_j)-\eta c_1 H\) for every \(z\in\Gamma_1\). If the B08 bracket \(m=\min_j t(z_j)-\eta c_1H-c_0E\) were positive, then \(t(z)\ge c_0E+m>c_0E\) at **every** seam center. Here \(c_0=\|k_\ell\|_2\) and \(c_1\) is the directional derivative norm. Verified lower enclosures of the node moments and upper enclosures of \(E,H,\eta\) can only reduce the bracket.

## Packing at all admissible radii

The E26 packing lies directly on \(\Gamma_1\). Seven profile-circle angles \(k\pi/12\), \(3\le k\le9\), have corresponding spherical radii \(b>2\). On each sphere a maximal chord-distance \(1/20\)-separated set covers by caps of area \(\pi(1/20)^2\), giving at least \(6{,}400\) centers per slice. Across slices the Euclidean distance is bounded below by the profile chord \(2\sinh(1)\sin(\pi/24)>1/5\). Hence the selected \(44{,}800\) centers are separated by at least \(1/20\). Since \(e>5/2\) and \(1-e^{-1/16}<1/16\),
\[
 d=e^{-1}(1-e^{-1/16})<1/(16e)<1/40.
\]
For every admissible \(\ell\), the radius-\(\ell\) balls at the original packed centers are disjoint and lie in \(S\subset U\).

At every packed center the hypothesized bound \(t(z)>c_0E\) and Cauchy–Schwarz put strictly more than \(E^2\) of \(Q\)-energy in its ball. Thus the physical chiral splitting and Stokes give \(\mathcal F> (44{,}800-1)E^2>4.4799\), contradicting the fixed outer trace. The argument applies to every constant unit test form in B08, since the moment bounds use only its unit norm. The result concerns this sufficient estimator with the original shell, its prescribed kernel family, and the two retained exterior data. The true scalar trace for \(u_1\), a different outer trace or exterior differential, and estimates for the remainder of the marked cover require separate arguments.
