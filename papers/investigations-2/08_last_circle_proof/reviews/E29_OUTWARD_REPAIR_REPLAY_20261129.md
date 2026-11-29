# LCP-E29 · Independent replay of outward repair at the critical rim

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen request][request] specifies bounded non-author GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable. Input checkout 7d7a0b949290 with the [marked control][marking] and [round 16][round]. The computation below was reconstructed independently from the birth form, without reading E28. The addendum tests the original first matching. [Taubes, §2, (2.2), (2.5)–(2.7)][taubes] · [Gerig, Example 1.7][gerig]

**Verdict.** The radial primitive on the critical raw rim evaluates nonnegatively, vanishes exactly on the planar orbit, and is the zero covector there. On an actual enclosing ball with this boundary condition, any sufficiently short outward displacement gives strict contact. Strictly positive first variation on each initial zero-average invariant probability also suffices when the initial evaluation is pointwise nonnegative. In particular, finitely many simple nondegenerate zero-action orbits carrying all the zero-average ergodic measures give this first variation. On the marked Gerig control there is moreover a uniform positive lower bound on the actual first matching spheres of squared normalized radius $2<Q\le9/4$.

## The radial computation on the raw form

Use the normalized complex coordinates $(Z,W)$ with the Euclidean complex orientation. Put $Q=|Z|^2+|W|^2$, $j=|W|^2$, $a=|Z|^2-|W|^2=Q-2j$, and $\sigma=dA_Z+dA_W$. The normalized birth polynomial is
$$
 \omega_\lambda=(a-1)\sigma+
    \operatorname{Re}\bigl(i(M_1+M_2)\,dZ\wedge dW\bigr),\qquad
 M_1=\lambda W,\qquad M_2=-\bar Z\bar W .
$$
Its homogeneous coefficient pieces in degrees zero, one and two are each closed, since the derivatives have distinct degrees. For the Euclidean Euler field $E$, Cartan's formula and homogeneity give $d(\iota_E\omega_d)=(d+2)\omega_d$ for the degree $d$ piece. The radial primitive is therefore
$$
 \alpha_{\rm rad}=\iota_E\!\left[
 (a/4-1/2)\sigma+
 \operatorname{Re}\bigl(i(M_1/3+M_2/4)\,dZ\wedge dW\bigr)\right].
$$
On a round sphere let $n=E/\sqrt Q$, and use the Euclidean outward surface volume. The positive characteristic $X$ has dual covector $\iota_n\omega_\lambda$, since the three-dimensional Hodge star of that normal contraction is the tangential restriction of the self-dual form. For two Euclidean self-dual two-forms the inner product of their contractions with $n$ equals half the full two-form inner product. The basis made from $\sigma$ and the real and imaginary mixed coefficients is orthogonal with squared norm two. Hence the exact normalized evaluation is
$$
 \frac{\alpha_{\rm rad}(X)}{\sqrt Q}
 =\frac{(a-1)(a-2)}4+\frac{\lambda^2 j}{3}
   +\frac{|Z|^2j}{4}-\frac{7\lambda}{12}\operatorname{Re}(ZW^2).
$$
Indeed the mixed product is the real part of $(M_1/3+M_2/4)\overline{(M_1+M_2)}$. On $2\le Q\le9/4$ and $\lambda\ge100$ the mixed contribution is at least $j[\lambda^2/3-(7/8)\lambda]\ge(\lambda^2/4)j$. Writing $P(Q)=(Q-1)(Q-2)/4$, the pure term is precisely $P(Q)+j^2-(Q-3/2)j$. Thus
$$
 \frac{\alpha_{\rm rad}(X)}{\sqrt Q}
 \ \ge\ P(Q)+j^2+(\lambda^2/4-3/4)j .
$$
On the critical sphere $Q=2$ the zero locus of the evaluation is exactly $j=0$. Along it both the pure coefficient $a/4-1/2$ and the mixed coefficients of the primitive vanish, so $\alpha_{\rm rad}$ is the zero ambient covector. The positive characteristic there is the simple circle $W=0$ with the counterclockwise orientation. Its orbit probability is the only invariant probability of zero average for this evaluation. For $Q>2$ the displayed bound is strictly positive on the raw polynomial extension. The use of that extension does not identify it with the first matching. [Pure planar action sign][planar]

## The actual first matching on the same control

