# QAF-E31 · Filling from transverse area and a graph height

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex
assistance. E31 is a fixed analytical packet dispatched with
`gpt-6.2-sol`/ultra. Exact backend telemetry is unavailable.
Request base `4e1ddafcd42a`, checkout `d3a456c74437`, request blob
`8d40fcc5b0df`, ball collar blob `4a3643f7b428` and aperture blob
`746b038ab394`. [Frozen request](REQUEST_E31_TRANSVERSE_GRAPH_20261201.md) ·
[Ball collar](../../manuscript/ball_filling.tex) ·
[Native aperture](../../manuscript/aperture.tex)

A smooth positive exact exterior has a ball filling at the original cut
if its actual closed trace is standard off the product box, is positive on
every transverse disk, and its normalized height satisfies the strict
inequality below. The slice areas are fixed automatically by the side and
entry data. The criterion allows nonidentity exit. The native exterior
existence test remains open.

## Coordinates and actual area

Use positive Cartesian coordinates at the extra point, with
\(z_1=x^1+i x^2\), \(z_2=x^3+i x^4\),
\(\sigma=dx^1\wedge dx^2+dx^3\wedge dx^4\) and
\(\lambda=\frac12\iota_E\sigma\). Use \(b\) for the tangential curvature
of the smooth exterior primitive \(A_e\) on the physical \(S_s\), or its
pullback under the stated coordinate identifications. On \(z_1\ne0\) put
\[
 z_1=\sqrt{2I-|W|^2}\,e^{it},\qquad z_2=e^{it}W,\qquad
 I=\frac{r^2}{2},\quad W=X+iY,\quad Q(W)=\frac{|W|^2}{2}.
\]
On a branch of \(t\) of length less than \(2\pi\) this is a smooth
coordinate chart for \(I>Q(W)\). Taking
\(\frac12\operatorname{Im}(\bar z_1dz_1+\bar z_2dz_2)\) gives
\[
 \lambda=I\,dt+\eta,\qquad \eta=\tfrac12(X\,dY-Y\,dX),\qquad
 \sigma=dI\wedge dt+\omega,\qquad \omega=dX\wedge dY.
\]
In particular \(d^4x=\sigma^2/2=dI\wedge dt\wedge\omega\).
Thus \(dt\wedge\omega\) is positive in the outward orientation of
\(S_s=\{I=I_0=s^2/2\}\). The standard cut trace in these coordinates is
\(\omega\).

Take a closed box \(J\times\overline B_L\) on the cut, where
\(J=[t_-,t_+]\), \(t_+-t_-<2\pi\), and \(0<L<s\). Assume \(b\)
is standard outside the box and on neighborhoods of its side and both
end faces. Assume \(\omega_t=b|_{\{t\}\times B_L}=\rho_t\omega\) with
\(\rho_t>0\) at every point. The native disk centered at \(e_1\) of
angular radius \(1/16\) fits strictly inside \([-1/8,1/8]\times
\overline B_{s/8}\). Indeed if the angle to \(e_1\) is \(\theta\le1/16\),
then \(n_1\ge\cos\theta\), so \(\cos t=n_1/|n_1+i n_2|\ge\cos\theta\)
on the branch about \(t=0\), and \(|W|\le s\sin\theta<s/8\).

Decompose \(b=\omega_t+dt\wedge\beta_t\) into disk forms. Closedness
gives \(\partial_t\omega_t=d_W\beta_t\). Since \(\beta_t=0\) near the
side, Stokes gives
\[
 \frac{d}{dt}\int_{B_L}\omega_t=0,\qquad
 \int_{B_L}\omega_t=\pi L^2
\]
using the entry face. Positivity and the boundary hypotheses hold on the
closed box by smoothness and the side agreement. The area identity uses
the full angular trace with its physical scaling.

## Relative normalization and the mixed terms

