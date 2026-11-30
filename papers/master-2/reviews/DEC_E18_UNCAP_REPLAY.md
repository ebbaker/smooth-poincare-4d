# DEC E18 · Independent return to the original marked pole

29 November 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex assistance. Actual serving model and effort are
unavailable. Baseline 373588c. I derived the collar change, inversion,
and local intersection from the original cut before rereading E17.
The fixed inputs are the positive cap of 03, one original twisted zero
circle, and the boundary-direction carrier checked in E13/E14.
[E18 request](../research-progress/handoffs/REQUEST_DEC_UNCAP_20261129.md) ·
[03 manuscript](../../investigations-2/03_lines_and_broken_fibrations/manuscript/marked_caps_and_the_last_zero_circle.tex) ·
[E14 replay](DEC_E14_PENCIL_LIMIT_REPLAY.md) ·
[E17 working proof](../notes/E17_RETURN_TO_POLE.md)

The selected carrier returns to the prepared puncture with positive
form area on each regular sheet and one smoothly compactifiable pole
end. Distinct tangents at the same marked point of the projective line
give local intersection index zero at the pole. On an actual A1 pole
with its differentiated decay estimates, a compactly supported Moser
adjustment transfers positivity to the raw pole form while keeping the
pole disk germ and the neighborhood of the zero circle fixed. The
construction leaves the geometry of the ends at the zero circle open.

## The original cut and the stretched collar

Write $z_{\rm cut}$ for the physical standard coordinates of 03
before the cut, $R_c$ for the cut radius, and
$v=z_{\rm cut}/\sqrt{R_c^2-|z_{\rm cut}|^2}$ for the projective affine
coordinates. Let $r=|v|$ on this collar and write
$h_0(r)=R_c r/\sqrt{1+r^2}$. The original cut chart is
$z_{\rm cut}=h_0(r)v/r$. Use it unchanged on the inner overlap.
Farther out put $z=h(r)v/r$, with $h=h_0$ near the lower end of the
changing collar, $h=dr$ eventually for some $d>0$, and $h'>0$.
This is possible inside the standard complex germ of the cap:
choose a nondecreasing smooth cutoff $\eta$ that starts where
$dr\ge h_0(r)$, and use $h=(1-\eta)h_0+\eta dr$ in the changing
region. All summands in $h'$ are nonnegative and the convex
combination of $h_0'$ and $d$ is positive. The image remains in the
prepared constant-form collar, since it starts there and radius
increases.

Use the Hopf contact form $\alpha_H=\operatorname{Im}\sum\bar v_j\,dv_j/r^2$,
extended radially, with Reeb field $\mathcal R$ on the unit sphere.
For $\omega_0=\sum d\operatorname{Re}z_j\wedge d\operatorname{Im}z_j$,
the stretched pullback is
$$
 \frac12d(h^2\alpha_H)=hh'\,dr\wedge\alpha_H+\frac12h^2d\alpha_H.
