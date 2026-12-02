# TAM-E28 · A fixed tame form with unbounded gauges between good shells

2 December 2026, America/New_York. Prepared for Edward B. Baker III by an OpenAI Codex non-author helper. Actual serving model and effort were unavailable to this helper. Checkout `44c0369197dd90aa55b7dd208a9f2394049eaf0e`, with the R08 working text. Inputs inspected were the [R09 freeze](../research-progress/REGISTER.md#r09--2-december-2026--isolated-good-shells-pre-execution-freeze-tam-b05) (file SHA-256 prefix `f6011d1ba4564073`), [E13](E13_RELATIVE_ACTION_20261202.md) (`d6a647c31b188e14`) and [manuscript §11](../manuscript/removal_of_a_puncture.tex) (`69518a570e0e77dc`). This bounded E packet tests one explicit pair, one fixed disk current and the original relative primitive. The calculations use differentiation, Euclidean circle lengths and Stokes' theorem.

**Disposition.** On the frozen shells the scaled gauge infimum tends to \(2\). On a sequence of dyadic annuli strictly inside the gaps it diverges, and the scaled cubic curvature is unbounded. The same fixed normalized complex disk has positive shell and wall actions, with shell limit \(4/R^2\). The pair admits an explicit relative tame cap. Both growth quantities in Theorem 11.1 can diverge under the R09 shell premise.

## The pair and its regularity

Use Euclidean \(\mathbb C^2\) with its complex orientation, \(J=I\) standard, \(s=|z|\), \(\omega_0(v,w)=\langle Iv,w\rangle\), \(\lambda_0=\iota_x\omega_0/2\) and \(d^cf=-df\circ I\). Fix \(R>0\) and work on \(B_{2R}\setminus\{0\}\), with test ball \(K=\overline B_R\). Put

$$
r_j=R2^{-2^{j+1}},\qquad
t_j=\frac{r_j+2r_{j+1}}2,\qquad a_j=(t_j,0),\qquad
c_j=2^{-j},\qquad \epsilon_j=\frac{r_j^2}{64R},\qquad j\ge1.
$$

The frozen good shells are \(U_{r_i}=\{r_i<s<2r_i\}\). Each centre lies at the radial midpoint of \((2r_{j+1},r_j)\). Fix the primitive and curvature by

$$
P(z)=\log\frac{|z|^2}{16R^2}+
\sum_{j\ge1}c_j\log\frac{|z-a_j|^2+\epsilon_j^2}{16R^2},\qquad
A=\lambda_0+d^cP,\qquad F=dA.
$$

The summands and each order of their derivatives, before multiplication by \(c_j\), are uniformly bounded on any compact subset of the punctured ball for all sufficiently large \(j\). Indeed the centres tend to zero, so the arguments of the logarithms there have a positive lower bound, and the coefficients of the quadratic arguments are uniformly bounded. Since \(\sum_jc_j=1\) and each of the remaining terms is smooth, the series converges in \(C^\infty_{\mathrm{loc}}\) off zero. For \(w=z-a\) and \(q=|w|^2+\epsilon^2\), differentiation gives

$$
dd^c\log q(v,Iv)=\frac{4}{q^2}
\left(q|v|^2-\langle w,v\rangle^2-\langle w,Iv\rangle^2\right)\ge0.
$$

The two squared projections sum to at most \(|w|^2|v|^2\). This applies to the centre term with \(\epsilon=0\) away from zero, and to each regularized term everywhere. It follows that \(F(v,Iv)\ge|v|^2\) on the punctured ball. Prescribe the literal primitive \(A\) on the fixed two-sided collar \(3R/4<s<5R/4\) of the wall, with the coordinate marking.

## Gauge on the frozen shells and in their gaps

Write \(g(r)=r\inf_{h\in C^\infty(U_r)}\|A-dh\|_{L^\infty(U_r)}\), with real scalar gauges and Euclidean norms. The ratio \(r_{j+1}/r_j\le1/16\) gives \(r_j/2<t_j\le9r_j/16\). On \(U_{r_i}\), the centres with \(j\ge i\) satisfy \(t_j\le9s/16\), and those with \(j<i\) satisfy \(t_j\ge r_{i-1}/2\ge4s\). Thus \(|z-a_j|\ge7s/16\) for all \(j\). The term \(d^c\log(|z-a_j|^2+\epsilon_j^2)\) has norm at most \(2/|z-a_j|\) there. Multiplying its shell supremum by \(r_i\) bounds it by \(32/7\) uniformly in \(i,j\), and for each fixed \(j\) this product tends to zero by smoothness of that regularized term at zero. Summability gives

$$
r_i\left\|\sum_jc_jd^c\log(|z-a_j|^2+\epsilon_j^2)\right\|_{L^\infty(U_{r_i})}\longrightarrow0.
$$

The unmodified gauge gives \(\limsup_i g(r_i)\le2\), since \(|\lambda_0|=s/2\) and \(|d^c\log |z|^2|=2/s\). For the opposite bound, take a positively oriented circle of radius \(s\in(r,2r)\) on \(z_2=0\), centred at zero. The central logarithm contributes \(4\pi\) and the smooth regularized terms have nonnegative circulations by Stokes on this disk. The Euclidean length is \(2\pi s\). Every exact gauge has zero circulation, so \(g(r)\ge2r/s\). Letting \(s\downarrow r\) shows \(g(r)\ge2\) for each \(0<2r<R\), hence \(g(r_i)\to2\). The central logarithm is responsible for the positive lower bound, including outside the frozen sequence.

For each gap define \(\rho_j=2t_j/3\). Then \(2r_{j+1}<\rho_j<2\rho_j<r_j\), since \(\rho_j>r_j/3\) and \(2\rho_j\le3r_j/4\). The positively oriented circle \(\gamma_j(\theta)=(t_j+\epsilon_je^{i\theta},0)\) and its Euclidean disk lie in \(U_{\rho_j}\), as \(\epsilon_j<t_j/3\). They avoid zero. On this circle the one logarithm centred at \(a_j\) contributes \(2\pi c_j\): its primitive there is \(c_jd\theta\). All other contributions are nonnegative by Stokes and the displayed semipositivity. Therefore, for *every* smooth scalar gauge on \(U_{\rho_j}\),

$$
\|A-dh\|_{L^\infty(U_{\rho_j})}\ge
\frac{\oint_{\gamma_j}(A-dh)}{2\pi\epsilon_j}\ge\frac{c_j}{\epsilon_j},\qquad
g(\rho_j)\ge\frac{\rho_jc_j}{\epsilon_j}\ge\frac{64R}{3}\frac{c_j}{r_j}\longrightarrow\infty.
$$

The same loops give a lower bound for the norm after any gauge defined on the full corresponding gap. At \(a_j\), the term centred there evaluates to \(4c_j/\epsilon_j^2\) on any positively oriented unit complex plane. Since all other evaluations are nonnegative, \(t_j^3|F(a_j)|\ge4c_jt_j^3/\epsilon_j^2\ge 2048R^2c_j/r_j\to\infty\). Both divergences use the same fixed form.

## One disk, its shell action and the fixed collar

Let \(T=[D]/(\pi R^2)\), where \(D=\{z_2=0,\ |z_1|\le R\}\) is given its complex orientation. Then \(T(\omega_0)=1\), its boundary is on the marked wall, and its mass in \(\overline B_s\) for \(0<s<R\) is \(s^2/R^2\). For a centred circle of radius \(s\) in this disk define \(C(s)=\oint A\). Individual smooth spike terms give, by the Laplacian on the disk,

$$
C(s)=\pi s^2+4\pi+\sum_jc_jM_j(s),\qquad
M_j(s)=\int_{|w|\le s}\frac{4\epsilon_j^2}{(|w-t_j|^2+\epsilon_j^2)^2}\,dx\,dy,
\quad w=x+iy.
$$

The integrand of \(M_j\) has total integral \(4\pi\) on the plane, and \(M_j(s)\to0\) for fixed \(j\) as \(s\downarrow0\). Summability implies \(C(s)\to4\pi\). For any smooth increasing E13 cutoff \(\chi_r\) with derivative supported in \(U_r\), the annular pairing and wall action are

$$
T(d\chi_r\wedge A)=\frac{1}{\pi R^2}\int_r^{2r}\chi_r'(s)C(s)\,ds>0,
\qquad
\partial T(A_b)=\frac{C(R)}{\pi R^2}>1+\frac4{R^2}.
$$

The boundary formula holds for every smooth \(A_b\) agreeing on the fixed collar. The shell formula is invariant under exact gauges because the tangential derivative of a single-valued gauge integrates to zero on every centred circle. Its limit is \(4/R^2\) as \(r\downarrow0\), also along the bad annuli. Stokes on the punctured disk with the cutoff gives \(T(\chi_rF)=\partial T(A_b)-T(d\chi_r\wedge A)>0\). Its limit is \(1+(\pi R^2)^{-1}\sum_jc_jM_j(R)\). Each intervening gap has positive curvature action \((C(r_j)-C(2r_{j+1}))/(\pi R^2)\). The sum of the gap and good-shell curvature actions over all \(j\) telescopes to \((C(2r_1)-4\pi)/(\pi R^2)\).

An explicit cap also shows positivity for all normalized relative tests for this pair. Each spike logarithm is negative on \(B_{2R}\), so \(P\le\log(s^2/(16R^2))\to-\infty\) uniformly. For any \(0<\delta<3R/4\), choose a smooth convex nondecreasing scalar function \(H\) that is constant below a threshold and equals the identity above a greater threshold. Choose the upper threshold below the minimum of \(P\) on \(\delta\le s\le3R/2\). Such an \(H\) follows by integrating a smooth nondecreasing derivative ranging from zero to one and fixing its additive constant on the identity region. Then \(H(P)\) extends as a smooth constant near zero, and

$$
A^{\mathrm{cap}}=\lambda_0+d^cH(P),\qquad
dA^{\mathrm{cap}}=\omega_0+H'(P)dd^cP+H''(P)dP\wedge d^cP.
$$

The last term is semipositive since \((dP\wedge d^cP)(v,Iv)=dP(v)^2+dP(Iv)^2\). The cap has \(dA^{\mathrm{cap}}\ge\omega_0\) on complex planes and agrees with \(A\) for \(\delta\le s\le3R/2\). The one-form \(A^{\mathrm{cap}}-A_b\) is supported in the interior of the test ball, so \(\partial T(A_b)=T(dA^{\mathrm{cap}})\ge1\) for every normalized E13 current.

## Bearing and controls

The example separates sparse good-shell bounds from the two uniform growth hypotheses on the actual punctured form. It also lies beyond the E13 little-o gauge condition since \(g(r)\ge2\) at every small scale. The positive actions and cap check this particular integrable model. The general R09 sign implication for smoothly extending almost complex structures remains open in this packet. The local construction works in an oriented chart on the spin of the Poincaré homology sphere and on the Higman-group homology sphere. In either control, a globally marked twice-punctured pair matching this collar and the standard outer end would extend by the same cap to a marked filling, contradicting the inherited recognition implication. On a smooth homotopy sphere of unknown standardness, the first open existence step is to produce a globally marked pair with qualifying local data. [Recognition interface](E09_REMOVAL_20261202.md)
