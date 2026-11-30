# DEC E35 · Independent replay of the finite shell error

29 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Fixed E replay requested as `gpt-6.2-sol`/ultra.
Actual serving model and effort are unavailable. Checkout
`85c17134fcae03c981d31955dcdd28e75a893079`. [Issued request][request]
· [Frozen scientific inputs][manifest] · [Sole DEC register][register].

**Verdict.** The E34 estimate is valid for one regular shell of the actual E26
remainder, with the stated chain equality and certified masses and quadrature.
Both coefficients are the exact shell suprema of their respective test forms.
The whole trace and a strict finite upper bound remain missing. This is a
non-author replay of [E34][e34]. As its shared premise, I use the exact shell
identity and fixed-scale criterion from [E32][e32], which I produced. E33 is
the distinct replay of that premise. The proof below reconstructs the new
chain estimate and controls independently of the E34 derivation.

## The two shell constants and deck accounting

Use the same oriented Riemannian capped four-manifold, self-dual form, marked
line, pole/residue, adapted axial-selected $J$, exact twisted tube and actual
determinant-$5h$ limit $T=B+R$ as E26. Here $R$ is weight one and meridian
$+1$. Fix $0<r<r_0$, regular on its normalization. Denote by $S_r$ the
downstairs physical model shell and by $\Gamma_r$ its complete trace with
the outer boundary orientation of the restriction to $0<N<r$.
[E26][e26] · [E32][e32].

Upstairs use the flat metric and set $\alpha=x\,dy-y\,dx$ and
$\gamma=\tfrac32 z^2dt-z\alpha$. Under the deck isometry both $z$ and
$\alpha$ change sign and $dt$ is invariant. The map preserves the ambient
orientation and $N$, so it preserves the induced shell orientation and the
outer-cut orientation of the lifted trace. A full inverse image of a
downstairs chain has two lifts over each point, including the case of a
connected double cover of one component. All masses and pairings in the
estimate are downstairs.

In the ambient punctured model $\gamma=\beta+(N^2/2)dt$ for the E32
primitive. Therefore $d\gamma=\bar\omega+N\,dN\wedge dt$. On $S_r$ the
last term pulls back to zero and the shell exterior derivative is the
pullback of $\bar\omega$. The Cartesian formula covers $x=y=0$. More
precisely, at a shell point write the self-dual ambient form as
$n^*\wedge a+b$ for the unit normal $n$ and tangential forms $a,b$. Self-duality
gives $b=\pm *_3 a$, so $|b|=|\bar\omega|/\sqrt2$. The comass of the
two-form $b$ in dimension three equals its norm. The model expression
therefore gives the pointwise shell comass $\sqrt{r^2+3z^2}$ and its maximum
$2r$. The normal poles attain the maximum on the tangential $x,y$ plane,
where $\bar\omega=-2z\,dx\wedge dy$. [Taubes, structure, (1.1)–(1.4)][model].

The covectors $dt$ and $\alpha$ are orthogonal and both annihilate the shell
normal. Consequently the squared shell norm is the ambient squared norm
\[
 |\gamma|^2=\tfrac94 z^4+z^2(x^2+y^2)=r^2z^2+\tfrac54 z^4.
\]
It is increasing in $z^2\in[0,r^2]$, with maximum $9r^4/4$ at the poles.
Thus $\|\gamma\|_{\infty,S_r}=3r^2/2$. Both suprema are unchanged in the
downstairs metric.

## Chain identity and sign of the finite bound

