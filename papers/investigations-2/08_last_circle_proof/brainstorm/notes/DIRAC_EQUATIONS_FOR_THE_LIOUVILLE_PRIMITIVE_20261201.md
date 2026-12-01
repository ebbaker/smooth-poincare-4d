# Can a Dirac equation select the inward Liouville primitive?

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Actual serving variant and reasoning effort unavailable. Conceptual B note at repository revision 677a4e6effb7, using the [first Clifford note](CLIFFORD_LIOUVILLE_FIRST_HITS_20261201.md) at SHA-256 prefix aef3c5212d6f. The identities below motivate two candidate equations. The Euclidean shell is their explicit calibration. Existence and the required estimates on a nonflat marked shell are open. [Discussion](../../chat-histories/0014_2026-12-01T02-13-46Z_assess-positive-boundary-action.json) · [Investigation register](../../research-progress/REGISTER.md)

The question is how to *select* a primitive. A useful equation would use the geometry of the self-dual form to tell the inward flow where to go. My first choice would be a chiral Dirac equation in which the primitive is the connection one-form. A solution has two observable quantities. Its phase chooses a real primitive of the prescribed form, and its amplitude proposes a height for the flow. A second candidate makes the unknown one-form itself quaternionic-valued. Its three components can be computed together, and the actual pole form selects the physical component at each point.

## The fixed input and a real benchmark

Keep the first note's smooth oriented Riemannian puncture, pole and signed coefficient, prepared exact self-dual form \(\omega=d\alpha\), and one twisted zero circle \(Z\). The shell \(W\) lies between the distant end sphere \(H_0\) and the boundary \(H\) of a parametrized smooth ball containing all of \(Z\). Keep the pole chart, cap and attaching marks. Take \(\alpha\) radial on the outer collar. On \(W\) put \(a=|\omega|_g/\sqrt2\), \(J=J_\omega\), and \(\widehat g=a g\). Then \(\omega(v,w)=\widehat g(Jv,w)\). Norms, adjoints and gradients below use \(\widehat g\). A real primitive \(\beta\) drives the inward field by \(\iota_U\omega=-\beta\), or \(U=J\beta^\sharp\). The positivity to certify on \(H\) is \(\beta(K)>0\) for its outward characteristic \(K\). [First-hit conventions](CLIFFORD_LIOUVILLE_FIRST_HITS_20261201.md) · [Manuscript, Prop. 5.1, pp. 10–11, and eq. (6.1), p. 12](../../../../../output/pdf/08_last_circle_proof/last_circle_and_smooth_recognition.pdf#page=10)

The real Hodge–Dirac equation on a one-form, \((d+d^*)\beta=\omega\), asks for \(d\beta=\omega\) and \(d^*\beta=0\). Writing \(\beta=\alpha+df\) reduces the second equation to \(d^*df=-d^*\alpha\). This is a useful benchmark with suitable boundary conditions. Its divergence condition contains no test of the direction in which \(U\) crosses \(H\).

## A Dirac equation that can select both phase and height

