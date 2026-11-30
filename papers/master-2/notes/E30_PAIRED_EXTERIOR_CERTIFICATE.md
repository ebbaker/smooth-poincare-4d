# One paired exterior measurement for the same remainder

29 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Lead configuration retained; actual serving model and effort unavailable. Fixed E derivation under [the issued request](../research-progress/handoffs/REQUEST_DEC_PAIRED_EXTERIOR_20261129.md), based on `11a908a`, [E13](E13_PENCIL_BOUNDARY_CARRIER.md), [E19](E19_AXIAL_SELECTION.md), [E20](../reviews/DEC_E20_AXIAL_REPLAY.md), and [LCP E03](../../investigations-2/08_last_circle_proof/notes/E03_PROJECTED_EXCESS_20261129.md). Working conditional theorem pending independent E31 replay. No structure or current is changed.

Fix the oriented smooth Riemannian prepared cap, its marked positive line, pole chart and residue, its exact twisted tube and axial-selected adapted J. Fix one boundary direction v and one of its actual pointed determinant-5h limits T=B+R. Here B is the unique cap-degree-one, meridian-zero carrier with area a, and R is the distinct cap-free meridian-one remainder with area P. The chosen pencil subsequence Q_i converges locally as currents on Y minus Z to this same B, with Q_i(omega)=B(omega)=a. Let F_n be the normalized curvature currents along the one subsequence defining T; on every smooth two-form psi compactly supported off Z,

\[
 F_n(\psi)=\frac{i}{4\pi}\int_Y(F_{A_n}-F_{A^0})\wedge\psi
 \longrightarrow T(\psi).
\]

This is weak current convergence, not an effective convergence rate. Its normalization and support restriction are [Taubes, §7(a), (7.1)–(7.3), and §7(f)](https://arxiv.org/pdf/math/9907199#page=36); the identification of the two limits and their areas is the cited project input. The pointed subsequence has determinant 5h throughout. R is not asserted to be a separately obtained determinant-3h limit.

Choose one radius r below the exact tube radius, a smooth radial w_r equal to one on N<=r/2 and zero on N>=r, and set

\[
 \psi_r=(1-w_r)\bar\omega,\quad
 I_r=\ell\int_0^r w_r(N)N\,dN,\quad
 E_r(R)=P-R(\psi_r)-I_r.
\]

The geometric degree-one projection and calibration calculation of LCP E03 applies to R: it uses its properness, finite energy, exact local model and meridian, not a determinant label. It gives E_r(R)>=0 and, for s=r/4 with 2s<ell/2,

\[
 E_r(R)<H_s:=b_\chi s^3/50
 \quad\Longrightarrow\quad
 \text{the full R has an embedded one-sheet collar along Z}.
\]

Existence of some admissible r satisfying this strict inequality is equivalent to that collar, by the same local theorem and O(r^4) excess on a smooth collar. This conclusion concerns its boundary geometry only.

**Two independently tending indices.** Define the signed observed difference

\[
 S_{n,i}(r)=P-F_n(\psi_r)+Q_i(\psi_r)-I_r.
\]

For this fixed r,

\[
 \lim_{n,i\to\infty}S_{n,i}(r)
 =P-T(\psi_r)+B(\psi_r)-I_r=E_r(R).
\]

The limit is a joint limit: for each error eta>0 there are N_eta and I_eta such that the bound holds for every n>=N_eta and i>=I_eta. Indeed each of the two individual errors is below eta/2 beyond its own index. There is no required relation between their rates or parameters. No positivity is claimed for S_{n,i} at finite indices. Q_i need not itself pass through the second fixed pointed mark; its limiting cap germ and the uniqueness of B at the same v identify what is subtracted.

Equivalently Q_i(psi_r)=a-Q_i(w_r omega), so

\[
 S_{n,i}(r)=(a+P)-F_n(\psi_r)-I_r-Q_i(w_r\bar\omega).
\]

The exterior expression is preferable for the convergence theorem because both measured tests are supported away from Z. The exact area identity establishes the equivalent interior expression; it does not authorize testing curvature convergence at Z.

**Finite certificate.** Suppose the computed values q_T,q_Q satisfy the separately certified total errors

\[
 |q_T-T(\psi_r)|\le\epsilon_T,\qquad
 |q_Q-B(\psi_r)|\le\epsilon_Q.
\]

These may include numerical quadrature and the respective finite-index approximation errors. Then

\[
 E_r(R)\le P-q_T+q_Q+\epsilon_T+\epsilon_Q-I_r.
\]

An upper interval endpoint strictly below H_s proves the collar. With interval input use an upper endpoint for P and q_Q, lower endpoints for q_T and I_r, and a lower endpoint for H_s. Both error terms enter with a plus sign. A finite accurate integration of F_n or Q_i alone does not bound its distance to the limiting component.

For one fixed r, E_r(R)<H_s holds if and only if there is a delta>0 and indices N,I for which S_{n,i}(r)<=H_s-delta for all n>=N,i>=I. The forward implication follows from convergence and half the strict gap; the reverse follows by the joint limit. This is an existence equivalence. An observed finite strict inequality without error bounds, or strict inequalities with margins tending to zero, are not the stated certificate.

**Why the radius is fixed before taking the limits.** Weak convergence of measures does not control tests approaching Z after division by r^3. For example choose r_j decreasing to zero and a point x_j at normal distance r_j/4 over one fixed basepoint. The positive measures nu_j=c r_j^3 delta_{x_j} converge weakly to zero against all fixed bounded continuous tests, while nu_j(w_{r_j})/r_j^3=c. Smooth small positive bumps give the same example. This is an elementary counterexample to an inference from weak convergence alone; it is not a realization by holomorphic curves or monopole solutions. A varying-radius computation needs its own uniform error divided by r^3. The paired expression can cancel a common carrier only through the actual separate errors on that test.

**Transport and next datum.** Another direction v', another J, another pointed current or an unrelated pencil can yield B' or R'. Their unchanged cap degree and total area do not imply equality of the exterior pairings. A smooth isotopy of ambient data also needs the pulled-back form/test, metric, current and error comparison before this formula can be used on the original input. The varying-structure closedness failure in E24/E25 remains in force. The concrete next datum is one actual r and a verified upper bound for the displayed signed difference with its two approximation errors. This theorem avoids constructing a separator for B and R; it supplies no quantitative rate, geometric disk, full birth core or universal existence assertion.