Suppose the reconstructed cycle $\Lambda$ and residual cycle $C$ are
rectifiable and of finite mass on $S_r$, and $H$ is a finite oriented piecewise
smooth two-chain on the same shell. Require the proved oriented current
identity $\Gamma_r-\Lambda=\partial H+C$ with multiplicities. In the
piecewise smooth setting Stokes holds on each piece with its coefficient,
which gives $(\partial H)(\gamma)=H(d_{S_r}\gamma)$. E32 supplies
$\Gamma_r(\gamma)=\Delta(r)\ge0$. Substituting yields
\[
 \Delta(r)-\Lambda(\gamma)=H(d_{S_r}\gamma)+C(\gamma),
 \qquad
 |\Delta(r)-\Lambda(\gamma)|\le 2r\,\mathbf M(H)
        +\tfrac32 r^2\,\mathbf M(C).
\]
The mass terms control geometric transport and residual length, respectively.
With certified $\mathbf M(H)\le A$, $\mathbf M(C)\le L$ and a separate
quadrature bound $|q-\Lambda(\gamma)|\le e$, this gives
$\Delta(r)\le q+e+2rA+\tfrac32 r^2L$. The error coefficients agree with E34.
An unresolved component needs to be accounted for by the proved identity
and measured masses. Testing the identity on the closed one-form $dt$
only yields $C(dt)=-\ell-\Lambda(dt)$ since $(\partial H)(dt)=0$.
It leaves the remaining action unmeasured.

## Fixed cutoff scale and shrinking-radius scope

Use E32's fixed cutoff $\chi$, equal to one through $1$, zero from $2$ onward,
smooth, nonincreasing and in $[0,1]$, with
$b_\chi=3\int_0^\infty\chi(u)u^2\,du$. Choose one fixed $s>0$ with
$2s<\min(r,\ell/2)$, using the downstairs period $\ell$. Then every center
has its cutoff supported inside the same sharp tube and in an injectively
projected model ball. E32 gives the collar of this $R$ when the finite upper
bound is strictly below $b_\chi s^3/50$. For interval data the left side is
bounded above and the threshold below, with strict admissibility established
for the physical scales. [E32][e32] · [Master exact-scale criterion][density].

For $s=\kappa r$ with fixed $0<\kappa<1/2$ and admissible length, the normalized
error against the cubic threshold is
$e/r^3+2A/r^2+(3/2)L/r$. Errors $o(r^3)$, $o(r^2)$ and $o(r)$ in $e,A,L$
respectively make this normalized error tend to zero. A finite strict margin
can also accommodate bounded normalized errors of sufficiently small size.
For any choice with $s/r$ tending to zero the allowance instead scales as
$s^3$, so it is the sum $e+2rA+(3/2)r^2L$ relative to $s^3$ that matters.
The one-shell proof requires a verified chain equality and error on that
shell. Shrinking requires new uniform data or explicit control at every
chosen radius.

## Equatorial and omitted-cone controls

The equatorial half-sheet on the positive $x$ ray has orientation
$dt\wedge dN$ and outer shell orientation $-dt$. Its shell has
$\gamma=0$ and period $-\ell$. Taking $\Lambda=\Gamma_r$, $H=C=0$ and
$q=e=0$ yields a strict certificate at every admissible scale of this local
control. [Taubes, structure, Example 1.3][models].

For the positive extreme cone at $t=t_0$, choose coordinates $N,\phi$ with
$z=N/\sqrt3$ and $\rho=N\sqrt{2/3}$. The induced form is
$d\phi\wedge d(z\rho^2)$, which gives the outer boundary orientation
$-d\phi$ because $z\rho^2$ is increasing. Its shell action is
$2\pi z\rho^2=4\pi r^3/(3\sqrt3)$, its length is $2\pi r\sqrt{2/3}$ and
its $dt$ period vanishes. The deck mate changes the signs of $z$ and
$d\phi$ together and represents the second lift of this same downstairs
contribution. If the cone is added to the local equatorial control but
only the equatorial loop is measured, $q=0$ and the period check still
passes. With $H=0$ the residual is the cone shell and the length term in the
certificate is at least $3\pi\sqrt{2/3}\,r^3$. This exceeds the threshold,
which is less than $r^3/50$ since $b_\chi\le8$ and $s<r/2$. More generally
any valid choice of $H,C$ on this omitted-cone input must cover the actual
action discrepancy by the mass estimate above. These computations concern
the model union. [Taubes, structure, Example 1.5][models] · [E32][e32].

