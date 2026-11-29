# LCP-E27 · Independent replay of filling from the critical rim

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance.
[Frozen request][request], SHA-256 prefix `085c11b6ae57`, checkout
`7d7a0b949290` plus preceding rounds. The request specifies bounded GPT-6.2
Sol/ultra. Actual serving model and effort are unavailable. The relative
collar argument and the thin correction in the resulting exact collar are
proved below. The correction uses the cutoff data in the [B18 request][b18].

**Assessment.** A specified parametrized smooth ball with all original zeros
inside and with the exact critical tangential two-form on its boundary has a
positive closed replacement supported in any prescribed cap-free
neighborhood of that closed ball. The original form is assumed positive
symplectic at the rim and outside the ball, as holds for the near-symplectic
input. A controlled death is available for an auxiliary form made by inserting
the raw core. The path from the given form to that auxiliary form is closed
and exact relative to the exterior, with intermediate zero geometry
undetermined. The tested boundary has a zero-action characteristic.

## The cooriented symplectic collar

Use physical complex coordinates \((z,w)\), complex orientation, and
\(q=|z|^2+|w|^2\), \(\delta^2=2\epsilon\). Let \(j:\overline B_\delta\to X\)
be the stipulated orientation-preserving smooth embedding, \(B\) its image
and \(H=\partial B\). Fix \(\kappa>0\), \(\epsilon>0\) and
\(R_G/\sqrt\epsilon\ge100\), as in the frozen thin-correction regime. Write
\[
 \sigma=dA_z+dA_w,\qquad M=R_Gw-\bar z\bar w,\qquad
 \mu_G=(q-2|w|^2-\epsilon)\sigma-\operatorname{Im}(M\,dz\wedge dw).
\]
The original smooth closed form \(\Omega\) is positive symplectic on \(H\)
and its exterior. The exact boundary hypothesis is
\((j^*\Omega)|_{T S_\delta}=(\kappa\mu_G)|_{T S_\delta}\).
The raw model is Euclidean self-dual. In a neighborhood of the core
\(M=0\) exactly when \(w=0\), so it is positive symplectic at the rim.
[Taubes, §2, (2.2)–(2.5)][taubes] · [Gerig, v3, Example 1.7][gerig]

First extend the actual ball chart across \(S_\delta\) within the prescribed
neighborhood. In the given inner radial collar, push the outward radial
coordinate vector field forward by \(j\). Its components extend across
the boundary in smooth boundary charts, and local extensions can be joined
with a partition of unity preserving the field on a smaller inner collar.
The resulting transverse field has a two-sided flow starting at \(H\).
For negative time it agrees with the specified inner collar by flow
uniqueness. For sufficiently small uniform positive time it is an
embedded outward collar by transversality and compactness of \(H\).
Together with the given \(j\) this extends the entire ball parametrization.

On the extended chart put \(\omega_0=\kappa\mu_G\), \(\omega_1=j^*\Omega\)
and use \(r=| (z,w) |-\delta\) as signed outward coordinate near the rim.
Write their tensor values at \(r=0\) as
\(\omega_H+dr\wedge\beta_i\) for \(i=0,1\), where \(\omega_H\) is the common
tangential form. With \(v\) a positive outward-oriented volume form on the
rim, set \(\iota_K v=\omega_H\). The two positive ambient squares satisfy
\[
 \frac{\omega_i^2}{2}=\beta_i(K)\,dr\wedge v \quad\text{at }r=0 .
\]
Thus both \(\beta_i(K)>0\). At the rim this coefficient is affine along
\(\omega_t=(1-t)\omega_0+t\omega_1\), and hence stays strictly positive.
Compactness in the rim and in \(t\in[0,1]\) gives one common positive
two-sided collar. The role of coorientation is essential in this sign
check. A tangential restriction cannot by itself rule out rank two for
the original ambient tensor at \(H\). For example, in the raw product
collar the smooth pullback under \((r,p)\mapsto(r^3,p)\) preserves that
tangential form and is symplectic at \(r\ne0\), while it has rank two at
the rim. The given near-symplectic hypothesis with all zeros in the
interior supplies the ambient rank condition used here.

