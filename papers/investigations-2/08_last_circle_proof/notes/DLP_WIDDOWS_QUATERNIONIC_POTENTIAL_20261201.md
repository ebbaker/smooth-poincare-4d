# A quaternionic potential for the matched Gerig primitive

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. Lead serving variant and effort unavailable. At the author's suggestion, this calculation uses Dominic Widdows's Oxford DPhil *Quaternion Algebraic Geometry*, submitted in 2000. The author identified the thesis as an influence on his research. Base `d59b9740a3b5`, R01 signed Cartesian frame and original physical primitive. The results below concern one marked model. They give a quaternion-valued one-form and its ordinary exterior derivative on the whole positive translated collar.

## Three potentials from one real form

Use the constant hypercomplex triple of the scaled Cartesian chart. Let \(I_j\) denote its complex structures, with \(I_j\eta=-\eta\circ I_j\) on one-forms and \(\sigma_j=g_0(I_j\,\cdot,\cdot)\) on vectors. The three signed \(\sigma_j\) are the forms in the [B19 calculation](DLP_B19_RADIAL_FRAMES_20261201.md#end-framed-connection). The physical polar structure \(J_\omega\), metric and characteristic of the Gerig input continue to determine its Liouville problem. The constant triple is an auxiliary structure on the marked chart.

For a quaternion-valued function \(H=h_0+\sum h_j\mathbf e_j\), Widdows's projection of \(dH\) to the lower summand of the quaternionic cotangent bundle obeys
\[
 4\operatorname{Re}\bar\delta H=dh_0+\sum_{j=1}^3 I_jdh_j .
 \tag{1}
\]
This follows by taking real parts in the projection formula \(4\bar\delta H=dH-\sum I_j(dH)\mathbf e_j\). Widdows gives the projection and the quaternionic double complex. We use them here for an inhomogeneous primitive equation. [Widdows, Lemma 6.2.3, (6.6)–(6.7), printed pp. 87–88](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=92)

Write the normalized raw Gerig form as \(\sum_{m=0}^2\Omega_m\), where the coefficients of \(\Omega_m=\sum_j f_{jm}\sigma_j\) are homogeneous of degree \(m\) in the original centered coordinates. Each piece is closed and Euclidean self-dual. Indeed the full raw form has these properties, and each derivative degree is separate. Use \(Q=|Z|^2+|W|^2\), Euler field \(E\), and physical factor \(P=2^{-200}\). For each \(m\),
\[
 \sum_j I_j df_{jm}=*_0 d\Omega_m=0,\qquad
 I_j dQ=2\iota_E\sigma_j,\qquad
 d\iota_E\Omega_m=(m+2)\Omega_m .
\]
These formulas follow from the signed Cartesian Hodge star and the Lie derivative under dilation. They suggest using all three imaginary potential components. Define
\[
 h_j=P\sum_{m=0}^2\frac{Qf_{jm}}{2(m+2)}
       +\frac{P\delta_{j1}}4\int_0^Q b(t)\,dt,\quad
 H_{\rm im}=\sum_j h_j\mathbf e_j,\qquad
 \boldsymbol\alpha=4\bar\delta H_{\rm im},\quad
 \boldsymbol\omega=d\boldsymbol\alpha .
 \tag{2}
\]
The coefficient derivative terms in (1) cancel for each \(m\). The surviving terms give exactly
\[
 \operatorname{Re}\boldsymbol\alpha
 =P\sum_m\frac{\iota_E\Omega_m}{m+2}
       +P b(Q)\frac{\iota_E\sigma_1}{2}=\alpha,
 \qquad
 \operatorname{Re}\boldsymbol\omega=d\alpha=\omega.
 \tag{3}
\]
In particular \(d\boldsymbol\omega=0\) componentwise. Differentiation retains both \(P b\sigma_1\) and \(P b' dQ\wedge\iota_E\sigma_1/2\). The actual translated sphere straddles \(Q=2\), and the entire sphere and a collar lie in the chart of this first matching. Thus (3) recovers one physical form on both sides of the cutoff and on its interface. Only the homogeneous pieces of the **same** Gerig form were used. They are specified by polynomial degree independently of the chosen gauge or of the action. [Original matched tensors](TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres)

The full two-form lies in Widdows's \(F_{2,0}\) since \(d\bar\delta H=\delta\bar\delta H\). The index denotes the quaternionic decomposition; it allows exterior anti-self-dual components in auxiliary coefficients. In fact, if a closed section of this summand had *only* self-dual exterior components, its local expression in the flat frame would be \(-\sum_j q\mathbf e_j\sigma_j\) with a single quaternionic coefficient \(q\). Closure gives \(\sum_j(I_jdq)\mathbf e_j=0\). By the two projections in Lemma 6.2.3 this algebraic operator has eigenvalues \(1,-3\), hence \(dq=0\). Such a section cannot recover the varying raw Gerig form on an open patch. Equation (2) uses the ordinary exterior derivative on a fixed quaternion coefficient space. A choice of a non-Abelian gauge connection would additionally contribute its commutator term to the curvature. [Widdows, Theorem 7.1.5 and Example 7.1.8, printed pp. 103–105](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=108) · [Independent comparison](../reviews/DLP_WIDDOWS_READING_20261201.md)

## Where the sign enters

Adding any smooth real function \(h_0\) to (2) changes \(\operatorname{Re}\boldsymbol\alpha\) by \(dh_0\). Its real curvature is still exactly \(\omega\). At \(h_0=0\) the real primitive is the Euler primitive, whose value on the physical characteristic is strictly negative at the marked real point in [B19](DLP_B19_RADIAL_FRAMES_20261201.md#a-point-where-every-surviving-radial-phase-has-negative-action).

There is a complete positive comparison on this same \(H_+\). Take \(L=\alpha(K)\) with the outward physical characteristic and let \(\Phi_t\) be its flow. On the boundary use the real slot
\[
 h_T(x)=\frac1T\int_0^T(T-t)L(\Phi_t x)\,dt .
\]
Differentiating along \(K\) and integrating by parts gives
\[
 (\alpha+dh_T)(K)=T^{-1}\int_0^T L(\Phi_t x)\,dt .
\]
The marked control already supplies a smooth \(g\) and \(q_0=Pc\,\delta_G d^2/(4\sqrt2)>0\) with \((\alpha+d_Hg)(K)\ge q_0\) on the **whole** sphere. Here \(c=\kappa\sqrt\epsilon\) and \(\delta_G=1/(100\sqrt2\lambda)\). For every \(x\) the last integral divided by \(T\) is bounded below by \(q_0-\operatorname{osc}(g)/T\). Thus \(T=\tau+2\operatorname{osc}(g)/q_0\) gives a uniform bound \(q_0/2\) in one physical clock. A smooth collar extension of \(h_T\) preserves its tangential derivative and can be supported away from the outer end. The gauge formula uses just the actual primitive and flow at a given horizon. This proof of a sufficient horizon uses the previously established positive control. At a new boundary the projected-potential construction still needs an independent sign estimate. [Positive control and finite-time gauge](DLP_HEIGHTS_AND_BOUNDARY_HODGE_20261201.md#selecting-an-exact-primitive-once-the-boundary-is-given) · [Independent reconstruction](../reviews/DLP_WIDDOWS_THREE_POTENTIALS_REPLAY_20261201.md)

## A direct Fueter test for the one-form and two-form

There is a second link to the thesis. Encode the Cartesian components of the **real** one-form as \(a=\alpha_0-\alpha_1\mathbf i-\alpha_2\mathbf j-\alpha_3\mathbf k\), with \(x^0=x,x^1=y,x^2=u,x^3=v\). Write \(D_R a=\partial_0a+\sum(\partial_j a)\mathbf e_j\) and \(D_L a=\partial_0a+\sum\mathbf e_j\partial_j a\). Set \(C(T)=\sum_j T_{0j}\mathbf e_j\). For either sign of exterior chirality direct multiplication gives
\[
 D_R a=-d^*_0\alpha-2C((d\alpha)^-),\qquad
 D_L a=-d^*_0\alpha-2C((d\alpha)^+) .
\]
The Euler contraction of a homogeneous closed self-dual form is co-closed in the Cartesian metric: differentiating it contracts either the alternating diagonal or the divergence of the form. The radial term \(b\iota_E\sigma_1\) also has zero divergence. On the unmodified core this yields
\[
 D_R a=0,\qquad D_L a=-2F,\qquad D_R F=0,
 \qquad F=P(f\mathbf i+r\mathbf j-s\mathbf k).
\]
Left and right multiplications commute, giving the last equation also by applying \(D_R\) to the middle one. Thus both coefficient functions are right Fueter-regular in the fixed flat triple. This formulation encodes the real Maxwell and Coulomb equations. The positive-spin B18 doublet instead used the prescribed polar \(J\), its spin connection and the original central line twist. Widdows's theorem about q-holomorphic bundles uses an AH-connection with curvature of type (1,1) for every member of the hypercomplex sphere. The nonzero self-dual determinant curvature already excludes that hypothesis in this orientation. [Widdows, (1.20), Example 6.1.8 and Theorem 6.4.3](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=99) · [Reconstruction of the coefficient equation](../reviews/DLP_WIDDOWS_CORE_REPLAY_20261201.md)

The flat homogeneous Fueter test has a measurable defect across the matching. The anti-self-dual part there comes solely from \(P b' dQ\wedge\iota_E\sigma_1/2\), giving
\[
 D_Ra=-P b'(Q)\big[(|Z|^2-|W|^2)\mathbf i
               +2(yu-xv)\mathbf j+2(xu+yv)\mathbf k\big].
\]
Its norm is \(P|b'(Q)|Q\), strictly positive on the actual open cap with \(2<Q<4\). This explains why (2) retains the full inhomogeneous term across the collar. The constant triple is integrable here by the explicit Cartesian marking. On an arbitrary prepared puncture, a variable frame introduces its own derivative terms; a self-dual frame alone supplies no hypercomplex integrability or real boundary sign. [Full matching replay](../reviews/DLP_WIDDOWS_PRIMITIVE_REPLAY_20261201.md)

## What extends to every smoothly parametrized four-ball

Let \(V\) be any given smooth compact parametrized four-ball, with a smooth real closed two-form \(\omega\). Pull the data back to the unit ball by its marking and use the constant triple there. **Every smooth real primitive on this ball is the real part of a form \(4\bar\delta H\).** In particular one may start with the radial homotopy primitive of the supplied two-form,
\[
 \alpha_x(Y)=\int_0^1 t\,\omega_{tx}(x,Y)\,dt.
\]
Cartan's dilation identity gives \(d\alpha=\omega\), including at interior zeros. For any selected primitive encode \(b=\alpha_0+\sum\alpha_j\mathbf e_j\); the signs here encode the desired output covector in (1). Identify a covector with its quaternion of components in this frame. Equation (1) then reads \(4\operatorname{Re}\bar\delta H=D_R H\) under this identification. Left multiplication by \(\mathbf e_j\) acts on a gradient covector as \(I_j\). Right multiplication appears in \(D_R H\) because \(H\)'s component coefficients multiply the coordinate units on their left.

Solve the componentwise flat Dirichlet problem \(\Delta U=b,\ U|_{S^3}=0\) with \(\Delta=\sum_{k=0}^3\partial_k^2\). For example, convolve a smooth compactly supported extension of \(b\) with \(-1/(4\pi^2|x|^2)\), whose outward derivative has unit flux. Subtract the Poisson extension of the resulting smooth boundary values. This gives the smooth solution up to the boundary; its uniqueness by the maximum principle makes the answer independent of the extension. Define
\[
 H=\overline D_R U,\qquad
 \overline D_R U=\partial_0U-\sum_j(\partial_jU)\mathbf e_j .
\]
The quaternion relations give \(D_R\overline D_R=\Delta\) on all four real components. Hence \(D_RH=b\), and the claimed representation follows. The projected quaternionic two-form then has real part \(\omega\) throughout the ball. To impose the same identities on a two-sided collar, use a slightly enlarged ball in the extended marking with the actual extended smooth data.

In particular there exists an \(H\) with \(\operatorname{Re}(4\bar\delta H)(K)>0\) everywhere on the marked sphere and \(d\operatorname{Re}(4\bar\delta H)=\omega\) if and only if the same physical boundary admits an outward-positive real primitive of its tangential form. In the forward direction take the real part. In the reverse direction the prescribed positive boundary primitive differs from the trace of the radial primitive by a closed one-form on \(S^3\). This is \(d_{S^3}g\); extend \(g\) smoothly to the ball and add it to the real component of \(H\). This reasoning permits an arbitrary smooth ball marking. The auxiliary Euclidean structure need not belong to the physical conformal class, and the sign uses the physical outward characteristic. Accordingly the representation applies even with interior zeros. The whole-ball conformal estimates and the demand for a useful geometry on arbitrary smooth type retain their original hypotheses. [Independent ball reconstruction](../reviews/DLP_WIDDOWS_PRIMITIVE_REPLAY_20261201.md)

## A finite-dimensional test for the real gauge

Once a smooth ball and its framing are supplied, the real slot gives a choice that can be tested using only the physical trace and flow direction. In the unit sphere marking write \(L=\alpha(K)\) and let \(\mathcal H_{\le N}\) be the traces of real harmonic polynomials of degree at most \(N\). Define
\[
 m_N=\sup_{p\in\mathcal H_{\le N}}\min_{S^3}(L+Kp).
\]
Every such polynomial extends across the ball. Its boundary derivative is evaluated against the pulled-back physical \(K\), including the physical volume factor. The spaces are nested, and the spherical harmonic expansions of smooth functions converge in \(C^1\). Applying this to each smooth real gauge in the [established action duality](DLP_HEIGHTS_AND_BOUNDARY_HODGE_20261201.md#selecting-an-exact-primitive-once-the-boundary-is-given) proves
\[
 m_N\nearrow\min_{\mu\ \mathrm{invariant}}\int L\,d\mu .
\]
Thus strict positivity is equivalent to a strictly positive uniform margin at some finite degree on this *same* marked sphere. This supplies a search over real coefficients with explicit derivative functions. The remaining inequalities still range over the complete physical boundary.

There is an elementary dual at each degree. For a basis of nonconstant modes \(Y_1,\ldots,Y_m\), form the compact convex hull of \((KY_1(x),\ldots,KY_m(x),L(x))\). A physical invariant probability gives a point with zero in the first \(m\) coordinates. The lowest last coordinate on this slice equals \(m_N\). The upper bound follows by averaging any trial. For the reverse inequality strictly separate a point below the slice from the hull enlarged by the upward vertical ray. The separating functional has positive last coefficient, since the hull contains a point on the slice. Dividing by this coefficient gives a polynomial trial with margin above the proposed lower value. By finite-dimensional convexity the minimum on the slice has a probability representative on at most \(m+2\) points. These finite moment conditions need not make the probability invariant under the physical flow.

On the known positive translated sphere, write \(\beta_+=\alpha+dg\) as above in the unit round marking, and set \(V_3=2\pi^2\). For \(N\ge1\), the truncation \(p_N\) of \(g\) has
\[
 \|\nabla(g-p_N)\|_\infty
 \le \frac{2\|\Delta^2 g\|_{L^2(S^3)}}{N\sqrt{V_3}} .
\]
Indeed the degree-\(\ell\) eigenspace has dimension \((\ell+1)^2\) and eigenvalue \(\lambda_\ell=\ell(\ell+2)\) for \(-\Delta\). Rotation invariance and integration give \(\sum_k|\nabla Y_{\ell k}(x)|^2=(\ell+1)^2\lambda_\ell/V_3\) in an orthonormal basis. Cauchy–Schwarz for each degree bounds its gradient by \((\ell+1)\lambda_\ell^{-3/2}\|\Delta^2g\|_2/\sqrt{V_3}\); the sum for \(\ell>N\) is at most \(2/N\) times the norm factor. Hence
\[
 N\ge\max\left(1,\frac{4\|K\|_\infty\|\Delta^2g\|_2}{q_0\sqrt{V_3}}\right)
 \quad\Longrightarrow\quad
 \min_{H_+}(L+Kp_N)\ge q_0/2.
\]
The degree bound is symbolic. A new input needs its own proved minimum and full-boundary error control. On the neighboring adverse sphere the negative-period probability bounds every \(m_N\) above by its strictly negative physical mean. On the positive sphere, B19's real-point calculation requires any successful gauge to vary along a direction missed by the ambient radius.

A separate reader also checked finite-degree attainment. Since \(\mathcal L_K\nu=d(\iota_K\nu)=d(\omega|_H)=0\), the physical boundary volume is an invariant measure with full support. Every nonzero element \(w\) of the finite-dimensional image \(K\mathcal H_{\le N}\) has zero integral, hence negative minimum. Compactness of the unit sphere of that image gives \(\min w\le-c_N\|w\|_\infty\) for some \(c_N>0\) if the image is nonzero. The objective \(\min(L+w)\) tends to minus infinity with \(\|w\|_\infty\), so it attains its maximum. If the image is zero the constant trial suffices. The same reader reconstructed the convex-hull dual and the tail bound. A sample of boundary points gives an upper bound on the true minimum of a trial; a rigorous lower bound must include the region between samples.
