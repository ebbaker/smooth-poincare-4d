# Removal of a puncture for closed taming forms: record of round R01

1 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic, model `claude-fable-5-2`, Cowork session, reasoning effort max as configured, no subagents), acting as lead of SP4-TAM for this round at the author's request. Repository at `ba6e4e5f`. Inputs: the [overview](../../research-overview/OVERVIEW.md), [plan](../../research-plan/PLAN.md) and [register](../../research-progress/REGISTER.md) of this investigation as set up the same day, and Section 8 of the [08/02 manuscript](../../../08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/rigidity_and_tameness.tex). The full proofs are in the [draft manuscript](../../manuscript/removal_of_a_puncture.tex); this note records the round. Every project statement is *working*: no independent reading, nothing in Lean.

## 1. Question and predictions

Contest TAM-K1: if a closed two-form on a punctured ball of \(\mathbb C^2\) tames the standard complex structure, is there one on the ball that agrees with it near the boundary? The setup predicted: true for circle-invariant forms and after adding an exceptional sphere, the general case uncertain. The challenger expected trouble from the part of the form that is not of type \((1,1)\), which taming does not control pointwise.

## 2. Result

**Theorem (project theorem, working).** Let \(\varphi\) be a closed two-form on \(B^*_{r_0}\subset\mathbb C^2\) with \(\varphi(v,J_0v)>0\) for \(v\ne0\). For every \(\rho\in(0,r_0)\) there is a closed two-form on \(B_{r_0}\) with the same positivity that equals \(\varphi\) outside \(B_\rho\).

No exceptional sphere is needed and no symmetry is assumed. So the prediction was too cautious, and the challenger's concern has an answer: the \((2,0)\) part is determined by the \((1,1)\) part up to a holomorphic function, and a holomorphic function on a punctured ball or a shell of \(\mathbb C^2\) extends.

## 3. Proof in five steps

Write \(\varphi=\varphi^{2,0}+\omega+\overline{\varphi^{2,0}}\).

1. *Types.* \(d\varphi=0\) is the single equation \(\partial\omega+\bar\partial\varphi^{2,0}=0\). Hence \(\partial\bar\partial\omega=0\), and \(\partial\omega=-d\varphi^{2,0}\) is exact. Taming is positivity of \(\omega\).
2. *Mass.* With \(\omega_0=d\gamma\), \(\gamma=\tfrac{r^2}{2}\eta\) on \(S_r\), Stokes' theorem gives \(\int_{B_r\setminus B_s}\varphi\wedge\omega_0=\tfrac{r^2}{2}m(r)-\tfrac{s^2}{2}m(s)\) with \(m(r)=\int_{S_r}\varphi\wedge\eta>0\) nondecreasing. So \(\omega\) is integrable and its trace measure satisfies \(\mu(B_r)=\tfrac{r^2}{2}m(r)\le Cr^2\). Also \(m(r)=\int_{\mathbb{CP}^1}\mathcal A_L(r)\,\omega_P\): the mass is \(r^2/2\) times the integral of the actions of the lines.
3. *Residue.* For the extension by zero, \(i\partial\bar\partial\omega^0=c\,\delta_0\) with \(c=-i\oint_{S^3}\partial\omega\). The proof uses cut-offs and the mass bound. Here \(c=0\) by step 1.
4. *Regularize.* \(\omega_\epsilon=\omega^0*\varrho_\epsilon\) is smooth, positive and pluriclosed on the ball. Dolbeault's lemma gives \(\beta_\epsilon\) with \(\bar\partial\beta_\epsilon=-\partial\omega_\epsilon\), so \(\beta_\epsilon+\omega_\epsilon+\bar\beta_\epsilon\) is closed and tame. On a shell it differs from \(\varphi*\varrho_\epsilon\) by \(2\,\mathrm{Re}(F_\epsilon\,dz_1\wedge dz_2)\) with \(F_\epsilon\) holomorphic, and Hartogs' theorem extends \(F_\epsilon\) to the ball. Subtracting it gives a closed tame form on the ball equal to \(\varphi*\varrho_\epsilon\) on the shell.
5. *Glue.* On a compact shell \(\varphi*\varrho_\epsilon\to\varphi\) smoothly, the difference has a small primitive, and a cut-off of that primitive joins the two forms.

## 4. What was tried first

