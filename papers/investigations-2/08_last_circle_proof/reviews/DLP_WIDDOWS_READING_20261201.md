# Widdows’ quaternion-valued complex on the matched Gerig control

1 December 2026, for Edward B. Baker III with OpenAI Codex assistance. Actual serving model variant and effort unavailable. Base `d59b9740a3b5`. This is a source reading, a flat local obstruction and an explicit primitive calculation on the original matched control. The input is the [frozen Gerig pair](../research-progress/handoffs/DLP_R01_REQUEST_20261201.md), including the physical form, original cutoff and translated spheres. The [raw core coefficients](../notes/DLP_CORE_BRACKETS_20261201.md#the-unmodified-core-and-its-polynomial-fields) determine the calculations below.

## The quaternion-valued exterior derivative

Widdows uses a fixed hypercomplex triple in §3.4 and combines its action on forms with right quaternion multiplication. In §6.1, Definition 6.1.2, the Cauchy–Riemann–Fueter operator on \(f=h_0+\sum_j h_j\mathbf i_j\) is \(dh_0+\sum_j I_jdh_j\). Section 6.2, Lemma 6.2.3 and Proposition 6.2.4, give the quaternion-valued splitting of \(df\) and identify q-holomorphicity with \(\bar\delta f=0\). Section 7.1, Definition 7.1.4 and Theorem 7.1.5, extend that splitting to forms. Here \(d\) is the componentwise exterior derivative, \(d=\delta+\bar\delta\), and both operators square to zero and anticommute. Example 7.1.8 gives the degree-two components explicitly in four dimensions. The proof uses the torsion-free Obata connection of the fixed hypercomplex structure. The application here uses the constant flat triple on the marked Cartesian chart. [Widdows §3.4, printed pp. 40–41](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=45) · [§6.1, printed p. 82](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=87) · [§6.2, printed pp. 87–88](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=92) · [§7.1, printed pp. 102–105](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=107)

In complex-oriented scaled coordinates \((Z,W)=(x+iy,u+iv)\) use the constant Euclidean self-dual basis
\[
\Sigma_1=dx\wedge dy+du\wedge dv,\quad
\Sigma_2=dx\wedge du-dy\wedge dv,\quad
\Sigma_3=dx\wedge dv+dy\wedge du.
\]
Set \(\langle I_jv,w\rangle=\Sigma_j(v,w)\) and use \(I_j\eta=-\eta\circ I_j\) on real covectors. Thus \(I_1I_2=I_3\) and \( *(\eta\wedge\Sigma_j)=I_j\eta\). With coefficients on the right of the forms, the projector in §6.2 gives
\[
  4\operatorname{Re}\bar\delta f=dh_0+\sum_{j=1}^3 I_jdh_j=:\beta.
\]
This defines an inhomogeneous use of the projector. A q-holomorphic \(f\) contributes zero to this expression. The real equation for the physical form is \(4\operatorname{Re}(d\bar\delta f)=d\beta=\omega\). It allows a free real gauge \(dh_0\). Its sign must be tested on the inherited oriented boundary and physical clock.

## Two restrictions on the quaternion-valued potential

For a single imaginary height \(f=h_0+h\mathbf i_a\) with \(\mathbf i_a=\sum a_j\mathbf i_j\), \(|a|=1\) constant, the physical derivative is \(dI_a dh\). Let \(D^2h=H\) and let \(\Delta=\operatorname{tr}D^2\). The skew matrix of \(dI_i dh\) is \(I_iH+HI_i\). Its two-form pairing with \(\Sigma_j\) is \(\delta_{ij}\Delta h\) by the quaternion anticommutator and the trace formula for skew matrices. As \(|\Sigma_j|^2=2\),
\[
  P^+_0 dI_a dh=\tfrac12(\Delta h)\,\Sigma_a.
\]
If \(dI_a dh\) equals the Euclidean self-dual raw form on an open patch, closedness forces the scalar coefficient of \(\Sigma_a\) to be constant there. Indeed \(\eta\mapsto\eta\wedge\Sigma_a\) is injective. The raw Gerig form has varying polynomial coefficients on every nonempty open patch, so a single fixed imaginary height fails on those patches even though the constant \(I_a\) is integrable. The two actual collars each have such an open overlap by the [marked collar check](../notes/DLP_CORE_BRACKETS_20261201.md#where-the-actual-collars-meet-the-obstruction).

There is a distinct constraint if one asks that every quaternion component of \(\mathbf F=d\bar\delta f\) be Euclidean self-dual. Theorem 7.1.5 puts \(\mathbf F=\delta\bar\delta f\) in \(F_{2,0}\). In the self-dual part of that summand Example 7.1.8 requires the coefficients \(q_j\) of \(\Sigma_j\) to satisfy \(q_1\mathbf i_1=q_2\mathbf i_2=q_3\mathbf i_3=q\). Hence \(\mathbf F=-\sum q\mathbf i_j\Sigma_j\). Closure implies \(0=*d\mathbf F=-\sum I_j(dq)\mathbf i_j\). The algebraic map \(C\eta=\sum I_j(\eta)\mathbf i_j\) is invertible. Its eigenvalues are \(1\) on \(A\) and \(-3\) on \(B\) by the projectors \(\pi_A=(3+C)/4\), \(\pi_B=(1-C)/4\). Thus \(dq=0\). Any such closed lift with all its components self-dual is locally constant in the fixed frame. A lift of the physical Gerig form with varying self-dual coefficients must therefore include anti-self-dual imaginary components in every open raw-core patch. This applies to the componentwise derivative in Widdows’ prescribed complex. The \(SU(2)\) curvature test uses a different differential and hypotheses. [Widdows, Example 7.1.8, printed p. 105](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=110) · [Connection comparison](../brainstorm/notes/QUATERNIONIC_CONNECTION_AND_POLE_TRIPLE_20261201.md#promoting-the-two-form-itself)

## A matched primitive and its signed test

Write the normalized raw polynomial \(\omega_c=\sum_m\Omega_m\), where \(\Omega_m=\sum_jF_{jm}\Sigma_j\) has homogeneous degree \(m\) in \(\xi=(x,y,u,v)-c\) about a specified center \(c\). Let \(E_c=\sum\xi^j\partial_j\). The raw polynomial here denotes the physical form divided by \(P=\kappa\epsilon^2\). Closure of each homogeneous piece, followed by the Euclidean Hodge star, gives \(\sum_j I_jdF_{jm}=0\). The three potentials
\[
 h_j=\sum_m\frac{|\xi|^2F_{jm}}{2(m+2)}
\]
give \(\sum_j I_jdh_j=\gamma_c:=\sum_m\iota_{E_c}\Omega_m/(m+2)\), which follows by differentiating and cancelling the closedness term. Cartan’s formula gives \(d\gamma_c=\omega_c\), since the two exterior covectors add two to the homogeneous degree under dilation. Add \(\frac14\int_0^Q b(t)\,dt\), where \(Q=|Z|^2+|W|^2\), to \(h_1\). Its contribution to \(\beta\) is exactly \(b(Q)\alpha_0\). Thus the actual primitive on the complete first-shell portion is
\[
   \beta_c=P(\gamma_c+b(Q)\alpha_0),\qquad d\beta_c=\omega.
\]
One can transplant this gauge to the full marked completion. The difference \(P(\gamma_c-\gamma_0)\) is a closed polynomial one-form on the Cartesian chart, hence exact. Multiply its scalar potential by a smooth cutoff equal to one near both spheres and zero before the exact end. Adding this exact derivative to the original full primitive gives the displayed gauge near both boundaries and the original radial primitive at infinity. [Complete matching and normalizations](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres)

For \(c=(0,0,d,0)\) choose on \(H_+\) the point \(W=-d/4\), \(Z=x>0\), with \(x^2=2+h_+-25d^2/16\). The frozen bounds \(0<h_+<3d^2/2\), \(0<d<1/256\) give \(Q=2+h_+-3d^2/2<2\), so the matching term vanishes at this point. Along the radial homotopy \(Z_t=tx\), \(W_t=d(1-5t/4)\). Use the two coefficient axes \(\Sigma_1,-\Sigma_3\) on this ray and denote their coefficients at the boundary point by \(F,G\). Write bars for the integrals of these coefficients along the ray with weight \(t\,dt\). Direct substitution yields
\[
 F=1+h_+-13d^2/8>0,\qquad \bar F=h_+/4-43d^2/96<0,\qquad
 G=-(\lambda-x)d/4<0,\qquad \bar G=d(4\lambda-x)/48>0.
\]
The outward normalized characteristic at the point is \(X=A\xi/|\xi|\), where \(\langle Av,w\rangle=\omega_c(v,w)\). The two quaternionic axes give orthogonal images of \(\xi\) with length \(|\xi|\), so \(\gamma_c(X)=|\xi|(F\bar F+G\bar G)<0\). The physical sign agrees because \(\beta_c=P\gamma_c\) there and \(K=\kappa\sqrt\epsilon\,X\). This is an exact reconstruction through the matching annulus with a negative point on a boundary known to admit a positive primitive. It reproduces the raw centered-homotopy contribution used in the boundary Coulomb calculation. The boundary Coulomb representative includes a separate gauge correction for the matching term. [Coulomb calculation and physical margin](../notes/DLP_TRANSLATED_HODGE_20261201.md#exact-signed-raw-contribution-at-the-test-point) · [Positive invariant mean on the same \(H_+\)](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#signed-graph-genuine-adverse-passages-and-the-negative-control)

The unrestricted first-order map \((h_0,h_1,h_2,h_3)\mapsto dh_0+\sum I_jdh_j\) has symbol columns \(\zeta,I_1\zeta,I_2\zeta,I_3\zeta\), orthogonal with the same length. Its composition with its formal adjoint is the scalar positive Euclidean Laplacian on each covector component. Thus locally any smooth prescribed primitive can be represented by solving the Euclidean Poisson equation on a cutoff extension. A sign selection would need a further condition on the potentials or their boundary gauge. The source’s elliptic complexes alone give no such condition for these boundaries.
