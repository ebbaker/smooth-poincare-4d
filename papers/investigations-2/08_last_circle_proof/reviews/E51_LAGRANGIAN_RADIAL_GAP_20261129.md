# LCP-E51 · The radial gap obstructs every admissible graph in the E48 collar

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen E51 request][request] specifies bounded GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable. Working checkout 7d7a0b949290 with the uncommitted [round 28][round] and [E48 strip][strip]. The cotangent intersection input below was checked in Hofer's primary paper.

**Verdict.** In the E48 model, no smooth graph in the stipulated height strip with the two constant axis germs has an outward-positive contact primitive for its restricted ambient form. This includes all angular dependence and all exact gauges. Each graph encloses the full torus of actions \((75/64,75/64)\) and excludes the full torus of actions \((15/32,15/32)\). An outward-positive primitive would give a compactly supported Hamiltonian image of the latter lying strictly inside the graph, contrary to cotangent zero-section intersection.

## Exact action coordinates and the compact filling

Use E48's unit coordinates \((Z,W)\in S^3\), \(x=|W|^2\), \(\theta=\arg Z,\ \phi=\arg W\) of period \(2\pi\), and outward radial height \(t\). With \(a=5/4\), \(s=1+t\), the primitive on the collar is
\[
 \Lambda=P\,d\theta+Q\,d\phi,\qquad
 P=(1-x)\bigl(s-a(1-x)\bigr),\qquad Q=x(s+a x).
\]
On \(t>1/4\) both coefficients are positive off the axes. Use the map
\[
 \Psi(t,Z,W)=
 \bigl(\sqrt{2(s-a(1-x))}\,Z,\ \sqrt{2(s+a x)}\,W\bigr)
 =:(z',w').
\]
With \(\lambda_{\rm st}=\tfrac12\operatorname{Im}(\bar z'\,dz'+\bar w'\,dw')\), its pullback is \(\Lambda\). This identity holds smoothly at both axes, since the two real square-root factors are smooth and strictly positive and each angular term is its squared-modulus factor times a smooth planar angular form. Thus \(\Psi^*d\lambda_{\rm st}=d\Lambda\) including at the axes.

For injectivity and the inverse put \(S=P+Q=s-a+2a x\). For fixed \(S\) the equation \(Q=x(S+a-a x)\) has derivative \(S+a-2a x=s>0\) on the allowable \(x\)-interval where \(s>a\). Hence the recovered \(x,t\) are unique. The same derivative gives a smooth local inverse for \(x\) in \((S,Q)\) at either axis. Then \(s=S+a-2a x\), and dividing \(z',w'\) by their positive factors recovers \(Z,W\) smoothly in Cartesian coordinates. The action coordinates \(P=|z'|^2/2,\ Q=|w'|^2/2\) are valid on the free part, with \(d\lambda_{\rm st}=dP\wedge d\theta+dQ\wedge d\phi\).

The action Jacobian is \(P_tQ_x-Q_tP_x=s>0\). At fixed \(t>1/4\),
\[
 P Q_x-Q P_x=s(s-a)+2a(s-a)x+2a^2x^2>0 .
\]
The action angle \(\arg(P+iQ)\) therefore increases from \(0\) to \(\pi/2\) along each fixed-height curve. Each fixed-height sphere meets every Cartesian radial ray once, and the curves at different heights are strictly nested. On the free part, the derivative of \(t\) under the standard radial Liouville field \(R=P\partial_P+Q\partial_Q\) is \((P Q_x-Q P_x)/s>0\). The smooth inverse extends this transversality to the axes.

Fix \(t_0=5/16\) and \(t_1=9/4\), below and above the entire allowed graph strip \(3/8\le l(x)<h(x,\theta,\phi)<u(x)\le17/8\). Fill the smooth star-shaped image of the \(t_0\) sphere by its bounded side with \(\lambda_{\rm st}\). The primitive on the attached annular image is the same \(\lambda_{\rm st}\), so the inner seam is an exact smooth match. For each admissible graph the filling and the image of \(t_0\le t\le h\) form a compact smooth domain \(D_h\subset\mathbb C^2\). Near \(t_0\) the annulus lies on the outward side, and the graph stands strictly above the seam, so the sole boundary is the graph. Its orientation as \(\partial D_h\) agrees with outward height. The graph is smoothly \(S^3\) and its axis regularity comes from the prescribed height \(t_*=7/16\) near both axes. The common outer bound \(P+Q\le1+t_1+a=9/2\) places all the domains in the closed Cartesian ball of radius \(3\). This standard filling is introduced only for the collar model.

## Two full tori on the same action ray

The equation \(P=Q\) has height
\[
 t_{\rm diag}(x)=\frac{1+3x}{4(1-2x)}-\frac54x
 \quad\text{at }x\ne\tfrac12 .
\]
At \(x=3/8\) this gives \(t=53/32\), \(P=Q=75/64\). The bump attains one there and \(l(3/8)=2\), so this entire torus \(L_{\rm in}\) is strictly interior to every \(D_h\), with a height gap at least \(11/32\). At \(x=1/4\) the height is \(9/16\), \(P=Q=15/32\), while the bump vanishes and \(u(1/4)=1/2\). This entire torus \(L_{\rm out}\) is strictly exterior, with gap at least \(1/16\). These comparisons take place in the injective annular chart and hold at every angular pair. Both tori have positive actions and are Lagrangian constant sections over \(T^2\). Under the fibre dilation \(D_\tau(P,Q)=(e^\tau P,e^\tau Q)\), one has \(D_{-T}L_{\rm in}=L_{\rm out}\) for \(T=\log(5/2)\).

