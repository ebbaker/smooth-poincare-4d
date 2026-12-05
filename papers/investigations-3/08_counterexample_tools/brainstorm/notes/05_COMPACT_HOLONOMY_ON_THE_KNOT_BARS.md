# A sharp meridian test on the first knot bar

5 December 2026, America/New_York. For Edward B. Baker III with OpenAI Codex. CET-B09, R16. Baseline 909f3d2226d1af1aeb615a6ca3e47133a654603e and working notes 02, 04. Lead selection gpt-6.2-astra/ultra, bounded check gpt-6.2-sol/ultra. Independent serving telemetry unavailable. This is a calculation with genuine \(SU(2)\) matrices on a cut. Each extension to a smooth gauge evaluation needs the additional implication specified below. [Frozen alternatives](../../research-progress/handoffs/41_COMPACT_SEAM_AND_YAMABE_GAUGE_FREEZE.md) · [Independent calculation](../../research-progress/handoffs/42_COMPACT_KNOT_BAR_RETURN.md)

The smooth input is the actual framed two-strand knot bar with its preferred longitude, its two self circles and its attaching maps to the other bars. Use the ordinary determinant-one trace lift of equations (3.6)–(3.7) of the December 4 skein paper. It provides an explicit place to compare the meridional flat fields underlying the spatial Yang–Mills operator with the Khovanov sewing. At the unknot-saddle normalization a field with traceless meridians gives \(H^*(S^2)\) and the usual Khovanov handle map. Requiring exactly that conjugacy class on every cutting circle destroys the first-order torus test on this bar. [Khovanov saddle and relative gauge proposal](02_YANG_MILLS_SADDLES_AND_LOCAL_KNOTTING.md) · [Knot bar and the based longitude, §§2–3](https://www.alphaxiv.org/abs/2612.exotic-four-spheres-khovanov-homology.pdf#page=19)

## The longitude angular threshold

On the first cut write \(\pi_1H(K)=F(a,b)*_{ab=\mu}\pi_1E(K)\) with the paper's oriented strand meridians. The polygon-0 function is \(t=x^2\), where \(x=\operatorname{tr}a\). Its other reading is the squared trace of the commutator of \(a\) with the preferred longitude. Fix one actual \(SU(2)\) representation of the knot group, including its peripheral pair. With a simultaneous conjugation write
\[
 \mu=\cos\theta+n\sin\theta,\qquad
 \lambda=\cos\phi+n\sin\phi,\qquad \sin\theta\ne0
\]
in unit quaternions. Let \(a=r+v\), \(|v|^2=1-r^2,\ z=v\cdot n,\ b=a^{-1}\mu\). Then
\[
 x=2r,\quad p:=\tfrac12\operatorname{tr}b=r\cos\theta+z\sin\theta,\quad
 \operatorname{tr}[a,\lambda]=2-4\sin^2\phi\,(1-r^2-z^2).
\]
The commutator formula follows by taking the scalar part of \(a\lambda a^{-1}\lambda^{-1}\), or by using \(2-4|v\times(n\sin\phi)|^2\). Using \(\lambda^{-1}\) changes no trace. Fix the signed matching \(x=\operatorname{tr}[a,\lambda]\). For \(\sin\phi\ne0\) this gives
\[
 z^2=(1-r)\left(1+r-\frac{1}{2\sin^2\phi}\right),\qquad
 |v-zn|^2=\frac{1-r}{2\sin^2\phi}.
\]
There exists a local compact arc on this bar with nonzero \(d(x^2)\), while keeping the knot representation fixed and the strand meridians free to move, **if and only if**
\[
                  \sin^2\phi>\tfrac14
     \quad\Longleftrightarrow\quad |\operatorname{tr}\lambda|<\sqrt3 .
\]
Indeed for \(r<1\) the allowed interval starts at \(1/(2\sin^2\phi)-1\). A nonempty interior room below \(1\) requires the strict inequality. In that room take \(r\ne0\), a smooth square root for \(z\) and a fixed transverse direction for \(v-zn\). Then \(d(x^2)=8r\,dr\). At equality only \(r=1\) remains. When \(\lambda\) is central the commutator gives the same \(r=1\) conclusion directly. Simultaneously changing the central lifts of \(a,b\) preserves \(ab\) and switches the external trace-sign equation while keeping \(x^2\) and the threshold unchanged on this bar. A fully signed comparison must also transport those choices through the other seams. [Independent signed proof](../../research-progress/handoffs/42_COMPACT_KNOT_BAR_RETURN.md)

Imposing \(\operatorname{tr}a=0\) along the arc makes \(t\) identically zero. Even if the constraint is relaxed only at that point, a first derivative of the square still vanishes. On an actual unknot bar the longitude is trivial, so \(t=4\) identically on the tested relation. On the whole four-cap exterior the torus directions also have trivial holonomy for every flat field. These are three distinct reasons that a proposed transfer can lose the class. The varying first-bar solution also changes \(p\) in general. Independent fixed Dirichlet traces for all cut curves would discard the needed matching parameters. [Preprint §1.2 and Proposition 2.3](https://www.alphaxiv.org/abs/2612.exotic-four-spheres-khovanov-homology.pdf#page=4)

## Matching the other two bars over the compact real form

Fix the second knot character independently, with meridian and longitude angles \(\Theta,\Phi\) about \(n'\), and regular meridian. Write its strand meridians as \(A=s+v_A,\ B=A^{-1}\mu'\), and \(z'=v_A\cdot n'\). The signed matching sets the trace of \([A,\lambda']\) to \(2p\), and the self circle \(B\) has half-trace \(q\). For \(\sin\Phi\ne0\) the equations become
\[
 z'^2=1-s^2-\frac{1-p}{2\sin^2\Phi},\qquad
 q=s\cos\Theta+z'\sin\Theta .
\]
Both square roots must be real. The last product bar asks for two unit quaternions with scalar parts \(s,r\) and commutator half-trace \(q\). Rotating their imaginary vectors gives **every** value in
\[
                  1-2(1-s^2)(1-r^2)\ \le q\le1 .
\]
Thus the signed algebraic matching has a real interior criterion. For actual fixed knot representations, strict radicand, noncentral and third-bar interior conditions at one ordinary point with \(r\ne0\) give a nearby real family of bar traces with \(d(x^2)\ne0\), by the displayed formulas. Unitary representatives exist on each bar under the amalgamated-product identification. Equality of the relevant traces supplies conjugacy of these circles. A point of this real locus still has to meet the localized source-chart and two-sided sewing conditions used for the proposed comparison.

As a check on feasibility of the inequalities alone, prescribe commuting peripheral angles \(\theta=\phi=\Theta=\Phi=\pi/2\), \(r=s=1/2\) and the positive square roots. Then \(z=p=1/\sqrt2\), \(q=\sqrt{1+\sqrt2}/2\), and \(-1/8<q<1\). Vary \(r\) slightly. This gives actual unitary matrices for the peripheral fixtures and the two free pairs. A fixed meridian angle on the knot group is compatible with variation of a strand angle on the cut. Realization of those four peripheral angles by the selected satellite *knot groups* is a separate problem. [Source matching and genericity, Proposition 3.2](https://www.alphaxiv.org/abs/2612.exotic-four-spheres-khovanov-homology.pdf#page=24) · [Fixture and endpoints](../../research-progress/handoffs/42_COMPACT_KNOT_BAR_RETURN.md)

## From this calculation to a cochain invariant

1. **First missing input.** For one permitted \(X_i\), find actual compact characters of its two satellite groups with the correct longitudes, satisfying the open inequalities on this signed sheet. Verify that the chosen specialization retains the denominators and boundary sector needed for any invocation of the external gluing theorem. Alternatively, a proof that the first longitude always has \(|\operatorname{tr}\lambda|\ge\sqrt3\) on that eligible compact locus closes this realization. Other real components or allowable complex coefficients would require a new specification.
2. **First analytic comparison.** A differentiable family of flat fields yields an adjoint-valued deformation \(u\) with \(d_Au=0\). Infinitesimal gauge adds \(d_Af\), which leaves loop traces unchanged. At fixed \(\rho\), if \(u(\gamma)=\dot\rho(\gamma)\rho(\gamma)^{-1}\), then \(d t(u)=2\operatorname{tr}\rho(\gamma)\operatorname{tr}(u(\gamma)\rho(\gamma))\). A geometric calculation must realize this tangent reading with actual relative domains and oriented matching. A candidate is the gauge-fixed singular ASD linearization \(d_A^*\oplus d_A^+\) on the smooth four-dimensional pieces with the boundary holonomy angles as parameters. RTD gives the spatial curvature operator and its on-shell complex. The defect conditions, signed relative index and gluing in this proposal require proof.
3. **Closed discriminator.** Construct a cochain evaluation on both the vacuum and the opposite torus pair that factors through the *same* sewn cohomology. Its normalized first-order determinant in [note 04](04_DECEMBER_SPHERES_AND_THE_OPERATOR_TEST.md) must be nonzero and must vanish on standard \(S^4\). Include changes of frame, gauge, auxiliary metrics and perturbations, boundary lifts, collar and diagram, saddle order, local ball replacement and all admissible gluings used by the definition. A one-dimensional ordinary module on the standard carrier is sufficient for vanishing if the evaluation descends to that module. An alternative new theory must establish its own standard comparison. On the standard flat and locally knotted disks the ordinary cobordism maps agree up to sign even though the based flat fields differ. This is the first ball-replacement check in the proposed gauge theory. [Disk comparison](02_YANG_MILLS_SADDLES_AND_LOCAL_KNOTTING.md)

Round \(S^4\), refined \(Q\) by its known diffeomorphism type, and the standard cap-plus-loop transplant all require the same standard closed comparison. None comes with the two satellite characters of step 1. The spun Poincaré and Higman integral homology spheres allow the same local surface controls and fail the closed simply connected hypothesis. Projecting a closed Higman representation into a finite-dimensional linear group loses its holonomy, while the representation of a **surface exterior** has meridians even inside an ordinary ball. These controls prevent a local trace variation from certifying an ambient smooth type by itself. [RTD group controls](../../../06_real_time_dynamics/manuscript/real_time_geometric_evolution.tex#L184) · [Parent continuation and conditional handoff](../../continuation-notes/06_RELATIVE_OPERATOR_AND_SADDLE_TEST_20261205.md)
