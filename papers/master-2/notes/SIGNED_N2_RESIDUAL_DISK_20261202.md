# The residual disk of the signed \(n=2\) minus member

2 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance, GPT-6 family. Exact lead variant and effort unavailable. Second master B03/B09, working smooth derivations with [bounded checks](../research-progress/handoffs/SIGNED_N2_RESIDUAL_CHECKS_20261202.md), without Lean verification. Input checkout 24e55930ff90. The [construction of \(B\)](SIGNED_N2_INNER_HELICITY_AND_NATIVE_DISKS_20261202.md) has SHA-256 prefix f9c3255cbd59. The [dated continuation](../continuation-notes/SIGNED_N2_RESIDUAL_DISK_20261202.md) identifies the data needed to resume.

All statements about the selected \(B\) use its original positive Cartesian \(q\)-chart, \(a=b/2\), \(j_a(n)=an\), and outward unit \(S^3\). They preserve its two-sided standard primitive near \(j_a(S^3\setminus U)\), the full exterior overlap, the marked pole and end, both framed attachments, both cap primitives and every prescribed collar. Write \(\theta=1/16\), \(U=B_\theta(e_3)\), \(Z(n)=J_0n\) with unit speed, \(\sigma=dx^{12}+dx^{34}\) and \(\lambda=\iota_x\sigma/2\). Normalize on the unit sphere by
\[
 \gamma=j_a^*B/a^2,\quad \lambda_0=\lambda|_{S^3},\quad
 b_0=d\lambda_0,\quad \delta=\gamma-\lambda_0,\quad D=d\delta,\quad e=\iota_ZD.
\]
Both \(\delta\) and \(D\) have compact support in \(U\). Norms use the unit round metric. The Hopf equation is \(e=0\). For the specified radial compression the earlier open-set argument restricts the candidate centre structure to \(\pm J_0\). The estimate \(\|D\|_\infty\le1/10\) gives a marked exact cap. [Hopf implication](SIGNED_N2_INNER_HELICITY_AND_NATIVE_DISKS_20261202.md#a-changed-native-primitive-and-its-two-overlaps) · [One tangentially pinched sphere](../../investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex)

## What the first crossing forces for this \(B\)

Let \(K=\{a<r<b\}\), \(\mu=(d\alpha)^2\), \(B_t=(g_t^{-1})^*\alpha\), \(\Phi_b=\mathcal H_{A_1}(b)\), and \(h=\pi^2a^4\). The first-hit rule is exactly
\[
 \mu(g_t^{-1}K)>\Phi_b-h\quad(t<t_*),\qquad
 \mu(g_{t_*}^{-1}K)=\Phi_b-h .
\]
With Eulerian velocity \(v_t=\dot g_t\circ g_t^{-1}\), differentiation gives \(\dot{\mathcal H}_{B_t}(a)=-\int_{S_a}\iota_{v_t}(dB_t)^2\). The derivative at \(t_*\) is nonnegative and may vanish. At the crossing, expansion of the helicity and integration by parts on the cut give the exact aperture identity \(2\int_U\delta\wedge b_0+\int_U\delta\wedge d\delta=0\).

There is a **forced concentration inside the cut**. Put \(J_*=g_{t_*}(J)\), where the auxiliary ball had seed mass \(m_J=\mu(J)>\Phi_b\). It stays below \(S_b\), since the flow fixes the exterior collar. Then
\[
 \int_{J_*\cap B_a}(dB)^2\ \ge\ m_J-\Phi_b+h\ >\ h
       =\int_{B_a}\sigma^2 .
\]
Let \(r_-=\min_{J_*}r>0\). Positive inner mass gives \(r_-<a\). The compact ball \(J_*\) cannot contain a full linking sphere, since it is contractible away from \(q\) in the chart. It therefore omits an open part of the shell \(r_-<r<a\). At some point of \(J_*\) strictly inside \(S_a\),
\[
 \frac{(dB)^2}{\sigma^2}>
 \frac{m_J-\Phi_b+h}{\pi^2(a^4-r_-^4)}>1 .
\]
The ball may already be entirely inside \(S_a\) at \(t_*\). Even a large square density on the cut involves a normal coefficient. This argument locates neither a large tangential coefficient nor a non-Hopf line on the cut itself.

The scalar first-hit rule also permits success in an ordinary punctured-ball control. Start with a primitive equal to \(\lambda\) on a full collar of \(S_a\) and outside it, with a large prescribed symplectic ball just below the cut in the free angular gate. Such an interior exists by the relative open-relation construction with the centre punctured. The held exterior collar and the disjoint interior ball leave an exit to the puncture. Choose the prescribed ball's mass \(>\Phi_b\). Push it out through the gate using a cutoff translation that increases \(r\) wherever active, is a translation on the transported ball, and moves an open patch of \(S_a\) outward from time zero. For every positive time the inverse image of \(B_a\) then omits an open part of the original \(B_a\) and is contained in it. The unchanged puncture germ allows Stokes on the compact difference, so the helicity is strictly below \(h\) and becomes negative once the ball is outside. Reverse this motion. The first hit of \(h\) now has the original, exactly standard trace. A short continuation in the inward direction gives helicity above \(h\). This checks the scalar and gate argument on the ordinary smooth type. It supplies no identification with the native marked exterior. [Relative theorem and exit condition](../../investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/research-progress/handoffs/RETURN_E14_SECOND_POINT_20261201.md#formal-jet-and-relative-theorem)

## Testing the actual trace on Hopf arcs

Each standard Hopf orbit is a great circle. In complex coordinates centred angularly at \(e_3=(0,1)\), write its closest angular distance to \(e_3\) as \(u\). After a phase shift the portion in \(U\) is given by \(\cos u\cos t>\cos\theta\). Its length is at most \(2\theta\), and its nearer endpoint is at most \(\theta\) from any point on that portion.

The Hopf flow \(\phi_t\) is isometric. Since \(D\) is closed, Cartan's identity yields \(\frac{d}{dt}\phi_t^*D=\phi_t^*de\). Integrating to the nearer endpoint where \(D=0\) gives a **fixed-member sufficient test**
\[
                 \|D\|_\infty\le \tfrac1{16}\|de\|_\infty .
\]
In particular \(\|de\|_\infty\le8/5\) proves the one-tenth bound. One may avoid derivatives along \(Z\). Put \(H=Z^\perp\subset TS^3\), \(\eta=Z^\flat\), and write \(D=\eta\wedge e+f b_0\), where \(b_0\) is the oriented unit area on \(H\). Both \(\eta\) and \(b_0\) are invariant under the flow. Restricting Cartan's identity to \(H\) gives \(Z(f)b_0=de|_H\). Hence
\[
 \|D\|_\infty\le
 \sqrt{\|e\|_\infty^2+\tfrac1{256}\|de|_H\|_\infty^2}.
\]
These bounds use the whole disk at one radius, with no evolution in the radial coordinate.

There is also a test using only the primitive on one *standard Hopf fibre*. Define its normalized excess action \(\Delta=\oint(\gamma-\lambda_0)\). The standard action is \(\pi\). The fibre need not be characteristic for \(d\gamma\). For a fibre at distance \(\rho<\theta\) from \(e_3\), a perpendicular ribbon to the known rim is
\[
 v(u,t)=e^{it}(\sin u\,e^{i\psi},\cos u),\qquad
 \rho\le u\le\theta,\quad t\in\mathbb R/(2\pi\mathbb Z).
\]
Here \(\psi\) is constant, \(\partial_tv=Z\), and \(|\partial_uv|=1\). The far fibre misses \(U\). Stokes, with the actual support of \(e\), gives
\[
 |\Delta|\le 2\theta(\theta-\rho)\|e\|_\infty
             \le \tfrac1{128}\|e\|_\infty .
\]
One nonzero \(\Delta\) excludes Hopf matching. A single \(|\Delta|>1/1280\) excludes the specified one-tenth bound with normalization \(c=1\). A direct one-point test at \(ae_3\) uses the common orthonormal tangent directions \(e_1,e_2,e_4\). Write \(F=dB\) in the fixed ambient frame. Hopf matching requires \(F_{14}=F_{24}=0\) there. The squared normalized error there is \((F_{12}-1)^2+F_{14}^2+F_{24}^2\). The known opposite point has the standard line \(\mathbb R e_4\).

For another constant \(c>0\), the already fixed open standard set forces \(10/11\le c\le10/9\) if \(\|d\gamma/c-b_0\|_\infty\le1/10\). In this convention \(\|e\|\le c/10\). The ribbon thus excludes **all** such normalizations if \(|\Delta|>1/1152\). These are one-sided falsifiers. Evaluating an actual \(\Delta\) uses \(B\) only along the portion of one fibre in \(U\), but even this integral has no recorded value.

## Why the construction data cannot certify the inequalities

**A comparison within the native first-crossing construction.** Take a point \(n_0\) on the free cut in the central gate, and a small two-sided product patch strictly outside the full held neighborhood of \(L\), away from \(J\), the disk maps and every marked collar. Let \(\varphi\) be level preserving, supported there, and fix \(an_0\). Its angular derivative at that point can be any \(T\in SL(3,\mathbb R)\). It can even preserve the *final square density pointwise*. In angular coordinates \(y\), write \((dB)^2=m(r,y)\,dr\wedge dy^1\wedge dy^2\wedge dy^3\). Flatten this density using \(u^1=\int_0^{y^1}m(r,v,y^2,y^3)\,dv\), \(u^2=y^2,u^3=y^3\), with \(r\) fixed. Realize a path to \(T\) by compactly supported divergence-free angular fields in \(u\)-space. Explicitly, for the traceless linear generator \(Y=A_tu\) and Euclidean angular volume \(\nu\), the closed two-form \(\iota_Y\nu\) has potential \(\iota_E\iota_Y\nu/3\) for the Euler field \(E\). Differentiate the cutoff potential and multiply by a radial plateau to obtain the required fields. Compact support and the determinant condition carry back through the change of coordinates.

Under angular volume, a nonzero two-form corresponds to a nonzero vector \(X\) by contraction. Pullback by \(T\) replaces \(X\) by \(T^{-1}X\), and these vectors exhaust all nonzero vectors. Thus a comparison member can have normalized trace \(2\,dx^1\wedge dx^4\) at \(n_0=e_3\), while the opposite point keeps the standard trace. Its Hopf contraction there is \(-2dx^1\) and its pinching error for scale \(c>0\) is \(\sqrt{1+4/c^2}\).

To verify this freedom with the actual first-hit rule, take \(\widetilde\alpha=\varphi^*\alpha\) and \(\widetilde g_t=\varphi^{-1}g_t\varphi\). The relative angular isotopy gives a holonomic homotopy of seeds, fixed near the held pieces. The balls, their coordinate charts, paths and compactly supported flows conjugate to admissible choices. Every level helicity at every time, the preimage-volume integrals, and \(t_*\) agree. The new output is \(\widetilde B=\varphi^*B\). It retains both literal overlaps and the entire based disk maps with the primitive on their neighborhoods. This refutes using the marked data, the disk maps, the first-hit volumes or even the final density as sufficient evidence for either chart test. It leaves the selected \(B\)'s actual coefficients undecided. Intrinsic fillability and contact type are preserved under this diffeomorphism.

**A check on the fibre-action test.** Even knowing every standard Hopf subarc action exactly and having uniformly small \(e\) would leave a transverse derivative uncontrolled. In an ordinary filled Cartesian comparator, use the local chart
\[
 z/a=e^{it}(x+iy,\sqrt{2I-x^2-y^2}),\qquad
 \lambda/a^2=I\,dt+(x\,dy-y\,dx)/2 .
\]
Take \(\widehat B=\lambda+a^2 f\,dx\) with support of the added term inside a small free box in \(U\) about \(I=1/2\). Its square is \(2a^4(1-f_y)\,dI\wedge dt\wedge dx\wedge dy\). Set \(f=\chi(I)\chi_1(t)\chi_2(x)F_N(y)\) with plateau cutoffs in \([0,1]\). Choose \(F_N'\) to have a negative bump of height \(N\) at zero and width \(N^{-3}\), plus a disjoint positive bump of equal integral and height below \(1/2\). Its primitive from the left is compactly supported and \(O(N^{-2})\). The square stays positive. On the cut the directional error is \(f_t\,dx\), uniformly \(O(N^{-2})\), whereas the normalized horizontal error at the plateau centre is \(N\,dx\wedge dy\). Every standard Hopf subarc retains its action since \(dx(Z)=0\). On each level the change in integrated helicity is zero since \(f\,dx\wedge d\lambda\) and \(f\,dx\wedge d(f\,dx)\) restrict to zero there. This smooth ordinary comparator extends through its centre. It tests the inference from fibre data independently of the native example.

## Using the native disks and checking both controls

The free-word replay gives 25 first and 4 second relator cells for the based \(y\)-disk, and 50 first and 9 second cells for the \(x\)-disk. There is a signed integral one can compute on their frozen parts. In Cartesian cap variables \((u,v,\nu)\) the prescribed map is \(J_-((u,v),\nu)=((2+u)\nu,-v)\) and the raw end curvature is \((dx^{12}-dx^{34})/\sqrt2\). On \(D^2\times\{\nu\}\) its pullback is \(\nu_3\,du\wedge dv/\sqrt2\). The first native cell uses \(\nu=-e_3\) and the second \(+e_3\). With the native oriented relator disks their areas are \(-\pi/\sqrt2\) and \(+\pi/\sqrt2\). The algebraic cell counts are \((0,-1)\) for \(x\) and \((-1,0)\) for \(y\), by the exponent columns. Thus the fixed cap contributions are \(-\pi/\sqrt2\) for \(x\) and \(+\pi/\sqrt2\) for \(y\). The complementary pieces have unmeasured signed area. The conjugate comparison above preserves even those integrals, while allowing an arbitrary nonzero trace value in the free gate. [Native disks and intersections](SIGNED_N2_INNER_HELICITY_AND_NATIVE_DISKS_20261202.md#two-based-disks-using-the-native-words) · [End normalization](../../investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/native_transport.tex) · [Cartesian cap map](../../investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/relative_exterior.tex) · [Exact word replay](../numerics/verify_signed_n2_disks.py)

Attaching a whisker to a Hopf strip adds an out-and-back path with zero circulation. Replacing a spanning disk by another keeps the integral of \(dB\) fixed by its boundary. For a narrow strip in \(U\) that boundary still includes the arcs to be measured. To use a contraction for an estimate one would need a family connecting those arcs to known traces, with a signed area bound on the intervening portions. A based homotopy by itself supplies no such bound.

On the spin of the Poincaré homology sphere, van Kampen on \((P^\circ\times S^1)\cup(S^2\times D^2)\) retains the binary icosahedral group. On the integral homology four-sphere with Higman's group the group is infinite with zero abelianization. Removing the marked balls preserves either fundamental group. A full set of based generator disks therefore fails on both. Local ribbons and their disk fillings still exist on both, and even arbitrary loops bound integral chains since \(H_1=0\). A Stokes argument requiring only such chains cannot distinguish the signed specimen. [Investigation 10 control calculation](../../investigations-2/10_tame_structures_and_punctures/reviews/E01_SECTION_EIGHT_20261202.md#source-access-and-controls) · [Kervaire, dimension-four construction, p. 68](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/kervsmoo.pdf#page=3)

There is a quantitative consequence on each control. For any analogous globally marked member, either successful chart test would fill \(q\) with the standard end retained and imply recognition, contrary to its fundamental group. Consequently every such member has \(\|D\|_\infty>1/10\), \(e\not\equiv0\), and \(\|de\|_\infty>8/5\) on this disk. With angular radius \(\theta\) the last necessary lower bound is \(1/(10\theta)\). A construction that shrinks the disk on the controls must allow these derivatives to grow. This is an inference from the recognition and filling theorems, with their smooth, oriented, marked hypotheses. [Recognition at a second puncture](../manuscript/self_dual_pole_forms_and_smooth_poincare.tex) · [Gromov, §2.4.A, p. 337](https://www.ihes.fr/~gromov/wp-content/uploads/2018/08/945.pdf#page=31)

## Evidence available for the selected member

For \(n\in U\), let \(y=g_{t_*}^{-1}(an)\) and \(L=Dg_{t_*}^{-1}|_{an}\) in the marked chart. For unit-sphere tangent vectors \(v,w\) the exact readout is
\[
 (d\gamma)_n(v,w)=(d\alpha)_y(Lv,Lw).
\]
It uses both full ambient columns, including normal components. On stationary portions it still requires the genuine holonomic seed. A fibre circulation can be obtained more cheaply from the actual \(\alpha_y\) and one transported column along the short unknown arc. Differentiated enclosures for the positive test also need a spatial derivative of the resulting trace, or a direct rigorous bound for \(de\). The source records at 24e55930ff90 give a relative existence theorem for \(\alpha\), support and mass estimates for \(g_t\), and the scalar first hit. They provide no realized seed on that inverse arc, no inverse columns and no circulation enclosure. The two tests on the selected \(B\) therefore remain open. The construction-level counterexample is on the native manifold itself. It settles the inference from these data without deciding the smooth type of the signed sphere or the general conjecture.