## Full current, two finite errors and transport

At a common regular radius of $B$ and $R$, the full trace splits as
$\Gamma_{T,r}=\Gamma_{B,r}+\Gamma_r$. By the signed meridian-zero degree of
$B$ its shell period is zero. The same finite-energy cutoff applied to $B$
gives $\Gamma_{B,r}(\gamma)=B(\mathbf1_{N<r}\bar\omega)\ge0$. For this
actual carrier the contact density bound of E26 yields a stronger
obstruction. Take one of its contacts $v$. At any admissible $s$ the ball
cutoff is dominated by the sharp indicator and its pairing is at least
$b_\chi s^3D_0^B(v)>b_\chi s^3/50$. Thus the carrier contribution by itself
exceeds the threshold, including on the larger allowed sharp-shell scale.
Subtract the actual carrier for the intended certificate. Common regularity
is needed when using the full trace as a regular boundary. [E26][e26]
· [Master exact-scale criterion][density].

With the original smooth tapered test $\psi_r$ of E30, the paired finite
measurements $q_T,q_Q$ require a lower value for $T(\psi_r)$ and an upper
value for $B(\psi_r)$. The upper estimate of the remainder excess is
$P-q_T+q_Q+\epsilon_T+\epsilon_Q-I_r$. Both errors enter positively and
must include their own integration and finite-index approximation errors.
If direct finite approximations to two shell actions are used instead,
an upper bound on the difference needs an upper value for the full shell
action and a lower value for the carrier shell action. Each needs its own
certified control. Taubes's curvature-current convergence on smooth tests
compactly supported off the axis leaves the error on the sharp trace open.
[E30][e30] · [E31][e31] · [Taubes, existence, §7(a) (7.1)–(7.3)][weak].

To apply shell evidence from a different structure, form, marked direction
or selected current, one must prove the comparison to this actual
$\Gamma_r$, in this shell with its orientation, metric, period and test
form. Matching total degree or retaining a curve as holomorphic under
another structure leaves that trace comparison unproved. The chamber
construction supplies the fixed current used in the premise. A verified
whole trace or original paired exterior bound remains the next datum.
[E26][e26] · [E30][e30].

## Versions checked

- E32 note `a4c2d4c2967d56854ad37ff9b6dbaed3c292f55baf7dfb3cd2b380a0600a341a`
- E34 intake `db40cbc7798c9220c869bf728712e5ff655c7ffd9d3e260b97b34206440b505a`
- E34 final with common-regular-radius clarification `00a526a1a3d7e966b47dc6fd872f908ba6866f3bf5158b87bba75ee82c485a02`
- E34/E35 request `f1786203f76a95140fd5ca5b893ef23faab7d3d0c9b80e355fc92bb54a7aa5a8`

[request]: ../research-progress/handoffs/REQUEST_DEC_SHELL_ERROR_20261129.md
[manifest]: ../research-progress/handoffs/INPUTS_DEC_SHELL_20261129.json
[register]: ../research-progress/claude/REGISTER.md
[e26]: ../notes/E26_POINTED_REMAINDER_EXCESS.md
[e30]: ../notes/E30_PAIRED_EXTERIOR_CERTIFICATE.md
[e31]: DEC_E31_PAIRED_EXTERIOR_REPLAY.md
[e32]: ../notes/E32_COMPLETE_SHELL_ACTION.md
[e34]: ../notes/E34_SHELL_TRANSPORT_ERROR.md
[density]: ../notes/TWISTED_CIRCLE_DENSITY_20261127.md
[model]: https://arxiv.org/pdf/math/9901142#page=2
[models]: https://arxiv.org/pdf/math/9901142#page=3
[weak]: https://arxiv.org/pdf/math/9907199#page=36
