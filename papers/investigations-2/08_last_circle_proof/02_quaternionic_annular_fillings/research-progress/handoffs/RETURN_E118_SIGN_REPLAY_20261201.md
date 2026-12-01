# QAF-E118 · Independent replay of the four marked sign tests

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI
Codex assistance. Bounded non-author E118 under B23 and B22 at
**634f5a9a4d50**. The [R47 request](REQUEST_R47_E117_E118_20261201.md)
is **0d7c068e740d** and designates gpt-6.2-sol/ultra. Exact serving variant
and effort are unavailable. Inspected [E110](RETURN_E110_TWO_WALLS_20261201.md)
at **2080f40ddc0b** for the initial replay and at the frozen blob
**445e9d9bb4cb76b90be6824510eb4146c16fec59** for the slab-volume
corollary, [E113](RETURN_E113_RIM_FLUX_20261201.md)
**39e17963e980**, [E114](RETURN_E114_COMMON_CLOCK_20261201.md)
**1307d2f36c08**, and [E115](RETURN_E115_NATIVE_GATE_20261201.md)
**d63e3f810b12**. Underlying inputs include [E104](RETURN_E104_FACE_STRIPS_20261201.md)
**9cdda8f98c42**, [E100](RETURN_E100_TWO_TIME_RIMS_20261201.md)
**fc6ff2d1ecc8**, [E108](RETURN_E108_NATIVE_DEFORMATION_20261201.md)
**c82b4585d7db**, and the [physical side budget](../../manuscript/side_return_budget.tex).
The replay keeps the smooth oriented twice-punctured minus Miller–Schupp
specimen, frozen E38 native exterior, E57 ball in the E59 placement and
original E64/E70 path, marked pole and end, both attachments and cap
germs, center and full rounded \(C\). Use \(s=2^{-7}\), \(I=r^2/2\),
\(I_0=s^2/2\), and the positive real convention
\(dI\wedge dt\wedge dx\wedge dy\).

All four target identities pass with their stated boundary and clearance
hypotheses. The wall drift has opposite signs at the two walls. The
closed rectangle fixes the normalization amplitude in the actual pulse
product. On a moving edge both transfers are needed. The joint clock
uses one relative gradient, and the two native curved-face tails lower
the available residence volume by an explicit term. The replay uses no
inferred values on either unknown core.

## Auxiliary wall mean

