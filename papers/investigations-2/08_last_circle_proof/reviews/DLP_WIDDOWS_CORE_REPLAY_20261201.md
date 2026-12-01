# Widdows's quaternionic complex on the Gerig core

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Actual serving model variant and effort unavailable. Input revision `d59b9740a3b5`. The flat calculation uses the [R01 marked Gerig form](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres) (SHA-256 prefix `e6edd1af3b87`) on its unchanged plateau \(Q<2\). The primary source is Dominic Widdows, *Quaternion Algebraic Geometry*, Oxford D.Phil. thesis, submitted Hilary Term 2000, web copy dated 5 June 2006, §§6.1–6.4 and 7.1. Page numbers below refer to the printed thesis. [Primary text](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf)

The flat self-dual Maxwell equation is exactly Widdows's scalar Cauchy–Riemann–Fueter equation on the purely imaginary coefficient map. For the Gerig form this identity holds polynomially. The top-row projection of the physical form has nonzero differential throughout the raw core. The q-holomorphic scalar's ordinary derivative gives an exact gauge term after real projection, while the prescribed two-form is the derivative of a separate real one-form.

## The source and its hypotheses

| Widdows | Content used here |
| --- | --- |
| §6.1.1 and Lemma 6.1.1, pp. 81–82 | The subsection treats smooth quaternion-valued functions. The lemma equips the smooth quaternion-valued functions with an augmented quaternionic module (AH-module) structure using imaginary-valued functions as the distinguished subspace. |
| Definition 6.1.2 and Example 6.1.8, Eq. (6.4), pp. 82, 85 | The base for the scalar equation is hypercomplex. For \(G=G_0+\sum_aG_a i_a\), the equation is \(DG=dG_0+\sum_a I_a dG_a=0\). The flat example fixes \(I_a dx^0=dx^a\) and the cyclic action on the other coordinate one-forms. |
| Theorem 6.1.7, p. 85, and §6.2, pp. 86–89 | The H-algebra product uses the AH tensor product and restriction to the diagonal. Theorem 6.2.2, Lemma 6.2.3, Eqs. (6.6)–(6.8) and Proposition 6.2.4 give \(dG\in A\) iff \(\bar\delta G=0\) iff \(DG=0\). The projection to \(B\) is \(\pi_B=(1-\chi)/4\) for \(\chi(\xi)=\sum_a I_a(\xi)i_a\). |
| Definitions 6.3.1 and 6.3.4, pp. 90–91 | Twisting uses an AH-bundle of fixed AH-fibre type and an AH-connection. Such a connection corresponds, through the natural embedding \(\iota_E:E\hookrightarrow\mathbb H\otimes(E^\dagger)^*\), to a real connection on \((E^\dagger)^*\) preserving \(\iota_E(E)\). |
| Definition 6.4.1, Proposition 6.4.2 and Theorem 6.4.3, pp. 93–94 | A prescribed AH-connection defines a q-holomorphic AH-bundle precisely when it defines holomorphic structures for every complex structure in the hypercomplex sphere. Its curvature must be of type \((1,1)\) for all of them. In the thesis orientation in four dimensions this is anti-self-duality on the exterior pair. |
| Definitions 6.4.7–6.4.8, Eq. (6.12), Proposition 6.4.9 and Theorem 6.4.11, pp. 95–98 | The covariant section equation uses \(\iota_E(e)=e_0+\sum_ai_ae_a\) and \(\nabla e_0+\sum_a I_a\nabla e_a=0\), with the \(I_a\) acting on the cotangent index. The projection, tensor and product statements here use q-holomorphic AH-bundles. |
| Definition 7.1.4, Theorem 7.1.5, Example 7.1.8, Definition 7.1.11, Eq. (7.5) and Proposition 7.1.12, pp. 102–108 | The scalar-coefficient double complex uses \(d=\delta+\bar\delta\), with \(\delta\) and \(\bar\delta\) changing the index \(r\) by \(+1\) and \(-1\). The proof uses the torsion-free Obata connection. A q-holomorphic \(k\)-form belongs to the top row \(F_{k,k}\) and is killed by \(\bar\delta\). In dimension four the top row ends at degree two. |

