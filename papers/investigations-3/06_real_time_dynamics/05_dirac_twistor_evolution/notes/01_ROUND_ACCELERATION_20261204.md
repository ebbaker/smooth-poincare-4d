# 01 · The free orbit and the acceleration of the coupled pair

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. Lead configured as gpt-6.2-astra/ultra, three bounded E01 computations as gpt-6.2-sol/ultra. Input checkout 515d7317ac2f and the [B01 data](../brainstorm/notes/01_ROUND_CAUCHY_DATA_20261204.md). Analytic model calculation on one closed, oriented unit round four-sphere. The comparison uses real time and the untwisted Riemannian Levi–Civita connection. [Equation and marking](../research-overview/OVERVIEW.md)

For the specified release the free potential stays at \(27/40\). The damped pair law requires the following second derivative at rest, where \(V=8\pi^2/3\) is the round volume.
\[
\boxed{F''(0)=-\frac{81}{25}-\frac{27621}{6400V}.}
\]
The first term comes from motion of the spinor in its moving \(L^2\) sphere. The second comes from motion of the metric within the fixed total volume. The numbers determine a formal two-jet. Each local classical solution with these data must realize it.

## The two modes and the free solution

Write \(x=\cos r\), where \(r\) is distance from the north pole. Along a north-pole meridian, the Killing spinor with prescribed positive initial value has positive part \(\cos(r/2)\) times its radially parallel initial value. For \(u_0=\sqrt{2/V}\,\Phi^+\) this gives \(|u_0|^2=(1+x)/V\) and \(2\nabla_{\nabla x}u_0=(1-x)u_0\). The Killing equation gives \(Pu_0=0,\ D^2u_0=4u_0\). The product rule for \(D^2\), with nonnegative scalar Laplacian \(\Delta x=4x\), gives \(D^2(xu_0)=(9x-1)u_0\). Thus \(u_1=(5x-1)u_0/2\) has \(D^2u_1=9u_1\). The probability density of \(x\) is \(\tfrac34(1-x^2)\) on \([-1,1]\), which gives \(\|u_0\|_2=\|u_1\|_2=1\) and \(\langle u_0,u_1\rangle_2=0\). [Radial calculation](../research-progress/handoffs/02_RETURN_RTS_E01A_20261204.md) · [Bär, §2, Lemma 1 and Theorem 1](https://www.jstage.jst.go.jp/article/jmath1948/48/1/48_1_69/_pdf/-char/en#page=2)

Set \((c_0,c_1)=(4/5,3/5)\), \((\lambda_0,\lambda_1)=(2,3)\). Both evolutions start with \(\psi=c_0u_0+c_1u_1=(1+3x)u_0/2\). The smooth solution of \(i\dot\Psi=D\Psi\) is
\[
\Psi(t)=\sum_{j=0}^1 c_j\left(\cos(\lambda_jt)u_j
             -i\sin(\lambda_jt)D u_j/\lambda_j\right).
\]
Each sine term has negative chirality. The fixed first-order equation fixes the initial velocity. For the full bundle the round operator \(A=P^*P=\tfrac34(D^2-4I)\) has eigenvalues \(0\) and \(15/4\) on these sectors. The \(L^2\) mass in the second sector stays \(9/25\). Thus \(\|P\Psi(t)\|^2=27/20\) and the distance to the full twistor kernel stays \(3/5\). The defect and this spectral distance are intrinsic under spin isometries and constant phase, and under simultaneous pullback of metric and field. [Series-1 Clifford and Lichnerowicz identities](../../../../investigations-1/03_first_order_twistor/02_dirac_and_twistor_spinors/manuscript/dirac_twistor_and_yamabe_rigidity.tex#L223) · [Closed Dirac domain, Bär–Ballmann, Theorem 4.2(3)](https://arxiv.org/pdf/1307.3021v2#page=8)

## The variation seen by the kinetic energy

For a metric variation \(h\), write \(\rho_s=dV_{g_s}/dV_g\) and let \(\beta_s\) be the symmetric-frame spin lift. The horizontal lift has field \(\rho_s^{-1/2}\beta_s\psi\) to first order. Kinetic coordinates for a general velocity are \((h,\eta)\), with \(\eta=\nabla^{\rm fr}_s\psi+\tfrac14\operatorname{tr}_g h\,\psi\). In them the real kinetic pairing is the direct sum of the two \(L^2\) pairings. The tangency conditions are \(\int\operatorname{tr}h=0\) and \(\operatorname{Re}\langle\eta,\psi\rangle_2=0\).

Let \(T_i=P_{e_i}\psi\), \(c_{jk}=[c(e_j),c(e_k)]/2\), and \((\, ,\,)\) denote the real fiber pairing. With indices in orthonormal frames, the horizontal derivative is
\[
d_g^{\rm hor}F[h]=\int\left\{
-\tfrac12 h_{ij}(T_i,\nabla_j\psi)
+\tfrac14\nabla_jh_{ik}(T_i,c_{jk}\psi)
-\tfrac14\nabla_i(\operatorname{tr}h)(T_i,\psi)\right\}dV .
\]
The varying derivative slot and spin connection give the first two terms. The lift cancels the differentiated density in the integral and leaves the displayed gradient of the trace. Integrating by parts against arbitrary symmetric \(h\) defines the tensor \(S\) by \(d_g^{\rm hor}F[h]=\int\langle S,h\rangle\,dV\). This calculation includes variations outside the radial family. [General first variation, equations (1)–(3)](../research-progress/handoffs/03_RETURN_RTS_E01B_20261204.md)

On the specified field the two constraint projections give
\[
\begin{aligned}
S&=\frac{51+36x-231x^2-216x^3}{64V}\,g
       -\frac{39+54x}{32V}\,dx\otimes dx,\\
G_g&=S-\frac{g}{4V}\int\operatorname{tr}S\,dV
     =S+\frac{27}{160V}\,g,\\
G_\psi&=A\psi-\langle A\psi,\psi\rangle_2\,\psi
       =\frac95(2x-1)u_0 .
\end{aligned}
\]
The integral \(\int\operatorname{tr}S=-27/40\) also follows by scaling the metric and horizontally transporting the field. The constraint removes a *constant* multiple of \(g\). In particular \(h=2xg\) is admissible and \(d_g^{\rm hor}F[2xg]=-9/5\). The warped-metric derivation recovers the same tensor using the invariance of its real pairings under constant quaternionic multiplication. Both derivations use the same spinor, temporal transport and norm. [Arbitrary metric variation](../research-progress/handoffs/03_RETURN_RTS_E01B_20261204.md) · [Independent warped variation and conformal test](../research-progress/handoffs/04_RETURN_RTS_E01C_20261204.md)

There is also a check that \(G_g\) changes the geometry to this order. On the totally geodesic equator its tangential restriction is \(309g|_{TS^3}/(320V)\). The integral of the tangential trace of any \(\mathcal L_Xg\) over that equator vanishes by the divergence theorem and zero mean curvature. Hence even allowing arbitrary smooth infinitesimal relabelings of the sphere cannot remove this metric acceleration.

For a direct check of the squared norm, write \(VG_g=b(x)g+c(x)dx^2\), where \(dx^2=dx\otimes dx\). Its three tangential eigenvalues are \(b\) and its meridional eigenvalue is \(b+(1-x^2)c\), in each case after multiplying by \(V\). Taking moments with \(\mathbb E x^{2k}=3/[(2k+1)(2k+3)]\), and zero odd moments, gives
\[
V\|G_g\|_2^2=\mathbb E\big[3b^2+(b+(1-x^2)c)^2\big]=\frac{27621}{6400}.
\]
The two spinor sectors have eigenvalue gap \(15/4\). For any fixed normalized two-mode mixture with weights \(\sqrt{1-\varepsilon^2},\varepsilon\), its projected spin gradient has squared norm \((15/4)^2\varepsilon^2(1-\varepsilon^2)\), giving \(81/25\) for this input. The evaluated metric norm uses the particular representatives frozen here.

## Interpreting the two-jet

At zero pair velocity all terms from the derivative of the kinetic metric have a velocity factor, as does the Rayleigh force. Testing the Lagrange–d’Alembert law therefore sets the kinetic acceleration equal to \((-G_g,-G_\psi)\). In the fixed-carrier frame this means
\[
\ddot g(0)=-G_g,\qquad
(\mathcal D_t^2\psi)(0)=-G_\psi,\qquad
((\nabla_t^{\rm fr})^2\psi)(0)=-G_\psi+\tfrac14(\operatorname{tr}G_g)\psi .
\]
The last correction is pointwise even though \(\int\operatorname{tr}G_g=0\). The chain rule at rest gives \(F'(0)=0\) and \(F''(0)=dF[-G_g,-G_\psi]\), the boxed formula. In the coordinates of the metric and of the \(L^2\)-transported spinor this gives their quadratic Taylor coefficients by dividing their respective accelerations by two.

The constrained initial jet and the full free solution require no coupled existence theorem. If a \(C^2_t C^\infty_x\) coupled solution exists on \([0,\delta)\) with these data, then \(F'(t)=F''(0)t+o(t)<0\) for all sufficiently small positive \(t\). This implication needs existence of a solution, with no uniqueness assumption. The same initial coefficient occurs for conservative release. Damping enters the balance \((K+F)'=-2K\) along a smooth damped trajectory. This identity supplies no implication \(F(t)\to0\) without additional estimates. [Cauchy and attainment assessment](../reviews/01_CAUCHY_AND_RECOGNITION_20261204.md)