## Gauge cutoff and inward Liouville flow

Suppose a smooth primitive \(\ell\) on \(\partial D_h\) of \(d\lambda_{\rm st}|_{\partial D_h}\) has \(\ell\wedge d\ell>0\) in the outward orientation. Since \(H^1(S^3;\mathbb R)=0\), it has the form \(\lambda_{\rm st}|_{\partial D_h}+df\). On the constant end germs \(\lambda_{\rm st}\) itself is contact positive by the fixed-height determinant above, and the characteristic there preserves \(x\). Choose a smooth \(0\le\chi(x)\le1\) equal to zero near both axes and one outside slightly larger end neighborhoods, with both transitions inside the constant germs. For any positive characteristic field \(K\) on the graph, \(K\chi=0\). The evaluation of \(\lambda_{\rm st}+d(\chi f)\) on \(K\) is
\[
 (1-\chi)\lambda_{\rm st}(K)+\chi\ell(K)>0 .
\]
The region with \(\chi<1\) is contained in the already positive ends. Thus the gauge may be replaced by one supported on a compact subset of the free part of the boundary. Smooth normal projection and a compactly supported tubular cutoff extend \(\chi f\) to a smooth function \(g\) in the ambient space, supported away from the two axes. Under the action coordinates this also gives a smooth compactly supported function on all \(T^*T^2\) by zero extension.

Define \(Y\) on \(\mathbb C^2\) by \(\iota_Y d\lambda_{\rm st}=\lambda_{\rm st}+dg\). This is outward on \(\partial D_h\), since restricting the contraction of \((d\lambda_{\rm st})^2/2\) with \(Y\) gives the positive contact volume there. The forward flow \(\Phi_\tau\) of \(-Y\) therefore keeps interior points in \(\operatorname{int}D_h\) for all \(\tau\ge0\). The field is a linear radial field outside a compact set, ensuring completeness. On the cotangent free chart, use \(\iota_{X_g}\Omega=-dg\), \(\Omega=d\lambda_{\rm st}\). Then \(Y=R-X_g\). This formula defines the same flow on the positive quadrant of the full \(T^*T^2\). Its extension there is complete and preserves that quadrant: in a neighborhood of either fibre-axis hypersurface the perturbation is zero and \(-R\) is tangent to the hypersurface, so uniqueness forbids a crossing or finite-time hit. The trapped torus \(\Phi_T(L_{\rm in})\) consequently lies in the cotangent chart with positive actions.

## Removing the dilation and intersecting the excluded section

The dilation is conformal, \(D_\tau^*\Omega=e^\tau\Omega\). The time-dependent generator of \(D_\tau\circ\Phi_\tau\) is
\[
 R+(D_\tau)_*(-R+X_g)=(D_\tau)_*X_g
   =X_{e^\tau g\circ D_{-\tau}}.
\]
The last formula follows from the conformal pullback of \(\Omega\) with the stated Hamiltonian sign. Thus
\[
 B_\tau=D_{-T}\circ(D_\tau\circ\Phi_\tau)\circ D_T,
 \qquad 0\le\tau\le T,
\]
is a Hamiltonian isotopy starting at the identity on \(T^*T^2\), with Hamiltonian \(e^{\tau-T}g\circ D_{T-\tau}\). Its supports lie in the compact union of \(D_{\tau-T}(\operatorname{supp}g)\) over this finite time interval, uniformly away from the fibre axes. At the final time \(B_T(L_{\rm out})=\Phi_T(L_{\rm in})\). The conformal flow itself has a different cohomological effect. In fact \(\Phi_\tau^*(\lambda_{\rm st}+dg)=e^{-\tau}(\lambda_{\rm st}+dg)\), since \((\lambda_{\rm st}+dg)(Y)=0\). This gives the same action scaling modulo exact forms.

Translate the fibres by the closed constant one-form \(-\tfrac{15}{32}(d\theta+d\phi)\). The translation is symplectic, sends \(L_{\rm out}\) to the zero section, and conjugates \(B_\tau\) to a smooth Hamiltonian isotopy with a common compact support. Hofer's *Lagrangian embeddings and critical point theory*, §I.1, Theorem 2, p. 409, applies to a compact connected base \(M\) and a smooth compactly supported time-dependent Hamiltonian on \(T^*M\). Its boundary-value conclusion gives a trajectory starting and ending on the zero section. Here \(M=T^2\). Rescale time to \([0,1]\) and negate the Hamiltonian to match the source's opposite sign convention. An intersection follows without a transversality or nondegeneracy assumption. [Hofer, primary statement][hofer]

Undoing the fixed translation gives \(B_T(L_{\rm out})\cap L_{\rm out}\ne\varnothing\). This contradicts \(B_T(L_{\rm out})\subset\operatorname{int}D_h\) and \(L_{\rm out}\cap D_h=\varnothing\). The obstruction uses the exact collar identification, the standard filling below it, and the unchanged positive constant axis germs. It therefore concerns every admissible graph in the specified model. Applying it to another collar requires the appropriate action-coordinate geometry and enclosed and excluded full sections.

[request]: ../research-progress/handoffs/REQUEST_E51_E52_LAGRANGIAN_RADIAL_GAP_20261129.md
[round]: ../research-progress/REGISTER.md#follow-through-from-the-ordered-pair-test
[strip]: E48_PHASE_REPLAY_20261129.md#explicit-reversed-pair-on-an-actual-collar
[hofer]: https://www.numdam.org/item/AIHPC_1985__2_6_407_0.pdf#page=3
