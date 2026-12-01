# QAF-F10-E03f · Inverse pullback of the original positive cap

1 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex.
Selected lead GPT-6.2 Astra/ultra, bounded helper GPT-6.2 Sol/ultra. Same
[mathematical input and Lean pins](REQUEST_TWO_SIDED_COLLAR_20261201.md).

In CollarInverseCap.lean, fix U open in PoleModel, s,d>0, 2d<s and
{|‖x‖−s|<2d}⊆U. Take a smooth positive Cartesian primitive A on U
(coefficients are total, smooth on U). Let φ be a smooth Cartesian
diffeomorphism (the inverse time-one map) equal to the identity off
a compact K inside this band. Prove φ maps U into U, and that the
coefficient field A*(x)=(A(φ x)).compContinuousLinearMap(fderiv ℝ φ x)
is smooth on U, its full curvature there equals the pullback of dA,
and has positive oriented square. Show A*=A on ‖x‖<s−2d as a full
covector. Bundle using openCartesianForm where needed. The pinned
Diffeomorph.det_fderiv_pos_of_eqOn_compl_isCompact and the top
alternating form determinant formula give the sign. Public consumer
needs the exact coefficient formula; no assumed positive Jacobian,
postulated pullback equality or global extension of A. Own only your
source and a separate dated return. Lead owns flow construction, the
same-exterior specialization and trace-matching theorem.

**Follow-on E03g, independent endpoint readback.** Once E03f has replayed,
read the public statements in CollarMoserFilling.lean against the pinned
lemma and R09 order of quantifiers. Verify both center and exterior germs,
rim, sign, inverse direction, assumptions and the ordinary chart radius.
Inspect the imported type/axioms after a successful module build. Write
only RETURN_MATCHING_READBACK_20261201.md. Report any specific mismatch
to the lead, who retains ownership of the endpoint source and status.
