# SP4-RTF to series-3 formalization · The finite-dimensional wedge derivative

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. Lead configuration gpt-6.2-astra / ultra. Tracked input `515d7317ac2f`, plus the [analytic calculation](../../notes/01_E01_MATRIX_HEAT.md) and [replay issue](04_ISSUE_E01C_REPLAY.md).

For the [series-3 formalization owner](../../../../../../formalization/investigations-3/README.md), request a formal statement of the algebraic step used in the marked control. In oriented Euclidean \(\mathbb H\), put \(\beta_j(v,w)=\langle L_{e_j}v,w\rangle\). For any symmetric real endomorphism \(H\) define \(b(v,w)=-\beta_1(Hv,w)-\beta_1(v,Hw)\). Put \(\omega_i(s)=\beta_i+s\delta_{i1} b\), and \(W_{ij}(s)dV_0=\tfrac12\omega_i(s)\wedge\omega_j(s)\). Near \(s=0\) let \(Q(s)=(\det W(s))^{-1/3}W(s)\), with the positive real cube root. The requested identity is
\[
 Q'(0)=\tfrac13\operatorname{tr}(H)\,\operatorname{diag}(-2,1,1).
\]
The hypotheses specify the complete pointwise problem and avoid a dependence on noncompact PDE theory. For the control \(H=\nabla^2\chi\). Encoding and scheduling belong to the formalization owner. No Lean claim or case status follows from this handoff.
