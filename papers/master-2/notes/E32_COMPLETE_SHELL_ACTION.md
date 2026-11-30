# DEC E32 · Complete shell action of the actual remainder

29 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Fixed E derivation requested on `gpt-6.2-sol`/ultra.
Actual serving model and effort are unavailable. Checkout
`85c17134fcae03c981d31955dcdd28e75a893079`. The hashes of E26, E30, E19,
the master density note, LCP E03 and LCP E07 match the [frozen input manifest][manifest].
[Issued E32/E33 request][request] · [Sole DEC register][register].

**Working project theorem.** For the actual E26 remainder, the complete
oriented regular shell recovers its sharp projected excess. One strict upper
bound at a fixed admissible scale suffices for a full embedded collar on that
remainder. The calculation supplies an exact identity and checks three local
controls. A finite upper bound for the actual shell remains open.

## Fixed current and orientation

Keep the smooth closed oriented Riemannian capped four-manifold
$Y=M\#\mathbb{CP}^2$, its marked cap and positive line, pole and residue,
self-dual form $\bar\omega$, axial-selected adapted $J$, and original retained
exact tube of radius $r_0$ around its twisted zero circle $Z$. Use the actual
determinant-$5h$ limit $T=B+R$ of E26 and E30, with its fixed pointed marks.
The carrier $B$ has cap degree one, meridian zero and energy $a$. The cap-free
remainder $R$ has weight one, signed meridian $+1$ and energy $P>0$. Its
normalization is proper and without boundary off $Z$. All occurrences of $R$
refer to this component of $T$. [E19][e19] · [E26][e26] · [E30][e30].

On the oriented normal double cover the coordinates are $t\bmod 2\ell,x,y,z$,
where $\ell$ is the downstairs length, and the flat orientation is
$dt\wedge dx\wedge dy\wedge dz$. Write $N^2=x^2+y^2+z^2$, $\rho^2=x^2+y^2$,
$f=\rho^2/2-z^2=N^2/2-3z^2/2$ and $h_{\rm loc}=z\rho^2$. The deck action is
$(t,x,y,z)\mapsto(t+\ell,x,-y,-z)$. Off $\rho=0$ the model reads
$\bar\omega=dt\wedge df+d\phi\wedge dh_{\rm loc}$. Its comass in the flat
metric is $\lambda=\sqrt{N^2+3z^2}$, which is its positive evaluation on a
$J$-invariant unit tangent bivector. The Cartesian primitive is
\[
  \beta=-f\,dt-z(x\,dy-y\,dx),\qquad
  |\beta|^2=f^2+z^2\rho^2=\rho^4/4+z^4\le N^4.
\]
It is smooth even at $\rho=0$, invariant under the deck action and satisfies
$d\beta=\bar\omega$ by the Cartesian expansion in (1.1). The ambient
orientation and the $\bar\omega$-positive orientation on the normalization
fix all shell signs. Taubes's exact model and structure results apply on the
lifted tube, after a uniform rescaling of coordinates if using a unit model.
The exact agreement on this tube is a hypothesis of the preparation.
[Taubes, structure, (1.1)–(1.4) and §1(c)][model] · [Master density note][density].

Choose one $0<r<r_0$ regular for $N$ on the whole normalization in the tube.
Properness makes the full inverse image of this shell compact. Its pushforward
as an oriented one-current is $\Gamma_r$, with the outer boundary orientation
of $0<N<r$ and all normalization multiplicities. At any self-intersection the
pushforward uses all preimages. Let $\mu_R$ be the positive measure given by
$\bar\omega$ on $R$, and write $A(r)=\mu_R(0<N<r)$, so that the sharp restriction
is only in the original tube.

## Cutoff at the axis and signed shell period

On the compact normalized annulus between a positive lower regular radius
and $r$, use a smooth cutoff $\eta_\epsilon(N)$ equal to zero for
$N\le\epsilon$, one for $N\ge2\epsilon$, and with
$|d\eta_\epsilon|\le C/\epsilon$. For $2\epsilon<r$, Stokes on
$\eta_\epsilon\beta$ gives
\[
  \int_{\Gamma_r}\beta
    =\int_{0<N<r}\eta_\epsilon\,\bar\omega
      +\int_{0<N<r}d\eta_\epsilon\wedge\beta .
\]
The lower boundary has zero integrand. On the support of $d\eta_\epsilon$,
$(C/\epsilon)N^2\le2CN\le2C\lambda$. Thus the absolute last integral is
at most $2C\mu_R(\epsilon<N<2\epsilon)$, which tends to zero by finite
energy on the punctured tube. Dominated convergence in the first term gives
$A(r)=\int_{\Gamma_r}\beta$. This uses the cutoff principle in Taubes's
Proposition 2.1 proof and only finite energy for the axis error. Proposition
2.2 gives a stronger area bound on small tubes in the exact model.
[Taubes, structure, Propositions 2.1–2.2 and proof (2.4)–(2.10)][energy].

