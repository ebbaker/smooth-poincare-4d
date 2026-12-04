# 01 · SP4-RTH-E01a · Truncated-ball energy and the marked end

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The issued helper setting was `gpt-6.2-sol`/ultra. Actual serving variant and realized effort were unavailable. This analytic calculation uses checkout `515d7317ac2f`, the added B01 freeze and E01 request revision 1. It concerns the smooth linearized equation on the positively oriented round stereographic control. [Frozen B01](../brainstorm/notes/01_FLAT_MARKED_CAUCHY_PROBLEM_20261204.md) · [Issued packet](../research-progress/handoffs/01_ISSUE_RTH_E01_20261204.md)

## Frozen equation and speed

In the fixed affine coordinate \(x\in\mathbb H\), use \(d^4x\), the labelled triple \(U=(L_i,L_j,L_k)\), and the Euclidean tensor pairings of B01. In particular each vector-valued two-form norm counts each unordered orthonormal pair once. Write \(a\in T\) for the tangent triple, \(D=\sum_j S_j\partial_j\) for the linearized Nijenhuis operator and \(L=D^*D\). The two runs solve

\[
a_{tt}+\gamma a_t+D^*Da=0,\qquad
(a(0),a_t(0))=(L(\chi b),0),\qquad \gamma\in\{0,1\},
\]

with the compact radial bump \(\chi\) and the shear \(b=([\operatorname{diag}(0,1,-1,0),U_a])_a\). Both phase entries lie in the distributional transverse sector \(\ker G^*\). At nonzero frequency let \(P_\xi\) be orthogonal projection in \(T\) onto \((\ker S_\xi)^\perp\). This is the transverse subspace by the frozen symbol kernel. The calculation below gives its exact eigenvalue. [Flat symbol, both sections](../../../../master-3/brainstorm/notes/07_FLAT_TRIPLE_SYMBOL_20261204.md)

At \(\xi=e^0\), represent \(A=([H,U_a])_a\) with \(H(1)=0\), using the freedom to subtract right multiplication. For \(u\in\{i,j,k\}\), with \(U=L_u\) and \(w\) in an orthonormal basis of \(W_u=\operatorname{span}\{1,u\}^\perp\), the symbol entries on \((1,w)\) and \((u,w)\) are \(-UA_Uw\) and \(-A_Uw\). The pairs \((1,u)\) and the pair spanning \(W_u\) give zero. Also \(|A_Uu|=|A_U1|=|H(u)|\). Thus

\[
|S_{e^0}A|^2=2|A|^2-4|H|_{\rm HS}^2.
\]

Let \(P_{\rm R}\) denote the orthogonal projection in real endomorphisms onto the right multiplications. If \(C_u H= L_u H L_u^{-1}\), then \((1+C_i+C_j+C_k)/4=P_{\rm R}\) by averaging the four conjugations. Since \([H,L_u]L_u^{-1}=H-C_uH\) and each \(C_u\) is an isometry,

\[
|A|^2=8\bigl(|H|_{\rm HS}^2-|P_{\rm R}H|_{\rm HS}^2\bigr).
\]

In \(H(1)=0\), split orthogonally as \(H=H_\perp+V_q\) with \(V_q=R_q-q\otimes e^0\), where \(R_q(x)=xq\). Orthogonality to all \(V_q\) implies \(P_{\rm R}H_\perp=0\). Since \(|V_q|^2=3|q|^2\) and \(P_{\rm R}V_q=\tfrac34R_q\), the two square norms become \(|A|^2=8|H_\perp|^2+2|V_q|^2\) and \(|S_{e^0}A|^2=12|H_\perp|^2\). The decomposition is also orthogonal in the triple pairing by polarization of the first identity. Unit right multiplications commute with the triple and transport \(e^0\) to every unit covector. Homogeneity and polarization now give

\[
S_\xi^*S_\xi=\tfrac32|\xi|^2P_\xi\quad(\xi\ne0),\qquad
c:=\max_{|n|=1}\|S_n\|=\sqrt{3/2}.
\]

The frozen data are smooth and compactly supported in \(\overline B_1\). The transverse Fourier equations preserve the sector and have nonnegative stiffness, so their scalar energies are nonincreasing for either \(\gamma\). Applying this estimate after any spatial derivative, and integrating \(a_t\) for the zeroth-order \(L^2\) bound on each bounded time interval, gives smooth finite-energy solutions for all finite times. This also provides the spatial integrability needed to exhaust unbounded domains below.

## Fixed and moving spheres

Set \(v=a_t\), \(w=Da\) and \(e=(|v|^2+|w|^2)/2\). The local equations are \(v_t=-\gamma v+\sum_jS_j^*\partial_j w\) and \(w_t=\sum_j S_j\partial_j v\), so

\[
\partial_t e+\gamma|v|^2=\sum_j\partial_j\langle S_jv,w\rangle.
\]

On \(B_R=\{|x|<R\}\), define \(E_R(t)=\int_{B_R}e\,dx\), with outward unit normal \(n=x/R\) on \(\partial B_R\). The conormal is \(h=S_n^*Da\). The Green term \(J=\langle v,h\rangle=\langle S_nv,w\rangle\) measures energy entering the ball with the sign in the identity

\[
\frac{d}{dt}E_R(t)+\gamma\int_{B_R}|v|^2\,dx
=\int_{\partial B_R} J\,d\sigma.
\]

