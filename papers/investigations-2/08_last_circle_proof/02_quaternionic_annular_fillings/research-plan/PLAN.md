# Research plan for quaternionic annular fillings

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Exact serving variant and effort unavailable. Setup revision **131bcb3f06e1** plus the [annular-fill note](../../brainstorm/notes/FUETER_FILL_FROM_THE_DISTANT_SPHERE_20261201.md), blob **d8684a754be7**. [Scientific target](../research-overview/OVERVIEW.md) · [Sole live register](../research-progress/REGISTER.md)

## The first contest on a real overlap

Use the native minus Miller–Schupp sphere, both original coordinate-framed belts and the marked north pole. Use the old atlas as a coordinate source for a **new** connection. In its one-based raw inverted \(x\) coordinates take \(\beta_1=(dx^1\wedge dx^2-dx^3\wedge dx^4)/\sqrt2\) and \(\lambda_\infty=\iota_{E_x}\beta_1/2\). Its square is positive for the physical end orientation. Freeze \(H_R\) in the common end with the source's \(R\ge32\). No lower bound on the original field \(Lu_1\) enters this replacement. [Pole, chart signs and radius](../../../01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md) · [Actual transitions, §§3–5](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md)

Take the transition from \(N_p\) to the north product chart \(P_{(3,+)}\), with coordinates \(b=(X,Y,\xi,\eta)\), \(N=(\xi,\eta,\sqrt{1-\xi^2-\eta^2})\). On the overlap its map back to the end is
\[
 h=\sqrt{\xi^2+\eta^2},\quad v=\arcsin h,\quad
 y=(X,Y,(v/h)\xi,(v/h)\eta),\quad
 \rho=|y|,\quad G(b)=y/\rho^2 .
\]
Use \(G^*\lambda_\infty\) as the incoming primitive. Test the **closed box**
\[
 \mathcal B:\quad |X|,|Y|,|\eta|\le 1/64,\qquad
 7/64\le\xi\le9/32 .
\]
It is chosen to meet the incoming domain, cross the compact-piece boundary \(\rho=1/8\), and reach past the **open** pole-chart edge \(\rho=1/4\). Verify these claims directly and check clearance from the tubes and rounding in the source chart. The expression for \(G\) beyond the old chart is a proposed continuation in \(P_{(3,+)}\). Its equality on the incoming open set and its genuine new coverage must be demonstrated.

