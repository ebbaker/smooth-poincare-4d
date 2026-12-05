# SP4-M3-E18 · Ordered-form replay on refined Q

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E execution, helper configured gpt-6.2-sol/ultra. Realized serving variant and effort were unavailable for independent verification. Checkout 1c7c4dc8b301, with frozen issue and refinement script SHA-256 prefixes 8405f88b5302 and 06a3a4726458. [E18 issue](05_ISSUE_E18_REFINED_Q_FORMS.md) · [Refinement script](../../numerics/refined_q.py)

The held-end checks pass with outer error \(\delta=0\) and inner margin \(m=1\). The first failed gate is all-direction positivity on the twice-punctured carrier. At \(|z|=3/2\), the square of the curvature in every nonzero direction \(u\) is \(-|u|^2\,dV_z\). Stokes excludes any interpolation with a flat q core and the same separated supports, including nonradial ones. This leaves open a triple spanning the region between the charts.

## Marked input, cap signs and charts

Replay the priced stellar refinement in the native slot convention with Regina 7.4. It gives \(4\to8\to12\to16\) and the distinct global vertex labels \((4,0,3,1,2)\) in the corner slots of \(D=0.0.1.2\). Each child has its parent's slot orientation, since replacing one vertex by the barycentre multiplies the oriented affine determinant by \(1/5\). With native signs \((+,-,+,-)\), the selected \(D\) and the clone \(C\) have sign \(+\), and original cell 3 has sign \(-\). The complement \(B\) is the 15-cell side with the five-tetrahedron sphere as boundary. The cap is attached by the original maps from \(D\) to \(B\), as checked in one pass over the refined pairings. [Native incidence result](../../../investigations-3/03_census_spheres/notes/01_E17_NATIVE_Q.md)

| Omitted slot of \(D\) or \(C\) | Neighbor in \(B\) | Map from \(D\) or \(C\), in slot order | Incidence of \(D\) or \(C\) | Incidence of \(B\) pulled back to those slots |
| ---: | --- | --- | :---: | :---: |
| 0 | 0.0.1.0 | 21034 | + | − |
| 1 | 0.0.1.1 | 02134 | − | + |
| 2 | 0.0.2 | 02134 | + | − |
| 3 | 0.0.1.3 | 01324 | − | + |
| 4 | 0.0.1.4 | 01432 | + | − |

The cap recovers the refined closed input with \(C\) occupying the position of \(D\). The proposed output pairs \(D\) with a **negative** simplex by the slot identity, which cancels the incidence signs on each of the same five faces. The test retains the old boundary marking and uses the fixed compatible smoothing.

Both radius-three charts lie strictly in their respective cell interiors. In the scaled coordinates a vector of norm at most three gives \(\lambda_k\ge 0.17\) for \(k=1,\ldots,4\) and \(\lambda_0\ge 0.14\), also after the reflection in cell 3. The \(y\) and \(z\) charts are positive with the specified sign correction. The chart \(x=y^{-1}=\bar y/|y|^2\) is positive because radial inversion and quaternionic conjugation each reverse orientation. The p term is supported in \(|y|\le 1/2\), the q term in \(|z|\le2\), and both extend by zero smoothly before the boundary of their chart. The supports are disjoint and avoid a neighborhood of the seam.

## End bounds and failure in the transition

For \(u\in\mathbb R^3\), use \(\beta_u=\sum_i u_i\beta_i\) and \(\alpha_u=\tfrac12\iota_{\mathcal R}\beta_u\), with \(\mathcal R\) the radial Euler vector field of the chart in use. Then \(d\alpha_u=\beta_u\), \(\beta_u^2=2|u|^2dV\), and \(\beta_u(v,L_uv)=1\) for unit \(u,v\) in the held Euclidean frame. At \(4\le |x|\le5\), and on the full farther tail, the p primitive is exactly \(\alpha_i(x)\). The RTF-B02 collar error has \(h_i=0\) and \(\delta=0\). Throughout \(0<|z|\le1\) the other summand gives exactly \(\alpha_i(z)\) and \(m=1\). These end checks use the ordered forms. [RTF-B02, prescribed cutoff](../../../investigations-3/06_real_time_dynamics/02_two_puncture_form_flows/notes/03_B02_RELATIVE_CUTOFF.md)