Use the almost complex structure determined by \(\omega\). The canonical complex spinor module has positive part \(\Lambda^{0,0}\oplus\Lambda^{0,2}\) and negative part \(\Lambda^{0,1}\). On the trivial auxiliary complex line take the unitary connection \(d-i\beta\), of curvature \(-i\omega\) when \(d\beta=\omega\). Define our Dirac-type operator explicitly by \(D_\beta=\sqrt2(\bar\partial_{J,\beta}+\bar\partial_{J,\beta}^{\,*})\), where \(\bar\partial_{J,\beta}\) is the \((0,k+1)\) projection of \(d-i\beta\wedge\) on a \((0,k)\)-form. This definition also works for a nonintegrable \(J\). Its principal symbol is Clifford multiplication. AHS identify the chiral action of two-forms, and Taubes describes the distinguished scalar spinor line for a compatible metric. Here the two-form is self-dual. There is no Weyl-curvature hypothesis on \(g\). [Atiyah–Hitchin–Singer, §1, pp. 428–429](https://doi.org/10.1098/rspa.1978.0143) · [Taubes, §1, Lemma 1, pp. 810–811](https://www.intlpress.com/site/pub/files/_fulltext/journals/mrl/1994/0001/0006/MRL-1994-0001-0006-a015.pdf#page=2)

Start with the following equation **for the primitive** in a gauge where the scalar spinor is positive real,
\[
       d\beta=\omega,\qquad D_\beta(e^{-h},0)=0.                         \tag{1}
\]
There is an equivalent way to look for a solution using a known primitive. Solve \(D_\alpha(s,0)=0\) for a nowhere-zero complex function \(s\). Write \(s=e^{-h+i\theta}\). The phase lifts on \(W\) since adjoining the inner and pole balls along three-spheres leaves its fundamental group unchanged, and \(M\) is simply connected. The scalar equation is \(\bar\partial_J s-i\alpha^{0,1}s=0\). With \(d^c_J h=-dh\circ J\), its real content is
\[
  \beta=\alpha-d\theta=d^c_J h,\qquad dd^c_J h=\omega,\qquad U=-\nabla h . \tag{2}
\]
Thus the phase fixes the exact freedom in the primitive, while the logarithm of the norm has a direct dynamical meaning. Along a flight \(dh(U)=-|\nabla h|^2\). Regular boundary levels with the outer value higher, a positive lower bound for \(|\nabla h|\) on the entire shell, and the radial outer germ would give a finite transverse passage. These are geometric requirements on a solution. A smooth height with these regular levels and no critical points already gives the product topology of the shell.

On the unit-normalized flat end take \(\omega=\sum_{j=1}^2 dx_j\wedge dy_j\) and \(h=|z|^2/4\). Then \(d^c_Jh=\frac12\sum_j(x_jdy_j-y_jdx_j)\), \(s=e^{-|z|^2/4}\), and \(U=-r\partial_r/2\). This fixes the sign and scale against the actual inward motion. On a general shell (1) is restrictive. For instance, if \(V_1,V_2\) have type \((0,1)\), the curvature on this pair vanishes since \(\omega\) has type \((1,1)\). Commuting the two covariant derivatives of a pure scalar solution gives \(\nabla^\alpha_{[V_1,V_2]^{1,0}}s=0\). By (2), \(\nabla^\alpha s/s=-2\partial_J h\). Hence \(dh\) must annihilate the real directions obtained from these brackets, and their iterated brackets. If they span the tangent space on an open patch, (2) would give \(dd^c_Jh=0\) there. This provides a local test of the pure scalar proposal on the actual \(J\).

**The other spinor component gives a quantitative relaxation.** Allow \(D_\alpha(s,\chi)=0\), with \(\chi\in\Omega^{0,2}\) and \(s\) nowhere zero. Keep the exact primitive \(\beta=\alpha-d\theta\) and set \(e=\beta-d^c_J h\). The same scalar calculation gives
\[
    i s\, e^{0,1}=\bar\partial_{J,\alpha}^{\,*}\chi,\qquad
    |e|=\frac{\sqrt2\,|\bar\partial_{J,\alpha}^{\,*}\chi|}{|s|},\qquad
    dh(U)=-|\nabla h|^2-e(J\nabla h).                                    \tag{3}
\]
The norm equality uses \(|e|=\sqrt2|e^{0,1}|\) for a real one-form. Even if \(dd^c_J h=\omega\) fails, \(d\beta=\omega\) still holds. A strict bound \(|e|<|\nabla h|\) throughout a compact shell would give descent with a margin. The signed last term in (3) can give a sharper test. A small value of \(|\chi|\) alone does not control its derivative. The unresolved analytic input is a solution with suitable boundary behavior, \(|s|\) bounded below, and this signed estimate. For a boundary that is not a level of \(h\), one must separately check the normal velocity there.

## An equation directly on a quaternionic-valued one-form

There is also a tensor version requiring no choice of spin frame. Set \(E=\Lambda^+_{\widehat g}\), identified with the imaginary quaternions in the acting even Clifford block, with its metric connection \(\nabla\). Regard \(\mathcal B\in\Omega^1(W;E)\) as the unknown. The canonical \(E\)-valued self-dual two-form \(\Sigma\) is characterized by \(\langle q,\Sigma(v,w)\rangle=q(v,w)\) for every \(q\in E\). Try the inhomogeneous chiral equation
\[
 \big(d_\nabla^*\mathcal B,\ \sqrt2(d_\nabla\mathcal B)^+\big)
                 =(0,\sqrt2\,\Sigma).                                     \tag{4}
\]
The \(+\) projects the exterior two-form index. With the displayed normalization the principal symbol has squared norm \(|\xi|^2\) on each input, giving a first-order elliptic Dirac-type system. On flat space in a parallel frame, \(\mathcal B=\frac12\iota_{r\partial_r}\Sigma\) solves (4) and \(d\mathcal B=\Sigma\). Thus there really are three primitive one-forms in a single quaternionic object in this calibration.

On the marked shell take the real output \(\beta_{\mathcal B}=\langle\omega,\mathcal B\rangle\). Its derivative has an explicit error,
\[
 d\beta_{\mathcal B}-\omega
   =\langle\nabla\omega\wedge\mathcal B\rangle
        +\langle\omega,(d_\nabla\mathcal B)^-\rangle .                      \tag{5}
\]
The first term differentiates the projection itself and antisymmetrizes the two inputs. It measures how the self-dual direction and magnitude vary in the chosen connection. For \(\widehat g\) the magnitude is constant, so only the direction varies. The second term records the exterior chirality left free by (4). Test their **sum**. Exact cancellation and radial matching would give a real primitive in the original geometry. On a known ball one could instead test whether the trace is positive contact and whether its tangential derivative error fits Proposition D.1's measured two-sided collar allowance. That conclusion concerns a nearby boundary. Each proposed solve needs boundary data fixed independently of the desired sign, compatibility with the radial germ, and control of any kernel. [Manuscript, Appendix D, Prop. D.1 and (D.1), p. 57](../../../../../output/pdf/08_last_circle_proof/last_circle_and_smooth_recognition.pdf#page=57)

## Geometric time and a first comparison

Equations (2)–(3) suggest a way to make time implicit. The amplitude supplies a spatial clock along a successful trajectory, and in (4)–(5) the quaternionic direction sampled is \(\omega(x)\) at the current point. Both prescriptions assign single-valued data to a point. For an explicitly time-dependent Dirac trial, allow a smooth family \((s_t,\chi_t)\) for the fixed twist by \(\alpha\), with the boundary input for each \(t\) specified. Set \(\beta_t=\alpha-d_x\theta_t\) and \(e_t=\beta_t-d^c_Jh_t\) as in (3). Along \(\dot x=U_t(x)\) the proposed clock has rate
\[
 \frac{d}{dt}h_t(x(t))
 =\partial_t h_t-|\nabla h_t|^2-e_t(J\nabla h_t).
\]
This is a quantitative comparison of the two approaches. A schedule may give better component estimates at each stage, at the cost of the explicit \(\partial_t h_t\) term. A strict negative bound, appropriate boundary values and transversality would be needed for a passage.

For any \(\beta_t=\alpha+d_x f_t\), the inward flow scales \(\omega\) by \(e^{-t}\) at each **common** time, by Cartan's formula. If trajectories arrive at different times \(\sigma(y)\) on \(H\), the real primitive built from their gauges has trace
\[
 \alpha|_H+d_H[f_{\sigma(y)}(y)]
 =\alpha|_H+(d_x f_t)|_{TH,\,t=\sigma(y)}
                  +(\partial_t f_t)_{t=\sigma(y)}\,d_H\sigma .
\]
This formulation requires a well-defined smooth arrival time at each target point. Transverse inward entry makes the frozen-time primitive positive on \(K\) at that hit. The final term can have either sign. A transported internal quaternionic state can retain path history. Such a proposal should specify its transport law and how different histories give a single boundary primitive, or give a direct all-invariant-measure certificate on the resulting boundary.

**First comparison I would make.** Use the two translated Gerig balls on the same genuine matched puncture, with their prescribed insides and actual matching form. Use one compatible \(J\) on both collars and the original physical clocks for comparison with the recorded means. If only \(\omega\) and the Euclidean reference metric of the model are supplied, the polar decomposition \(J=A(-A^2)^{-1/2}\), with \(\langle Av,w\rangle_{\rm Eucl}=\omega(v,w)\), specifies one reproducible trial on the symplectic region. Start with the affine squared radius defining the two spheres, scaled to give \(h=|z|^2/4\) on the unit standard model. Evaluate \(dd^c_Jh-\omega\) and \(d^c_Jh(K)\) through the actual matching annulus. This tests one proposed height. The bracket test above can exclude a whole class of heights.

On the positive member compare the result with the already certified whole-boundary minimum, even though two consecutive raw action steps can be negative. A local obstruction to (1) there would favor testing the extra spinor component in (3). If that term exhausts the margin, (5) gives a different quantity to measure on the same geometry. On the neighboring negative member the closed orbit rules out any everywhere-positive exact trace, providing a check on each projection and sign convention. [Matched controls, Appendix C.3, pp. 55–57](../../../../../output/pdf/08_last_circle_proof/last_circle_and_smooth_recognition.pdf#page=55)

On the fixed B46 ball the negative complementary annular suspension and the separate \(D_r\) orbit of action \(<-3P/4\) impose the same gauge-independent limit. The purpose of the comparison is to find an equation whose solutions identify **which nearby boundary** can support the required primitive, with a sign one can certify. The proposed nonflat tests await a research decision. [B46 derivation](../../notes/INTERFACE_EXCHANGE_20261130.md) · [Independent replay](../../reviews/INTERFACE_EXCHANGE_FINAL_20261130.md)