The first route looked for a primitive \(\theta\) of \(\varphi\) with \(\int_{B_{2\delta}\setminus B_\delta}|\theta|=o(\delta)\), so that \(d\theta\) has no singular part at the origin, and then mollified \(\theta\). It needs the \((2,0)\) part to be integrable, and that part is a singular integral of \(\omega\), which is at the edge of integrability. The route was replaced when the Hartogs argument made any estimate of the \((2,0)\) part unnecessary. It is recorded because the same question, whether \(\varphi\) itself is integrable near the puncture, is still open and is not needed.

## 5. The residue is real: the Hopf form

\(\omega_H=|z|^{-2}\,i\partial\bar\partial|z|^2\) is positive and pluriclosed on \(\mathbb C^2\setminus\{0\}\), with \(\oint_{S^3}\partial\omega_H=-4\pi^2i\) and \(i\partial\bar\partial\omega_H^0=-4\pi^2\delta_0\). It is not the \((1,1)\) part of a closed form on a punctured ball, and no pluriclosed positive form on a ball agrees with it near the boundary. So in complex dimension two "closed" cannot be weakened to "pluriclosed \((1,1)\) part". The [check script](../../numerics/claude/check_removal_ingredients.py) verifies the three numbers, the type identities and the mass identity in two examples; its [output](../../numerics/claude/run_removal_ingredients.txt) is stored. It tests formulas, not the theorem.

## 6. Consequences

- *Second proof of the positivity theorem.* \(\mathcal A_L(r)=\int_{L\cap B_r}\varphi'>0\). The proof in the 08/02 manuscript (Theorem 8.11) used an evolution inequality on \(\mathbb{CP}^1\); the two arguments share no step.
- *Helicity.* \(\tfrac12\oint_{S_r}\theta\wedge d\theta=\tfrac12\int_{B_r}\varphi'\wedge\varphi'>0\). On a short shell tame forms with negative helicity exist, so the puncture cannot be replaced by a ball.
- *Qualitative filling test.* If the curvature of a twice-punctured solution tames the complex structure of some smooth chart at \(q\) on a punctured neighborhood, the solution can be changed near \(q\) into a filling and \(M\cong S^4\). No constant enters.
- *One-point reduction.* For \(J\) standard at infinity and integrable near \(q\): a closed taming form on the complement of \(q\) gives one on \(X\). This answers the question left open at the end of Section 8.6 of the 08/02 manuscript and extends its Corollary 8.13 from curves to all compact cycles through \(q\).
- *On a nonstandard input, and on both controls:* for every solution, every smooth chart at \(q\) and every neighborhood of \(q\), taming fails somewhere.

## 7. The two rules

*Bearing.* The first unproved implication of the route is the existence, on an input not known to be standard, of a solution that is tame near \(q\). Its standing is unchanged. The round is recorded as a lemma that removes every constant from the local test, not as progress on existence.

*Negative control.* Every statement runs on the spin of the Poincaré sphere and on a homology sphere with Higman's group. There it says that no solution is tame near \(q\). The later step expected to fail on the controls is the construction of a tame solution, and nothing is known about it.

## 8. Literature

Searched and read on 1 December 2026 through a web reader's summaries; details in the [receipt](../../../../../references/claude/SOURCE_NOTES_TAM_CVX_FIRST_ROUND_20261201.md). Angella and Otiman (arXiv:2306.02981, Proposition 4.7) prove the blow-down statement for Hermitian-symplectic structures from Fino and Tomassini's extension of pluriclosed metrics (Adv. Math. 221 (2009), Theorem 4.3) and an isomorphism on \(H^{2,1}\). The theorem above is local, keeps the form outside a small ball, and has a self-contained proof. One discrepancy is flagged for a primary reading: the summary of Fino and Tomassini's Proposition 4.4 asserts agreement near the boundary for \(n\ge2\), and the Hopf form contradicts that for \(n=2\).

## 9. Open

1. An independent reading of the manuscript (task TAM-E09).
2. Structures that are not integrable near \(q\). The theorem applies when the dilatation \(\Lambda(x)\) of the form with respect to \(J\) satisfies \(|x|\Lambda(x)\to0\).
3. What obstructs the extension over \(q\) of the structures tamed by a given solution, when their homotopy class extends.
4. Whether the limits \(\lim_{r\to0}\mathcal A_L(r)\) agree for almost every line.
