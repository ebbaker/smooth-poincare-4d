# NSV-B08 · Two sides of the inverse energy on the actual common annulus

29 November 2026 (America/New_York). For Edward B. Baker III with OpenAI Codex assistance, exact serving settings unavailable. Base 7d7a0b949290 and the second assessed horizon. The input is the unique restored smooth oriented Riemannian pole field \(dA=\Omega\) on \(Y\setminus\{p\}\) for the original \(u_1\). Take \(i=1/8,o=3/16,\ell=o-i\). Both native belts and their coordinate framings stay fixed. [Compact solve](E11_RESTORED_CRADLE.md) · [Restricted class](B10_COLLAR_CURRENT_AND_TRACE_ENCLOSURE.md) · [Independent proof and constants](../reviews/E35_SPHERE_GAUGE_REPLAY.md).

Put \(F_s=\int_{W_s}|\Omega|^2\) and let \(J(s)\) be the least weighted squared norm of a primitive of \(\beta_s=\Omega|_{T_s}\), as in B10, with all exact gauges and the one real longitude available. Set \(Q=\int_i^o ds/J(s)\). For this original trace,
\[
 \frac{\ell^2}{C_*(F_o-F_i)}\le Q\le
 \frac{F_o-F_i}{2F_iF_o},\qquad
 C_*=\frac{177251}{288}.
 \tag{1}
\]
Consequently the actual native ratio obeys
\[
 1\le\frac{D_{\min}}{F_o}\le
 1+\frac{C_*}{\ell^2}\left(1-\frac{F_i}{F_o}\right)<157697.
 \tag{2}
\]
Both fluxes concern the *same* global field. The positive lower bounds and the absolute ceilings of the companion computations turn (1) into a finite evaluated enclosure if desired. The new upper bound in (2) supersedes \(274000^2\) for this self-dual comparison. The earlier square-root transfer constant remains valid for general trial errors.

To derive (1), write \(r=(1+s)/16,\ b=2\pi\sin\phi,\ v=c'_2(t),\ L^2=b^2+(v\cdot n)^2,\ v_T=v-(v\cdot n)n\). The angular slice metric is \(|r\,dn+v_Tdt|^2+L^2dt^2\). For a slice primitive \(\eta+a_tdt\), coarea gives the integrand of its weighted squared norm as
\[
 \frac{L^2|\eta|^2+r^2|a_t-\eta(v_T/r)|^2}{b/16}\,dt\,dA_n .
\]
For \(\beta_s=\beta_{nn}+dt\wedge\beta_{tn}\), choose \(\eta=d_{S^2}^*\Delta_{S^2}^{-1}\beta_{nn}\) on the unit fibre. Its \(t\)-derivative is coexact; take the mean-zero \(a_t\) with \(d_{S^2}a_t=-\operatorname{proj}_{\rm exact}\beta_{tn}\). This produces an actual primitive on the periodic slice. Each primitive solve costs at most \(1/\sqrt2\) in norm by the first sphere eigenvalue. Write \(B=\|\beta_{nn}\|_{S^2}, Z=\|\beta_{tn}-\iota_{v_T/r}\beta_{nn}\|_{S^2}\). With \(b_0=3\pi/2,b_1=2\pi,V=28\pi\), the two terms containing \(|\eta|^2\) combine by \(L^2+|v_T|^2=b^2+|v|^2\). Their combined estimate with the temporal terms is at most
\[
 \frac{b_1^2 B^2+(rZ+2VB)^2}{2(b_0/16)}
\]
per unit \(t\). For self-dual \(\Omega\), \(F'_s=2\int_{T_s}|\beta_s|^2/|ds|\,dS_s\). Comparing coefficients gives \(J(s)\le C_*F'_s\) by the norms and physical metric in E35. Integration and weighted Cauchy–Schwarz imply the left side of (1). For the right side use \(F_s=\int_{T_s}\alpha_s\wedge\beta_s\) for every primitive of \(\beta_s\). Cauchy–Schwarz with opposite weights yields \(2F_s^2\le J(s)F'_s\). Both sides use the original periodic longitude.

For the entire class of scalar cutoffs on the collar with optimized slice gauges and an interior longitudinal correction, the least squared ASD cost equals \(1/(2Q)\). Passing requires \(Q>44799/(2F_o)\). In particular a necessary condition is
\[
                F_i/F_o<1/44800 .
\]
This condition says that over \(99.9977\%\) of this restored flux must lie in the thin outer annulus for that particular method to pass. Its failure excludes every such scalar cutoff even if the unrestricted native cap admits a cheaper extension. The strict threshold for the full native minimum is \(1+2/44799\), which lies within (2). The true measured flux fraction and the signed seam moments have separate roles.

In particular the assessed flux enclosures make (1) entirely numerical. The calibrated center and the comparison to the actual native ratio are given in [B15](B15_NATIVE_RESPONSE_CONES.md). A separate four-interface signed identity now gives a necessary scalar boundary measurement for any accurate compact correction of the original pole. [Product-face transmission](B18_PRODUCT_FACE_TRANSMISSION.md).