$$
The standard structure satisfies $J_{\rm std}\partial_r=r^{-1}\mathcal R$
and preserves the contact planes. The first summand is positive on the
radial–Hopf complex plane and the second on the contact complex plane.
There are no cross terms. Thus strict positivity holds throughout
the changed region. Semipositivity there would follow from $h'\ge0$,
but $h'>0$ gives the required radial diffeomorphism and strict
positivity on every complex line. On the whole unchanged region the
identification pulls the prepared form back exactly to the original
capped form. The construction uses the original cap's standard
complex structure on the changed region, the same core and the same
original pole chart. It does not transport the adapted metric as a
requirement on the original pole. [Lerman, *Symplectic cuts*, §1.1](https://www.intlpress.com/site/pub/files/_fulltext/journals/mrl/1995/0002/0003/MRL-1995-0002-0003-a002.pdf)

## Pole disk and local intersection

A unitary rotation sends the marked point to $x=[1:0:0]$. The
degree-one cap intersection gives a single smooth transverse branch
written $[1:g(t):t]$, $g(0)=0$. Here $t$ is the complex projective
coordinate normal to the line. On the linear stretch its physical
coordinates are $z=d(1/t,g(t)/t)$. Let $q$ be the smooth compact
coordinates originally fixed at the pole. In these coordinates the
oriented normalization and marked radial inversion give
$q=\gamma Qz/|z|^2$, with $\gamma>0$ and $Q$ orthogonal, incorporating
the reflection from raw radial inversion and the unitary change.
The prescribed similarity for the nonzero chiral leading form is
used here. The inverted expression is
$$
 q(t)=cQ\,\frac{(\bar t,\bar t g(t))}{1+|g(t)|^2},
 \qquad c=\gamma/d>0 .
$$
It is smooth with derivative $cQ(\bar t,0)$ at zero. Projection to
the first plane before applying $Q$ gives a local inverse, so the
extension is an embedded disk germ with the orientation inherited
from the complex $t$ parameter. The total curve is planar on its
normalization by E14 and deleting the cap point adds this one
distinguished end. Positivity on its regular sheets has already
been checked away from the pole and zero circle.

For two germs through this same $x$, take a common projected
first coordinate $\xi$ before $Q$. The inverse parameter is
$t=\bar\xi/c+O(|\xi|^3)$. The second coordinate equals
$\xi g(t)=c^{-1}g'(0)|\xi|^2+O(|\xi|^3)$. Therefore distinct
projective tangents give a normal difference
$c^{-1}(g'_1(0)-g'_2(0))|\xi|^2+O(|\xi|^3)$.
It is nonzero on a small punctured disk. Its restriction to a
small circle has winding zero, since dividing by $|\xi|^2$ gives
a small perturbation of a nonzero constant. This computes the
isolated local intersection index as zero in every applicable
orientation convention. In particular the distinct tangents
at the cap point do not give a positive intersection at the
original pole. This agrees with E17.

## Transfer from the prepared to the raw pole

The unchanged returned image is raw-positive sufficiently far out,
where it is standard complex and the error has comass $O(|z|^{-2})$.
On the straightening band E17 correctly identifies the missing
same-image bound. Strict positivity of the prepared restriction
there is enough if the error on every unit oriented tangent pair
is smaller than that restriction. The raw pole admits a relative
adjustment even when this particular inequality has not been proved.

Write $R$ for the original straightening scale, $s=|z|$ on the
physical end, $\omega_{\rm raw}=\omega_0+db$ and
$\omega_{\rm prep}=\omega_0+d(\chi_R b)$ there, with $\chi_R=1$
inside $R$ and zero beyond $2R$. For the actual A1 pole, the
Cartesian derivatives of $db$ of order $j$ are $O(s^{-2-j})$.
The radial primitive $b$ from 03 satisfies
$b=O_\infty((1+\log s)/s)$ under these bounds: each angular
derivative of its contraction with the radial velocity satisfies
the same $O(s^{-1})$ bound before radial integration, and radial
derivatives of the resulting integral have the differentiated
bounds. Converting the angular one-form to Cartesian coefficients
then gives the extra $s^{-1}$. [01 pole manuscript, Proposition A1](../../investigations-2/01_chiral_transfer_and_pole_forms/manuscript/chiral_transfer_and_pole_forms.tex)

Take $L\gg R$ and let $\eta_L$ equal one for $s\le L$, zero for
$s\ge2L$, with derivatives of order $j$ bounded by $O(L^{-j})$.
The one-form $\mu_L=\eta_L(1-\chi_R)b$ extends by zero and has
compact support in the end chart away from $Z$.
Set $\omega_L=\omega_{\rm prep}+d\mu_L$. It equals the raw form
for $s\le L$ and the prepared form for $s\ge2L$. The linear path
$\omega_\tau=\omega_{\rm prep}+\tau d\mu_L$, $0\le\tau\le1$,
is symplectic on the support. Below $L$ this is exactly the
positive linear interpolation of 03, and on $[L,2L]$ it follows
from its $O((1+\log L)/L^2)$ error from the constant form.

Define $V_\tau$ by $\iota_{V_\tau}\omega_\tau=-\mu_L$ on the end
and by zero where $\mu_L$ vanishes near the core. Its compactly
supported smooth flow $\Phi_\tau$ satisfies
$\Phi_1^*\omega_L=\omega_{\rm prep}$ by differentiation and
Cartan's formula. Its speed is bounded uniformly in $L$ by the
bounded inverses on the relevant end and the primitive bounds.
Trajectories with endpoints in $[L,2L]$ thus stay in
$[L/2,3L]$ for large $L$. On this larger band
$V_\tau=O((1+\log L)/L)$ and its spatial derivative is
$O((1+\log L)/L^2)$ uniformly in $\tau$. The flow derivative on
these trajectories is consequently
$I+O((1+\log L)/L^2)$, by the differential equation for that
derivative. The original surface there is standard complex
before inversion, since $L$ can be chosen beyond the fixed linear
stretch threshold. For a Euclidean orthonormal positively
oriented tangent pair $e_1,e_2$ on it, the resulting raw evaluation
on the outer transition shell has the lower bound
$$
 \omega_{\rm raw}(D\Phi_1 e_1,D\Phi_1 e_2)
 \ \ge\ 1-C(1+\log L)L^{-2}>0 .
$$
Below $L$ the moved image is positive for $\omega_L=\omega_{\rm raw}$.
Beyond $2L$ the flow is the identity and far-end positivity holds
directly. Thus the ambiently moved image has positive raw
restriction on all its regular sheets off $Z$, while the flow
is the identity near the pole and near the zero set. This argument
does not require a new chamber solution or a change of the fixed
cap $J$. The quantitative flow estimate uses the differentiated
A1 bounds, beyond the bare undifferentiated decay assumed in the
general 03 cap construction.

## Area, receiving volume, and remaining boundary problem

In the physical end the returned branch is a graph over the first
complex coordinate with normal coordinate $d g'(0)+O(s^{-1})$
and derivative $O(s^{-2})$. In the prepared form the portion
of this end up to radius $S$ has area $\pi S^2+O(1)$.
The raw perturbation contributes at most $O(\log S)$ and the
compactly supported move contributes a bounded term. Ambient
form-volume, using $\omega^2/2$, is $\pi^2 S^4/2+O(1)$ for
the prepared end and $\pi^2 S^4/2+O(S^2)$ for the raw end.
These follow by integrating the flat density and its
$O(s^{-2})$ error in four dimensions. The growth confirms that
the capped area is not a finite-area bound on the restored pole
end. Volume far from $Z$ does not supply the required marked
embedding of a zero-containing full core.

The selected carrier has nonpositive algebraic meridian pairing
at $Z$. Its pole disk controls a different end. The existence of
the positive-meridian remainder and the smooth compactification
at $p$ leave that remainder's geometric boundary sheets, an
embedded disk spanning $Z$, and any relative circle removal
unresolved.