Write $z=\sqrt\epsilon Z$, $w=\sqrt\epsilon W$, $\lambda=R_G/\sqrt\epsilon$, and $\kappa=T^{-1}>0$ as in the marked control. The actual first matching divided by the common factor $\kappa\epsilon^2$ in the scaled chart is $\omega_\lambda+d(b\,\alpha_{\rm st})$, where $b=\beta(Q/2)/\epsilon\ge0$ and $\alpha_{\rm st}=\iota_E\sigma/2$. The scaled local primitive is consequently $\alpha_{\rm rad}+b\alpha_{\rm st}$. On a fixed round sphere $b$ is constant and $db\wedge\alpha_{\rm st}$ restricts to zero. The characteristic is determined by the restriction of the self-dual tensor $\omega_\lambda+b\sigma$. In the evaluation divided by $\sqrt Q$ the pure product becomes $(a-1+b)(a/4-1/2+b/2)$, with its raw mixed contribution unchanged. The change from the raw product is
$$
 b\left(\frac{3Q-4}{4}-\frac32j\right)+\frac{b^2}{2}
 \ \ge\ -\frac98j^2,
$$
using $b\ge0$ and $Q\ge2$. Combining this with the raw bound and $j\le9/4$ leaves the lower bound $P(Q)+(\lambda^2/4-33/32)j$. In particular the chosen actual primitive evaluates at least $\sqrt Q\,P(Q)$ in the normalized field. This uses the original cutoff and no estimate on its slope. [Taubes, equations (2.5)–(2.7)][taubes]

For physical Euclidean surface volume the pullback volume factor is $\epsilon^{3/2}$, the two-form and primitive factor is $\kappa\epsilon^2$, and the characteristic field factor is $\kappa\sqrt\epsilon$. Thus the actual evaluation is at least
$$
 c_Q=\kappa^2\epsilon^{5/2}\sqrt Q\,\frac{(Q-1)(Q-2)}4>0
 \qquad (2<Q\le9/4).
$$
All invariant probabilities for that field have average at least $c_Q$. A different primitive differs on the sphere by $dh$ and has the same invariant averages, with uniform finite-time average at least $c_Q-\operatorname{osc}(h)/L$ at time $L>0$. These are actual concentric enlargements of the parametrized enclosing ball within the original cap-free coordinates. Their radial transport is supported away from the cap and pole, and the original form is used along the whole shell.

## Outward displacement of an arbitrary actual enclosing sphere

Let $H=\partial B$ be the outward-oriented boundary of an actual smoothly parametrized enclosing four-ball, with all zeros strictly inside and cap and pole off the deformation. Work in a positive symplectic neighborhood of $H$. Let $F:H\times[0,\tau]\to M$ be an actual smooth embedded outward collar, with $\partial_tF$ strictly outward for the nested spheres. Write $\omega_t=F_t^*\omega$, $\beta_t=F_t^*(\iota_{\partial_tF}\omega)$, and transport one fixed positive volume form $v$ on $H$. Define $K_t$ by $\iota_{K_t}v=\omega_t$. These are smooth nonvanishing fields. Pullback closedness gives $\partial_t\omega_t=d_H\beta_t$, so $\alpha_t=\alpha_0+\int_0^t\beta_s\,ds$ is a primitive of $\omega_t$ if $d_H\alpha_0=\omega_0$. The positive product orientation and
$$
 F^*(\omega^2/2)=dt\wedge\beta_t\wedge\omega_t
               =\beta_t(K_t)\,dt\wedge v
$$
give $\beta_t(K_t)>0$ everywhere. Put $G_t=\alpha_t(K_t)$ and $\dot G_0=\partial_tG_t|_{t=0}$. The exact derivative is
$$
 \dot G_0=\beta_0(K_0)+\alpha_0(\partial_tK_t|_{t=0}).
$$

**Covector condition.** Suppose $G_0\ge0$ and $\alpha_0$ is the zero tangential covector on $G_0^{-1}(0)$. Then $\dot G_0$ is strictly positive on that compact zero set, by the actual outward volume identity. It has a positive lower bound on a neighborhood there for the time derivative of $G_t$ at every sufficiently small time. On the closed complement, $G_0$ has a strict positive minimum which persists for small time. Therefore $G_t>0$ everywhere at each sufficiently small positive time, so $\alpha_t$ itself is an outward contact primitive on the level. If $G_0^{-1}(0)$ is empty, continuity alone gives the same conclusion.