There is also a regular-level coarea check of the disappearing inner
boundary. Let $L(q)$ be the length of the normalized level $N=q$ with
multiplicity, measured in the induced flat metric. On the punctured
annulus $\epsilon<N<2\epsilon$ the gradient of $N$ restricted to the
normalization has norm at most one. Coarea gives
$\int_\epsilon^{2\epsilon} L(q)\,dq\le
\mu_R(\epsilon<N<2\epsilon)/\epsilon$ using $\lambda\ge N$.
Thus there is a regular $q\in(\epsilon,2\epsilon)$ with
$|\Gamma_q(\beta)|\le q^2L(q)\le8\mu_R(\epsilon<N<2\epsilon)$.
The bound holds for these chosen levels, and Stokes on $q<N<r$ gives
the same limit. All of this takes place on compact punctured annuli.

Set $\pi=(t\bmod\ell,N)$ and orient its base cylinder by $dt\wedge dN$.
The proper pushforward in the open cylinder is closed by Stokes on compact
tests. A closed top-dimensional current on a connected cylinder is a constant
multiple of integration. The coefficient is the signed regular-fiber
intersection number since the ambient orientation orders $dt\wedge dN$
before the outward meridian orientation. It is $+1$ by E26. To read the
sign at $r$, let $g(N)$ rise smoothly from zero near a positive lower
regular radius to one near $r$. Applying Stokes to $g(N)dt$ on this annulus
and using the pushforward gives
\[
  \int_{\Gamma_r}dt
     =\int_{0<N<r}g'(N)\,dN\wedge dt
     =-\ell\int_0^r g'(a)\,da=-\ell .
\]
Equivalently the outward-first contraction of $dt\wedge dN$ is $-dt$ at
an outer boundary. The lifted shell period would be $-2\ell$. Each lifted
meridian projects diffeomorphically onto the downstairs meridian, so it
carries the same degree. [Taubes, structure, Proposition 4.1, Step 1][tangents]
· [LCP E03][e03] · [LCP E07][e07].

## Sharp excess and the fixed-scale collar test

Write $\xi$ for the positively oriented unit tangent bivector of $R$ where
defined, and use the flat area measure with multiplicity. On it
$(\bar\omega-Ndt\wedge dN)(\xi)\ge\lambda-N\ge0$. The absolute density
is at most $2\lambda$, so this defines a finite nonnegative excess on the
punctured tube. By the signed pushforward, its pushforward $\nu_R$ is
$\pi_*\mu_R-N\,dt\,dN$ as measures. Therefore
\[
\begin{aligned}
  \Delta(r)&=A(r)-\ell r^2/2
       =\nu_R\bigl(Z\times(0,r)\bigr)\ge0,\\
  \Delta(r)&=\int_{\Gamma_r}\kappa_r,
  \qquad \kappa_r=\tfrac32 z^2dt-z(x\,dy-y\,dx).
\end{aligned}
\]
On the shell $\kappa_r=\beta+(r^2/2)dt$. The positivity holds for the
whole action via the two-dimensional measure. The test uses signed integrals
on the full oriented link. [E26][e26] · [LCP E03][e03] · [LCP E07][e07].

Take the master's smooth nonincreasing cutoff $\chi$, one through $1$ and
zero from $2$ onward, with $b_\chi=3\int_0^\infty\chi(u)u^2\,du$.
Fix one $s>0$ satisfying $2s<\min(r,\ell/2)$. For every center $v\in Z$,
the support of the ball cutoff lies in an injectively projected flat model
chart and its expression on the base is
\[
 \varphi_{v,s}(t,N)=\chi\bigl(\sqrt{d_Z(t,v)^2+N^2}/s\bigr).
\]
Here $d_Z$ is arclength distance. This expression is independent of the lift
and is dominated by the sharp radial indicator of $N<r$. Integration
against $N\,dt\,dN$ reduces to the Euclidean half-plane and gives
$2s^3\int_0^\infty\chi(u)u^2du=2b_\chi s^3/3$. With
$D_s^R(v)=R(\varphi_{v,s}\bar\omega)/(b_\chi s^3)$, it follows that
\[
 0\le b_\chi s^3\bigl(D_s^R(v)-2/3\bigr)
     =\int\varphi_{v,s}\,d\nu_R\le\Delta(r)
     \qquad (v\in Z).
\]
The exact-model monotonicity works throughout the displayed scale range.
Indeed, in the chart let $X$ be the radial Euler vector about $v$ and set
$\theta=\iota_X\bar\omega/3$. Then $d\theta=\bar\omega$ and
$\theta-\beta=d((t-v)f)/3$. Stokes applied with $\eta_\epsilon$ to the
$\beta$ pairing and to this exact difference against $d\varphi_{v,s}$
gives $\sigma(s)=-R(d\varphi_{v,s}\wedge\theta)$ for
$\sigma(s)=R(\varphi_{v,s}\bar\omega)$. The cutoff errors are bounded
by a constant times the shrinking annular energy, using $|\beta|\le N^2$
and $|(t-v)f|\le2sN^2$ on the ball. The comass estimate
$|\theta|\le d_v\lambda/3$ for flat chart distance $d_v$, together with
$\chi'\le0$, gives $\sigma(s)\le s\sigma'(s)/3$. Thus $D_0^R(v)\le D_s^R(v)$.
[Taubes, structure, Proposition 2.1 and (2.8)–(2.11)][energy]
· [Master exact-scale argument][density].