Here is a linear choice of compactly supported disk primitive for
\(\omega_t-\omega\). Carry this difference to \(\mathbb R^2\) by a
fixed orientation-preserving smooth diffeomorphism of the open disk, for
example \(W\mapsto W/(L^2-|W|^2)\). Write it there as
\(m_t(x,y)\,dx\wedge dy\). The supports lie in one fixed compact
rectangle, all \(m_t\) vanish near both time faces, and
\(\int_{\mathbb R^2}m_t\,dx\,dy=0\). Fix a compactly supported bump
\(\chi_0(x)\) of integral one and put
\[
 G_t(y)=\int_{-\infty}^{\infty} m_t(v,y)\,dv,\qquad
 K_t(y)=\int_{-\infty}^{y}G_t(w)\,dw,\qquad
 C(x)=\int_{-\infty}^{x}\chi_0(v)\,dv.
\]
The primitive in these auxiliary coordinates is
\[
 \left(\int_{-\infty}^{x}m_t(v,y)\,dv-C(x)G_t(y)\right)dy
       -\chi_0(x)K_t(y)\,dx .
\]
Its derivative is \(m_t\,dx\wedge dy\). The two terms in parentheses
cancel for large positive \(x\), and \(K_t\) vanishes past the
support of \(G_t\) because its total integral is zero. This gives a
single compact support for all parameters. Pull back to obtain a
smooth \(a_t\) with \(d_Wa_t=\omega_t-\omega\), zero on a neighborhood
of the side and near both time faces.

For \(0\le u\le1\) put \(\omega_{u,t}=(1-u)\omega+u\omega_t\) and
solve \(\iota_{V_{u,t}}\omega_{u,t}=-a_t\). This is a smooth compactly
supported disk field with smooth dependence on \(u,t\). Its flow in \(u\),
denoted \(f_{u,t}\), starts at the identity and fixes a common
neighborhood of the side and the time faces. Differentiating the
pullback gives
\(\partial_u(f_{u,t}^*\omega_{u,t})
=f_{u,t}^*(d_Wa_t+d_W\iota_{V_{u,t}}\omega_{u,t})=0\).
Write \(f_t=f_{1,t}\), so that
\(f_t^*\omega_t=\omega\). The maps \(g_u(t,W)=(t,f_{u,t}(W))\) extend by
the identity to a smooth angular isotopy of the whole cut. The maps
keep \(t\), preserve the orientation and are supported in the interior
of the box.

