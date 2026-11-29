# LCP-E02 · Translated density of the stationary cone

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Working base `fe5ddadc2805`. The bounded E02 request specified `gpt-6.2-sol` at ultra effort. Actual serving variant and effort were unavailable. Inputs inspected were the [frozen request](../research-progress/handoffs/REQUEST_E01_E02_20261129.md) (`06cdbf8a3119`), [B01](../brainstorm/notes/B01_EXTERIOR_BALANCE_20261129.md) (`4d08ccd6249f`), [master density criterion](../../../master-2/notes/TWISTED_CIRCLE_DENSITY_20261127.md) (`65ba47652506`) and its [E16 replay](../../../master-2/reviews/E16_TWISTED_REPLAY_20261127.md) (`c776b6690ba8`). The calculation concerns a fixed exact Riemannian tube model and its fixed multiplicity-one local branches.

## Model and normalization

Work on the flat oriented normal double cover with period $2\ell$, orientation $dt\wedge dx\wedge dy\wedge dz$, $N^2=\rho^2+z^2$, $\rho^2=x^2+y^2$, $f=\rho^2/2-z^2$, $h=z\rho^2$, and $\phi=\arg(x+iy)$. Use the closed self-dual form $\bar\omega=dt\wedge df+d\phi\wedge dh$ and orient the branches by positive $\bar\omega$. The deck action $(t,x,y,z)\mapsto(t+\ell,x,-y,-z)$ preserves the form and the equatorial half-sheet $S_+=\{y=z=0,\ x>0\}$. Let $K_+=\{t=t_0,\ \rho^2=2z^2,\ z>0\}$ and include its deck mate. Their quotient gives a single cone above the base point $t_0\bmod\ell$. The equatorial sheet has signed degree $+1$, and the cone section has projection degree zero since it is at constant $t$. The model union has one regular sheet away from the apex. The whole circle boundary of the cone collapses to one point at $N=0$ and has length $O(N)$. The sheet and cone are the exact pseudoholomorphic models from Taubes, equation (1.1), Examples 1.3 and 1.5, pp. 222, 224–225, checked on 29 November 2026. The extreme value in (1.7) gives the stationary time slice. [Taubes](https://arxiv.org/pdf/math/9901142#page=5) · [Sign and deck replay](../../../master-2/reviews/E16_TWISTED_REPLAY_20261127.md)

Write $A=4\pi/(3\sqrt3)$. On $S_+$ the form is $N\,dt\wedge dN$. On $K_+$, $h=2N^3/(3\sqrt3)$ and the restriction is $(2/\sqrt3)N^2\,d\phi\wedge dN$, so the positive energy integrated in angle is $3A N^2\,dN$. The deck action changes both $h$ and $\phi$ by a sign, preserving the pushed energy. In particular the full tube of radius $R$ downstairs contains one cone contribution of $A R^3$.

## Exact translated cutoff

Take the master cutoff $\chi\in C^\infty([0,\infty),[0,1])$, nonincreasing, equal to one on $[0,1]$ and zero on $[2,\infty)$. Set $I_j=\int_0^2 \chi(q)q^j\,dq$, $b_\chi=3I_2$ and $k=\|\chi'\|_\infty$. Choose $R$ strictly inside the retained exact radius and fix a common $s$ with $2s<R$ and $2s<\ell/2$. The axis center $t$ has flat product distance $r_t=\sqrt{d_Z(t,t')^2+N^2}$ to a point over $t'$ in the supported part of the quotient. Define $D_s(t)$ by integrating $\chi(r_t/s)\bar\omega$ and dividing by $b_\chi s^3$, as in the [master criterion](../../../master-2/notes/TWISTED_CIRCLE_DENSITY_20261127.md#a-quantitative-collar-criterion-for-one-fixed-marked-current).