1. **Proposer.** Test the homogeneous flat Fueter prescription in both coordinates. On the common physical open set evaluate \(P^-_{\rm prod}G^*\beta_1\) in the positive product coframe. Start at \(b_0=(0,0,1/8,0)\). One nonzero component there rules out the prescribed incoming field in this pair of flat equations. If the projection vanishes there, determine its status on the full overlap. A gauge can change the potential while leaving this projection unchanged.
2. **Challenger.** Drop the extra Euclidean star and continue the *same* incoming curvature \(F=G^*\beta_1\). Give an analytic domain containing \(\mathcal B\), an actual output primitive, and an explicit \(m>0\) with \(F^2\ge m\,dX\wedge dY\wedge d\xi\wedge d\eta\) throughout it. Use the signed determinant or a rigorous remainder. If this bound fails, locate the first singularity, rank loss, domain error or unbounded remainder and distinguish these possibilities.
3. **Lead and reader.** Record both predictions before either return. Use the analytic shear \(T(x,y,z,w)=(x,y+x^2,z,w)\) as the positive exact-gauge control. Use the one-axis stretch as a negative control for two Euclidean stars, and \(q=|x|^2x\) for rank loss at the center of a continued ordinary tensor. These are inherited working controls. A reader other than the authors reconstructs the decisive native comparison directly from the marked maps. The central question is what the two methods predict on the same previously uncovered region. [Control calculations](../../brainstorm/notes/FUETER_FILL_FROM_THE_DISTANT_SPHERE_20261201.md#continuing-the-annular-curvature-across-interior-charts)

## An integral with an interior source

If the incoming tensor fails the homogeneous equation in a receiving chart, one can keep the quaternionic integral as the construction. Choose a smoothly bounded compact coordinate region with interior \(U\), outward Euclidean unit quaternion normal \(n\), and kernel \(k(z)=\bar z/|z|^4\). The right-hand Stokes formula on a punctured region gives the following representation for smooth compatible data \(g=a|_{\partial U}\) and \(s=D_Ra\):
\[
 a(x)=\frac{1}{2\pi^2}\left[
 \int_{\partial U} g(\zeta)n(\zeta)k(\zeta-x)\,dS
 -\int_U s(\zeta)k(\zeta-x)\,d^4\zeta\right],\qquad x\in U.
\]
The zero-source case recovers the round end construction. The proposed experiment chooses \(s\) and the free boundary data from geometry *before* solving for \(a\). Fix the incoming gauge and collar, specify the candidate data on the rest of the closed boundary, and compute the actual output. Verify its boundary trace if claimed, equality on the entire incoming open collar, and control of its first derivatives in every region where positivity is asserted. The real one-form decoded from \(a\) must satisfy \((dA)^2=(|(dA)^+|^2-|(dA)^-|^2)dV>0\), including up to any joining faces. Reconstructing a previously assumed positive \(A\) only checks the representation. If \(g\) fails the boundary compatibility test, the failure can distinguish a bad choice of free-face data from an impossible incoming germ. [Frenkel–Libine, §2.2, Proposition 7, (19) and Theorem 9](https://arxiv.org/pdf/0711.2699#page=9)

## The first attachment and an alternative filling

The next target is the **native second** seam and its cap \(C_2=D^2\times S^2\). Require a connected chain from the *same* end germ to an exterior open collar first. An explicit first sector uses \(\Phi_2(t,(1+s)n)\) outside, \(((1+s)(\cos2\pi t,\sin2\pi t),n)\) inside, \(3/56\le t\le5/56\), \(n_3>0,\ n_1^2+n_2^2\le1/64\), and \(-1/32\le s\le1/8\). Freeze the incoming trace on an open subset of \(3/32<s<1/8\). If the end-to-sector chain is missing, its first uncovered transition becomes the test. Keep the longitude, both belts, original attaching maps, orientation and subsequent closing. The native atlas includes smooth flat steps in the slots and rounding. Verify analyticity for each analytic use or switch to a smooth construction with explicit errors. [Native cap, seam and smoothing](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md) · [Signed enclosure intake](../../01_named_spheres_and_variants/notes/LCP_B21_NATIVE_BALL_INTAKE_20261129.md)

One proposed smooth cap trial uses Cartesian disk variables \((a,b)\), \(n\in S^2\), and
\[
 J((a,b),n)=((2+a)n,b)\in\mathbb R^3\times\mathbb R,\qquad
 A_c=J^*\lambda_{\rm std}.
\]
Test its embedding, sign and smoothness at the disk center and its zero period on the whole belt. Compare its primitive with the transported incoming \(A_e\) in the **actual** signed band. For an outward cutoff \(\chi\) and an admissible single-valued \(f\), the trial curvature is
\[
 F=(1-\chi)dA_c+\chi dA_e+d\chi\wedge(A_e+df-A_c).
\]
Measure its square on the full claimed region. Check changes of longitude lift and all periods for any proposed gauge on a full seam. Record exactly which collar changes extend over each side. The construction is free to change the replacement in the interior.

On a whole positively oriented cut \(T=\partial U\simeq S^1\times S^2\) of this cap, exactness and Stokes give two necessary tests
\[
 \int_{Q_2} F=0,\qquad
 \int_T A_e\wedge dA_e=\int_U F\wedge F>0 .
\]
Here \(Q_2\) is the closed belt and \(A_e\) is the prescribed trace up to permissible gauge. A nonpositive integral forbids every positive exact cap extension of *that trace*. A positive integral leaves pointwise sign and matching open. A local sector cannot supply either full-cut integral. This gives the challenger a way to defeat an attractive local construction and the proposer a reason to change the exterior germ before the attachment. [Prior native flux accounting for a different trial](../../../../master-2/notes/B08_EXTERIOR_FLUX_AND_SCALAR_CUTOFF_20261129.md)

## Tasks, evidence and escalation

B tasks stay with the selected lead, recommended Astra/ultra, because they choose hypotheses, change methods or judge implications. E tasks use bounded gpt-6.2-sol/ultra help after activation because the objects and tests below are specified. Keep the author's selected settings. Each issued request freezes one input version, the shared geometry, disjoint output, finite bounds, completion test and B escalation. The register gives current readiness.

| ID | Prerequisite and finite assignment | Return that closes the task and the next decision |
| --- | --- | --- |
| QAF-B01 | On activation, fix one native comparison on \(\mathcal B\). Preserve the outer normalization and record opposed predictions and controls. | A decision and packet specifications for E01 and E02. If the physical transition differs from the cited map, repair the marking first or choose a documented equivalent overlap. |
| QAF-E01 | After B01, compute the incoming projection for the two flat stars on that overlap. Check the shear and stretch normalizations. | One exact nonzero component, or a whole-overlap self-duality proof with a local primitive/gauge. If an input or gauge is missing, report it to B02. |
| QAF-E02 | After B01, use the displayed \(G\) on the same box. Check the rank-loss control and the positive lower bound, overlap equality, orientation and new coverage in \(P_{(3,+)}\). | One explicit certified box or the precise failure of this estimate. Changing the connection or box returns to B02. |
| QAF-E03 | Once both returns are frozen, a non-author starts from the atlas, residue and box, independently reconstructing the first comparison. | A signed reconstruction or discrepancy, limitations and shared premises. B02 adjudicates or requests a corrected packet. |
| QAF-B02 | Compare E01–E03. Pick the first uncovered transition toward the original second cap, a revised chart, or a smooth correction on the same input. | Freeze one connected incoming chain, outgoing sector, equation and alternative prediction. If neither method advances, redesign the trace or switch to the retained-core seam under its own hypotheses. |
| QAF-E04 | After B02 supplies actual formulas and errors, verify one connecting transition or one sector of the signed seam. Use the full determinant or source/cutoff term. | Positive margin through new points and exact agreements, a rank/sign witness, or the first unavailable trace. Hand a failed premise back to B02. |
| QAF-B03 | On activation as an independent conceptual route, formulate one relative handle-extension claim. Start with the native cap trial and test for circular assumptions using the Stokes and belt conditions. | State a sufficient hypothesis checkable from incoming data, its falsifier, and how it might be supplied on every type. If irreducibly geometric, narrow the lemma or open a topological competitor. |
| QAF-E05 | After B02/B03 specify one complete native seam trace, cap trial, gauge and cutoff, check the entire \(S^1\times S^2\), all overlaps, periods, flux, cap center and square bound. | A full relative cap certificate, a fixed-trace Stokes obstruction, failure of the trial, or a quantified missing region. B03 chooses a different exterior trace, trial cap or handle. |
| QAF-B04 | Available on activation as an alternate. Test one putative negative result against change of charts, metric, pole, residue and filling. Compare it with one exact signed ESD witness. | A proof of the necessary invariance or a list of freedoms still escaping it. If the signed candidate is used, freeze the same disk, gluing and boundary mark with 09. |
| QAF-E06 | After B04 specifies a closed obstruction statement or fixed signed surface comparison, audit its quantifiers or compare that one native witness to the ordinary bound. | A finite proof/certificate and a handoff to 09, or an identified missing implication. A new knot or marking returns to B04. |
| QAF-E07 | When a prospective cap, obstruction, coverage or induction milestone is frozen, a non-author reconstructs that single result from source geometry. Use fresh IDs for later milestones. | Independent sign, coverage and marking checks with discrepancies and formal obligations. B05 adjudicates. |
| QAF-E08 | Conditional retained-core alternative. After B02 selects one marked annulus containing the entire zero set, its positive old core, one actual joining band and a fixed radial or inhomogeneous trial, audit these data and the full band estimate. | A positive replacement on that input, a scoped failed bound or the first absent enclosure/trace. B02 can return to a whole-interior replacement without this prerequisite. |
| QAF-B05 | At an assessed milestone compare one named construction, one universal lemma and any negative witness by endpoint relevance, discriminatory power and cost. | Decide retain, revise, replace or retire at the tested scope. Route the result, give a reopening condition and issue the next ready test. |
| QAF-B06 | When B02 identifies a frontier where the independent flat equation loses the germ or transport loses rank/regularity, choose one receiving domain, gauge, quaternionic volume source and full boundary trace from admissible input. | Freeze one integral trial and one direct geometric comparison there. If either needs the unknown positive solution as input, revise the data or choose the smooth cap trial. |
| QAF-E09 | After B06 freezes \(U,g,s\), the incoming germ and compact test region, evaluate the one right-hand boundary-plus-volume construction with exact formulas or rigorous first-derivative error. | Return trace compatibility, incoming equality and a strict square bound past the frontier, or the first failed condition. Send a change of source family or geometry back to B06. |

## Beyond the first horizon

A **named certificate** must cover the original compact core and the marked end. Track the compact subsets admitted so far, every interface with the remainder, all overlaps including loops, each positive margin and the freedom used at each repair. A subdivision counts when its pieces cover new physical points or resolve a genuine sign or matching question. If an infinite continuation is proposed, prove extension and strict positivity at its accumulation set.

For a **universal proof**, the lead may replace the test atlas by one coming from a relative handle presentation of each puncture. Choose the actual critical attachment, prescribe the incoming open germ, exhibit a candidate local extension, and isolate the first verifiable inequality or topological condition ensuring compatibility with all earlier handles. Explain how the hypothesis is arranged through index-two attachments and final closure without assuming standardness of the compact core, a pre-existing symplectic atlas, or a global compatible form. A conformal developing map is a separate possible proof if its stronger atlas can be constructed. For a **disproof**, a closed smooth obstruction or an independently marked genus gap goes to 09. On the native double sum already shown to have genus two in every integral homology ball, that same genus test is exhausted. The signed #75 ordinary nonsliceness question remains a different possible witness. [Native genus result](../../../09_embedded_surface_disproof/examples/miller_schupp_native/README.md) · [Signed #75](../../../09_embedded_surface_disproof/examples/K13n3162/friend_75/README.md)

Once activated, the lead may continue for arbitrarily many rounds, alter hypotheses, consult adjacent geometry, add new sequential IDs, and pursue a third method inside or outside quaternionic analysis when both contestants fail. Freeze competing predictions before each test. Preserve failed evidence and give the condition that would reverse each decision. Integrate non-author replays with shared inputs identified. Request formal statements through the existing formalization owner. The register is the single decision record.

## Second horizon opened on activation

The [register](../research-progress/REGISTER.md) owns readiness. QAF-B07 chooses which parts of an incoming full seam may change while the original puncture, marking, end and both attachments are fixed. QAF-E10 tests the resulting cap with a prescribed sector and an end-connected approach, a changed chart on the remaining seam, and Cartesian center coverage. QAF-E11 is a new non-author reconstruction of this changed-domain result. QAF-B08 compares the full collar classes on the next missing exterior with the smooth positive extension problem there. Subsequent requests must specify the original exterior, required overlaps and all fixed surrounding cuts.

QAF-E12 tests the global *pointwise* positive extension on each puncture, relative to its prescribed end, via tangent clutching on the original compact side. On the native input it also tests compatibility with the class of the local Cartesian cap forms. QAF-E13 independently replays this topological calculation. Its output must report the exterior derivative premise still needed for curvature.

QAF-B09 compares a relative open-manifold construction after deleting one additional ordinary point with removing its inner boundary again. QAF-E14 checks the open relation, the relative jet, and the escape condition on the twice-punctured original type. QAF-E15 tests quantitative replacement on that actual smooth coordinate ball from a single curvature measurement on a shell. E13 replays E12, and QAF-E16 independently audits the E14–15 implication before any universal conclusion.

QAF-B10 asks whether a single tangential curvature on the ordinary inner sphere can pass a different test when the annular norm comparison fails. QAF-E17 checks one Hopf boundary profile, its star-shaped filling, the actual normal-derivative match and a control with a failed dyadic test. Its replay may share E16's geometry, with separate authorship of the construction.

QAF-B11 relaxes the exact one-cut identity to a uniform bound on the three tangential components at one physical sphere. QAF-E18 tests the signed contact-volume and radial transition estimates for that bound; QAF-E19 independently replays the one-cut alternatives E17/E18.

QAF-B12 localizes the last trace comparison to a specified angular disk while preserving the exit used by E14. E20 tests a thick closed angular sector, the actual remaining path to the deleted point, and whether small disk size can bound the trace error. E21 is its non-author replay. The following frontier needs a quantitative or geometric measurement on the aperture of the same exterior solution.

QAF-B13 selects a construction giving actual data on the remaining angular disk at the native cut. QAF-E22 is reserved for one whole-disk comparison of a specified exterior or one verified angular isotopy, with all germs held as specified in the [register](../research-progress/REGISTER.md#coverage-owners-and-next-release). If a direct comparison fails, test a different exterior construction or a fillable characteristic profile on the same ball.

For B13's geometric challenger, fix a Hopf flow box containing the free disk and record the full entry–exit map of the actual characteristic line field relative to the held end sections and side. It can distinguish a distortion removable by a supported angular change from one requiring a different exterior or filling argument. Keep the original q-chart in the final comparison.

R08–R09 supply the signed flux through the native disk, including a choice equal to the Hopf integral. B15 now concerns the angular distribution for one actual output, with the scalar condition available. A constructive trial can choose the ambient volume relocation and estimate the first derivatives of its inverse on the moved portions of the measured sphere. Its challenger can change the exterior and certify its full characteristic return or an explicit interior source and compatible boundary data. E22 still requires the actual full-trace input. [Signed-volume derivation](../manuscript/signed_flux.tex) · [Handoff and reopening conditions](../continuation-notes/RESUME_HOPF_FLUX_20261201.md)

## The exit map and the remaining native opening

B15–B18 tested a measured closed characteristic, a traversing alternative and a smooth ball that realizes the whole closed-orbit tube. The [new comparison](../manuscript/filled_tube_comparison.tex) keeps the old tube and places the unmeasured region in a disjoint opening where the reference ball is standard.

B19 fixed the E38 member \(A'\) and its physical gate \(D_0\) inside the standard comparator prism. E40 takes a specified whole trace or its inverse transport, checks all faces and the mixed exit derivative, and compares a graph within the available radial clearance. E41 independently reconstructs that input and collar. Their release requires the original prerequisites. A folded mixed projection can admit a different Hamiltonian realizing the measured exit. A trapped trace requires a comparator with the same complete tangential curvature for that comparison. A prescribed inhomogeneous quaternionic source with independently compatible boundary data remains a separate route. Keep the negative-volume, fixed-chart and adverse-action failures within their tested classes. [Measured exit and height criteria](../manuscript/characteristic_exit.tex) · [Original matched-opening specification](../continuation-notes/RESUME_MATCHED_OPENING_20261201.md)

## Full traversal, action bounds and whole-trace matching

Recover the seed curvature and the full inverse relocation differential on the free gate, or enclose the corresponding physical field directly. A strict common exit horizon, a finite bound for the planar radial scattering energy, or a strict margin in the normal-curvature clock inequality each suffices for full traversal. Under traversal, determine the actual marked exit and its normalized flight action. The radial family gives a one-sided bound for variation from an independently controlled base exit. [Passage and radial replay](../research-progress/handoffs/RETURN_E48_RADIAL_REPLAY_20261201.md) · [Direct clock](../research-progress/handoffs/RETURN_E50_ARC_AND_CLOCK_REPLAY_20261201.md#direct-clock-from-the-normal-curvature-coefficient)

For the action route, certify \(-\min S<2Th_-\) on the entire marked disk and compare the inward additive cap in the literal prism. The corresponding criterion for a two-sided graph also imposes an upper action margin. Verify the positive regional square, the complete side and end-face germs, and the exact collar match on the original cut. A positive comparator can also match the full primitive near finitely many regular crossing arcs while preserving the thick complement and exact flux. To close the cut with this comparator, exhibit agreement on the remaining trace with compatible overlaps and positive curvature through the ball interior. [Exit-action and inward-cap replay](../research-progress/handoffs/RETURN_E49_ACTION_REPLAY_20261201.md) · [Local native comparison](../research-progress/handoffs/RETURN_E47_NATIVE_ARC_COMPARATOR_20261201.md) · [Arc replay](../research-progress/handoffs/RETURN_E50_ARC_AND_CLOCK_REPLAY_20261201.md)

For a cap preserving the entire rounded \(C\), choose concentric radii \(\theta_a<\theta_b<\theta_C\) enclosing the cut mismatch inside \(D_{\theta_a}\), with \(s\sin\theta_a<\rho<s\sin\theta_b\). The angular cone over \(D_{\theta_C}\) is disjoint from \(C\). Choose \(0<T_0<a_b(\rho)\), where \(a_b(w)=\arccos(\cos\theta_b/\sqrt{1-|w|^2/s^2})\), and reserve inward physical width
\[
 0<d<\min\!\left\{\Delta,\ I_0-\frac{\rho^2}{2[1-(\cos\theta_b/\cos T_0)^2]}\right\}
\]
inside the literal prism of radial half-width \(\Delta\). Test the original normalized action against \(-\min S<2T_0d\) after certifying full traversal. Removing the straight tails preserves the marked exit \(\psi\) and gives the curved physical action \(S(w)+I_0[a_b(w)+a_b(\psi(w))]\). Use the curved-face conjugacy fixed near both faces and the side, and give its angular isotopy and the collar match their own free two-sided radial band. [Short-window cap](../research-progress/handoffs/RETURN_E51_CURVED_HELD_CAP_20261201.md) · [Independent clearance and face replay](../research-progress/handoffs/RETURN_E52_CURVED_CAP_REPLAY_20261201.md)

QAF-B22 selects an effective traversal and action estimate for this \(A'\), a changed admissible exterior for which the necessary data can be enclosed, or a positive comparator with exact whole-trace agreement. A changed member requires a new freeze and preservation of the marked exterior and held germs. For any route, a verified full-cut positive comparison, relative collar gauge and return through the original pole close the named-sphere test. Extending the construction to every smooth type requires its own quantified argument. The [sole register](../research-progress/REGISTER.md) owns release status and the [current continuation](../continuation-notes/RESUME_RADIAL_SCATTERING_20261201.md) records the source inputs and next decision.

## B23 after R27

Use the genuine constant-flux path for one marked comparison or try to select one comparison with controlled first inlet. On the path, first seek compact backward transport or strict two-sided bounds for the individual signed chord ratios across a traversing family. On the single cut, test longitudinal positivity and the signed slice generator in the actual finite later slot; verify both the support and the inward width. The actual native B22 clock remains parallel, including the unmoved subbox and both variations of the relocation. E40 and E41 keep their whole-trace and compact-carrier prerequisites. [Research decision](../brainstorm/notes/B23_FLUX_AND_INDIVIDUAL_CHORDS_20261201.md) · [Dated continuation](../continuation-notes/RESUME_CONSTANT_FLUX_PATH_20261201.md)

After R32, seek a comparison-end collar containing the arriving native terminal cut, or a displaced first graph satisfying the slice or inverse-action test. Both searches use the same genuine ball with the original held set. The positive terminal interval and the two radial boundary conditions of the graph test give their initial data. Continue B22 on the actual native seed and physical clock. [Current routing and release](../continuation-notes/RESUME_DISPLACED_CUTS_20261201.md)

After R37 continue B23 on the compact terminal residual outside the verified middle overlap, and on the first-box labels beyond the actual outer-strip correction. The side-return test permits a folded upper arc when its radial, rim-width and slot budgets fit. Keep B22 on the original seed and physical clock. [Current routing and release](../continuation-notes/RESUME_MIDDLE_AND_SIDE_CUTS_20261201.md)

After R48, start on one measured section farther into the actual side defect of a fixed relative lower graph. The competing middle route keeps the transported rectangles and works on an uncovered transverse guard or grid edge. B22 retains the original native seed and shorter cap. [Next inputs, tests and routing](../continuation-notes/RESUME_FACE_RECTANGLES_AND_GRAPH_RETURN_20261201.md)
