# Independent replay of the radial-band obstruction

1 December 2026, New York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded calculation E60, non-author. The packet requests Sol 6.2/ultra. Actual serving model and effort are unavailable. Base `7c644bae2097`, [R29 request](../research-progress/handoffs/DLP_R29_RADIAL_BAND_20261201.md) (`27252a542837`), [E55 frozen input](../research-progress/handoffs/DLP_R28_ANNULAR_TWIST_20261201.md) (`7f694ea04f68`), [R26 geometry](../notes/DLP_B17_FOLDED_DISK_20261201.md) (`2f598ced7a5a4`), and [R26 action and clock](../notes/DLP_B17_SECOND_FACE_ACTION_20261201.md) (`451bf2fc03dc`). The identifiers in parentheses are SHA-256 prefixes. The calculation uses the stipulated local embedded band with the original exterior orientation, form and primitive class.

The band carries an invariant probability of strictly negative physical mean for every real boundary primitive. The measured band also contains a strictly negative simple one-turn orbit for every allowed smooth radial height. On each transition of the E55 bump there are at least two radii whose circles wind with the opposite sign and the same magnitude as the marked positive circle.

## Trace, area and elapsed time

In the undriven part of the oriented Riemannian R26 face, use the same
period \(\ell\), rotation \(\omega=-2\mu/\delta^2\), and deck
\(R_{\omega\ell}=-1\). The rotating coordinate \(y=R_{-\omega s}u\)
descends to the product in \(s\bmod\ell\). Write \(y=d+\sqrt{2I}e_\theta\)
with \(e_\theta=(\cos\theta,\sin\theta)\), and take \(0<I_-<I_+\).
The height before transport is
\[
 F_k(s,u)=p_*+\omega |u|^2/2+k(s,I),\qquad
 k(s+\ell,I)=k(s,I),\qquad k(s,I_\pm)=0.
\]
Use the R26 map \(L=F_k+g-\det(q',u)\), \(v=u+q\) and \(t=s+B(L)\).
The shear contributes \(B'(L)dL\wedge dL=0\) to the trace. The translation
contributes \(ds\wedge d_u\det(q',u)\), canceling the corresponding term
from \(ds\wedge dL\). Rotation contributes \(-ds\wedge d_y(\omega|y|^2/2)\)
to \(du_1\wedge du_2\), canceling the old quadratic height. Therefore the
actual pulled-back two-form and its increasing material characteristic are
\[
 \sigma=dI\wedge d\theta+k_I\,ds\wedge dI,\qquad
 X=\partial_s+k_I\partial_\theta.                                  \tag{1}
\]
On every physical image of a material section the two-form is \(dI\wedge
d\theta\) and its area is \(2\pi(I_+-I_-)\). This area is preserved by the
return and by the fixed folding map, including slices where physical \(t\)
varies across the section. The induced metric area is a separate quantity.

In the original \((s,u)\) variables set \(M=L_s-\nabla_uL\cdot q'\). The
physical defining function is \(\Psi=p-L(t-B(p),v-q(t-B(p)))\), increasing
outward. Its conormal is \((1+B'M)dp-Mdt-L_{u_1}dv_1-L_{u_2}dv_2\).
The ambient coordinate map has Jacobian one and the R26 physical density is
\(Q^{-1}|dt\,dp\,dv_1\,dv_2|\), where \(Q=\rho_{\rm ax}^2+4z_{\rm ax}^2\)
on the embedding. Contract with the outward unit normal to obtain
\[
 \nu_{\partial}=-D\,ds\wedge dI\wedge d\theta,\qquad
 D=\frac{|d\Psi|_{g_{\rm phys}}}{Q}>0,\qquad K=-X/D                   \tag{2}
\]
in material coordinates. The minus sign follows by contracting the pulled-back
ambient orientation with the increasing-height vector. Thus physical time
on a descending material leg is \(D|ds|\), including passages through turning
points of the projected \(t\). [R26 metric and orientation](../notes/DLP_B17_SECOND_FACE_ACTION_20261201.md#transported-trace-and-physical-clock)

## Primitive, edge terms and invariant probabilities

The physical chart primitive of longitude period \(P=\ell a\) is
\((a-L)dt+\lambda(v)\) with \(\lambda(z)=\det(z,dz)/2\). Its pullback uses
\(\lambda(u)=\lambda(y)+(\omega/2)|y|^2ds\) and
\(\lambda(y)=I\,d\theta+d(\det(d,y)/2)\). Consequently a boundary primitive
\(\beta\) has the expression
\[
 \beta=\big(a-p_*-k-g+\tfrac12\det(q,q')\big)\,ds
          +I\,d\theta+df.                                           \tag{3}
\]
Here \(f\) includes the off-center term \(\det(d,y)/2\), the translation
term \(\det(q,u)/2\), and a shear primitive of \((a-L)B'(L)dL\). Each term
is single-valued under the deck. The primitive class on the chart is fixed
by \(P\), and differences of full-boundary primitives are exact on the
marked three-sphere. In a direct evaluation the off-center angular term
is \(k_I\,d\cdot(y-d)/2\) in \(\beta(X)\). It is a derivative along \(X\),
so it contributes only its endpoints on a leg and vanishes in a closed
circulation. In particular it produces no additional radial edge term.
[R26 primitive class and transport](../notes/DLP_B17_SECOND_FACE_ACTION_20261201.md#signed-rates-and-both-traversals)

Put \(N_{\rm old}(s)=p_*-a+g(s)-\det(q,q')/2\), and let
\(C=\int_0^\ell N_{\rm old}\,ds\).
The two frozen semicircles each give \(\pi\delta^2/2\) to the outward
action and the two height halves each give \(\ell p_*/16\). Thus
\(C=\ell(9p_*/8-a)+\pi\delta^2<0\). A descending leg \(s_+\to s_-\) at fixed
\(I\) has elapsed time \(\int_{s_-}^{s_+}D(s,I,\theta(s))\,ds\) and action
\[
 \int_{s_-}^{s_+}\big(N_{\rm old}+k-I k_I\big)\,ds
     +f(s_-,I,\theta(s_-))-f(s_+,I,\theta(s_+)).                      \tag{4}
\]
Write \(U(I)=\int_0^\ell k(s,I)\,ds\) and
\(A(I)=C+U(I)-I U'(I)\). The increasing material return advances
\(\theta\) by \(U'(I)\). A physical one-turn circle has action \(A(I)\), and a
circle closing after \(b\) material turns has action \(bA(I)\). The elapsed
period is obtained by adding the positive times in (4).

The smooth positive density \(I^{-2}|ds\,dI\,d\theta|\) is invariant under
\(X\). The angular derivative of \(k_I\) vanishes, and \(X\) is tangent at
both edges. Thus \(dm=D I^{-2}|ds\,dI\,d\theta|/Z\), with
\(Z=\int D I^{-2}|ds\,dI\,d\theta|>0\), is a physical invariant
probability. The integral of \(Xf\) vanishes by periodicity and tangency.
Its physical mean is exactly
\[
 \int\beta(K)\,dm
   =\frac{2\pi}{Z}\left[C(1/I_--1/I_+)-[U(I)/I]_{I_-}^{I_+}\right]
   =\frac{2\pi C}{Z}(1/I_--1/I_+)<0.                                 \tag{5}
\]
The two edge values vanish separately. The physical measure exists even
when the rest of the boundary changes compatibly. Extension by zero gives
a probability on the full boundary supported on this invariant band.

## Interior tori and closed orbits

Equation (5) implies \(A(I)<0\) on a nonempty open interior interval.
On each torus the invariant density \(D|ds\,d\theta|\) gives a mean with the
sign of \(A(I)\). More generally, if \(m_I\) is any physical invariant
probability on that torus, the probability proportional to \(D^{-1}dm_I\)
is \(X\)-invariant. Its \(s\)-marginal is uniform because \(Xs=1\) on
the longitudinal circle, and the integral of \(Xf\) is zero. Therefore
\(\int\beta(K)\,dm_I=(A(I)/\ell)\int D^{-1}dm_I\), so the sign holds
for every probability on a negative torus even if its rotation is irrational.

The weighted identity alone gives a negative torus. To locate a closed orbit,
take any connected open component of \(A<0\) in the band interior. If \(U'\)
varies there, its continuous range contains a rational multiple of \(2\pi\),
which produces a closed orbit after finitely many turns. If \(U'\) is constant
there, then \(A\) is constant and negative there. Continuity forces the
component to fill the interior. The two zero boundary values of \(U\) then
force \(U'=0\), so each interior orbit closes after one turn.

For the physical R29 band the original constants give the sharper one-turn
conclusion directly. Let \(M_1=\max_{[I_-,I_+]}U'\ge0\). If \(M_1=0\),
the vanishing edge values force \(U'\equiv0\). If \(M_1>0\), let \(m\) be
the largest nonnegative multiple of \(2\pi\) strictly below \(M_1\).
Rolle's theorem gives an interior zero of \(U'\), and an interior point
with \(U'>m\) exists even if the maximum is at an edge. Thus \(U'(I)=m\)
for some interior \(I\). At it,
\[
 A(I)\le C+M_1(I-I_-)-mI
       \le C+2\pi(I_+-I_-).                                         \tag{6}
\]
Each full centered circle lies in the tracked disk \(|y|\le\delta/2\),
so \(I_+\le\delta^2/8\). The original resonance gives
\(\pi\delta^2/\ell\le p_*/2\), and \(p_*\le a/128\). Hence the last
bound in (6) is at most \(\ell(7p_*/4-a)<0\). The once-covered trajectory
is simple on the material product and on the physical embedded band.
[Original radius, thickness and period](../notes/DLP_B17_SECOND_FACE_ACTION_20261201.md#moving-wall-and-full-section-probability)

## Both transitions of the E55 bump

In the frozen input, \(h=\delta/64\), \(|d|=27h\), \(I_0=h^2/2\),
and \(w\le I_0/4\). All circles in the support have centered radius at most
\(\sqrt{5/4}\,h\). They lie strictly in the undriven annulus
\(24h\le|y|\le32h\). With \(x=(I-I_0)/w\) and \(F(x)=x\chi(x)\),
the height is \(-\nu w F(x)\) and \(k_I=-\nu F'(x)\).
On the plateau \(k_I=-\nu\), so the physical winding is \(+n\) and the
complete action is \(C+\ell\nu I_0=C+\pi n h^2>\ell p_*\).

On \([1/2,1]\), \(F\) goes from \(1/2\) to zero, so the average of
\(F'\) is \(-1\). Its values at the two ends are \(1\) and \(0\).
Continuity forces \(F'<-1\) somewhere inside. Each side of such a point
contains a crossing of \(F'=-1\). The derivative is even, so at least
two crossings occur on the negative transition as well. Each of these
radii has \(k_I=+\nu\), physical winding \(-n\), and a simple one-turn
circle at every angular launch. In both transitions \(|k|\le\nu w\) and
\(I\ge I_0-w\). Hence their common radius-dependent action satisfies
\[
 \oint\beta=C+\ell(k-I\nu)\le C-\ell\nu I_0/2<0.                     \tag{7}
\]
On the outer transition \(k\le0\) strengthens the sign. On the inner
transition the positive height is already included in (7). The strict
transition has \(\chi+x\chi'<1\), so it has no further \(k_I=-\nu\) circle.

The frozen evenness of \(n\) returns \(y\) after each material half-turn
on all these circles. In (4) the off-center endpoint is then zero on
each half separately. In the chart gauge the outward half from \(s=\ell\)
to \(s=\ell/2\) has action \(A(I)/2\) plus the translation and shear
endpoint at the midpoint, and the half to \(s=0\) has the opposite
endpoint correction. Exact boundary gauges add their own leg endpoints.
The gauge-independent signs in (7) and on the plateau use the full
physical period, whose value can vary with launch. [Frozen bump and launch](../research-progress/handoffs/DLP_R28_ANNULAR_TWIST_20261201.md)

The local band precludes a strictly positive primitive on any compatible
embedded boundary that contains it with the specified radial material
foliation, two fixed edge heights, prescribed folding map, and original
primitive period. The existence of enclosing balls and changes that alter
the foliation remain separate geometric questions.