In the flat frame below, the exterior self-dual subspace fixed by the type \((1,1)\) condition for \(I_a\) is the line of its fundamental form \(\sigma_a\). Intersecting the conditions for \(I_1\) and \(I_2\) kills the self-dual part, while the anti-self-dual subspace has type \((1,1)\) for all \(I_a\). The line with curvature \(-i_{\mathbb C}\omega\) fails the curvature condition for a simultaneous holomorphic twist wherever the physical form \(\omega\) is nonzero on the plateau. On the standard AH-line with fibre \((\mathbb H,\operatorname{Im}\mathbb H)\), an AH automorphism is right multiplication by a nonzero real number. This follows because left-linearity gives right multiplication by some quaternion \(a\), and preservation of \(\operatorname{Im}\mathbb H\) forces its imaginary component to vanish. An arbitrary unit quaternion or complex phase connection therefore also requires an appropriate coefficient-bundle realization. The unprojected differential in Theorem 7.1.5 is ordinary \(d\), with \(d^2=0\). For a connection one has \(d_\nabla^2=R_\nabla\wedge\), so a claim about a projected complex with twisted coefficients needs its own curvature argument. [Widdows, §§6.3–6.4](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=95) · [Theorem 7.1.5](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=108)

## Flat Maxwell and scalar Fueter equations

Let \(x^0=x,\ x^1=y,\ x^2=u,\ x^3=v\), with \(Z=x+iy,\ W=u+iv\), Euclidean metric \(g_0\) and positive orientation \(dx^{0123}\). Write \(dx^{ab}=dx^a\wedge dx^b\). Use \(i_1=\mathbf i,\ i_2=\mathbf j,\ i_3=\mathbf k\) with \(\mathbf i\mathbf j=\mathbf k\), and let the action on one-forms be the matrix of left multiplication by \(i_a\) in the ordered real basis identified with \(1,\mathbf i,\mathbf j,\mathbf k\). Thus \(I_1dx=dy,\ I_2dx=du,\ I_3dx=dv\), and \(I_1du=dv,\ I_2dv=dy,\ I_3dy=du\). On real vectors and covectors the matrices then agree in orthonormal coordinates, with \(I_a\xi=-\xi\circ I_a\) in covector notation. The corresponding unnormalized positive self-dual basis is
\[
\sigma_1=dx^{01}+dx^{23},\qquad
\sigma_2=dx^{02}+dx^{31},\qquad
\sigma_3=dx^{03}+dx^{12}.
\]
For a real one-form \(\xi\), directly in this basis \(*_0(\xi\wedge\sigma_a)=I_a\xi\). For any real self-dual form \(\Omega=\sum_a t_a\sigma_a\) define \(F_\Omega=\sum_a t_ai_a\). Then
\[
*_0d\Omega=\sum_a I_a dt_a=D F_\Omega.
\tag{1}
\]
In the standard real identification of the resulting one-form with a quaternion, this is the right Cauchy–Fueter operator
\[
\mathscr D_R F_\Omega
=\partial_x F_\Omega+(\partial_y F_\Omega)\mathbf i+
  (\partial_u F_\Omega)\mathbf j+(\partial_v F_\Omega)\mathbf k .
\tag{2}
\]
This order agrees with the linear test \(q_0+q_1\mathbf i+q_2\mathbf j+q_3\mathbf k=0\) in the flat example. Thus the source-free closed self-dual equation is equivalent to q-holomorphicity of this imaginary-valued coefficient function. Self-duality also gives \(d^*\Omega=-*_0d\Omega\). [Widdows, Definition 6.1.2 and Example 6.1.8](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=87)

On the marked plateau set \(\omega=P\Omega_G\), where
\[
\begin{aligned}
\Omega_G&=f\sigma_1+r\sigma_2-s\sigma_3,&
F&=f\mathbf i+r\mathbf j-s\mathbf k,&
P&=\kappa\epsilon^2=2^{-200},\\
f&=x^2+y^2-u^2-v^2-1,&
r&=-(\lambda+x)v-yu,&
s&=(\lambda-x)u+yv,\qquad \lambda=2^{80}.
\end{aligned}
\]
For \(F\), the four components of \(D F\) in order are
\[
\begin{pmatrix}-f_y-r_u+s_v\\ f_x+r_v+s_u\\ -f_v+r_x-s_y\\ f_u-r_y-s_x\end{pmatrix}
=
\begin{pmatrix}
-2y+y+y\\
2x-(\lambda+x)+(\lambda-x)\\
2v-v-v\\
-2u+u+u
\end{pmatrix}
=0.
\tag{3}
\]
The physical coefficient map \(F_\omega=PF\) therefore solves the same homogeneous equation. This uses the constant frame in the raw matching plateau, including the zero circle. The polar \(J_\omega\) used for the chiral Dirac problem is the varying unit direction of \(F\) on the zero-free part. Widdows's base in this calculation is the fixed integrable triple \((I_1,I_2,I_3)\). The identity extends to the Euclidean self-dual portions of the flat calibrated end, where the coefficient map is constant. [Marked polynomial and matching](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres)