Use backward time \(u=1-v\). Pull the E104 auxiliary flow back to its
initial material radial coordinate \(K\). Set
\(\Lambda_u=L_u^*\Psi_u^*A_{1-u}\) and
\(\beta=L_u^*((1-\kappa)\alpha)\). Since
\(\iota_{\kappa Y^{g_0}}\Psi_u^*F_{1-u}=\kappa(\alpha-dg_0)\) and
\(\kappa\,dg_0=dg_0\), Cartan gives
\(\partial_u\Lambda_u=-\beta+dB_u^0\). Decompose
\(\mathcal G=d\Lambda_u=dK\wedge\gamma+b\) and
\(\Lambda_u=n\,dK+a\). Then \(b=d_Za\) and
\(\partial_Ka=\gamma+d_Zn\). For \(\sigma=-1,+1\) put
\(c_\sigma=I_0+\sigma\rho_\sigma(u)\) and use the defining function
\(P_\sigma=\sigma(K-I_0)-\rho_\sigma\). Its characteristic satisfies
\(\iota_{X_\sigma}\mathcal G=-\sigma\,dK\), so that
\(\gamma(X_\sigma)=\sigma\) and \(X_\sigma=\sigma\partial_t\)
in a literal collar. A true material velocity \(Y\) with
\(\iota_Y\mathcal G=\beta-d\varphi\) obeys
\(dP_\sigma(Y)=(\beta-d\varphi)(X_\sigma)\). The inward defect is
therefore \(D_\sigma=\rho_\sigma'-\beta(X_\sigma)+X_\sigma\varphi\).

The positive orientation on each parameterized wall is the same
\(dt\wedge dx\wedge dy\), with \(\mathfrak m=\gamma\wedge b\).
The sign enters through \(\iota_{X_\sigma}\mathfrak m=\sigma b\).
Consequently the \(\varphi\) term integrates to
\(\sigma\int_{\partial Z}\varphi b=0\) for the relative scalar, and
\(\beta(X_\sigma)\mathfrak m=\sigma\beta\wedge b\).
Varying \(\mathcal H=\int_Z a\wedge b\) gives
\(2\int_Z\delta a\wedge b-\int_{\partial Z}a\wedge\delta a\).
On the whole literal boundary, \(a=K\,dt+\eta,\ n=0\). Thus the
radial boundary subtraction is \(\int_{\partial Z}a\wedge dt
=\int_Zdt\wedge dx\wedge dy=:V_{\rm lit}\), using the literal primitive
to compute the boundary integral. The parameter boundary term is
zero and \(\int_Zd_ZB_u^0\wedge b=0\). For
\(\mathcal V=(\mathcal H+K V_{\rm lit})/2\) this proves
\[
 \partial_K\mathcal V=\int_Z\mathfrak m,\qquad
 \partial_u\mathcal V=-\int_Z\beta\wedge b,\qquad
 \int_Z D_\sigma\mathfrak m
    =\sigma\frac{d}{du}\mathcal V(u,c_\sigma(u)).
\]
Here \(\partial_u\) before evaluating the wall holds \(K\) fixed.
The upper mean requires increasing \(\mathcal V\), the lower mean
decreasing \(\mathcal V\). At each fixed \(u\), integrate
\(\partial_K\mathcal V=\int_Z\mathfrak m\) from \(c_-(u)\) to \(c_+(u)\).
This identifies the difference of the two wall values with
\(\operatorname{Vol}_{\rm slab}(u)=
\int_{[c_-(u),c_+(u)]\times Z}\mathcal G_u^2/2\). The frozen E110
corollary then follows by subtracting the two moving wall derivatives
and using \(\sigma=+1\) on the upper wall and \(\sigma=-1\) on the lower:
\[
 \frac{d}{du}\operatorname{Vol}_{\rm slab}
 =\sum_{\sigma=\pm1}\int_ZD_\sigma\,\mathfrak m_{u,c_\sigma}
 \ \ge\
 m\sum_{\sigma=\pm1}\int_Z\mathfrak m_{u,c_\sigma}
 \quad\text{if both }D_\sigma\ge m>0 .
\]
Integrating this inequality yields the necessary endpoint volume gain.
Even without a specified uniform margin, two strictly positive wall
means force strict slab-volume increase. An individual closed
characteristic may fail its own sign even when its wall mean is
positive. Both volume tests use full literal lateral germs throughout
the radial range.

## Closed circuit and moving edge

In forward \(v\), the normalization product has
\(A_v=I\,dt+\eta+c(v)\beta(t,W)\,dt\) and
\(F_v^2=2dI\wedge\nu\), \(\nu=dt\wedge dx\wedge dy\).
The rectangle whose forward side is at \(W_*\) and reverse side
is at a literal \(W_b\) has circulation \(M_*(v)=c(v)L_*\), with
\(L_*=\int_{t_a}^{t_b}\beta(t,W_*)dt>0\). The two transverse
chords are the same with opposite orientations and their \(\eta\)
integrals cancel. Both \(I_0\,dt\) sides cancel as well. The two
literal times enclose the full pulse, so
\(2J_\beta c(v)=V_0-H(v)\) and the signs of the two defects are
\(\Delta_-=2J_\beta\max M_*/L_*\),
\(\Delta_+=2J_\beta(-\min M_*)/L_*\).
If \(m_b=m_*/L_*\) is the E100 root in the calibrated profile, the
strict budgets are \(m_b\max M_*<d_-\) and
\(m_b(-\min M_*)<d_+\). A positive pulse carries negative radial
displacement under this cancellation class. The early and late
literal lengths are measured in this normalization product.

For a forward sweep generated by \(\iota_ZF=-\dot A+df\),
\(\partial_v\Psi_v^*A_v=d\,\Psi_v^*(A_v(Z)+f)\).
The boundary of the oriented parameter cylinder is top minus
bottom minus the edge cylinder. Hence for the oriented edge
ribbon \(E_v\),
\[
 \int_{K_v}F_v^2=-2c(v)J_\beta+
  \int_0^v\int_{\partial S_w}(A_w(Z_w)+f_w)F_w\,dw
  -\int_{E_v}A_v\wedge F_v .
\]
The \(-2cJ_\beta\) term uses the initial flat patch at the *final*
primitive in Stokes. In the product \(d\mu=F_v^2\) with
\(\mu=2(I-I_0)\nu\). Therefore the load on the moved patch adds
\(+\int_{E_v}\mu\) to the right side. For a shared edge in one
sweep the two edge orientations are opposite, so both kinds of
ribbon cancel separately and so do the transfers. A folded patch
weights the signed projection by \(2(I-I_0)\), so inward and
outward widths exchange roles on the negative projection.

On a closed edge lying in a stationary literal germ,
\(\iota_Z(\lambda\wedge F)=\lambda(Z)F-\lambda\wedge df\);
\(\int\lambda\wedge df=\int fF\). This gives transfer minus
ribbon \(2\int fF\,dv\), and holds on a partial face when the
side boundary term vanishes. In the time-moving face control
\(f=g'(I-I_0)\kappa(t)\chi(W)\), the face remains at \(I_0\)
and moves to \(t_*-g\chi\). On it \(f=0\), the transfer is
\(-I_0g\int\chi\,\omega\), and its ribbon oriented by \(dv\)
then the earlier patch's outgoing face has exactly that same
integral. In the first literal seam control the face remains
fixed as a set; the ribbon has rank at most two and the transfer
is \(2g\int\chi\,\omega\). Both checks preserve the orientation
without treating the forward \(f\) as the backward gauge in the
wall calculation.

## Common relative clock

At fixed \(x\) on the selected returning height graph use the
physical lower label \(p\), upper data \((U,V)\), \(P=UV_p\),
\(B_1=UV_x\), and \(M=\max(0,D,P,|P-D|)\). Let \(p=k(x,T)\)
and \(T=\xi(x,p)\). Calculating on the lower rising radial
segment at fixed \(k\) gives the mixed slice term \(-Dk_x\).
On the upper descending segment the term is \(B_1+Pk_x\),
since the radial derivative in the contraction parameter is
\(-U\). The signed column states are \(0,-Dk_T,(P-D)k_T\).
Maximizing the two signed loads over those states yields
\(Mk_T\), with \(k_T>0\). With \(\xi_p k_T=1\) and
\(k_x=-\xi_x/\xi_p\), the three normalized strict tests become
\[
 \xi_p+(D/L_\ell)\xi_x>0,\qquad
 (1+B_1/L_r)\xi_p-(P/L_r)\xi_x>0,\qquad
 \xi_p>m=WM/C_* .
\]
Here \(C_*=2T_*d_*\) has units of \(M\,dp\). The last test
comes from postcomposing the clock with a common increasing
time map of derivative greater than \(W\sup_x(Mk_T)/C_*\),
with integral \(W\). Such a map exists by the prior strict
integrated budget and spare literal time. Restore the held
\(x\) clocks by interpolation only where \(D=P=B_1=M=0\).
For prescribed time collars of positive thickness, \(W\) in
this equivalence is the length available between them. With
the whole closed interval, necessity for the uniformized
version uses the liberty to take smaller joining collars.

For \(\xi=p+u\), all three residuals have the form
\(b_i+v_i\cdot\nabla u\) in the order \((x,p)\), with
\(b_i=(v_i)_p\) except \(b_s=(v_s)_p-m\). Relative smooth
variations vanish on the held collars. Separating their
translated linear image in \(C(Q)^3\) from the positive
open cone gives a nonzero functional vanishing on the
variation space and nonnegative on nonnegative triples.
Riesz representation and normalization give the three
nonnegative measures of total mass one. Conversely any such
annihilator bounds the primal margin by its baseline integral.
Testing all trial margins gives the stated equality, and
weak-* compactness and continuity give the minimum. For a
piecewise directed path with \(\dot\gamma=\sum_i a_i v_i\),
the annihilation condition is the difference of \(u\) at the
endpoints, zero when held or closed. The unnormalized value
is \(\Delta p-\int a_s m\). On the E114 upper leg
\(P=d,\ B_1=-.30d,\ L_r=.03d\), so \(dp/dx=.27\), and
\((2/3,.55)\) goes to \((1/3,.46)\) as \(x\) decreases.
The two slot legs charge at least \(1.05\) against a time
difference of \(1\). The exact rational check agrees with the
sign of the obstruction. This is a test of the specific
radial squeeze and inverse envelope for one graph, with its
held coordinates, and allows folded upper projections.

## Both curved native tails

Use \(\nu=dt\wedge dx\wedge dy\) and
\(\iota_X\nu=d(j_s^*A')\). For the rounded aperture write
\(\theta=\theta_C<\pi/2,\ R_\theta=s\sin\theta\) and
\(a_\theta(w)=\arccos(\cos\theta/\sqrt{1-|w|^2/s^2})\).
A finite upper flight in the aperture spends \(T-a_\theta(w)\)
on its lower tail and \(T-a_\theta(\psi(w))\) on its upper
tail. Both are literal and have speed one in \(t\), so within
the aperture its exact elapsed time is
\(\tau-2T+a_\theta(w)+a_\theta(\psi(w))\).
Uniqueness at the literal face and rim prevents a competing
crossing. The finite exit preserves \(dx\wedge dy\) and the
exceptional infinite-time launch set has zero entrance area
by the invariant tube volume argument. Thus for \(H>2T\)
both sets of late labels, incoming and outgoing, have the
same area \(q_H\) inside the transverse aperture.

The sublevel set \(a_\theta\le u\) in \(B_{R_\theta}\) is the
outer annulus of area \(B_\theta\tan^2u\) with
\(B_\theta=\pi s^2\cos^2\theta\), by solving the radial
inequality. Therefore each late chord integral is bounded
below by the outer-annulus integral
\[
 C_\theta(q)=\int_0^q\arctan\sqrt{a/B_\theta}\,da
   =(q+B_\theta)\arctan\sqrt{q/B_\theta}-\sqrt{qB_\theta}.
\]
This is increasing, and at the full disk area its doubled
value is \(\pi s^2(2\theta-\sin 2\theta)\). Summing the two
actual tails and integrating the interior tubes gives
\((H-2T)q_H+2C_\theta(q_H)\le V_\theta-\nu(K_{\rm tr})\).
E108's late-label disk supplies a lower bound for \(q_H\)
if one trajectory misses \(H+\gamma\). A strict contradiction
with the increasing left side proves the proposed horizon,
even if \(t\) turns in the interior. The result assumes the
already established aperture, flux orientation and straight
upper extension. It does not use a monotone \(t\)-flow in
the free core.

## Disposition

The initial E110 file had lost its math escapes. Its author
restored them before the initial replay. The four identities
and the frozen E110 slab-volume corollary pass the sign check.
The common-clock interval qualification and relative collar
hypotheses above are essential to their stated equivalences.
The finite replay did not evaluate the E64 middle walls or
circulations, the E57 whole returning graph, or the native seed
coefficients and full inverse relocation. The literal and
separated examples test their own members. E40 and E41 remain
held. [Sole register](../REGISTER.md)