On either individual chart, if \(A_u=f(r)\alpha_u\), then
\[
 dA_u=f\beta_u+f'\,dr\wedge\alpha_u,\qquad
 (dA_u)^2=2|u|^2 f\bigl(f+\tfrac r2 f'\bigr)dV .
\]
Indeed \(\beta_u\wedge dr\wedge\alpha_u=\tfrac r4\beta_u^2\) by contraction of \(\beta_u^2\), and the square of \(dr\wedge\alpha_u\) vanishes. On the p transition \(f(r)=H(r-2)\) is positive and increasing for \(2<r<3\), so all nonzero combinations have positive square there. The square and curvature are zero in the rest of the cap outside the support. On the q transition \(f(r)=1-H(r-1)\). For \(0<t<1\), the log odds of \(H(t)\) are \(-1/t+1/(1-t)\), giving \(H(1/2)=1/2\) and \(H'(1/2)=2\). Thus at \(r=3/2\), \(f=1/2\), \(f'=-2\), and \(f+(r/2)f'=-1\). This gives the negative square for every nonzero \(u\) at the frozen test radius. There is also an open set of zero curvature between the disjoint supports. The RTF cutoff assumes positivity on that entire interior before repairing an exterior collar, so its outer repair does not address this failure.

## Support obstruction by Stokes

For any smooth interpolation equal to the flat primitive near q and zero near the boundary of its chart, take the q-coordinate shell \(\varepsilon\le |z|\le 5/2\), with \(0<\varepsilon<1\). The p term is absent. For the flat primitive the outward-oriented inner sphere as a boundary of its **ball** has
\[
 \int_{S_\varepsilon}\alpha_u\wedge\beta_u
 =\int_{|z|\le\varepsilon}\beta_u^2
 =\pi^2|u|^2\varepsilon^4.
\]
That sphere carries the opposite orientation as a component of the shell boundary. The outer flux is zero, so Stokes applied to \(d(A_u\wedge dA_u)=(dA_u)^2\) gives shell integral \(-\pi^2|u|^2\varepsilon^4\). Equivalently, integrating over all of \(B\), with the smooth extension through q and zero primitive near the seam, yields total integral zero despite the positive flat core. Some negative square is necessary under these supports. A triple that is positive throughout \(B\) and keeps the exact q core needs positive seam flux \(\int_{\partial B}A_u\wedge dA_u\) in every nonzero direction. The local obstruction concerns vanishing flux from the separated-support prescription. It places no such constraint on a triple constructed across the seam with nonzero flux.

## Actual and conditional counts

The achieved change is the preprocessing \(4\to16\). The two-cell oriented double has signature cPkbbbbaaaaaaaa and has the same five labelled faces on \(D\). A relative identification of old \(B\) with the negative simplex, compatible with the collar smoothing, would give \(16\to2\), a drop of 14 at the refined level and 2 relative to the native input. E18 establishes the cap match and candidate table, and the failed analytic witness leaves that return uncredited.

For the direct comparison, Faber–Murphy's Theorem 1.1 supplies closed PL standardness of \(Q\) with the exact native signature. A chosen PL standardization of the refined carrier would let one shrink the known cap through its collar into an affine piece of the map and identify the resulting complementary standard ball. Coning the discrepancy in the boundary parametrization on the target ball then enforces the five labels. The bounded replay did not construct the resulting PL map or its matching smooth collar map on this input. The known closed theorem and the failed local cutoff therefore have different evidence scopes. No native analytic attainment or new named recognition follows. [Faber–Murphy, §1, equation (1) and Theorem 1.1](https://arxiv.org/html/2610.27283v1#S1)