## Top-row lift, real primitive and gauge

For \(q_a\in\mathbb H\), the top row in degree two is
\[
F_{2,2}=\Bigl\{\sum_a q_a\sigma_a:\ \sum_a q_a i_a=0\Bigr\}.
\]
On the self-dual exterior summand its complement in \(F_{2,0}\) has \(q_1i_1=q_2i_2=q_3i_3\). Regard the real \(\omega\) as quaternion-valued, write \(t=(f,r,-s)\), and take the canonical algebraic projection
\[
\eta=\pi_{2,2}\omega=P\sum_a\bigl(t_a+\tfrac13F i_a\bigr)\sigma_a .
\tag{4}
\]
Indeed \(P\sum_a t_ai_a=PF\), and \(\sum_a(F i_a)i_a=-3F\). Also \(\operatorname{Re}(F i_a)=-t_a\), so \(\operatorname{Re}\eta=\tfrac23\omega\). The lift with real part exactly \(\omega\) is \(\tfrac32\eta\). [Widdows, Example 7.1.8, p. 105](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=110)

Apply the Euclidean Hodge star coefficientwise. The forms \(\sigma_a\) are constant. Since \(d\omega=0\) and \(dF\in A=\ker\pi_B\), (4) gives
\[
 *_0d\eta=\frac P3\sum_a I_a(dF)i_a=\frac P3\chi(dF)=\frac P3 dF .
\tag{5}
\]
The last equality uses Lemma 6.2.3. Here \(r_v=-\lambda-x\ne0\) on \(Q<2\), so \(d\eta\) is nowhere zero there. The same test for the lift with real part \(\omega\) gives \(*_0d(\tfrac32\eta)=\tfrac P2 dF\). In four dimensions \(F_{3,3}=0\), so \(d\eta=\bar\delta\eta\). This excludes q-holomorphicity and any ordinary exterior primitive for this particular lifted two-form. It also excludes the original real \(\omega\) as a top-row value wherever \(F\ne0\), since the real coefficients themselves fail \(\sum_a q_ai_a=0\). The calculation concerns this algebraic lift. Other quaternionic lifts would have to meet a separate differential condition. [Widdows, Lemma 6.2.3, Theorem 7.1.5, Example 7.1.8 and Definition 7.1.11](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=92)

The degree-one construction from \(F\) is \(dF=\delta F\) in Widdows's top row. This is an exact q-holomorphic one-form with zero real part for this \(F\). More generally a q-holomorphic scalar \(G\) gives the real exact form \(\operatorname{Re}dG=d\operatorname{Re}G\). Adding that to an existing primitive preserves its real derivative and changes the boundary evaluation by \(K(\operatorname{Re}G)\), whose integral against any \(K\)-invariant probability on a compact smooth boundary is zero. The choice and evaluation of a gauge are additional steps.

The actual marked real primitive on \(Q<2\) can be obtained by Cartan homotopy. Write \(\Omega_G=\sum_{m=0}^2\Omega_m\) by coefficient degree and let \(E=x\partial_x+y\partial_y+u\partial_u+v\partial_v\). Each homogeneous component is closed by (3) and degree separation. Since \(\mathcal L_E\Omega_m=(m+2)\Omega_m\),
\[
 \alpha=P\sum_{m=0}^2\frac{\iota_E\Omega_m}{m+2},\qquad d\alpha=\omega .
\]
This is the marked Euler primitive on the raw plateau. Its sign against the original characteristic requires a measurement of that primitive or a selected real gauge. The scalar Cauchy–Fueter equation and the quaternionic complex supply the closed-field identity (1) and the exact differential of a scalar. A rule that instead differentiates a scalar to construct a real primitive would need to specify the operator and verify \(d\alpha=\omega\), including the matching region for a whole-boundary test. [R01 Euler primitive and physical clock](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres)