**Invariant probability condition.** Suppose $G_0\ge0$ pointwise and $\int \dot G_0\,d\mu>0$ for each $K_0$-invariant probability with $\int G_0\,d\mu=0$. If strict positivity of all invariant averages failed at arbitrarily small positive times $t_n$, choose $K_{t_n}$-invariant probabilities $\mu_n$ with $\int G_{t_n}\,d\mu_n\le0$. Along a subsequence they converge weakly to $\mu_0$. Uniform convergence of $K_{t_n}f$ for smooth $f$ implies $\int K_0 f\,d\mu_0=0$ and hence $K_0$-invariance. Uniform convergence of $G_{t_n}$ gives $\int G_0\,d\mu_0=0$. Smoothness and compactness give
$$
 \int G_{t_n}\,d\mu_n
 \ \ge\ t_n\int \dot G_0\,d\mu_n-O(t_n^2)>0
$$
for all large $n$, a contradiction. Here the initial pointwise sign controls the leading term for $\mu_n$, which need not be invariant under $K_0$. For every sufficiently small positive time, the finite-time criterion then gives a smooth exact gauge correction making the level primitive pointwise positive. The criterion uses compactness of empirical time averages and the exact correction by a weighted time integral of the observable. [Boundary criterion and replay][action]

**Periodic orbit condition.** Suppose the zero-average ergodic $K_0$ probabilities are supported on finitely many simple nondegenerate periodic orbits and $G_0\ge0$. On each such orbit $G_0=0$ pointwise and $d_HG_0=0$, as each point is a minimum. The simple orbit continues smoothly by the transverse return map and the implicit function theorem. Let $P_t>0$ be its $K_t$ period, and let $c_t(u)$ parametrize it on $0\le u\le1$ with $\partial_uc_t=P_tK_t(c_t)$. For its action $\mathcal A(t)=P_t\int_0^1 G_t(c_t(u))\,du$, the derivative at zero is
$$
 \mathcal A'(0)=P_0\int \dot G_0\,d\mu ,
$$
where $\mu$ is the initial orbit probability. The period derivative and the displacement term vanish by $G_0=0=d_HG_0$ along the orbit. Differentiation of the one-form integral instead gives $\mathcal A'(0)=\int_{c_0}\beta_0>0$. The exact term integrates to zero and the remaining contribution from the moving curve pairs its tangent with a tangent displacement in $\omega_0$, which vanishes on a characteristic. Thus each such orbit probability has strictly positive integral of $\dot G_0$. Ergodic decomposition of any zero-average invariant probability uses only zero-average components, by nonnegativity of $G_0$. The finitely many orbit probabilities satisfy the invariant probability condition by convex combination. The raw rim already satisfies the stronger covector condition and uses no nondegeneracy input.

## Topology and endpoint scope

An actual smooth hypersurface bounding the prescribed ball in the symplectic complement has such a short outward collar by a transverse flow. A positive rank-two boundary identification of the critical model transfers its radial primitive to the actual boundary, provided that the identification respects the outward orientation and identifies the two-forms, or their specified positive constant multiples. No extension of that identification over the interior is used for this transfer. The enlarged domain is $B\cup F(H\times[0,t])$, a smooth parametrized ball by an ordinary ambient isotopy of the collar. Its original zeros remain inside and the cap and pole outside. An abstract rank-two sphere alone does not place this collar or ball in a specified ambient complement.

For a prepared puncture with the given fixed standard end, the exterior cobordism and tight-sphere filling argument apply after a positive level is reached. They give a positive closed endpoint relative to the original exterior on the same smooth type, under the hypotheses of that argument. The original form and its zero set inside the balls are unchanged during the outward boundary displacement. Any subsequent relative interpolation from the original interior to a new filling leaves open the intermediate zero geometry. The boundary estimates give neither a single controlled death on an arbitrary initial interior nor existence of a qualifying actual ball on every smooth type. [Tightness, replacement and recognition replay][action]

[request]: ../research-progress/handoffs/REQUEST_E28_E29_SIGN_AND_OUTWARD_REPAIR_20261129.md
[marking]: ../notes/E01_MARKED_SCALE_20261129.md
[round]: ../research-progress/REGISTER.md
[taubes]: https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806605523900329985-1806605523900329985-9fa5106dca972fdc95f65c34eac2bf03.pdf#page=3
[gerig]: https://arxiv.org/pdf/1905.10938v3#page=3
[planar]: ../notes/E10_GERIG_BALLS_20261129.md#round-controls
[action]: E09_ACTION_REPLAY_20261129.md
