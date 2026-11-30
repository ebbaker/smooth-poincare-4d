# DEC E34 · A finite error budget for the complete shell action

29 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed E derivation by the selected lead; actual serving model/effort unavailable. Checkout `85c17134fcae03c981d31955dcdd28e75a893079`, [frozen request](../research-progress/handoffs/REQUEST_DEC_SHELL_ERROR_20261129.md) and [input identities](../research-progress/handoffs/INPUTS_DEC_SHELL_20261129.json). This uses the same actual E26 remainder and the shell identity reconstructed in E32; the return records the final E32 version. Independent E35 replay is pending.

## The actual trace and the error data

Keep the smooth oriented Riemannian capped input, self-dual form, exact twisted tube, marked line, pole/residue, axial-selected adapted J and fixed determinant-5h current T=B+R. On the tube's normal double cover write N²=x²+y²+z² and use the flat metric dt²+dx²+dy²+dz². The quotient has t-period ell and deck map (t,x,y,z) to (t+ell,x,-y,-z). Every mass below is measured downstairs in this physical quotient metric. Fix one regular r strictly below the retained tube radius; the full normalization trace Gamma on S_r={N=r} is oriented as the boundary of R in 0<N<r. Its multiplicities and every component are included.

The smooth invariant one-form

\[
 \gamma=\tfrac32z^2\,dt-z(x\,dy-y\,dx)
\]

restricts to beta+(r²/2)dt on S_r, where beta=-f dt-z(x dy-y dx), f=N²/2-3z²/2 and d beta=omega. The exact shell identity is

\[
 \Delta(r)=R(\mathbf1_{N<r}\omega)-\ell r^2/2
          =\Gamma(\gamma)\ge0 .
\]

It uses the actual remainder. The vanishing axis-cutoff error and signed period Gamma(dt)=-ell are proved in [E32](E32_COMPLETE_SHELL_ACTION.md); they do not assume a collar. The project density criterion states that Delta(r)<b_chi s³/50 gives a full one-sheet collar when 2s<min(r,ell/2), with all balls in the retained tube. Its gap/regularity premises are unchanged from [E26](E26_POINTED_REMAINDER_EXCESS.md) and [the density proof](TWISTED_CIRCLE_DENSITY_20261127.md). The exact model and finite-energy cutoff are checked against [Taubes, (1.1)–(1.4), Propositions 2.1–2.2](https://msp.org/gt/1998/2-1/gt-v2-n1-p10-p.pdf#page=16).

The new finite data consist of an oriented reconstructed one-cycle Lambda, an oriented piecewise smooth two-chain H and an oriented rectifiable one-cycle C on this *same* S_r, together with a proved equality of chains

\[
             \Gamma-\Lambda=\partial H+C.                 \tag{1}
\]

All chains have finite mass and integer multiplicities; smooth finite curves and triangulated chains suffice. Suppose M(H)<=A, M(C)<=L and |q-Lambda(gamma)|<=e, for certified nonnegative A,L,e. The last term is the quadrature error on the reconstructed cycle. Equation (1) and its bounds are geometric input, not consequences of seeing a nearby curve in a plot. They must cover the entire actual trace. A missing component is allowed only if its contribution has been included in C with a proved mass bound (or in the boundary of H).

## The two physical constants

On vectors tangent to S_r, d gamma=d beta=omega, since the difference is d(N²/2) wedge dt and dN vanishes tangentially. The model's ambient comass is sqrt(N²+3z²)<=2r. Thus

\[
       |H(d\gamma)|\le 2r\,M(H).
\]

In the full flat cotangent space,

\[
 |\gamma|^2=\tfrac94z^4+z^2(x^2+y^2)
            =r^2z^2+\tfrac54z^4\le\tfrac94r^4
       \quad\hbox{on }S_r.
\]

Restriction to the shell cannot increase this norm, so |C(gamma)|<=3r²M(C)/2. Both estimates respect the orthogonal deck action. The constants are the actual suprema: at a normal pole z=±r, gamma is (3r²/2)dt, and omega restricted to the tangent x,y-plane is -2z dx wedge dy. No extra factor of two enters downstairs. Stokes on the finite chain H and (1) now give

\[
 \left|\Delta(r)-\Lambda(\gamma)\right|
       \le 2rA+\tfrac32 r^2L,
 \qquad
 \boxed{\Delta(r)\le q+e+2rA+\tfrac32r^2L.}               \tag{2}
\]

Consequently one certified strict inequality

\[
 q+e+2rA+\tfrac32r^2L < b_\chi s^3/50,
 \qquad 2s<\min(r,\ell/2),                              \tag{3}
\]

certifies the full collar of this R. With intervals take upper endpoints on the left and a lower endpoint for the threshold, validating the radii separately. An allegedly certified negative upper bound in (2) contradicts Delta>=0 and signals inconsistent input; no genuine data have that property.

## Controls and what remains unmeasured

For the equatorial half-sheet alone, its negatively t-oriented shell has gamma=0. Exact Lambda=Gamma, H=C=0 and e=0 pass (3). This is an explicit local control, not an identification of the selected chamber remainder with that model.

For the equatorial sheet plus the extreme positive cone t=t0, rho²=2z², z>0, suppose only the equatorial loop is entered as Lambda. The missing cone circle has z=r/sqrt(3), rho=r sqrt(2/3), and orientation opposite to increasing phi. Its action is 4pi r³/(3sqrt(3)) and its length is 2pi r sqrt(2/3). With H=0, the truthful residual C therefore requires L at least that length, and (2) charges at least 3pi sqrt(2/3) r³. It cannot pass the collar threshold: b_chi<=8 and s<r/2 give b_chi s³/50<r³/50. Recording the correct net t-degree alone would miss this error. As in E32, this union tests the inference locally; no global irreducible realization is asserted.

For s=kappa r at a fixed 0<kappa<1/2, the normalized geometric allowance in (2) is 2A/r²+(3/2)L/r. Along shrinking radii it is sufficient to certify e=o(r³), A=o(r²), and L=o(r); more generally explicit bounded normalized errors below an observed normalized margin suffice. Weak current convergence alone supplies none of these rates, a chain identity at a preassigned shell, or a certified radius with no hidden components.

This measurement does not resurrect the raw full-current test. To compare with the full T trace, choose the shell radius regular for both B and R. The additional B trace has zero net t-degree and action B(1_{N<r}omega), which is nonnegative and has the established positive-density obstruction at its contacts. It must be subtracted. When finite original curvature and pencil pairings are used, [E30](E30_PAIRED_EXTERIOR_CERTIFICATE.md) and [E31](../reviews/DEC_E31_PAIRED_EXTERIOR_REPLAY.md) still require their two distinct finite approximation errors as well as quadrature errors. Equations (1)–(3) describe different, explicitly supplied geometric evidence; they do not manufacture it from those weak limits.

No actual Lambda,H,C,A,L,e for the chosen remainder has been constructed here. A verified complete trace with (3), or the earlier strict exterior lower bound with both errors, is still missing. A collar would leave interior disk topology, framing and full support for removal unresolved. An independently parametrized ball with positive action for every invariant boundary probability remains a separate route. A different form, structure, direction or current requires marked transport before using any original-input measurement; the varying-structure failure of closedness is unchanged.