For the equatorial sheet, polar coordinates in the half-plane $(t'-t,N)$ give weighted mass $2s^3I_2$ and density $2/3$ at every center. For the union, put $u=d_Z(t,t_0)/s$. The excess over this sheet is
$$
 F(u)=D_s(t)-\frac23
     =\frac{3A}{b_\chi}\int_0^\infty\chi\big(\sqrt{u^2+v^2}\big)v^2\,dv
     =\frac{3A}{b_\chi}\int_u^2\chi(q)q\sqrt{q^2-u^2}\,dq
     \qquad (0\le u\le2).
$$
For $u\ge2$, $F(u)=0$. The ball lifts injectively and meets just one nappe when its cone integral is nonzero. In particular the deck mate introduces no factor of two. The function decreases weakly from $F(0)=A$ to $F(2)=0$. Thus
$$
 \sup_Z D_s=\frac23+A,\qquad
 \operatorname{Var}_Z D_s=2A.
$$
The two monotone arcs on either side of the apex account for the variation, with a zero-excess interval between them. Integrating in the other order and using $\int_0^q\sqrt{q^2-u^2}\,du=\pi q^2/4$ gives
$$
 \overline D_s-\frac23
  =\frac{2s}{\ell}\int_0^2 F(u)\,du
  =\frac{3\pi A}{2b_\chi}\frac{s}{\ell} I_3.
$$
The mean alone passes the strict $1/50$ excess threshold for sufficiently small admissible $s$ on this fixed model. Its maximum excess remains $A>1/50$ at every admissible scale. The sufficient test using the mean plus half the variation instead has exact value $2/3+A+(3\pi A/2b_\chi)(s/\ell)I_3$ and fails the strict threshold at every scale on the cone union. For the sheet alone the mean is $2/3$ and the variation is zero at every scale, leaving the full $1/50$ margin for measurement errors. The pointwise limits on the union equal $2/3$ away from $t_0$ and $2/3+A$ at $t_0$.

## Whole tube excess and the exterior question

For the sheet alone the total tube energy is $\ell R^2/2$. For the union the pushforward of its positive energy under $(t,x,y,z)\mapsto(t,N)$ differs from $N\,dt\,dN$ by the nonnegative measure $3A N^2\,dN\,\delta_{t_0}$. Thus the corrected full tube energy is $\Delta_R=A R^3$ for the union and zero for the sheet. Each local excess samples this same measure with a weight between zero and one, giving $D_s(t)-2/3\le\Delta_R/(b_\chi s^3)$ on the models. For the union this upper bound exceeds $A$ because $b_\chi\le8$ and $R/s>2$. Shrinking $s$ inside a fixed $R$ makes the mean decrease but cannot help the whole tube test. Coupling $R$ to $s$ with $R/s$ fixed also leaves the normalized bound constant. This is the $R^3$ cost predicted by [B01](../brainstorm/notes/B01_EXTERIOR_BALANCE_20261129.md).

For an actual capped current $C$, $P-E_{\rm ext}(R)$ equals the energy inside the tube when $E_{\rm ext}(R)$ is the energy on its complement. The local calculations establish how the proposed corrected balance distinguishes the two model restrictions. They supply no value of $P$ or $E_{\rm ext}(R)$ for any marked preparation. An estimate from the exterior for one such current must supply its own strict upper bound on the corrected balance at the chosen radius and scale.

## Finite net and cutoff errors

For $0<u<2$, differentiate in the first expression for $F$, change variables to $q$, and integrate by parts. This gives
$$
 F'(u)=-\frac{3A}{b_\chi}u\int_u^2\frac{\chi(q)q}{\sqrt{q^2-u^2}}\,dq,
 \qquad
 |F'(u)|\le\frac{3A}{b_\chi}u\sqrt{4-u^2}\le\frac{6A}{b_\chi}.
$$
The estimate extends by continuity to the endpoints. For a net of covering radius $a$, the interpolation allowance on the union can therefore be taken as $6Aa/(b_\chi s)$. For the ray alone it is zero. Alternatively the master bound $kPa/(b_\chi s^4)$ for the actual current follows from positivity and the Lipschitz constant $k/s$ of the weight. For the local model, the same argument can use its tube energy, or only $\Delta_R$ after subtracting the constant sheet contribution. With exact upper bounds or validated errors, a finite net together with its interpolation allowance always bounds the value at the apex. Consequently a net that misses the apex cannot certify the strict gap on this model.

For the off-axis cutoff in the [master test](../../../master-2/notes/TWISTED_CIRCLE_DENSITY_20261127.md#tests-supported-off-the-zero-circle), use $\beta=-f\,dt-z(x\,dy-y\,dx)$ and $0\le\eta_\epsilon\le1$, equal to one for $N\ge2\epsilon$ and to zero for $N\le\epsilon$. The full compactly supported integral is $-\int d\chi(r_t/s)\wedge\beta$. Stokes has no outer boundary contribution since $2s<R$. At the inner boundary $\beta$ pulls back to $-N^2dt/2$ on the sheet and $-h\,d\phi$ on the cone, giving vanishing boundary contributions as $N\downarrow0$.

Removing $N<2\epsilon$ from this form via $\eta_\epsilon$ can only lower the model sample, since on either branch $-d\chi(r_t/s)\wedge\beta$ is nonnegative. On the shell $s\le r_t\le2s$, the magnitude of the $dN$ coefficient of $d\chi(r_t/s)$ is at most $kN/s^2$. For $2\epsilon<s$, the sheet contribution to the normalized loss is at most $\frac{k}{2b_\chi}(2\epsilon/s)^4$ by integrating $kN^3/(2s^2)$ over longitudinal width $4s$ and $0\le N\le2\epsilon$. The cone contribution is at most $\frac{kA}{5b_\chi}(2\epsilon/s)^5$ by integrating $kA N^4/s^2$ in $N$ after the angular integral. At the apex the cone contribution to this loss vanishes because $r_{t_0}=N$ on that cone. These model estimates hold uniformly over the net and use no gauge-theoretic approximation.

For a capped current one can instead add the master allowance $2k\epsilon P/(b_\chi s^4)$ to each normalized reconstructed sample, and add any independently bounded error in the signed curvature pairing divided by $b_\chi s^3$. After taking the maximum over the net, the master interpolation allowance still applies. The current, exact tube, scale, net, cutoff and limiting Seiberg–Witten subsequence must stay fixed for all centers in that test. Weak convergence gives simultaneous limiting pairings for the fixed finite collection and supplies no certified error at a specified finite parameter. [Master criterion and signed pairings](../../../master-2/notes/TWISTED_CIRCLE_DENSITY_20261127.md) · [Replay](../../../master-2/reviews/E16_TWISTED_REPLAY_20261127.md)

## Scope of the challenge

The counterexample to inference from the mean, signed degree and regular sheet counts is local. The separate cone branch has an outer boundary at $N=R$. If the model occurred as the restriction of the actual degree-one chamber current disjoint from the cap line, its branches would need to be parts of the same globally irreducible component. A separate global degree-zero component would have zero area by the period identity. The capped realization of the cone union is open, as is the asserted existence of a current meeting the strict gap after an allowed preparation. The test identifies the missing datum for the exterior route as a quantitative lower bound on exterior energy for one fixed marked current, strong enough at one admissible scale to offset its total period and leave the required margin. [Master local model and period scope](../../../master-2/notes/TWISTED_CIRCLE_DENSITY_20261127.md#a-local-exceptional-point-with-the-same-degree)