With \(g=g_1\), define \(U_t=(\partial_t f_t)\circ f_t^{-1}\). Evaluation
on \(\partial_t\) and a disk tangent vector gives the mixed coefficient
including the motion of the disk map,
\[
 g^*b=\omega+dt\wedge\beta'_t,\qquad
 \beta'_t=f_t^*(\beta_t+\iota_{U_t}\omega_t).
\]
It follows from closedness that \(d_W\beta'_t=0\). For instance,
\(P_t(W)=\int_0^1\beta'_t(vW)[W]\,dv\) satisfies
\(d_WP_t=\beta'_t\). Its value on the connected side annulus is a
smooth function \(c(t)\). Set \(H=c(t)-P_t\). This is the unique
smooth height satisfying \(d_WH=-\beta'_t\) and \(H=0\) near the side.
It vanishes near both time faces since \(\beta'_t=0\) there. Consequently
\[
 g^*b=\omega-dt\wedge d_WH
     =d\big[(I_0+H)dt+\eta\big].
\]
The entire tangential two-form, including the mixed terms, is standard
near all faces and off the box. For this height representative the
displayed primitive there is exactly the standard one on the cut.

## Physical characteristic maps

The characteristic of \(b\) with \(dt=1\) is \(\partial_t+Z_t\), where
\(\iota_{Z_t}\omega_t=-\beta_t\). The characteristic of \(g^*b\) with
\(dt=1\) is \(\partial_t+X_H\) with
\(\iota_{X_H}\omega=d_WH\). Thus in \((X,Y)\) the disk velocity is
\((H_Y,-H_X)\). Let \(\Phi_t\) solve this disk equation from entry
time \(t_-\). Both fields vanish on the side and near the time faces.
Their solutions exist through the whole interval, with smooth inverses,
and the maps fix a common side neighborhood. Since \(g\) carries the
normalized characteristic to the actual one and \(f_{t_-}=\mathrm{id}\),
the actual transport from entry to slice \(t\) is \(f_t\circ\Phi_t\).
From slice \(v\) to slice \(t\) the transport is
\[
 f_t\circ\Phi_t\circ\Phi_v^{-1}\circ f_v^{-1}.
\]
In particular the exit map is \(\Phi_{t_+}\), because
\(f_{t_+}=\mathrm{id}\). Each actual map pulls back the target
transverse area to the source transverse area. This also follows
directly from \(\partial_t\omega_t+d_W\iota_{Z_t}\omega_t=0\).
In the entry face germ the entry map is the identity. In the exit
face germ it is constant in \(t\) and equals the full exit map, which
can have nontrivial displacement despite the standard local form there.

## Cartesian ball and the original marking

The canonical graph for this normalization is
\(I=I_0+H(t,W)\). Its trace of \(\lambda\) is \((I_0+H)dt+\eta\),
so it realizes the measured \(g^*b\) with the sign above. For this
graph to lie in the chosen Cartesian chart component with \(z_1\ne0\)
one requires the one-sided bound
\[
                 I_0+H(t,W)>Q(W)=|W|^2/2
                 \quad\text{on } J\times\overline B_L .
\]
Because \(H=0\) near the side and \(L<s\), this condition is strict
with a positive minimum gap on the whole closed box. There is no upper
height requirement when the target is an auxiliary copy of Cartesian
\(\mathbb R^4\) carrying the standard \(\lambda\).

Set \(I_u(t,W)=I_0+uH(t,W)\). Choose \(\delta>0\) smaller than half
the minimum of the gaps \(I_0-Q(W)\) and \(I_0+H(t,W)-Q(W)\) on the box.
Fix a smooth bump \(\chi\) supported in \((-1,1)\) and equal to one on
\([-1/2,1/2]\). The field on the model \(\mathbb R^4\) in isotopy time
\(u\) is
\[
 Y_u=H(t,W)\,\chi\!\left(\frac{I-I_u(t,W)}{\delta}\right)\partial_I.
\]
It is compactly supported away from the singular coordinate locus,
and it extends by zero smoothly across all box faces. Its flow
\(\Psi_u\) exists for \(0\le u\le1\), is the identity near the
Cartesian center and preserves orientation. On each affected fiber
it keeps \((t,W)\) fixed and is increasing in \(I\) by uniqueness and
invertibility of the scalar ODE flow. The path \(I=I_u(t,W)\) solves
the flow equation with initial value \(I_0\). Thus
\(\Psi_1(\overline B_s)\) is the explicit smooth model ball given
inside the product by \(Q(W)<I\le I_0+H(t,W)\), with the original
round ball on the unaffected fibers and the locus \(z_1=0\) retained.
The map \(\Psi_1\) is a marked boundary diffeomorphism, the original
identification wherever the field vanishes, and \(\sigma^2=2d^4x>0\)
on the entire model ball. In the physical chart, \(\Psi_1^*\lambda\)
is therefore a smooth preliminary cap defined on a neighborhood of
\(\overline B_s\), with positive square, standard center and trace
curvature \(g^*b\).

Identify \(S_s\) with its unit angular sphere. Extend \(g_u\) using a
smooth radial cutoff \(\tau(r)\) supported in the coordinate collar and
equal to one near \(s\), by \(\Gamma(rn)=r g_{\tau(r)}(n)\), and use the
identity off this collar. It preserves radius, has inverse given using
the corresponding angular inverses, and fixes the center and the other
prescribed regions away from the ball. In the original marking
\(A_c=(\Gamma^{-1})^*\Psi_1^*\lambda\) is a smooth positive cap
primitive whose trace curvature is exactly \(b\). Its center remains
standard. The ball collar lemma applies to \(A_c\) and \(A_e\). Their
convex curvature path is positive on a thin collar because their
common tangential two-form makes positivity at the cut a half-space
condition on the normal component. The collar Moser field fixes the
cut pointwise and gives full equality of the curvatures on a thinner
collar. The remaining closed difference of the one-forms is exact
there since the collar retracts onto \(S^3\). The lemma's cutoff gauge
then gives literal equality with the original \(A_e\) on an open
neighborhood of the entire cut and throughout the retained exterior,
including its held end, caps and exterior part of the thick sector.
[Collar lemma and gauge](../../manuscript/ball_filling.tex)

## Helicity and a nonidentity full traversal

Helicity is computed with the outward orientation and the convention
\(\mathcal H(b)=\int_{S_s}a\wedge b\), \(da=b\). Since \(H^1(S_s)=0\)
it is independent of the primitive, and the orientation-preserving
\(g\) preserves it. The model trace primitive just constructed is
global by its standard agreement near all faces. Its contribution
relative to the round trace on the box is
\[
 \big[(I_0+H)dt+\eta\big]\wedge g^*b-(I_0dt+\eta)\wedge\omega
 =dt\wedge\big(2H\omega-d_W(H\eta)\big).
\]
The derivative term integrates to zero at the side. This gives
\[
 \mathcal H(b)=\pi^2s^4+2\int_J\!\int_{B_L} H(t,W)\,dX\,dY\,dt.
\]
The round term follows from \(\int_{B_s}\sigma^2=\pi^2s^4\). Under
the graph bound the same formula follows by integrating the signed
change of fiber length with \(\sigma^2=2dI\wedge dt\wedge\omega\).
The tangential calculation also holds without the graph bound.
[Flux convention](../../manuscript/signed_flux.tex)

For an explicit control, take \(\chi_1\in C_c^\infty((t_-,t_+))\) with
integral one, \(\chi_1\ge0\), and a nonzero
\(p\in C_c^\infty((0,L^2/2))\). Set
\(H(t,W)=\varepsilon\chi_1(t)p'(Q(W))\). Since disk area is
\(dQ\wedge d\vartheta\) off the origin, the integral of \(H\) on
every disk is zero. The trace \(\omega-dt\wedge d_WH\) already has
the standard transverse density, so the stated relative Moser
choice is the identity. Its transport fixes neighborhoods of the
disk center and side, and off the origin the map from entry through
every time is
\[
 (Q,\vartheta)\longmapsto
 \left(Q,\vartheta-\varepsilon p''(Q)\int_{t_-}^{t}\chi_1(v)\,dv\right).
\]
At exit the angle is \(\vartheta-\varepsilon p''(Q)\). Choose
\(\varepsilon>0\) so that
\(\varepsilon\|\chi_1\|_\infty\|p'\|_\infty<(s^2-L^2)/2\) and
\(\varepsilon\|p''\|_\infty<2\pi\). Then the height passes, the
helicity is exactly Hopf, and the exit map is nonidentity because
\(p''\) is nonzero at some radius. The explicit model cap primitive
extends over all of \(\mathbb R^4\) by the same compactly supported
flow, giving an actual positive control with the displayed trace.

## Disposition for the native exterior

The chosen box fits the native marking, and the prescribed angular
complement gives its standard side and face germs. A native certificate
still needs **one actual exterior** on that marking with positive
\(\omega_t\) everywhere in the box and a relative area normalizer
whose resulting full mixed coefficient gives a height satisfying the
strict bound everywhere. The total flux identity measures the integral
of that height if the transverse hypothesis holds. As a local check,
multiply the zero-mean example by arbitrarily large factors. The cut
still has positive transverse area and Hopf helicity, and the same
normalizer gives a negative height spike below the allowed lower bound.
On a two-sided Cartesian collar, \(\lambda+Hdt\), extended by the
standard primitive off the box, still has square \(2d^4x>0\), since
\(H\) is extended independently of \(I\) there. This checks that the
height inequality is additional to these measurements for the stated
normalization. Changing the relative area normalizer can change the
pointwise height, and choosing one that passes requires evidence.
The construction supplies a sufficient criterion for replacing the
original inside when those inputs are verified.
