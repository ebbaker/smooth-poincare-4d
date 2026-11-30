# DEC E33 · Independent replay of the complete shell action

29 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance on `85c17134fcae03c981d31955dcdd28e75a893079`.
Bounded non-author replay requested as `gpt-6.2-sol`/ultra. Actual serving
model and effort are unavailable. I reconstructed the signs, missing-axis
limit, scales and three controls from the frozen inputs before opening the
producer note and return. [Request r1][request] · [Frozen input manifest][manifest].

**Disposition.** E32 passes for the fixed E26 remainder. At a regular tube
radius the complete oriented slice recovers the sharp excess. One strict
bound controls the density at every point of the same circle, at a common
fixed scale. The equatorial, cone and cylinder controls reproduce the
producer's values and exhibit why the correct signed period is insufficient
to certify completeness. A finite trace and its certified bound for the
actual remainder remain open.

## Current, primitive and shell sign

Use the fixed closed smooth oriented Riemannian \(Y=M\#\mathbb{CP}^2\) with
the E19 axial-selected adapted structure, closed self-dual \(\bar\omega\),
marked cap and positive line, pole and residue, and exact retained twisted
tube of radius \(r_0\). The actual determinant-\(5h\) limit \(T=B+R\) has
the E26 pointed marks. The cap carrier \(B\) has cap degree one, signed
meridian zero and energy \(a\). The distinct cap-free weight-one \(R\)
has signed meridian \(+1\), finite energy \(P\), and a boundaryless proper
normalization off \(Z\). The shell calculation uses this component of that
limit and its fixed structure. [E19][e19] · [E26][e26] · [E30][e30].

In the normal double cover write \(t\bmod 2\ell\), \(\rho^2=x^2+y^2\),
\(N^2=\rho^2+z^2\), \(f=\rho^2/2-z^2\) and \(h_{\rm loc}=z\rho^2\).
The ambient orientation is \(dt\wedge dx\wedge dy\wedge dz\), and
the complex tangent planes are oriented by positive \(\bar\omega\).
With \(\vartheta=x\,dy-y\,dx\), put
\[
 \beta=-f\,dt-z\vartheta,\qquad
 d\beta=dt\wedge df+\vartheta\wedge dz-2z\,dx\wedge dy=\bar\omega.
\]
This Cartesian calculation is valid at \(\rho=0\), where the polar
coordinate is unavailable. For \(\rho>0\) the second part is
\(d\phi\wedge dh_{\rm loc}\). Under the deck map
\((t,x,y,z)\mapsto(t+\ell,x,-y,-z)\) both \(z\) and \(\vartheta\)
change sign. The primitive, \(dt\), and the model metric descend.
Furthermore
\[
 |\beta|^2=f^2+z^2\rho^2=\rho^4/4+z^4\le N^4,\qquad
 \bar\omega(\xi)=\lambda=\sqrt{N^2+3z^2}\ge N
\]
for an oriented unit complex bivector \(\xi\). The latter uses the flat
comass. The local plane statement in (1.4) is used with the
\(\bar\omega\)-positive orientation throughout. [Taubes, (1.1)–(1.4)][model].

Fix \(0<r<r_0\) regular for \(N\) on the entire normalization in the
tube. The preimage of the shell is compact by properness. Its
pushforward \(\Gamma_r\) uses every normalized preimage and its
multiplicity, with the outward-first boundary orientation at the top
of \(0<N<r\). Write \(\mu=\bar\omega|_R\) for the positive
two-dimensional energy measure on \(R\), so \(A(r)=\mu(0<N<r)\).

On a compact normalized subannulus between a regular positive inner
level below \(\epsilon\) and \(r\), use a function \(\eta_\epsilon(N)\)
that is zero for \(N\le\epsilon\), one for \(N\ge2\epsilon\) and has
derivative bounded by \(C/\epsilon\). Take \(2\epsilon<r\).
Stokes with \(\eta_\epsilon\beta\) leaves only the outer boundary.
The \(d\eta_\epsilon\wedge\beta\) term has absolute integral bounded
by \(2C\mu(\epsilon<N<2\epsilon)\), since \((C/\epsilon)N^2\le2CN\)
there. It tends to zero by finite energy, and dominated convergence
in the \(\eta_\epsilon\bar\omega\) term gives
\(A(r)=\int_{\Gamma_r}\beta\).

Independently, for regular \(q\) let \(L(q)\) be the total flat length
on the normalized level. The surface gradient bound \(|\nabla_RN|\le1\)
and coarea yield
\[
 \int_\epsilon^{2\epsilon}q^2L(q)\,dq
 \le \int_{\epsilon<N<2\epsilon}N^2\,dA_R
 \le 2\epsilon\,\mu(\epsilon<N<2\epsilon).
\]
Choosing regular \(q\) in such annuli, with at most twice the average,
gives \(|\Gamma_q(\beta)|\le q^2L(q)\to0\) along a sequence.
Stokes on those compact annuli proves the same identity. This step
uses neither a boundary trace at \(Z\) nor a collar near it.
[Taubes, Propositions 2.1–2.2 and the cutoff proof][energy].

For the period, \(\pi=(t\bmod\ell,N)\) is proper over compact subsets
of the base cylinder on the normalization. The pushforward is a
closed top-dimensional current there and equals the integration
current oriented by \(dt\wedge dN\). The coefficient is \(+1\) by the
E26 signed meridional count, since \(dt\wedge dN\) precedes the
oriented normal-sphere area in the ambient orientation. Stokes on a
compact annulus with a function \(g(N)\) zero at the inner end and
one at \(r\) gives
\[
 \int_{\Gamma_r}dt
 =R(g'(N)dN\wedge dt)=-\ell\int g'(N)\,dN=-\ell .
\]
The exterior truncation's inner shell would have the opposite sign.
The upper-shell period upstairs is \(-2\ell\). One meridian lifts
diffeomorphically at each of the two base lifts and only the full
upstairs cycle has twice the period. [Taubes, Proposition 4.1, Step 1][tangents] ·
[LCP E03][e03] · [LCP E07][e07].

The density \(\lambda-N(dt\wedge dN)(\xi)\) is nonnegative because
the base two-form has comass one, and is bounded above by \(2\lambda\).
With weighted flat area it pushes forward to the finite positive
measure \(\nu_R=\pi_*\mu-N\,dt\,dN\). Thus
\[
 \begin{split}
 \Delta(r)&=A(r)-\ell r^2/2=\nu_R(Z\times(0,r))\ge0,\\
 \Delta(r)&=\int_{\Gamma_r}\kappa_r,\qquad
 \kappa_r=\tfrac32 z^2dt-z\vartheta .
 \end{split}
\]
Here \(\kappa_r=\beta+(r^2/2)dt\) on \(N=r\). The measure proof covers
folds and rank-deficient projection pieces. Positivity is for the
full signed action. [E26][e26] · [LCP E07][e07].

## Common ball scale and comparison with E30

Fix \(s>0\) with \(2s<\min(r,\ell/2)\). For every \(v\in Z\), the
master's nonincreasing cutoff \(\chi\), with values in \([0,1]\) and
plateau and support radii \(1,2\), descends from one injective flat
chart to the base test
\(\varphi_{v,s}=\chi(\sqrt{d_Z(t,v)^2+N^2}/s)\).
It is bounded by \(1_{\{N<r\}}\). In the half-plane \((t-v,N)\) the
baseline integrates to
\(2s^3\int_0^\infty\chi(u)u^2\,du=2b_\chi s^3/3\). Consequently
\[
 0\le b_\chi s^3(D_s^R(v)-2/3)
    =\int\varphi_{v,s}\,d\nu_R\le\Delta(r)
 \quad (v\in Z).
\]
There is no net of centers or factor from the cover in this inequality.

The monotonicity used here holds over that exact-model range. With
\(q=t-v\) in the chosen chart, let \(X\) be its Euler radial vector
and \(\theta=\iota_X\bar\omega/3\). The form has dilation degree three
and \(\theta=\beta+d(q f)/3\). First use the axis cutoff in the
Stokes expression with \(\beta\). Pairing \(d\varphi_{v,s}\) against
the exact difference has zero limit by the same cutoff, since
\(|qf|\le2sN^2\) and \(|d\varphi_{v,s}|\le\|\chi'\|_\infty/s\).
Thus for \(\sigma(s)=R(\varphi_{v,s}\bar\omega)\),
\(\sigma(s)=-R(d\varphi_{v,s}\wedge\theta)\). The inequality
\(|\theta|\le |X|\lambda/3\) and the negative cutoff derivative give
\(\sigma(s)\le s\sigma'(s)/3\). Differentiation at a fixed positive
scale uses finite energy. Hence \(D_0^R(v)\le D_s^R(v)\).
[Taubes, Proposition 2.1][energy] · [Master exact-scale normalization][density].

The imported master gap gives
\(D_0^R(v)=2/3+2(q_++q_-)+\sum_i\delta_i\) with each non-equatorial,
nonaxial cone energy \(\delta_i>1/50\). The signed identity
\(p-q_+-q_-=1\) is the degree above. The homogeneous tangent test has
the same \(b_\chi\) normalization, with the rescaled axis removed
using the uniform local area bound and vanishing comass there. If
\(\Delta(r)<b_\chi s^3/50\), every point has \(p=1\) with all extra
tangent terms zero. The absence of the cone terms and local
minimality of the constant \(p\) are the hypotheses of the regular
point analysis. Proposition 7.1 supplies the full analytic
equatorial one-sheet germs. Their uniqueness and compactness of the
circle give a uniformly narrow embedded annular collar downstairs,
by deck equivariance. This is the collar of the fixed \(R\), with
its interior topology still undetermined. [Taubes, Propositions 3.2,
4.1 and 7.1][tangents] · [Regular point hypotheses][regularity] ·
[Master gap and descent][density].

At E30's radius and taper \(w_r\) one has
\(\Delta(r/2)\le E_r(R)=\int w_r\,d\nu_R\le\Delta(r)\). The left
sharp quantity is interpreted by the measure even if that radius is
critical. At \(s=r/4\) satisfying the injectivity requirement, a
strict sharp upper bound implies the tapered test. For a fixed
radius the sharp test permits \(2s<r\) instead of the taper's
support condition \(2s\le r/2\). An upper bound for the tapered
pairing does not bound the sharp pairing above.

With E30's \(\psi_r=(1-w_r)\bar\omega\) and
\(I_r=\ell\int_0^r w_r(N)N\,dN\), the upper bound is still
\[
 E_r(R)\le P-q_T+q_Q+\epsilon_T+\epsilon_Q-I_r .
\]
Each error is separately certified for its own limit pairing and
includes integration error when needed. At finite indices the
measured differences are signed. The normalized curvature
convergence on the actual determinant-\(5h\) subsequence tests
smooth forms supported off \(Z\). A finite sharp slice, a limit
error for it and any transport to changed data need separate
control. In particular, determinant, class and period alone do
not identify the remainder for changed \(J\), marks or subsequence.
[E30][e30] · [Taubes, existence, §7(a) and §7(f)][weak].

## Local controls

On the equatorial sheet \(x=N>0,\ y=z=0\), the orientation is
\(dt\wedge dN\), the top shell has orientation \(-dt\), and
\(\int\beta=\ell r^2/2\). The action \(\Delta(r)\) vanishes.
Every admissible \(D_s\) is \(2/3\). Integration upstairs over
length \(2\ell\) doubles both shell integrals. [Taubes, Example 1.3][examples].

For the extreme cone add \(t=t_0,\ \rho^2=2z^2,\ z>0\) and its
deck mate upstairs. On the positive nappe \(h_{\rm loc}=2N^3/(3\sqrt3)\).
The positive orientation is \(d\phi\wedge dN\), the shell is
\(-d\phi\) and \(\beta=-h_{\rm loc}d\phi\). The oriented integral
is \(2\pi h_{\rm loc}(r)=4\pi r^3/(3\sqrt3)\).
The deck mate reverses both \(\phi\) and
\(h_{\rm loc}\), preserving the action. They project to one cone.
The shell loop has zero \(dt\) period but contributes the whole
cone action to \(\Delta(r)\), and its apex adds \(4\pi/(3\sqrt3)\)
to every admissible \(D_s\). This union fails the sharp test.
[Taubes, Example 1.5][examples] · [Master control][density].

For the zero-degree cylinder take \(t=t_0,\ f=f_*>0\) with the
deck mate at \(t_0+\ell\). At \(\rho>0\), the \((t,f)\) and
\((\phi,h_{\rm loc})\) planes are the two invariant blocks of
the exact model, so the constant \(t,f\) cylinder is holomorphic.
It has \(N^2=3z^2+2f_*\) and \(h_{\rm loc}=2z(z^2+f_*)\).
Its orientation is \(d\phi\wedge dz\) because
\(\partial_z h_{\rm loc}=6z^2+2f_*>0\). For \(r>\sqrt{2f_*}\)
the levels are \(z=\pm z_*\) with
\(z_*=\sqrt{(r^2-2f_*)/3}\). The top boundary is \(-d\phi\)
and the bottom is \(+d\phi\). Both actions are positive, and
their sum on one downstairs cylinder is
\[
 2\pi\bigl(h_{\rm loc}(z_*)-h_{\rm loc}(-z_*)\bigr)
 =8\pi z_*(z_*^2+f_*).
\]
At E07's \(f_*=r^2/32\) this is \(11\pi\sqrt5\,r^3/16\).
Each loop has zero \(dt\) period, and the deck action exchanges
the two sign labels while preserving their actions. The full
union with the equatorial sheet fails the strict test at this \(r\),
since \(b_\chi\le8\) and \(s<r/2\) give a threshold \(<r^3/50\).
Using just the equatorial loop preserves the total period and
incorrectly reports zero sharp action for the union. The cylinder
misses \(N<r/4\), so the union has an equatorial collar there.
The controls describe local normalized currents and leave their
realization by the global chamber remainder open.
[Taubes, Example 1.6 and (1.10)–(1.11)][cylinder] · [LCP E07][e07].

## Producer comparison and finite input

After reconstructing the calculation, I read the frozen [E32 note][e32]
and [return][return]. Their signs, period, cutoff and coarea limits,
common-scale threshold, both E30 errors and all three control values
agree with the replay. This shares the underlying E26 allocation,
properness and finite energy, E30 pairing, and master gap and regularity
argument. It is a separate mathematical reconstruction within those
premises.

The remaining trace data are one radius validated as regular on the
whole actual normalization, one admissible scale with a certified
threshold, and the full signed slice pairing with \(\kappa_r\).
Reconstruction from any approximation must certify its identification
with this \(R\), removal of the same \(B\) when starting from \(T\),
orientations, normalized multiplicities, deck accounting and a
one-sided upper error including every unmeasured contribution and
integration error. A correct total period, an approximant's regular
radius and weak convergence on smooth tests do not supply that error.
The actual finite shell estimate and a collar on \(R\) remain open.

## Versions

SHA-256 prefixes before comparison were `5acda2b462a41362` (request),
`711c2540d6f5ba8f` (manifest), `9c6f57bf4a5c2c88` (E26),
`79655eaaf4a329df` (E30), `ab1b676594df53a7` (E19),
`65ba476525065e0b` (master density), `f4fd1059cdcca517`
(LCP E03) and `9d4d5189ffcefbce` (LCP E07). The six
scientific inputs match the manifest. The comparison used
`a4c2d4c2967d56854ad37ff9b6dbaed3c292f55baf7dfb3cd2b380a0600a341a`
for E32 and `161f0aa3c89f3e57b8a860b1b30b48e3ed1468e376e2c61ec23d8017c001e302`
for its return.

[request]: ../research-progress/handoffs/REQUEST_DEC_SHELL_ACTION_20261129.md
[manifest]: ../research-progress/handoffs/INPUTS_DEC_SHELL_20261129.json
[e19]: ../notes/E19_AXIAL_SELECTION.md
[e26]: ../notes/E26_POINTED_REMAINDER_EXCESS.md
[e30]: ../notes/E30_PAIRED_EXTERIOR_CERTIFICATE.md
[density]: ../notes/TWISTED_CIRCLE_DENSITY_20261127.md
[e03]: ../../investigations-2/08_last_circle_proof/notes/E03_PROJECTED_EXCESS_20261129.md
[e07]: ../../investigations-2/08_last_circle_proof/reviews/E07_EXTERIOR_REPLAY_20261129.md
[e32]: ../notes/E32_COMPLETE_SHELL_ACTION.md
[return]: ../research-progress/handoffs/RETURN_DEC_E32_20261129.md
[model]: https://arxiv.org/pdf/math/9901142#page=2
[energy]: https://arxiv.org/pdf/math/9901142#page=16
[tangents]: https://arxiv.org/pdf/math/9901142#page=31
[regularity]: https://arxiv.org/pdf/math/9901142#page=41
[examples]: https://arxiv.org/pdf/math/9901142#page=3
[cylinder]: https://arxiv.org/pdf/math/9901142#page=6
[weak]: https://arxiv.org/pdf/math/9907199#page=36
