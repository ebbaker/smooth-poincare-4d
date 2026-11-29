# LCP-E21 · Independent replay of the common-current sweep budget

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance.
The [frozen request][request], SHA-256 prefix `eb8e1065f47e`, specifies bounded
GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable. Checkout
`7d7a0b949290`. Shared inputs are the prepared marked current and exact model
of [E03][e03] and [E05][e05], with SHA-256 prefixes `f4fd1059cdcc` and
`96000857678e`. The comparison and exact transport below are reconstructed
from those fixed inputs. The primitive and the form do not vary.

## The sharp exterior budget

Fix one oriented marked preparation and one actual chamber current \(C\).
Let \(\omega=\bar\omega\) and \(d\alpha=\omega\) on the cap-line complement
\(V\). On the common cap-free core these restrict to the data used for the
boundary action. The positive energy measure \(\mu\) of \(C\) has total
mass \(P=\int_Z\alpha>0\) and is extended over the zero circle by zero.
Use the exact retained tube of radius \(R_{\rm exact}\) and the orientation
\(dt\wedge dx\wedge dy\wedge dz\) upstairs. The deck map is
\((t,x,y,z)\mapsto(t+\ell,x,-y,-z)\) with base period \(\ell\) downstairs.
Write \(U_R=\{N<R\}\), including the axis, with \(0<R<R_{\rm exact}\).
The calibrated tangent evaluation is \(\sqrt{N^2+3z^2}\), while
\(N\,dt\wedge dN\) has flat comass \(N\). Since the oriented pushforward
to \((t,N)\) has degree \(+1\), the excess is a positive measure
\(\nu=\pi_\#\mu-N\,dt\,dN\) on the base cylinder. This uses the stated
meridian orientation and the same current throughout. With
\(E_R^\sharp=\nu(Z\times(0,R))\), the full inclusive exterior area is
\[
 \mu(U_R)=\frac{\ell R^2}{2}+E_R^\sharp,\qquad
 A_{\ge R}=\mu(V\setminus U_R)
          =P-\frac{\ell R^2}{2}-E_R^\sharp.
\]
The inclusive exterior retains every possible atom on the level
\(Y_R=\{N=R\}\). The strictly exterior mass is
\(A_{>R}=A_{\ge R}-\mu(Y_R)\). These measure identities apply at every
retained interior radius. Transversality or regularity of the slice is
unnecessary. Measuring only a cap-free subset of the exterior gives
at most this budget. [E03 projection and signed measure][e03] ·
[Taubes, §1, (1.1)–(1.4) and (1.10)][taubes]

Let \(\gamma_0\) be either deck-fixed equatorial simple characteristic,
oriented positively for the outer boundary of \(U_R\). It runs with
decreasing \(t\) and \(\int_{\gamma_0}dt=-\ell\). Near the orbit the
tube primitive is \(-f\,dt-h\,d\phi\), with \(f=R^2/2\) and \(h=0\) on the
orbit. The ambient primitive adds \((P/\ell)\,dt\) and an exact term.
Hence \(a_0=\int_{\gamma_0}\alpha=\ell R^2/2-P\). It is strictly negative
because one may apply the interior area bound at any \(R'\) strictly
between \(R\) and \(R_{\rm exact}\). This is an ambient-primitive action.
A closed one-form on the tube alone can change it through its \(dt\)
period. [E05 primitive and sign][e05]

Suppose a smooth test cylinder \(S\) in the common cap-free core has
oriented boundary \(\gamma_1-\gamma_0\), with \(\gamma_1\) a simple positive
characteristic of an enclosing sphere. Orient its parameter cylinder
by increasing sweep parameter followed by positive orbit parameter.
Set \(a_1=\int_{\gamma_1}\alpha\). The signed area obeys the exact identity
\[
 \int_S\omega=a_1-a_0=A_{\ge R}+E_R^\sharp+a_1 .
\]
Thus the hypothesis \(\int_S\omega\le A_{\ge R}\) gives
\(a_1\le-E_R^\sharp\le0\). If the domination is by the strictly exterior
area, it gives \(a_1\le-E_R^\sharp-\mu(Y_R)\). A strictly positive final
action requires more than the entire inclusive exterior area, by
exactly \(E_R^\sharp+a_1\). A cost estimate using the positive part of
the swept area would be at least as restrictive. The conclusion holds
for a single orbit and even when the sweep is a mapped cylinder with
overlap, since its integral is signed and Stokes's theorem applies on
the parameter surface.

The soft exterior statistic of E03 is a different number. Its
transition adds \(\int_{U_R}(1-w_R)\,d\mu\) to \(A_{\ge R}\).
Domination by that statistic alone gives
\(a_1\le\ell R^2/2-I_R-E_R\), where \(I_R,E_R\) are the soft model and
excess terms in E03. The right side can be positive. Positivity of a
swept surface and staying in the exterior do not supply domination
by the energy measure of a separate current. The comparison
therefore rules out this use of a sharp current budget and leaves an
arbitrary ambient sweep to a separate geometric argument.

## Exact action transport and the final criterion

Let \(F:[0,T]\times H\to V\) be a smooth family of embeddings of a fixed
compact oriented closed three-manifold. Each image is in the
symplectic, cap-free region. Orient the levels as outward boundaries,
using orientation-preserving \(F_t\). The transport identity also holds
without nesting. Denote the velocity along \(F_t\) by \(V_t\) and set
\[
 \alpha_t=F_t^*\alpha,\quad
 \omega_t=F_t^*\omega,\quad
 \beta_t=F_t^*(\iota_{V_t}\omega),\quad
 B_t=\int_0^t\beta_u\,du .
\]
Write \(h_t(p)=\alpha_{F_t(p)}(V_t(p))\) and \(Q_t=\int_0^t h_u\,du\).
Splitting \(F^*\alpha\) into its tangential and time components gives
\(\partial_t\alpha_t=\beta_t+d_Hh_t\). Consequently
\[
  \alpha_t=\alpha_0+B_t+d_H Q_t,\qquad
  \omega_t=d_H(\alpha_0+B_t).
\]
Fix a positive volume form \(v\) on \(H\). The positive pulled-back
characteristic \(K_t\) is determined by \(\iota_{K_t}v=\omega_t\).
The field \(K_t\) is nowhere zero since an ambient symplectic form
has rank two on a tangent hyperplane. For every \(K_t\)-invariant
probability \(\mu_t\), integration of the exact term vanishes, giving
\[
 \int_H\alpha_t(K_t)\,d\mu_t
  =\int_H(\alpha_0+B_t)(K_t)\,d\mu_t .
\]
In particular the exact final pointwise certificate at \(t=T\) is
\[
 \exists f\in C^\infty(H)\quad
       (\alpha_0+B_T+d_H f)(K_T)>0\quad\hbox{on }H .
\]
It is equivalent to strict positivity for all invariant probabilities.
For necessity, write \(g=(\alpha_0+B_T)(K_T)\), with final flow
\(\Phi_s\). If no finite \(\tau>0\) gives a uniform positive average
\(\tau^{-1}\int_0^\tau g(\Phi_s p)\,ds\), choose nonpositive averages
at a sequence of times tending to infinity. A weak limit of the
empirical probabilities is invariant by the time-shift estimate
\(2|\sigma|\|\varphi\|_\infty/\tau\) on any continuous test \(\varphi\)
for fixed time shift \(\sigma\). It has nonpositive average, a
contradiction. For a successful \(\tau\), integration by parts gives
\[
 f(p)=\tau^{-1}\int_0^\tau(\tau-s)g(\Phi_s p)\,ds,\qquad
 K_T f=\tau^{-1}\int_0^\tau g(\Phi_s p)\,ds-g(p).
\]
Conversely invariance annihilates \(K_T f\), so the pointwise condition
implies the required averages. Extend \(f-Q_T\) from the final level
to a smaller collar in its parametrization and add its differential
to the ambient primitive. The condition is precisely that this
primitive wedged with the restricted two-form is positive in the
outward boundary orientation. On a sphere every other collar primitive
differs by an exact one-form there, as used by E09. [E09 direct
criterion and marked application][e09] ·
[McDuff, §5, Theorem 5.2 and Note 5.3][mcduff]

For an already chosen inner correction \(f_0\), the exact final
observable is
\[
 (\alpha_0+d_H f_0)(K_0)
 +(\alpha_0+d_H f_0)(K_T-K_0)+B_T(K_T).
\]
In particular, if the first term is bounded below by \(m_0\), a
sufficient comparison is that the sum of the other two terms exceed
\(-m_0\) pointwise. This test includes the change of characteristic
direction. Failing it for one \(f_0\) leaves the certificate with
another final correction available.

## Outward motion and its limits

For a smoothly continuing family of positively oriented simple
characteristics \(\gamma_t\) in \(H\), let their ambient actions be
\(A(t)=\int_{\gamma_t}\alpha_t\). Differentiating the line integral
gives \(A'(t)=\int_{\gamma_t}\beta_t\). The motion of \(\gamma_t\)
within \(H\) contributes zero since its tangent lies in
\(\ker\omega_t\). For a strictly outward transverse velocity,
\[
 \beta_t(K_t)\,v=\beta_t\wedge\omega_t
     =F_t^*(\iota_{V_t}(\omega^2/2))>0.
\]
Hence \(A'(t)>0\) on the interval of smooth continuation. Weak outward
velocity gives \(A'(t)\ge0\). Smooth nesting alone can permit zero
normal velocity at an instant. The one-turn nondegeneracy in E05
supplies local persistence near a retained orbit. It supplies neither
a continuation through arbitrary later degeneracies nor a bound on
the action of untracked invariant measures. [E05 simple orbit][e05] ·
[E09 return-map check][e09] · [E18 moving kernels][e18]

The sign of \(\beta_u(K_u)\) at each level does not control
\(\int_0^T\beta_u(K_T)\,du\) pointwise on an arbitrary identification
of the levels. An exact test uses expanding round spheres in a
standard cap-free annulus, with the parameter sphere \(H=S^3\).
Let \(r(t)=r_0+dt\) for \(d>0\), \(0\le t\le1\), inside that annulus.
Set \(F_t(p)=r(t)O_{\theta(t)}p\), where the rotation fixes \(e_1,e_4\)
and sends \(e_2\) to \(\cos\theta\,e_2+\sin\theta\,e_3\).
Take \(\theta=0\) through \(t=3/4\) and \(\theta(1)=\pi\), with a smooth
transition. These are strictly nested round spheres and give an
embedded annular family. In the standard Euclidean coordinates with
\(\omega_{\rm std}=dx_1\wedge dx_2+dx_3\wedge dx_4\), use the unit
sphere boundary volume on \(H\). Then \(K_t(p)=r(t)^2
O_{\theta(t)}^{-1}J O_{\theta(t)}p\), with \(Je_1=e_2\),
\(Je_3=e_4\). At \(p=e_1\), \(K_1=-r(1)^2e_2\) and
\[
 B_1(K_1)(p)=-r(1)^2\int_0^1 r(t)r'(t)\cos\theta(t)\,dt<0 .
\]
Indeed \(\int_0^{3/4}rr'\,dt>\int_{3/4}^1rr'\,dt\).
For the radial standard primitive, \(\alpha_0(K_1)(p)\) is also
negative. The pullback of that primitive satisfies
\(\alpha_1(K_1)=r(1)^4/2>0\) everywhere, so every final invariant
probability has positive action average. The exact term in the
transport restores this representative. The example uses reparametrization of the
levels to change the pulled-back kernel and does not require a change
of the physical Hopf foliation. [Exact standard annulus on Gerig's
control][gerig]

Finally, the exact tube boundary has \(H_1\cong\mathbb Z\) and an enclosing
sphere has \(H_1=0\). A family of embeddings of one fixed \(H\) cannot
run from the entire tube boundary to that sphere. The budget applies
to a stipulated oriented orbit cylinder. The transport criterion
applies to a family of fixed topology, for instance enclosing spheres
if the initial sphere retains the orbit with its cooriented tangent
data. For the gluing application the final sphere must actually bound
a smoothly identified ball in the cap-free core. The calculations keep
the original marking and primitive on the common core and give no
existence statement for such a family on arbitrary smooth type.

[request]: ../research-progress/handoffs/REQUEST_E21_SWEEP_BUDGET_20261129.md
[e03]: ../notes/E03_PROJECTED_EXCESS_20261129.md
[e05]: E05_ORBIT_ACTION_20261129.md
[e09]: E09_ACTION_REPLAY_20261129.md
[e18]: E18_COLLAR_REPLAY_20261129.md
[taubes]: https://arxiv.org/pdf/math/9901142#page=2
[mcduff]: https://www.numdam.org/article/AIF_1987__37_1_107_0.pdf#page=18
[gerig]: https://arxiv.org/pdf/1905.10938v3#page=3
