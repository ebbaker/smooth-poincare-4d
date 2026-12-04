# SP4-RTF-E01a · Matrix calculation return

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. Helper configured as gpt-6.2-sol / ultra. Baseline tracked input `515d7317ac2f`, [B01 freeze](../../brainstorm/notes/01_B01_MARKED_CAUCHY_CONTROL.md), and [E01 issue, revision 1](01_ISSUE_E01_20261204.md). [Analytic derivation](../../notes/01_E01_MATRIX_HEAT.md)

For the frozen annular perturbation \(a_1^0=d_0^*(\chi\beta_1)\), the Euclidean adjoint gives \(a_1^0=-\iota_{\nabla\chi}\beta_1\). With the denominator \(2\mu\) and \(\det Q=1\), the initial variation is
\[
 S(0)=-(\Delta_x\chi)\operatorname{diag}(2,-1,-1)/3,
 \qquad S_{11}(0,x)=(64/3)e^{-4}\quad (|x|=5/2).
\]
The linearization of Fine–Yao (3.4), (3.8) at the constant triple is \(\partial_t S=\Delta_x S\), with unit diffusivity also checked through (3.1). The whole-space heat semigroup is injective and gives a real-analytic matrix at every positive time. The necessary tangent condition for the exact exterior marking, \(S(t)=0\) throughout the held tail, fails at every such time. In the comparison interval \(0<t\le1/2\), direct differentiation of the heat kernel gives \(S_{11}(t,x)<0\) on all of \(r\ge5\). Primitive gauge fixes \(Q\), and the infinitesimal diffeomorphism action adds \(\mathcal L_Y I=0\). [Fine–Yao, arXiv:2001.11755v2, §3.1](https://arxiv.org/html/2001.11755v2#S3.SS1)

The chart observer is \(m=1\) on \(0<r\le1\) initially, with the positive exact initial triple and its prescribed exterior already on the known standard carrier. The matrix heat result is a linearized obstruction in the frozen Cauchy class. TAM's marked taming condition and the full recognition implication retain their original hypotheses. [TAM, simultaneous removal](../../../../../investigations-2/10_tame_structures_and_punctures/manuscript/removal_of_a_puncture.tex#L333) · [Master-2, hypercomplex recognition (3)](../../../../../master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex#L502)

The packet completes on the failed exact exterior tangent condition. Any asymptotic replacement for that condition requires the lead's B02 decision and estimates on forms and primitives.