In the tangent classification, the equatorial and axial half-planes have
sharp unit-ball energies $2/3$ and $4/3$, respectively, and signed degree
$p-q_+-q_-=1$ on this input. The other terms are Example 1.5 cones.
The master gap uses their unit links from (1.6)–(1.7) and gives each cone
energy $\delta_i>1/50$ in the same normalization. The local area bound from
Proposition 2.1 and the $O(N)$ comass allow removal of the rescaled axis
before passing to the classified current limit. Cubic homogeneity makes the
normalized cutoff density equal the sharp unit-ball tangent energy. It follows
that $D_0^R(v)=2/3+2(q_++q_-)+\sum_i\delta_i$. If
\[
              \boxed{\ \Delta(r)<b_\chi s^3/50\ },
\]
every point has $p=1$ and all the other tangent terms vanish. With no isolated
cone terms, the local-minimum condition of §§6–7 applies everywhere to
$p\equiv1$. Proposition 7.1 gives the full real-analytic equatorial
half-sheet of weight one at each point. The unique local graphs glue over the
circle. Compactness and deck invariance give a common embedded annular collar
along the actual $Z$ downstairs. The scale $s$ and radius $r$ are fixed for
all centers in this implication. [Taubes, structure, Propositions 3.2 and 4.1,
§6 and Proposition 7.1][regularity] · [Master tangent gap and descent][density].

## Comparison with E30 at the original scales

For the same $r$ let $w_r$ have the E30 plateau through $r/2$, take values
in $[0,1]$ and vanish from $r$ onward. Then
$\Delta(r/2)\le E_r(R)=\int w_r\,d\nu_R\le\Delta(r)$, with the
left-hand sharp excess understood as a measure even if $r/2$ is critical.
At E30's $s=r/4$ and $2s<\ell/2$, a strict sharp certificate implies the
tapered one at that scale. The sharp cutoff allows $2s<r$, whereas the taper
uses $2s\le r/2$ for this domination argument. E30's exact comparison uses
$\psi_r=(1-w_r)\bar\omega$ and $I_r=\ell\int_0^r w_r(N)N\,dN$.
For the computed curvature and original-pencil values $q_T,q_Q$ on $\psi_r$,
its finite upper bound remains
\[
  E_r(R)\le P-q_T+q_Q+\epsilon_T+\epsilon_Q-I_r .
\]
Both certified limit errors, including the respective integration errors,
enter with a plus sign. The shell identity gives a separate possible datum
for $\Delta(r)$. The inequality $E_r(R)\le\Delta(r)$ gives no sharp upper
bound from a tapered upper bound at the same radius. Taubes's convergence is
for smooth tests supported off $Z$ on the chosen subsequence. A sharp slice
and a finite-index error require separate control.
[E30][e30] · [Taubes, existence, §7(a), (7.1)–(7.3), and §7(f)][weak].

## Three explicit local controls

1. **Equatorial half-sheet.** Use $x=N>0$, $y=z=0$, with orientation
   $dt\wedge dN$. Its outer shell is oriented by $-dt$. Consequently
   $\int dt=-\ell$, $\int\beta=\ell r^2/2$, and $\Delta(r)=0$.
   On the double cover the whole shell goes once around length $2\ell$.
   The quotient halves the lifted integrals. Every admissible ball density
   is $2/3$. [Taubes, structure, Example 1.3][examples].

2. **Extreme cone added to the half-sheet.** Upstairs take the positive
   nappe at $t=t_0$, $\rho^2=2z^2$, $z>0$, and its deck mate. On the first
   nappe $h_{\rm loc}=2N^3/(3\sqrt3)$, and the positive orientation is
   $d\phi\wedge dN$. On the outer shell the orientation is $-d\phi$,
   and $\beta=-h_{\rm loc}d\phi$ there. The shell action is
   $4\pi r^3/(3\sqrt3)$. The deck mate has $h_{\rm loc}<0$ and opposite
   angular orientation on its shell, giving the same action. The two lifts
   represent one cone downstairs. Its projection is rank at most one and
   contributes zero $dt$ period. The union has sharp excess
   $4\pi r^3/(3\sqrt3)$, while at the apex the cone adds
   $4\pi/(3\sqrt3)$ to $D_s$. The strict shell test fails on the union.
   [Taubes, structure, Example 1.5][examples] · [Master local control][density].