Write \(D=\omega_1-\omega_0=D_r+dr\wedge\gamma_r\), with \(D_r\) tangential
and \(D_0=0\). Closedness gives \(\partial_r D_r=d_H\gamma_r\). The
tangential one-form \(b(r)=\int_0^r\gamma_u\,du\), with zero \(dr\)
component, has \(db=D\) and vanishes as an ambient covector at \(r=0\).
Solve \(\iota_{Y_t}\omega_t=-b\). The vector field vanishes on the rim.
Multiply it by a smooth cutoff supported within the positive collar and
equal to one on a smaller collar. Extend it by zero over the rest of
the extended ball. Its time-one flow \(\Phi\) then exists, fixes every
rim point and preserves each side. Starting sufficiently close to the
rim, the flow stays in the region of cutoff one for the whole time
interval. For instance the normal velocity there is bounded by a
constant times \(|r|\) since it vanishes at \(r=0\). On those trajectories
\[
 \frac{d}{dt}\Phi_t^*\omega_t
   =\Phi_t^*\bigl(db+d\iota_{Y_t}\omega_t\bigr)=0 .
\]
This proves \(\Phi^*\omega_1=\omega_0\) on a common smaller two-sided
collar. The cutoff construction also extends the adjustment over the
specified smooth ball. The chart \(j'=j\circ\Phi\) parametrizes the same
closed ball, with exactly the stipulated boundary parametrization.
The adjustment uses only the chart and leaves the physical outside
marking fixed.

## Insert the core and use the available width

Define \(\Omega^{\rm aux}\) by pushing \(\kappa\mu_G\) forward by \(j'\)
on the closed ball and using \(\Omega\) on the exterior. The forms agree
on an entire two-sided collar of \(H\), so this is a smooth closed form.
It is the raw birth model on the full closed core and on a genuine
outer collar in the new chart. Its only zero circle is the raw model
circle \(w=0,\ |z|^2=\epsilon\), with the model's transverse normal
derivative and twist. A compact neighborhood of the adjustment and of
the correction can be chosen in the prescribed cap-free neighborhood.

The exact outer collar suffices for the following direct replay of the
thin correction. It requires no estimate comparing the original
exterior to the raw polynomial beyond that collar. Choose
\(0<a<\epsilon/16\), \(k=\epsilon+a\), \(\eta=a/8\). Let \(h(q)\) be the
positive part of \(k-q/2\) smoothed in the scalar argument with a
nonnegative even smooth probability kernel supported in
\([-\eta,\eta]\). It is smooth and satisfies
\[
 h\ge k-q/2,\qquad -1/2\le h'\le0,\qquad
 0\le h(q)\le k\ (q\ge0),\qquad h(q)=0\ (q\ge 2(k+\eta)).
\]
Indeed the positive part is increasing and convex, the kernel has mean
zero, and \(h(0)=k\). Where \(k-q/2\ge\eta\), \(h=k-q/2\)
exactly. Choose \(a\) so small that the support radius
\(\sqrt{2(k+\eta)}\) is inside the exact outer collar. The additional
width is \(\sqrt{2(k+\eta)}-\delta\), which tends to zero as \(a\to0^+\).

Let \(\alpha_{\rm std}=\tfrac12(x\,dy-y\,dx+u\,dv-v\,du)\), where
\(z=x+iy,\ w=u+iv\). Choose a smooth nondecreasing \(\zeta\) equal to
zero through \(0\), one from \(1\), and strictly between on \((0,1)\).
For \(0\le s\le k+2\eta\) take
\[
 m_s(h)=\int_0^h\zeta((s-v)/\eta)\,dv,\qquad
 \Omega^{\rm aux}_s=\Omega^{\rm aux}+\kappa\,d(m_s(h(q))\alpha_{\rm std})
\]
in the new chart, with the primitive extended by zero outside it.
The family starts at the auxiliary form and its terminal correction
uses \(m_s(h)=h\). The primitive vanishes smoothly beyond the support
radius. If \(p=|w|^2\), \(A_s=q-2p-\epsilon+m_s(h(q))\) and
\(c_s=q h'\zeta((s-h)/\eta)\), then on the exact region
\[
 \frac{(\Omega^{\rm aux}_s)^2}{2\kappa^2\,dV}
      =A_s(A_s+c_s)+|M|^2 .
\]
In fact \(dq\wedge\alpha_{\rm std}\) is decomposable and of type
\((1,1)\), wedges to zero with the mixed \((2,0)+(0,2)\) term,
and wedges with \(\sigma\) to give \(q\,dV\). This verifies the
formula in the complex orientation. [E22 wedge computation][e22]

Where \(c_s\ne0\) one has \(s>h\), hence \(m_s(h)\ge h-\eta\)
because the integrand is one on \(0\le v\le s-\eta\).
Since \(-q/2\le c_s\le0\), it follows that
\(A_s+c_s\ge a-\eta-2p\). For \(p=0\) this and \(A_s\ge A_s+c_s\)
give strict positivity. If \(p>0\), the product \(A_s(A_s+c_s)\)
can be negative only with \(A_s>0\). In that case it is bounded below
by \(-2pA_s\ge-6\epsilon p\), since \(q\le2(k+\eta)\) and
\(A_s\le q+a<3\epsilon\) on the support. In contrast,
\[
 |M|^2\ \ge\ (R_G-|z|)^2p\ \ge\
 (100-\sqrt3)^2\epsilon p\ >\ 6\epsilon p .
\]
At points where \(c_s=0\) the tensor is self-dual and its sole possible
zeros have \(w=0\). Thus the active cutoff creates no new degeneracy.

On \(w=0\), a possible zero must have \(q\le\epsilon\), since \(m_s\ge0\).
Here \(h=k-q/2\) and \(h'=-1/2\). At any such zero one must have
\(s\le h\), so \(m_s(h)=m(s)=\int_0^s\zeta(v/\eta)\,dv\) and the
only candidate is \(q=\epsilon-m(s)\). Conversely if \(m(s)\le\epsilon\)
this candidate lies strictly in the inactive region. For \(s\le\eta\)
this follows from \(h\ge\epsilon/2+a>\eta\). For \(s\ge\eta\), write
\(m(s)=s-\ell_\zeta\), where
\(\ell_\zeta=\eta(1-\int_0^1\zeta(v)\,dv)\in(0,\eta)\). At the
candidate \(h-s=(\epsilon-m(s))/2+a-\ell_\zeta>0\).
Thus the auxiliary zero circle is exactly
\(w=0,\ |z|^2=\epsilon-m(s)\) for \(m(s)<\epsilon\).
The spatial differential has a nonzero planar radial component and
an invertible real mixed \(w\)-block along each such circle.
The circle dies at \(s_*=\epsilon+\ell_\zeta\), where the mixed
spatial derivative has rank two and \(m'(s_*)=1\) adds the third
direction in spacetime. The local spacetime zero surface is exactly
\(w=0,\ s=s_*-|z|^2\), giving the nondegenerate time maximum.
All later slices are positive symplectic. This checks the whole
auxiliary path for the exact collar obtained here. The more general
B18 estimate for an arbitrary smooth exterior extension is a
separate assertion. [B18 scope][b18]

A prescribed first-shell correction as in E22 requires the fixed
radial width up to its cutoff plateau. A positive width from relative
Moser supplies no uniform lower bound of that size. The thin correction
above applies within the actual width yielded by the rim data.

## What the zero action permits

On \(S_\delta\cap\{w=0\}\) the tangential restriction is
\(\kappa\epsilon\,dA_w\) in the tangent hyperplane, so the
counterclockwise circle is a simple positive characteristic.
Its action for any primitive on the model core is
\[
 \kappa\,2\pi\int_0^\delta (r^2-\epsilon)r\,dr=0 .
\]
A primitive of \(\Omega\) near \(H\) exists since the collar retracts
to \(S^3\) and \(H^2(S^3;\mathbb R)=0\). Its restriction differs from
the model primitive by a closed one-form on the marked sphere, hence
by an exact form. The same zero action therefore holds for the
original ambient primitive on this actual characteristic. It excludes
strict outward contact type at this rim. The collar comparison uses
the two-form and its ambient positive orientation. It imposes
no contact-type condition. The thin correction uses support across
the rim, so it is compatible with the fixed-core flux obstruction.
[Critical action calculation][e10] · [Fixed-core endpoint obstruction][e12]

The difference \(\Omega^{\rm aux}-\Omega\) is closed with compact
support in the interior of the actual ball. It has a compactly
supported primitive there. For example, take a primitive on the
ball and use \(H^1(S^3;\mathbb R)=0\) to make it zero on the rim collar
by subtracting an exact form with a cutoff. Together with the explicit
thin correction this gives a positive endpoint whose difference
from \(\Omega\) is exact with support in the prescribed neighborhood.
One may concatenate the affine closed interpolation from \(\Omega\)
to \(\Omega^{\rm aux}\) with the auxiliary path, using a smooth time
change at the join. Only the second portion has the stated
near-symplectic zero trace. The initial zeros of \(\Omega\) are
unidentified with the auxiliary circle. All constructions preserve
the original cap, exterior marking and pole germ outside the support.
Existence of an actual ball with these tangential data on arbitrary
smooth type remains a distinct premise.

[request]: ../research-progress/handoffs/REQUEST_E27_CRITICAL_RIM_20261129.md
[b18]: ../research-progress/handoffs/REQUEST_E25_E26_THIN_DEATH_20261129.md
[e22]: ../notes/E22_FIRST_SHELL_PATH_20261129.md
[e10]: ../notes/E10_GERIG_BALLS_20261129.md
[e12]: E12_ENDPOINT_REPLAY_20261129.md
[taubes]: https://doi.org/10.4310/MRL.2006.V13.N4.A6
[gerig]: https://arxiv.org/pdf/1905.10938v3#page=3
