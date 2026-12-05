# CET-E08g · The reported Yamabe bound and the relative twistor matrix

5 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. Bounded execution configured as `gpt-6.2-sol` at ultra effort. Independent serving telemetry unavailable. Baseline `909f3d2226d1af1aeb615a6ca3e47133a654603e` and the working [frozen assignment](38_DECEMBER_PREPRINT_COMPARISON_FREEZE.md) and [relative coefficient note](../../brainstorm/notes/01_RELATIVE_TWISTOR_KHOVANOV_COMPLEX.md).

## Imported statement and level of access

Let \(M_Y\) denote the smooth homotopy four-sphere reported in OpenAI's 4 December 2026 *The exact Yamabe invariant of an exotic four-sphere*. OpenAI's own family-381 catalogue entry, visible in the source diff at `14ea6cac63e09eabec378c78c21b8c106640cc33`, reports
\[
\sigma(M_Y)=\sup_{[g]}Y(M_Y,[g])=-8\sqrt2\,\pi,
\qquad Y(M_Y,[g])<-8\sqrt2\,\pi\quad\text{for every smooth conformal class }[g].
\]
The implications below require only \(\sigma(M_Y)\le-8\sqrt2\,\pi\). The accessible primary text was the release catalogue statement and its scope notes. The primary PDF's file page and repository-renderer metadata identified merge revision `231fff3d84657fd4e36282e32c099d048bbe6b68`, but the PDF and TeX bodies were unavailable in this session. The catalogue statement agrees with the abstract reproduced by aiXiv. The release's Lean scope describes a separate argument against a diffeomorphism to the standard sphere, with the Yamabe invariant outside its target. This packet checks consequences of the imported bound and leaves the monopole construction, the lower bound and the strict nonattainment argument at their reported status. [OpenAI release history](https://github.com/openai/math/blob/main/history.md#december-4-2026) · [Primary catalogue source diff, new lines 9308–9310](https://github.com/openai/math/commit/14ea6cac63e09eabec378c78c21b8c106640cc33) · [Pinned PDF file](https://github.com/openai/math/blob/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-exact-Yamabe-invariant-of-an-exotic-four-sphere-December-4-2026/paper.pdf) · [Abstract reproduction](https://aixiv.online/abs/2612.02213) · [Lean scope](https://github.com/openai/math/blob/main/lean/docs/381.md#scope)

## Closed conformal Laplacian and filling rank

For each smooth Riemannian metric \(g\) on the closed manifold, use \(L_g=6\nabla^*\nabla+R_g\) on functions, with nonnegative Laplacian convention, and write \(\mathcal E_g(f)=\langle f,L_g f\rangle_{L^2(g)}\). In dimension four the conformal Yamabe constant is the infimum of \(\mathcal E_g(f)/\|f\|_{4,g}^2\) over smooth positive \(f\). Choose a minimizing sequence with negative numerator. Hölder gives \(\|f\|_{2,g}^2\le \operatorname{Vol}_g(M_Y)^{1/2}\|f\|_{4,g}^2\). The negative numerator fixes the direction of the comparison, and the Rayleigh quotient yields
\[
\lambda_1(L_g)\operatorname{Vol}_g(M_Y)^{1/2}
\le \frac{\mathcal E_g(f)\operatorname{Vol}_g(M_Y)^{1/2}}{\|f\|_{2,g}^2}
\le \frac{\mathcal E_g(f)}{\|f\|_{4,g}^2}.
\]
Taking the infimum limit gives \(\lambda_1(L_g)\operatorname{Vol}_g(M_Y)^{1/2}\le Y(M_Y,[g])\le-8\sqrt2\,\pi<0\) at every closed metric, with the strict middle bound if one imports the reported nonattainment. This is a statement about the bottom eigenvalue. [Lee–Parker, *The Yamabe Problem*, §1, equations (1.1)–(1.3)](https://users.math.msu.edu/users/parker/YamabeProblem.pdf#page=2)

Fix the parametrized puncture, round cap and round collar in the relative coefficient note. Every admissible smooth Riemannian filling \(g\) of \(X=M_Y\setminus\operatorname{int}B\) glues to a smooth closed metric \(\widehat g\) on the same \(M_Y\). With the unique spin structure, the kernel of the Gram matrix \(G_g=J_g^*J_g\) on the four-dimensional complex trace space consists of traces of global smooth untwisted positive twistor spinors for \(\widehat g\). A nonzero solution would make the closed conformal class round by RTD's curvature, signature and developing-map argument, giving positive Yamabe constant. Equivalently, in each unit-volume Yamabe representative the identity \(P^*P=\tfrac34D^-D^+-R/4\) gives \(\|P\psi\|_2^2\ge 2\sqrt2\,\pi\|\psi\|_2^2\), since \(R=Y(M_Y,[g])\). Conformal covariance carries the kernel conclusion to every representative. Consequently \(G_g\) has complex rank four at every compatible filling. [RTD recognition](../../../06_real_time_dynamics/manuscript/real_time_geometric_evolution.tex#L75) · [RTD twistor identity and conformal covariance](../../../06_real_time_dynamics/manuscript/spinors_and_infinity.tex#L11) · [E08c gluing and calibration](32_RELATIVE_TWISTOR_COEFFICIENT_RETURN.md)

In the ordinary unreduced complex specialization of note 01, the total dimension is \(8\dim_{\mathbb C}Kh(L)-2\operatorname{rank}_{\mathbb C}(G_g)\operatorname{rank}_{\mathbb C}[\Phi]\). For the positive trefoil this is \(8\cdot4-2\cdot4\cdot1=24\). For the unknot it is \(8\cdot2=16\), since \([\Phi]=0\). Both values hold at every admissible filling and therefore are also the maxima for this carrier and puncture. The corresponding standard round maxima are \(32\) and \(16\). [Note 01, dimension formula and table](../../brainstorm/notes/01_RELATIVE_TWISTOR_KHOVANOV_COMPLEX.md#turning-that-coefficient-into-a-differential)

## The matrix can tend to zero

Fix the boundary Hermitian norm on the trace space. As in note 01, keep the round model outside a small ball of radius \(r\) disjoint from the marked cap and collar, and insert the compact core of \(M_Y\) there using the coordinate connected sum with \(S^4\). The identification preserves the prescribed collar, and the resulting metrics \(g_r\) are admissible on the same punctured carrier. For each trace \(s\), cut its model round twistor \(\psi_s\) to zero in a wholly round annulus of radii comparable to \(r\) before reaching the inserted core. For the trial lift \(\chi_r\psi_s\), the defect is the Clifford-trace-free projection of \(d\chi_r\otimes\psi_s\). The bounds \(|d\chi_r|=O(r^{-1})\), annular volume \(O(r^4)\), and the bounded round extension from the finite-dimensional trace space give
\[
0\le\langle G_{g_r}s,s\rangle
\le \|P_{g_r}(\chi_r\psi_s)\|_{2,g_r}^2
\le C r^2\|s\|_V^2.
\]
The same closed Yamabe bound applies along this sequence. Thus every matrix in it has rank four, while its operator norm tends to zero and the infimum of the least eigenvalue over compatible metrics is zero. The uniform closed gap on unit-volume Yamabe representatives uses a volume and spinor norm in those representatives. The boundary matrix uses the prescribed round metric germ and its fixed trace norm. [Note 01, round-annulus construction](../../brainstorm/notes/01_RELATIVE_TWISTOR_KHOVANOV_COMPLEX.md#turning-that-coefficient-into-a-differential)
