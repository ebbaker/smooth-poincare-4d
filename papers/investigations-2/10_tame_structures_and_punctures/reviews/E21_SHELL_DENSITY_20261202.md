# TAM-E21 · Shell action and density for the R06 pair

2 December 2026 (UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance as an independent non-author reading. The E-packet routing recommends `gpt-6.2-sol` at ultra effort. The actual serving variant and effort are unavailable to this reader. Checkout `44c0369197dd90aa55b7dd208a9f2394049eaf0e`. Inputs are the fixed specimen in [R06](../research-progress/REGISTER.md#r06--2-december-2026--fixed-smooth-structure-at-critical-primitive-size), SHA-256 prefix `bffe19728a46df45` for the heading through the specimen paragraph and its following blank line, and the [E13 review](E13_RELATIVE_ACTION_20261202.md), SHA-256 prefix `d6a647c31b188e14`. This is a bounded analytical check of the all-current limit for that specimen.

**Verdict.** For every fixed E13 positive current, the gauge-invariant shell action tends to \(4\Theta_T\), where \(\Theta_T\) is the closed-ball \(\omega_0\)-mass density. The proof admits arbitrary finite positive plane measures, including singular radial mass. The coefficient uses \(d_I^c f=-df\circ I\) and the increasing cutoff from zero to one. The resulting local relative action is strictly positive for all normalized tests.

## Radial mass and tilt

Use the conventional complex orientation and Euclidean metric on \(\mathbb C^2\). Write \(s=|x|\), \(e=x/s\) on \(s>0\), and \(\omega_0(v,w)=\langle Iv,w\rangle\). Let \(\lambda_0=\iota_x\omega_0/2\), \(\alpha=d_I^c\log Q\), and \(A=\lambda_0+\alpha\), where \(Q=|z_1|^2+4|z_2|^2\). The fixed smooth orthogonal structure is \(J=\cos\theta I+\sin\theta K\) with \(K(z_1,z_2)=(-\bar z_2,\bar z_1)\) and \(\theta=(\operatorname{Im}z_2)^4\). On the positively oriented unit simple bivector \(\xi=v\wedge Jv\) of a \(J\)-complex plane \(P\), one has \(a=\omega_0(\xi)=\cos\theta\). This uses \(IK=-KI\) and the skew symmetry of \(IK\). In a small ball \(a\) is uniformly positive.

For a fixed normalized E13 test \(T\) on \(\bar B_R\), use its probability measure \(\nu\) on the plane bundle, so \(T(\varphi)=\int\varphi(\xi)/a\,d\nu\). The radial map is \(\rho(x,P)=|x|\), and \(m(s)=T(1_{\bar B_s}\omega_0)=\nu(\rho\le s)\). On the punctured ball define

\[
 p=|\operatorname{pr}_P e|^2,\qquad
 \beta=\frac2s\frac{(ds\wedge\lambda_0)(\xi)}{a}.
\]

If \(p>0\), choose \(v=\operatorname{pr}_P e/\sqrt p\) and \(w=Jv\). Then \(ds(v)=\sqrt p\) and \(ds(w)=0\), giving

\[
 \beta=\frac{\sqrt p}{a}\langle Ie,Jv\rangle
       =p+\tan\theta\,\sqrt p\,\langle Ie,Kv\rangle.
\]

For \(p=0\), both \(\beta\) and \(p\) vanish. Hence \(|\beta-p|\le Cs^4\) uniformly over planes.

For arbitrary \(k\in C_c^\infty((0,R))\), apply interior closedness to \(h(s)\lambda_0\) with \(h(s)=\int_s^R k(t)\,dt\). This is smooth at zero since \(h\) is constant there. Fubini on the \(h\omega_0\) term gives the exact signed measure identity on \((0,R)\)

\[
 m(s)\,ds=\frac{s}{2}\,\rho_*(\beta\nu).
\]

Here \(dm=\rho_*\nu\) on \((0,R)\), with the right-continuous closed-ball representative of \(m\). The identity incorporates any atom at zero on the left and permits singular radial mass at positive radii. In particular \(\rho_*(\beta\nu)\) has density \(2m(s)/s\) even before knowing whether \(dm\) has a density.

Since \(\beta\le1+Cs^4\), the identity implies \(m(s)\,ds\le (s/2)(1+Cs^4)\,dm(s)\). Multiplication by the smooth integrating factor \(g(s)=s^{-2}\sqrt{1+Cs^4}\), with \(g'/g=-2/[s(1+Cs^4)]\), gives \(d(gm)\ge0\). Thus the right-continuous \(gm\) is nondecreasing and bounded above on smaller balls. Consequently \(m(s)=O_T(s^2)\), the origin carries zero mass, and the finite limit \(m(s)/s^2\to\Theta_T\ge0\) exists.

On compact subintervals of \((0,\infty)\), rescale the radial variable by \(u=s/r\). The rescaled measures

\[
 M_r(E)=r^{-2}\rho_*\nu(r E),\qquad
 N_r(E)=r^{-2}\rho_*(\beta\nu)(r E)
\]

both converge against compactly supported smooth tests to \(2\Theta_Tu\,du\). For \(M_r\), use integration by parts with cumulative mass \(m(ru)/r^2\to\Theta_Tu^2\) and domination by \(C_Tu^2\). For \(N_r\), the exact identity gives the density \(2m(ru)/(r^2u)\), so dominated convergence applies directly. For any nonnegative \(\psi\in C_c^\infty((0,\infty))\), it follows that

\[
 r^{-2}\int\psi(s/r)(1-p)\,d\nu
 =\int\psi\,d(M_r-N_r)+r^{-2}\int\psi(s/r)(\beta-p)\,d\nu
 \longrightarrow0.
\]

The final term is \(O_T(r^4)\) by the quadratic mass bound on the scaled support. The integrated tilt estimate uses only the two radial measure limits.

## The shell limit and relative action

The homogeneity of \(Q\) gives \(s\alpha(Ie)=s\,d\log Q(e)=2\), and \(s\alpha\) is uniformly bounded. For the same adapted plane frame, \(|v-e|^2=2(1-\sqrt p)\) and \(|Jv-Ie|\le |v-e|+Cs^4\). Using \(a=\cos\theta\) and \(ds(w)=0\) gives

\[
 \left|s\frac{(ds\wedge\alpha)(\xi)}{a}-2\right|
 \le C\bigl(\sqrt{1-p}+s^4\bigr).
\]

The bound also holds at \(p=0\) because then \(ds\) vanishes on \(P\). Let \(\chi_r=\chi(s/r)\), with the nonnegative \(\chi'\) compactly supported in \((1,2)\). Cauchy–Schwarz applied to the integrated tilt estimate with weight \(\chi'(s/r)\) gives \(r^{-2}\int\chi'(s/r)\sqrt{1-p}\,d\nu\to0\). Since \(s\) is between \(r\) and \(2r\) on the support, the displayed plane estimate then yields

\[
 \begin{aligned}
 T(d\chi_r\wedge\alpha)
  &=\frac{2}{r}\int\frac{\chi'(s/r)}{s}\,d\nu+o_T(1)\\
  &=2\int\frac{\chi'(u)}u\,dM_r(u)+o_T(1)\\
  &\longrightarrow 4\Theta_T\int_1^2\chi'(u)\,du=4\Theta_T.
 \end{aligned}
\]

The \(\lambda_0\) contribution is \(O_T(r^2)\) by \(|\lambda_0|=s/2\) and the shell mass bound. Every smooth exact annular gauge gives the same shell action since \(d\chi_r\wedge dh=-d(h\,d\chi_r)\), with the right-hand primitive extending smoothly by zero as an interior test. The error \(o_T(1)\) is taken at fixed \(T\).

For the local removal consequence, use the E13 identity \(\partial T(A_b)=T(\chi_rF)+T(d\chi_r\wedge A)\). To check punctured taming, write \(\langle\cdot,\cdot\rangle_Q\) for the Hermitian product defining \(Q\). Direct differentiation gives \(d\alpha(v,Iv)=4(Q(x)Q(v)-|\langle x,v\rangle_Q|^2)/Q(x)^2\ge0\). The bound \(|d\alpha|=O(s^{-2})\) and \(|J-I|=O(s^4)\) give an \(O(s^2)|v|^2\) error upon evaluating \(F=\omega_0+d\alpha\) on \((v,Jv)\). The \(\omega_0\) margin therefore persists after shrinking. The normalized current has positive mass on some compact set away from zero, possibly at the outer wall. On that set the normalized evaluation of \(F\) has a strictly positive lower bound. Because \(\chi_r\) increases pointwise as \(r\downarrow0\), E13 and monotone convergence give

\[
 \partial T(A_b)=\int_{s>0}\frac{F(\xi)}a\,d\nu+4\Theta_T>0.
\]

Finiteness of this integral follows from the same identity. The E13 compactness and separation now give a smooth relative tame replacement for the same \(J\), agreeing with the prescribed primitive on the outer collar of any sufficiently small ball. Negative pointwise shell evaluations therefore cannot give the proposed persistent obstruction by a fixed interior-closed current in this specimen.

## Bearing and controls

The calculation and local replacement apply in a positive coordinate ball on the spin of the Poincaré homology sphere and on the integral homology four-sphere with Higman's group. On either control a global marked twice-punctured solution meeting this local premise would give a marked filling and contradict its nontrivial fundamental group by the [recognition implication](E09_REMOVAL_20261202.md). The first failed premise on both controls is realization of such a germ by a global marked member. The result confirms the specified local density law and leaves the general fixed-smooth-\(J\) action sign and existence on unknown smooth types open.

**Signed.** OpenAI Codex, independent reader for TAM-E21, 2 December 2026.