This includes \(B_2\) by setting \(R=2\). Every term is from the local equation and the affine density. The pointwise estimate is \(|J|\le c|v|\,|w|\le c e\). A transverse nonzero \(z\) for the normal covector yields opposite signs at the trace values \(w=S_nz\), \(v=\pm z\). These are the local jet values of a normal position derivative \(z\) and a spatially constant velocity near the point. The two jets satisfy the transverse constraint there. This sign test concerns the boundary form. The frozen Cauchy solution supplies its own trace.

For positive differentiable \(R(t)\), the boundary has normal velocity \(R'(t)\) and

\[
\frac{d}{dt}E_{R(t)}(t)+\gamma\int_{B_{R(t)}}|v|^2\,dx
=\int_{\partial B_{R(t)}}\bigl(J+R'(t)e\bigr)\,d\sigma.
\]

The exterior identity has the opposite sign on the right. It follows by exhausting the exterior with a cutoff equal to one up to radius \(M\), supported inside \(2M\) and with gradient bounded by \(C/M\). The integrated cutoff error on \([0,T]\) is bounded by \((Cc/M)\int_0^T\int_{\mathbb R^4} e\,dx\,dt\), which tends to zero. For \(R(t)=1+ct\), \(J+ce\ge0\), so exterior energy with zero initial value stays zero. At a point with \(|x|>1+ct\), the velocity has vanished up to time \(t\). The initial position vanishes there as well. Hence

\[
\operatorname{supp}a(t)\cup\operatorname{supp}v(t)
\subseteq\overline B_{1+ct}\qquad(t\ge0).
\]

A fixed artificial boundary needs data controlling the energy pairing, such as the homogeneous conormal condition \(h=0\), a time-independent Dirichlet trace giving \(v=0\), or a relation \(h=-Bv\) with \(\langle v,Bv\rangle\ge0\). These examples give the stated sign for smooth solutions with compatible data. Well-posedness of a boundary problem would require its own analysis. To reproduce the whole-space evolution after the cone reaches the boundary, the artificial boundary needs the corresponding exterior coupling or trace.

## Uniform estimate and its time quantifiers

Let \(E(t)=\int_{\mathbb R^4}e\,dx\) and \(E_0=\tfrac12\|D L(\chi b)\|_2^2\). For every finite \(T\ge0\), every fixed \(R\ge1+cT\) encloses the solution for the entire interval \([0,T]\). Its boundary term vanishes there, including at equality by smoothness and exterior vanishing. In particular the full balance on \(B_2\) is guaranteed through \(t=1/c\). Exhaustion gives the whole-space identity and its uniform truncation bound

\[
\begin{aligned}
E(t)+\gamma\int_0^t\|a_s(s)\|_2^2\,ds&=E_0 &&(t\ge0),\\
E_R(t)+\gamma\int_0^t\int_{B_R}|a_s|^2\,dx\,ds&\le E_0 &&(R>0,\ t\ge0).
\end{aligned}
\]

For fixed \(R\), the signed time integral of the Green term from \(0\) to \(t\) lies between \(-E_R(0)\) and \(E_0-E_R(0)\). For \(R\ge1\) its upper bound is zero, even though the instantaneous boundary pairing has either algebraic sign. On the transverse sector, Plancherel also gives \(\|Da(t)\|_2^2=c^2\|\nabla_x a(t)\|_2^2\). The equality on a fixed ball has the quantifiers \(\forall T<\infty\ \forall R\ge1+cT\ \forall t\in[0,T]\). The bound on all radii and the cone do not yield any single radius enclosing the support for all times.

## First missing marked-end estimate

If \(a=([H,U_a])_a\), the fixed-density metric variation in \(x\) is \(h_x=-2(\operatorname{Sym}H)_0\). Indeed conjugation by \(F=\exp(\epsilon H)\) gives the compatible metric \((F^{-1})^*\delta_x\), multiplied by \((\det F)^{1/2}\) to retain the prescribed four-dimensional volume density. This derivative is independent of the right-multiplication ambiguity. For the round representative, put \(y=x^{-1}\) and \(O_y=|y|^2d_y(y^{-1})\in SO(4)\). Its compactified first variation is

\[
k_y(t,y)=\frac{4}{(1+|y|^2)^2}\,O_y^{\mathsf T}h_x(t,y^{-1})O_y.
\]

For each bounded time interval \([0,T]\) this variation vanishes on the common marked neighborhood \(|y|<(1+cT)^{-1}\), so it extends smoothly there by zero. For an inference by convergence, PHI requires the limiting integrable triple on the whole puncture and a smooth positive representative of its class at the original point. The shrinking neighborhoods and the unweighted derivative energy give no spatially weighted end estimate on a single pole neighborhood for passing to that limit. In particular, derivatives in \(y\) differentiate both the angular factors \(O_y\) and the inversion, whose derivative has norm \(|y|^{-2}\). The affine energy identity carries no corresponding weights. The first missing implication for B02 is control sufficient for smooth positive compactification in the original chart as \(t\to\infty\). The finite-time cone and whole-space balance are established for this flat linear control. [PHI-E01, recognition implication and marked round converse](../../../../investigations-2/12_hypercomplex_forms_and_quaternionic_lines/01_punctured_hypercomplex_integrability/research-progress/handoffs/RETURN_PHI_E01_20261202.md)
