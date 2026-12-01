# DLP-E09 · Independent replay of finite-time Coulomb averaging

1 December 2026, for Edward B. Baker III with OpenAI Codex assistance. Base `6945e9e9c890`, frozen request `0f203687fe1a`. Actual serving variant and effort unavailable. This checks one abstract construction, one finite-time bound on the original positive Gerig sphere, and the metric realization with prescribed volume. The negative controls retain their original markings and physical periods. [Request](../research-progress/handoffs/DLP_R06_ACTION_REQUEST_20261201.md) · [Matched Gerig input](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md) · [B46](../notes/INTERFACE_EXCHANGE_20261130.md)

## Fixed seed and finite-time selection

Let \(H\) be the outward boundary of a specified parametrized smooth enclosing four-ball. Use \(\eta=\omega|_H=d_H\alpha_H\), a smooth closed two-form of rank two, and the prescribed positive physical volume \(\nu\) to define \(\iota_K\nu=\eta\). The marked unit round metric \(g_0\) determines the boundary Coulomb primitive
\[
\alpha_C=\alpha_H+d_H f_C,\quad
d_{g_0}^*d_H f_C=-d_{g_0}^*\alpha_H,\quad
\int_H f_C\operatorname{vol}_{g_0}=0 .
\]
The right-hand side has mean zero. Uniqueness of the primitive follows because any difference is an exact co-closed one-form on \(H\simeq S^3\), and hence zero. In particular the seed is determined by \(\eta\) and the metric in the marking, independently of the chosen raw primitive and of any evaluation sign. For every prescribed \(T>0\), the complete characteristic flow \(\Phi_t\) gives
\[
\beta_T=\frac1T\int_0^T\Phi_t^*\alpha_C\,dt
=\alpha_C+d_H F_T,\qquad
F_T=\frac1T\int_0^T(T-t)\,\alpha_C(K)\circ\Phi_t\,dt .
\]
Indeed \(\mathcal L_K\alpha_C=d_H(\alpha_C(K))\) since \(\iota_K\eta=0\). Integrating the derivative of \(\Phi_t^*\alpha_C\) gives the formula by exchanging the two finite integrals. Thus \(d_H\beta_T=\eta\) and \(\beta_T(K)\) is the time average of \(\alpha_C(K)\) at the common physical time \(T\). Extend \(f_C+F_T\) by projection and a bump in a two-sided collar of \(H\), supported off the protected end and cap. Adding its exact derivative to the ambient primitive has boundary trace \(\beta_T\) and preserves the flat radial germ. If \(\beta_T(K)>0\), the ambient Liouville field is outward because \(\beta_T\wedge\eta=\beta_T(K)\nu\). [Parent proposition and finite-time construction](../manuscript/last_circle_and_smooth_recognition.tex) · [McDuff, Theorem 5.2 and Note 5.3](https://www.numdam.org/article/AIF_1987__37_1_107_0.pdf#page=18)

Let \(m=\min_{\mu}\int_H\alpha_H(K)\,d\mu\) over all invariant probabilities of this \(K\). Compactness ensures attainment. Every invariant probability integrates \(Kf\) to zero, and it integrates \(\beta_T(K)\) to the same value as \(\alpha_H(K)\). Hence \(\min_H\beta_T(K)\le m\) for every \(T\). If a sequence \(T_j\to\infty\) had minima bounded strictly below \(m\), pick a minimizing start at each \(T_j\). Any weak empirical limit is invariant, since a fixed time shift changes the average of any continuous test by at most twice its supremum norm times the absolute shift divided by \(T_j\). Its integral of \(\alpha_C(K)\) would be strictly below \(m\). It follows that \(\min_H\beta_T(K)\to m\). Strict positivity of \(m\) is therefore equivalent to strict positivity at some finite time and at all sufficiently large times. The family \(\beta_T\) is defined for every horizon before testing any sign. Trying a prescribed unbounded sequence of horizons eventually certifies every positive instance when verified lower bounds on the averages are available. For \(m\le0\), every finite-time minimum is nonpositive. A negative invariant probability gives an independent rejection of that fixed boundary. [Existing finite-time argument](../notes/ENCLOSING_BALL_AND_ACTION_20261129.md#from-a-finite-time-bound-to-an-outward-contact-form)

Proposition 5.1 and (6.1) already give the same weighted exact potential and least-mean criterion for any chosen primitive. The Cesàro form rewrites those identities with a unique round Coulomb seed. The prescribed seed and the concrete horizon below specify a finite-time normalization on the same marked sphere. A native application still needs the actual enclosing ball and a verified positive lower bound for its characteristic action.

## A finite horizon on the marked positive Gerig member

Keep the shared dyadic \(d\), the radius \(s=\sqrt{2+h_+}\), matching and outward Euclidean physical volume. In scaled coordinates \(\alpha_H=P\lambda_G|_H\), \(P=\kappa\epsilon^2\), \(K=cX\), \(c=\kappa\sqrt\epsilon\), and \(\tau=\pi R/c\), \(R=\sqrt2\). The frozen positive trial-tube inequality is \((\lambda_G+df)(X)\ge\delta d^2/(4R)\), with \(f\) the normalized trial potential. For \(f_p=Pf\) set
\[
q_+=\frac{Pc\delta d^2}{4R}=\frac{\pi P\delta d^2}{4\tau}>0 .
\]
Then \(\alpha_C=\alpha_H+d_H f_p+d_H(f_C-f_p)\) and the evaluation of its Cesàro pullback satisfies
\[
\beta_T(K)\ge q_+-\frac{\operatorname{osc}_H(f_C-f_p)}{T} .
\]
The denominator is physical time and the oscillation is in physical action units. The inequality integrates along every trajectory, irrespective of whether two individual observed steps both lose action in the original primitive. [Whole-boundary trial margin](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#testing-the-geometric-estimate-without-an-exact-return-map)

Here is a bound using only explicit input norms. Let \(D=\|d^*_{g_0}\alpha_H\|_\infty\) on the marked unit sphere. For the nonnegative-sign Laplacian \(d^*d\), a Green kernel on the unit round three-sphere is
\[
G(\vartheta)=\frac{(\pi-\vartheta)\cot\vartheta+1}{4\pi^2},\qquad
\vartheta=\operatorname{dist}_{g_0}(x,y).
\]
The kernel is nonnegative since \((\pi-\vartheta)\cot\vartheta\ge-1\). Away from the diagonal the radial divergence-form Laplacian \(\sin^{-2}\vartheta\,\partial_\vartheta(\sin^2\vartheta\,\partial_\vartheta)\) of \((\pi-\vartheta)\cot\vartheta\) equals \(2\). The singularity \(1/(4\pi\vartheta)\) yields unit flux for the positive Laplacian. Thus \(d^*d G=\delta_y-1/(2\pi^2)\) distributionally. The spherical mean of \((\pi-\vartheta)\cot\vartheta\) is \(1/2\), by integrating \((\pi-\vartheta)\sin\vartheta\cos\vartheta\) over \([0,\pi]\) and dividing by \(\int_0^\pi\sin^2\vartheta\,d\vartheta\). The kernel row integral is \(3/4\). Convolving against the mean-zero Coulomb source yields the mean-zero potential, so \(\|f_C\|_\infty\le3D/4\). For a direct bound on \(D\), pull back by \(x=a_d+s y\), \(|y|=1\). The ambient Euclidean norms on the actual sphere give \(D\le 3P(s^2\|\nabla^{\rm Eucl}\lambda_G\|_\infty+s\|\lambda_G\|_\infty)\). This follows from the three tangent trace terms and the unit sphere's second fundamental form.

In the original trial chart let \(J_0=\sup_\theta|j(\theta)|\) and \(B_0=\sup_\theta\|(b_1(\theta),b_2(\theta))\|\), where \(j\,d\theta+b_i\,dy_i\) is the normalized primitive on the central curve. The cutoff formula and \(|y|\le2r\) on its support give \(\|f_p\|_\infty\le P(4\pi J_0+2r B_0)\). Take
\[
L=\frac{3D}{4}+P(4\pi J_0+2rB_0),\qquad
T=\tau\left(1+\left\lceil\frac{4L}{q_+\tau}\right\rceil\right).
\]
All suprema here are finite norms of the marked boundary data and its explicit trial chart. This exact symbolic horizon gives \(\beta_T(K)>q_+/2\) on the whole marked \(H_+\). The existing dyadic rule and cutoff are retained. The trial sign supplies the stopping estimate for this successful test, while the time-averaged one-form is defined solely by the fixed Coulomb seed and the original physical flow. [Trial gauge and common clock](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md)

On \(H_-\), the negative period action measured over its own characteristic period supplies an invariant time probability with negative mean for every \(\beta_T\). On B46, the complementary annular suspension and the separate closed orbit from the original disk \(D_r\) are invariant for their original physical flow. Both have strictly negative means, using the true return roof for the annulus and dividing the disk orbit's action \(<-3P/4\) by its own elapsed period. Their means persist for every \(\beta_T\) because its gauge difference is exact. [Gerig negative own-period action](../notes/ACTION_ORBIT_STEPS_20261130.md) · [B46 action and physical roof](../notes/INTERFACE_EXCHANGE_20261130.md#primitive-moving-boundary-terms-and-physical-time)

## Unit curl at exactly the physical volume

Suppose a smooth primitive \(\beta\) of \(\eta\) already satisfies \(b=\beta(K)>0\). Put \(\xi=\ker\beta\) and orient \(\xi\) by \(\eta|_\xi\). This is a positive area form because \(K\) spans \(\ker\eta\) and \(K\) is transverse to \(\xi\). On \(TH=\mathbb R K\oplus\xi\) take orthogonal summands, \(g(K,K)=b\), and give \(\xi\) area form \(\eta|_\xi/\sqrt b\). A smooth reference metric on \(\xi\) rescaled by the positive ratio of the two area forms realizes that area. The unit covector dual to \(K/\sqrt b\) is \(\beta/\sqrt b\). Consequently
\[
\operatorname{vol}_g=\frac{\beta\wedge\eta}{b}=\nu,\qquad
\beta_g^\sharp=K,\qquad *_g\beta=\iota_K\nu=\eta,
\qquad *_g d_H\beta=\beta .
\]
Closedness of \(\eta\) gives \(d_g^*\beta=0\). In the vector convention \(\operatorname{curl}_g K=(*_g d_H K^\flat_g)^\sharp_g\), this is \(\operatorname{curl}_g K=K\). Conversely, if a metric with volume \(\nu\) has \(*_g d_H\beta=\beta\) and \(d_H\beta=\eta\), then \(\beta_g^\sharp=K\) by the same contraction identity, so \(\beta(K)=g(K,K)>0\). The prescribed-volume unit curl realization is equivalent to a positive primitive for these fixed data. Its construction uses the already found \(\beta\) to prescribe both the splitting and the metric. [Etnyre–Ghrist, Theorem 2.1, metric realization of Reeb-like flows](https://etnyre.math.gatech.edu/preprints/papers/hydro.pdf#page=6)