3. **LCP E07 cylinder added to the half-sheet.** Use a fixed shell radius
   $r$ and set $f_*=r^2/32$. The cylinder in the lift has $t=t_0$ and
   $f=f_*>0$, with the deck mate at $t_0+\ell$. It is an exact-model
   holomorphic cylinder, as in Example 1.6. It satisfies
   $\rho^2=2(z^2+f_*)$, $N^2=3z^2+2f_*$ and
   $h_{\rm loc}(z)=2z(z^2+f_*)$. Its positive orientation is
   $d\phi\wedge dz$ since $h'_{\rm loc}>0$. The two shell levels are
   $z=\pm a_*$ with $a_*=\sqrt5\,r/4$. Their orientations are
   $-d\phi$ at $+a_*$ and $+d\phi$ at $-a_*$. Both signed integrals of
   $\beta=-h_{\rm loc}d\phi$ are positive and add downstairs to
   \[
     2\pi\bigl(h_{\rm loc}(a_*)-h_{\rm loc}(-a_*)\bigr)
        =11\pi\sqrt5\,r^3/16.
   \]
   The deck map exchanges the signs of $z$ and $\phi$ between the two
   lifted cylinders and preserves their actions. Each cylinder loop has
   zero $dt$ period. The full union therefore has this positive sharp
   excess even though retaining only the equatorial shell loop gives the
   correct total $dt$ period and a spurious zero excess. Since
   $b_\chi\le8$ and $s<r/2$, the threshold is less than $r^3/50$.
   Below $N=r/4=\sqrt{2f_*}$ there is only the equatorial sheet, so the
   local union has a collar at smaller scales. [Taubes, structure, Example
   1.6 and (1.10)–(1.11)][cylinder] · [LCP E07][e07].

These are local normalized currents in the tube. Their shell comparisons use
the original downstairs period. Realizing any union as the restriction of
the fixed global chamber remainder requires its own argument.

## Missing finite data on the actual remainder

- Fix and validate the regular shell radius $r$ of the actual normalized $R$
  in the original exact tube, the scale inequality $2s<\min(r,\ell/2)$,
  and a certified lower value for $b_\chi s^3/50$ in that normalization.
- Identify and control the **whole** normalized sliced current at that
  radius, including its multiplicities, orientation and the deck accounting.
  A trace obtained from the full $T$ needs a verified removal or separation
  of the same carrier $B$. A trace from an approximation needs control of the
  transfer to the actual slice, including any components still unresolved.
  The identity $\int_{\Gamma_r}dt=-\ell$ verifies the total period alone.
- Obtain a certified upper value for the signed pairing with $\kappa_r$,
  with a one-sided error covering geometric trace approximation, omitted
  contributions and quadrature if those occur. This upper value must lie
  strictly below the threshold. There is no verified finite actual trace or
  error bound in the frozen inputs. Choosing $r$ regular for an approximant,
  or relying on weak convergence on smooth ambient tests, supplies no such
  error bound for the actual sharp slice.

[manifest]: ../research-progress/handoffs/INPUTS_DEC_SHELL_20261129.json
[request]: ../research-progress/handoffs/REQUEST_DEC_SHELL_ACTION_20261129.md
[register]: ../research-progress/claude/REGISTER.md
[e19]: E19_AXIAL_SELECTION.md
[e26]: E26_POINTED_REMAINDER_EXCESS.md
[e30]: E30_PAIRED_EXTERIOR_CERTIFICATE.md
[density]: TWISTED_CIRCLE_DENSITY_20261127.md
[e03]: ../../investigations-2/08_last_circle_proof/notes/E03_PROJECTED_EXCESS_20261129.md
[e07]: ../../investigations-2/08_last_circle_proof/reviews/E07_EXTERIOR_REPLAY_20261129.md
[model]: https://arxiv.org/pdf/math/9901142#page=2
[energy]: https://arxiv.org/pdf/math/9901142#page=16
[tangents]: https://arxiv.org/pdf/math/9901142#page=31
[regularity]: https://arxiv.org/pdf/math/9901142#page=39
[examples]: https://arxiv.org/pdf/math/9901142#page=3
[cylinder]: https://arxiv.org/pdf/math/9901142#page=6
[weak]: https://arxiv.org/pdf/math/9907199#page=36
