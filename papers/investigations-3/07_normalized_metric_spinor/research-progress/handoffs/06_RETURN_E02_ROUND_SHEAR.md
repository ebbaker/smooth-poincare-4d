# 06 · NMS-E02b return on the normalized round shear

4 December 2026, America/New_York. For Edward B. Baker III with OpenAI Codex assistance. Bounded E task on checkout `cb36326f658c`, reader configured as `gpt-6.2-sol`/ultra. Actual serving model and effort are unavailable for independent verification. The [E02 v1 issue](04_ISSUE_E02_COMPACTNESS_AND_SHEAR.md) has working blob `374124fb578e`. The checked [RTD-B04 note, equations (4)–(7)](../../../06_real_time_dynamics/notes/01_RTD_B04_ZERO_TRANSVERSE_GAP_20261204.md#L47) has blob `e0e9d59b9cfa`, matching the issue. Its fixed shear, normalization, transversality and original residual are inputs. The physical divergence, Ricci variation, Hessian and growth rate were recalculated below.

## Result at fixed penalty

On the outward oriented unit round Riemannian \(S^4\) with its unique spin structure and the RTD positive twistor of unit \(L^2\) norm, let \(u_L=(h_L,0)\) be the exact RTD unit kinetic displacement. Work with the identity marking and RTD symmetric-frame and half-density comparisons. On this sequence, for every fixed \(\varepsilon>0\),

\[
\operatorname{Hess}(F+\varepsilon C)[u_L,u_L]
\ \ge\ \max\{2\varepsilon,\ (49/32)\varepsilon e^{4L}\} .
\]

Here \(F=\frac12\int |P_g\psi|^2dV_g\), \(C=\int|\operatorname{Ric}_g-(R_g/4)g|^2dV_g\), and \(L>0\) is the RTD scale parameter. If \(s_+=\sup\operatorname{supp} b\) for the fixed nonzero smooth real cutoff \(b\in C_c^\infty((1,2))\), then \(L^{-1}\log\operatorname{Hess}C[u_L,u_L]\to 4s_+\). The unmodified Hessian on these same unit displacements tends to zero as \(L^{-2}\). The fixed penalty controls this specific transverse sequence.

## Trace, divergence and round variation

Use stereographic coordinates from the spinor zero \(p\). Write \(r=|x|\), \(t=\log r\), \(g=\Omega^2\delta\) with \(\Omega=2/(1+r^2)\), and \(\chi_L(t)=b(t/L)\). For the issue's fixed anti-self-dual algebraic Weyl tensor, denoted here by \(\mathcal W\), set \(k_{ij}=\mathcal W_{iajb}x^a x^b\), \(q=\chi_L k\), and \(\widetilde h_L=\Omega^2q\). Then \(h_L=\widetilde h_L/\|\widetilde h_L\|_{L^2(g)}\) by the frozen zero-spinor-velocity kinetic norm. These tensors are smooth across \(p\) by compact support in the chart for each \(L\). [RTD-B04, equations (4)–(5) and normalization](../../../06_real_time_dynamics/notes/01_RTD_B04_ZERO_TRANSVERSE_GAP_20261204.md#L47)

By Weyl symmetries \(k\) is symmetric, \(\operatorname{tr}_\delta k=0\), \(k_{ij}x^i=0\), and \(\partial^i k_{ij}=0\). For divergence the derivative on the first factor \(x^a\) contracts an antisymmetric pair, and on the second factor \(x^b\) it gives a Ricci trace. The radial cutoff derivative contracts \(k\) with \(x\), so \(q\) is also flat divergence-free. Write \(\omega=\log\Omega\). Applying the conformal Christoffel change to \(\Omega^2 q\) gives

\[
\operatorname{tr}_g\widetilde h_L=\operatorname{tr}_\delta q=0,\qquad
\nabla_g^i(\widetilde h_L)_{ij}
=\partial^i q_{ij}+4q_{ij}\partial^i\omega
 -(\operatorname{tr}_\delta q)\partial_j\omega=0 .
\]

The conformal divergence term vanishes because \(\omega\) is radial. Thus \(h_L\) is physically trace-free and divergence-free on the entire sphere. Its half-density correction from the metric trace vanishes, and the prescribed spinor tangent is zero. A path with this constrained tangent can be made by volume-normalizing \(g+s h_L\) and using the unitary spin comparison, including the volume half-density, to preserve the spinor norm. Volume normalization has zero first derivative for this trace-free tangent.

Let \(E(g)=\operatorname{Ric}_g-(R_g/4)g\). Use \(\Delta=\nabla^k\nabla_k\) on covariant tensors, so \(-\Delta\) is nonnegative. Differentiating the connection and contracting gives

\[
(D\operatorname{Ric}[h])_{ij}=\tfrac12\bigl(
\nabla_k\nabla_i h^k{}_j+\nabla_k\nabla_j h^k{}_i
-\Delta h_{ij}-\nabla_j\nabla_i\operatorname{tr}_g h\bigr) .
\]

On the unit sphere, \([\nabla_k,\nabla_i]h^k{}_j=4h_{ij}-g_{ij}\operatorname{tr}_g h\). Hence for a divergence-free trace-free \(h\), \(D\operatorname{Ric}[h]=\tfrac12(-\Delta+8)h\). The scalar derivative vanishes by taking the trace and using \(\operatorname{Ric}=3g\). Subtracting the derivative of \((R/4)g\), with \(R=12\), gives

\[
 DE[h]=\tfrac12(-\Delta+2)h,\qquad
 \operatorname{Hess}C[(h,0),(h,0)]=\tfrac12\|(-\Delta+2)h\|_{2,g}^2 .
\]

The squared-norm Hessian uses \(E(g)=0\), so variations of the tensor inner product, density and path acceleration have no contribution. The same reasoning applies to \(F\) at \(P_g\psi=0\). For unit \(h\), pairing \((-\Delta+2)h\) with \(h\) gives \(\|\nabla h\|_2^2+2\), proving the bound \(\operatorname{Hess}C[(h,0),(h,0)]\ge2\). From the original residual, \(\operatorname{Hess}F[u_L,u_L]=\|b'\|_2^2(1+O(e^{-2L}))/(32V\|b\|_2^2L^2)\). [RTD-B04, residual and unit normalization](../../../06_real_time_dynamics/notes/01_RTD_B04_ZERO_TRANSVERSE_GAP_20261204.md#L59) · [RTD, original Hessian at a twistor](../../../06_real_time_dynamics/manuscript/real_time_geometric_evolution.tex#L128)

## Exact radial norm and removal of the penalty

Let \(\gamma\) be the round metric of the angular unit \(S^3\), and \(K\) the restriction of \(\mathcal W_{iajb}\theta^a\theta^b\) to tangent slots of \(S^3\). The radial slots vanish and \(K\) has angular trace zero. Its angular divergence vanishes from the flat divergence of \(k\): a tensor with angular orthonormal components \(f K\) and zero radial slots in a warped metric \(dy^2+S(y)^2\gamma\) has angular divergence \((f/S)\operatorname{div}_\gamma K\) and radial divergence \(-(S'/S)f\operatorname{tr}_\gamma K\). Apply this with \(S=r\), \(f=r^2\). In the same warped orthonormal frame the angular components of the rough Laplacian of such a tensor are

\[
 \bigl(f''+3(S'/S)f'-2(S'/S)^2 f\bigr)K+(f/S^2)\Delta_\gamma K .
\]

The radial slots vanish when \(\operatorname{tr}_\gamma K=0\) and \(\operatorname{div}_\gamma K=0\). The formula follows from \(\nabla_{E_0}E_a=0\), \(\nabla_{E_a}E_0=(S'/S)E_a\) and radial component \(-(S'/S)\delta_{ab}E_0\) of \(\nabla_{E_a}E_b\) in a radially parallel angular frame. In particular the two angular tensor slots give the term \(-2(S'/S)^2 fK\). The flat tensor \(k\) has zero Euclidean Laplacian because contracting its two factors of \(x\) gives a Weyl trace. Applying the formula with \(S=r\) and \(f=r^2\) then gives \(\Delta_\gamma K=-6K\).

On the round sphere put \(y=d_g(p,\cdot)=2\arctan(1/r)\), \(S=\sin y\). The angular orthonormal components of \(\widetilde h_L\) are \(f(y)K\), with \(f(y)=r^2\chi_L(t)\). As \(S'=\cos y\), the angular components of \((-\Delta+2)\widetilde h_L\) are

\[
 \bigl(-f''(y)-3\cot y\,f'(y)+8\csc^2y\,f(y)\bigr)K .
\]

Set \(w_L(t)=e^{2t}\chi_L(t)\) and \(c(t)=\cos y=\tanh t\). Then \(dy/dt=-S\), so the last components equal \(S^{-2}(-w_L''+2c w_L'+8w_L)K\), with derivatives now in \(t\). The round volume becomes \(S^4dt\,d\theta\). With \(J=\int_{S^3}|K|_\gamma^2d\theta>0\), this gives \(\|(-\Delta+2)\widetilde h_L\|_2^2=J\int|-w_L''+2c w_L'+8w_L|^2dt\), while \(\|\widetilde h_L\|_2^2=16J\int (1+e^{-2t})^{-4}\chi_L^2dt\), as in RTD (5). Thus the penalty Hessian on the exact normalized tangent is

\[
 H_L:=\operatorname{Hess}C[u_L,u_L]
 =\frac{\int_{\mathbb R}|-w_L''+2c w_L'+8w_L|^2dt}
 {32\int_{\mathbb R}(1+e^{-2t})^{-4}\chi_L^2dt} .
\]

By compact-support integration by parts,
\(\int (-w_L''+2c w_L'+8w_L)w_L\,dt=\int ((w_L')^2+(8-c')w_L^2)dt\ge7\|w_L\|_2^2\), since \(c'=\operatorname{sech}^2t\le1\). Cauchy–Schwarz and \(\operatorname{supp}\chi_L\subset(L,2L)\) now give \(H_L\ge(49/32)e^{4L}\).

For the logarithmic rate, the same argument gives \(H_L\ge c_d e^{4(s_+-d)L}\) for each fixed \(d>0\): integrate \(w_L^2=e^{4t}b(t/L)^2\) on a fixed interval in \(t/L>s_+-d\) where \(b\) is nonzero. For the upper bound substitute \(t=Ls\). The numerator divided by \(Le^{4s_+L}\) is

\[
 \int e^{4L(s-s_+)}\left[(4+4\tanh(Ls))b(s)
   +(-4+2\tanh(Ls))L^{-1}b'(s)-L^{-2}b''(s)\right]^2ds.
\]

It tends to zero by dominated convergence on the fixed support. The denominator divided by \(L\) tends to \(32\|b\|_2^2\). This proves \(H_L=o(e^{4s_+L})\) with logarithmic growth rate \(4s_+\), without a particular vanishing order for the cutoff at the outer edge.

The Hessian for \(\varepsilon_L>0\) is the RTD residual square plus \(\varepsilon_L H_L\). Taking \(\varepsilon\downarrow0\) at fixed \(L\) restores the unmodified Hessian. For simultaneous removal, \(\varepsilon_L=e^{-\alpha L}\) with \(0<\alpha<4s_+\) still gives divergence, and \(\alpha\ge4s_+\) gives a Hessian tending to zero on this sequence. The calculation proves the fixed-penalty lower bound on the assigned tangent and its scale. A gap on the full modified configuration space, nonlinear compactness and same-carrier attainment require separate evidence. No source version or normalization discrepancy arose.
