# DLP-E37 · Independent commutator obstruction for the B18 doublet

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Base `d59b9740a3b5`. Actual serving model variant and effort are unavailable. The inputs are the working-tree [R18 packet](../research-progress/02_DIRAC_LIOUVILLE_PRIMITIVES.md#r18--b18-single-doublet-test-issued-1-december-2026), [R01 request](../research-progress/handoffs/DLP_R01_REQUEST_20261201.md) (`ff42afbf4ef3`), [marked pair](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres) (`e6edd1af3b87`), [core brackets](../notes/DLP_CORE_BRACKETS_20261201.md) (`e6ee37b5afc1`) and [coupling conventions](../brainstorm/notes/QUATERNIONIC_CONNECTION_AND_POLE_TRIPLE_20261201.md#one-prescribed-real-form-and-a-rotating-spinor-direction) (`becf647cec3e`). The calculation was reconstructed independently of E36.

The prescribed positive chiral connection with the central Euler primitive forces every smooth solution of the pure doublet equation to vanish on the actual positive collar's open raw-core overlap. The witness is an invertible multiplication operator obtained from five full commutator words of lengths at most five. A single exact modular evaluation at the origin detects it. The ensuing obstruction applies to any nowhere-zero column with the R18 end data.

## Physical connection and type

Use scaled, complex-oriented real coordinates \((x,y,u,v)\), \(Z=x+iy\), \(W=u+iv\). Write \(Q=|Z|^2+|W|^2\), \(P=\kappa\epsilon^2=2^{-200}\), and \(\lambda=2^{80}\). The unchanged plateau \(Q<2\) has \(\Omega=P\omega_G\), where
\[
\begin{aligned}
 f&=x^2+y^2-u^2-v^2-1,& r&=-(\lambda+x)v-yu,& s&=(\lambda-x)u+yv,\\
 \omega_G&=f(dx\wedge dy+du\wedge dv)+r(dx\wedge du-dy\wedge dv)-s(dx\wedge dv+dy\wedge du).
\end{aligned}
\]
Let \(e_j\) be the coordinate fields indexed from 0, \(A\) the skew map with \(\delta(Ae_j,e_k)=\omega_G(e_j,e_k)\), \(S=f^2+r^2+s^2\), and \(t=\sqrt S>0\). Then \(A^2=-S\operatorname{Id}\), \(J=A/t\), and the physical compatible metric is \(\widehat g=Pt\delta\). The central one-form is \(\alpha=P\lambda_G\), with \(\lambda_G=\iota_E\omega_*\) for the Euler field \(E\). The normalized \(\omega_*\) has the same displayed form as \(\omega_G\) with coefficients
\[
 \left(\frac{x^2+y^2-u^2-v^2-2}{4},
 -\left(\frac{\lambda}{3}+\frac{x}{4}\right)v-\frac{yu}{4},
 \left(\frac{\lambda}{3}-\frac{x}{4}\right)u+\frac{yv}{4}\right).
\]
The three homogeneous pieces of \(\omega_G\) are separately closed and have radial integration factors \(1/2,1/3,1/4\). Hence \(d\lambda_G=\omega_G\). The checker also verifies the derivative in coordinate components. [Gerig, Example 1.7](https://arxiv.org/pdf/1905.10938#page=3) · [Taubes, §2, (2.2), (2.5)–(2.7)](https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806605523900329985-1806605523900329985-9fa5106dca972fdc95f65c34eac2bf03.pdf#page=3) · [Marked scale and primitive](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres)

Set \(\phi=\frac12\log P+\frac14\log S\) and take the spin lift of the oriented frame \(\widehat e_j=e^{-\phi}e_j\). With \(V=\sum V^j e_j\), the conformal connection gives
\[
 \omega_{ab}(V)=\widehat g(\widehat\nabla_V\widehat e_a,\widehat e_b)
   =(\partial_a\phi)V^b-(\partial_b\phi)V^a.
\]
Use Clifford conventions \(c_a^2=-1\) and positive volume eigenvalue for \(-c_0c_1c_2c_3\). The lift \(B(V)=\frac14\sum_{a,b}\omega_{ab}(V)c_ac_b\) has the stated sign since \([c_ac_b,c_a]=2c_b\) and \([c_ac_b,c_b]=-2c_a\) for distinct indices. On the positive summand the generators \(I=c_0c_1\), \(J_q=c_0c_2\), \(K_q=c_0c_3\) act as quaternions with \(I J_q=K_q\). In particular \(c_2c_3=I\), \(c_1c_3=-J_q\), and \(c_1c_2=K_q\). The coefficient of the full covariant derivative \(L_V=V+M_V\) is therefore
\[
 M_V=\tfrac12\left((\omega_{01}+\omega_{23})(V)I+
 (\omega_{02}-\omega_{13})(V)J_q+(\omega_{03}+\omega_{12})(V)K_q\right)
 -iP\lambda_G(V)\mathbf 1.
\]
At the flat end this sign of the central term gives the prescribed phase-one Gaussian. For the physical Euclidean end metric and \(h=|x_{\rm phys}|^2/4\), the radial primitive is \(-dh\circ J\). Thus \((-dh-i\alpha)(V)=0\) for \(JV=-iV\), and the flat-frame first constant column times \(e^{-h}\) solves the end equation. [Frozen end data](../research-progress/handoffs/DLP_R01_REQUEST_20261201.md)

Take \(X=t e_0+iAe_0\), \(Y=t e_2+iAe_2\). Multiplying the coordinate projections by \(t\) clears their initial denominator, and \(JX=-iX,\ JY=-iY\). Every solution of the full \((0,1)\) system satisfies \(L_X\psi=L_Y\psi=0\).

## Cleared relation and exact witness

Write \((V,M)\) for a first-order operator acting as \(V+M\) in the spin frame. The table uses the full bracket
\[
 [(V,M),(W,N)]=\big([V,W],\ V(N)-W(M)+[M,N]\big).
\]
Thus every word annihilates a smooth solution. In word notation \(YXY\) means \([L_Y,[L_X,L_Y]]\), and \(YYYXY\) means \([L_Y,[L_Y,[L_Y,[L_X,L_Y]]]]\). Form the matrix of vector columns \(V_j\) for the ordered basis words \(X,Y,XY,YYYXY\), and call its determinant \(\Delta\). For the word \(w=YXY\), let \(N_j\) be the determinant with vector column \(j\) replaced by \(V_w\). The vector identity \(\Delta V_w=\sum_j N_j V_j\) holds on the entire core, by cofactor expansion. Left multiplication of the corresponding operators yields the zeroth-order relation
\[
 C\psi=0,\qquad C=\Delta M_w-\sum_j N_j M_j.
\]
The coefficients are taken outside the operator words, so this elimination introduces no derivative of a cofactor.

At the origin, \(S=t=1\) exactly. The replay expands through total Taylor degree four at this single point. Each bracket costs at most one derivative, so these jets give all words through length five. The raw polynomial \(S\) has degree four, and the gradient used in the spin lift is \(\partial_a S/(4S)\). The computation uses the prime \(1009\), with \(i\mapsto469\), \(\lambda\mapsto355\), and \(P\mapsto599\). The primitive, spin and Taylor denominators are units at this prime. In particular \(S(0)=1\), the series has \(t(0)=+1\), and the binomial coefficients used to expand \(\sqrt S\) and \(1/S\) through degree four have invertible denominators. The reduction thus represents the prescribed positive branch and the physical scale. The results below are modulo \(1009\). [Replay checker](../numerics/dlp_b18_doublet_replay.py)

| Word | Vector column in \((e_0,e_1,e_2,e_3)\) |
| --- | --- |
| \(X\) | \((1,540,0,0)\) |
| \(Y\) | \((0,0,1,540)\) |
| \(XY\) | \((0,0,355,10)\) |
| \(YYYXY\) | \((633,789,0,0)\) |
| \(YXY\) | \((811,34,0,0)\) |

Here \(\Delta=220\) and \((N_1,N_2,N_3,N_4)=(836,0,0,0)\). The cleared endomorphism has coefficients \((770,288,0,0)\) in \((\mathbf1,I,J_q,K_q)\). The determinant of \(c_0\mathbf 1+c_1 I+c_2 J_q+c_3K_q\) on the complex rank-two summand is \(c_0^2+c_1^2+c_2^2+c_3^2\). For the cleared relation this gives \(\det C=823\bmod1009\). Both \(\det C(0)\) and \(\Delta(0)\) are consequently nonzero in characteristic zero.

## Overlap with the actual exterior collar

The set \(U=\{Q<2,S>0\}\) is connected. Its deleted zero set is \(W=0, |Z|=1\): if \(W\ne0\) then \(r+is=0\) would require \(|Z|=\lambda\). A point with \(W\ne0\) can move first to \(Z=0\), then within the punctured \(W\)-disk. Allowed points with \(W=0\) can move a short distance into \(W\ne0\). All the vector and multiplication coefficients in the cleared relation are real analytic on \(U\). The nonzero evaluation makes the invertibility locus of \(C\) open dense there. On every open subset of \(U\) on which the doublet equation is solved, the column vanishes on this dense locus and then everywhere by continuity.

For the actual marked positive sphere set \(\rho_+=\sqrt{2+h_+}\). Its lower real \(W\)-axis point has \(Z=0, W=d-\rho_+\). There \(W\ne0\), and the frozen bounds \(0<d<1/256\), \(0<h_+<2d^2\) give
\[
 Q=2+h_++d^2-2d\rho_+<2+3d^2-2\sqrt2\,d<2.
\]
An ambient neighborhood of that point lies in \(U\), so the actual exterior open collar has nonempty open intersection with \(U\). Its overlap with the scalar bracket-generating locus also contains a nonempty open patch, by the earlier independent polynomial minor. The conclusion follows for every displacement allowed by R01. It concerns the prescribed B18 coupling on the marked collar. The real primitive, boundary gauge and signed trace from a nowhere-zero B18 column are unavailable because such a column cannot cross this patch. [Marked radii and displacement](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres) · [Scalar bracket locus](../notes/DLP_CORE_BRACKETS_20261201.md#one-exact-bracket-determinant)
