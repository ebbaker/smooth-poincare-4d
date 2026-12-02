# TAM-E29 · Energy and coefficient extension from isolated annuli

2 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Independent non-author paper reconstruction of a
bounded E packet. The actual serving model and effort were unavailable to
this reader. The checkout is `44c0369197dd90aa55b7dd208a9f2394049eaf0e`.
The [revision 1 request](../research-progress/handoffs/REQUEST_E27_E30_ISOLATED_SHELLS_20261202.md)
has SHA-256 prefix `8b06a1518ba49b88`. The shared inputs are the
[R09 freeze](../research-progress/REGISTER.md#r09--2-december-2026--isolated-good-shells-pre-execution-freeze-tam-b05),
the fixed ball and wall of [E13](E13_RELATIVE_ACTION_20261202.md)
(`d6a647c31b188e14`), and
[§11](../manuscript/removal_of_a_puncture.tex) (`69518a570e0e77dc`).

**Verdict.** The finite-energy and distributional extension argument
replays. One uniform critical primitive bound on annuli with radii tending
to zero gives an integrable positive Hermitian part and a square-integrable
anti-invariant part on the entire ball, including all gaps. The resulting
coefficient two-form is closed in distributions. The argument below uses
ordinary Stokes, elementary Hermitian algebra and the smooth local data.

## Fixed wall, positive decomposition and the good annuli

Let $K=\overline B_R$ be the fixed positively oriented E13 coordinate ball,
with smooth positive almost complex structure $J$, $J(0)=J_0$ Euclidean
Hermitian, and constant closed form
$\omega_*(u,v)=\langle J_0u,v\rangle$ taming $J$ on $K$. The given real
primitive $A$ is smooth on the punctured neighborhood, including the collar
of the wall, with $F=dA$ strictly taming $J$. Let
$U_i=\{r_i<|x|<2r_i\}$ with $r_i\to0$ and $2r_i<R$. If
$r_i\inf_h\|A-dh\|_{L^\infty(U_i)}\le M$, choose a smooth $h_i$ on each
$U_i$ with $P_i=A-dh_i$ and $\|P_i\|_\infty\le(M+1)/r_i$.

Use the smooth $J$-Hermitian metric
$g(u,v)=(\langle u,v\rangle+\langle Ju,Jv\rangle)/2$ and its fundamental
form $\Omega(u,v)=g(Ju,v)$, with the complex orientation and volume $dV$.
The metric equals the Euclidean metric at zero, and its norms and volume
are uniformly comparable to the Euclidean ones on $K$. Write $F=H+B$
for the invariant and anti-invariant parts under pullback by $J$.
Anti-invariance gives $B(v,Jv)=0$. In a Hermitian orthonormal coframe
diagonalizing $H$, one has
$\Omega=e^{12}+e^{34}$ and $H=\lambda_1e^{12}+\lambda_2e^{34}$ with both
$\lambda_j>0$. The anti-invariant real basis $e^{13}-e^{24}$ and
$e^{14}+e^{23}$ is self-dual in this orientation and wedges to zero with
every invariant two-form. Put $\tau=\lambda_1+\lambda_2$. Then

$$
 |H|\le\tau,\qquad
 F\wedge\Omega=\tau\,dV,\qquad
 F\wedge F=(2\lambda_1\lambda_2+|B|^2)\,dV.
$$

Choose a smooth nondecreasing radial profile $\chi:[0,\infty)\to[0,1]$,
equal to zero through $1$ and to one from $2$, with derivative compactly
supported in $(1,2)$. Put $\chi_i(x)=\chi(|x|/r_i)$ and choose smooth
$0\le\eta_i\le1$ supported in $U_i$, equal to one on
$S_i=\operatorname{supp}d\chi_i$, by rescaling a fixed radial cutoff. Both
derivative norms are bounded by $C/r_i$. Stokes with compact support in
$U_i$ gives

$$
 \int\eta_i\tau\,dV
 =\int dP_i\wedge\eta_i\Omega
 =\int P_i\wedge d(\eta_i\Omega).
$$

The last integral is unchanged under any smooth scalar gauge because
$d^2(\eta_i\Omega)=0$ and $d(\eta_i\Omega)$ has compact support.
The $d\eta_i\wedge\Omega$ term is $O(r_i^2)$ and the $\eta_i d\Omega$ term
is $O(r_i^3)$, using the primitive bound and the $O(r_i^4)$ shell volume.
In particular,

$$
 \int_{S_i}|H|\,dV\le\int_{S_i}\tau\,dV\le C r_i^2.
$$

## Stokes through the gaps

All forms in the next Stokes computation extend smoothly where $\chi_i=0$.
Orient $\partial K$ outward. The boundary term uses the given primitive and
curvature at the fixed wall.

$$
 \int_K\chi_i^2 F\wedge F
 =\int_{\partial K}A\wedge F
 -2\int_{S_i}\chi_i d\chi_i\wedge P_i\wedge F.
$$

The difference of the transition integrands with $A$ and $P_i$ is
$2\chi_i d\chi_i\wedge dh_i\wedge F=-d(h_i\,d(\chi_i^2)\wedge F)$.
This exact form has a compactly supported
primitive within the good annulus. The identity therefore holds for every
smooth scalar gauge there and involves the same wall integral for all $i$.

The $H$ contribution to the absolute value of the transition term is
bounded by $C r_i^{-2}\int_{S_i}|H|\,dV=O(1)$. For the $B$ contribution,
Young's inequality gives

$$
 C r_i^{-2}\int_{S_i}\chi_i |B|\,dV
 \le \tfrac12\int_{S_i}\chi_i^2 |B|^2\,dV
     + C' r_i^{-4}\mathrm{Vol}_g(S_i).
$$

The final term is uniformly bounded. By positivity of $F\wedge F$
and $F\wedge F\ge |B|^2dV$, the first term is absorbed into half the
weighted volume on the left. Thus
$\int_K\chi_i^2 F\wedge F\le C$ with a constant independent of $i$.
Since $\chi_i\to1$ pointwise off zero, Fatou's lemma yields
$F\wedge F\in L^1$ and $B\in L^2$ there. This exhaustion integrates every
gap as soon as it lies outside $B_{2r_i}$. It uses only $r_i\to0$ and the
uniform bound on the selected shells, for the frozen radii
$r_i=R2^{-2^{i+1}}$ as well as any other sequence satisfying those two
hypotheses.

## Global trace and distributional closedness

The $J$-invariant part of $\omega_*$ is uniformly positive on $K$ by the
taming of $J$ and compactness. In the frame diagonalizing $H$ this gives
$H\wedge\omega_*\ge c\tau\,dV$. Also
$\Omega(0)=\omega_*$, so
$|B\wedge\omega_*|=|B\wedge(\omega_*-\Omega)|\le C|x||B|\,dV$.
The latter density is integrable by the established $L^2$ estimate. Since
$d\omega_*=0$, Stokes gives

$$
 \int_K \chi_i F\wedge\omega_*
 =\int_{\partial K}A\wedge\omega_*
   -\int_{S_i}d\chi_i\wedge P_i\wedge\omega_*.
$$

The gauge replacement is justified by
$d\chi_i\wedge dh_i\wedge\omega_*=-d(h_i\,d\chi_i\wedge\omega_*)$.
The transition term is $O(r_i^2)$. The wall integral and the absolute
integral of $B\wedge\omega_*$ therefore bound
$c\int\chi_i\tau\,dV$ uniformly. Fatou's lemma gives $\tau\in L^1$ on the
punctured ball, hence $H\in L^1$ and $F\in L^1$.

Extend $F$ by its locally integrable coefficients, with arbitrary values at
the single point. The forms $\chi_i F$ converge to this extension in
$L^1$, and their derivatives are $d\chi_i\wedge F$. The annular trace
bound and Cauchy–Schwarz give

$$
 \|d\chi_i\wedge H\|_{L^1}\le C r_i,\qquad
 \|d\chi_i\wedge B\|_{L^1}
 \le C r_i^{-1}\mathrm{Vol}_g(S_i)^{1/2}\|B\|_{L^2(S_i)}
 \le C' r_i\|B\|_{L^2(K)}.
$$

Both vanish. Taking derivatives in distributions proves $dF=0$ across
the centre, so the coefficient extension needs no distribution supported
at zero.

## Evidence scope

This establishes the local analytic premise of E30 for the frozen data.
The wall action against E13 currents is E30's separate test. The proof runs
in local charts on both the spin of the Poincaré homology sphere and the
Higman-group homology sphere. Its bearing is the coefficient extension for a
given admissible germ. Producing a qualifying globally marked input on a
smooth type of unknown standardness remains an existence question.
