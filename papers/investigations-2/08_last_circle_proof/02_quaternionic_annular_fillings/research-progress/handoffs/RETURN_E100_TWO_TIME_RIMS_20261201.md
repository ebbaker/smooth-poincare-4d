# QAF-E100 · Reversing the original pulse in its two literal time rims

1 December 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex assistance. Bounded analytical E100 under B23 on
**0c921172d494**. The [R41 request](REQUEST_R41_E98_E100_20261201.md),
blob **127b8d8fa2cc**, designates GPT-6.2 Sol/ultra. Exact serving
settings are unavailable. Fixed inputs are [E70](RETURN_E70_ISOFLUX_PATH_20261201.md)
**4b76a0d54311**, [E88](RETURN_E88_NORMALIZATION_RIM_20261201.md)
**40bd5d19379a**, [E89](RETURN_E89_ORIGINAL_AMPLITUDE_20261201.md)
**4eeafa5a0489** and [E91](RETURN_E91_RESIDUAL_TRANSPORT_20261201.md)
**998d94ebbbfd**. This is an exact local comparison and sharp
conditional budget within the specified split-profile class.

Compact support of the original E70 pulse leaves positive literal
physical time on each side of it. Reverse the first segment of the
retained Hamiltonian before the pulse and the last segment after.
Their order cancels the absolute exit for arbitrary time-dependent
profiles. The optimal peak radial cost per unit amplitude is the
unique solution of
\[
       \int(\max_W\beta(t,W)-m)_+\,dt=(\ell_-+\ell_+)m .
\]
Here \(\ell_-,\ell_+\) are the chosen pre- and post-pulse lengths in
the same normalization product. Both amplitude signs still need
their actual radial width comparisons.

## Actual physical time and transverse margins

Keep the smooth oriented twice-punctured minus Miller–Schupp
specimen, fixed E38 native \(A'\), the original E57 ball \(B_U\)
and their E70 flat-normalized path \(A_v\), \(0\le v\le1\).
Keep \(q=((0,3),e_3)\), \(s=1/128\), \(I=r^2/2\), \(I_0=s^2/2\),
marked end, both framed attachments and cap germs, Cartesian
center and the whole rounded held set \(C\). In E70's own
unitary **physical** product \((I,t,W)\),
\[
 A_v=\lambda+c(v)\beta(t,W)\,dt,\qquad
 \lambda=I\,dt+\eta,\qquad
 \eta=(x\,dy-y\,dx)/2,\qquad \omega=dx\wedge dy .
\]
The positive volume convention is \(dI\wedge dt\wedge\omega\),
\(\beta\ge0\) is nonzero and compactly supported, and \(c=0\) on
the two stationary parameter end germs. The original normalized
cut has flux \(V_0=\pi^2s^4\). The half-square throughout this
column is \(dI\wedge dt\wedge\omega\).

E70 chooses an open physical product \((t_-,t_+)\times D\) with
closure lifting strictly inside a literal angular neighborhood
over the whole closed tested radial band. The compact time
projection of \(\operatorname{supp}\beta\) lies strictly inside
\((t_-,t_+)\). Choose \(P=[p_0,p_1]\) containing that projection
in its interior, with \(t_-<p_0<p_1<t_+\), and a smaller closed
transverse disk \(\mathcal D\Subset D\) containing the full
support projection with spare side margin. There are actual
closed time intervals \(L=[l_0,l_1]\), \(R=[r_0,r_1]\) with
\[
         t_-<l_0<l_1<p_0<p_1<r_0<r_1<t_+ .
\]
Their respective lengths \(\ell_-=l_1-l_0,\ \ell_+=r_1-r_0\)
are strictly positive. The two rims, pulse, connectors and
outer end collars lie in the same physical product with that
same transverse disk and the same radial widths. This
construction uses E70's own \(t,W\) and its compact support.
The E59 later comparison slot and the curved box are disjoint
from the support. If one optimizes the choice of the two
closed intervals, their lengths can approach the usable open
literal lengths on either side of the compact pulse after
allowing the strict margins. The budget below applies to
actual chosen intervals, or to an open length bound with
strict slack to choose them. [E70 product clearance](RETURN_E70_ISOFLUX_PATH_20261201.md#a-literal-column-on-the-actual-band)
· [E88 same-product replay](RETURN_E88_NORMALIZATION_RIM_20261201.md#the-same-graph-on-the-flat-cut-and-its-neighborhood)

## Time ordering and absolute labels

Fix a smooth retained profile \(0\le h(t,W)\le\beta(t,W)\)
on \(P\) and an interior split time \(t_m\in(p_0,p_1)\).
Use smooth nonincreasing clocks \(k_L:L\to[p_0,t_m]\) and
\(k_R:R\to[t_m,p_1]\). The former goes from \(t_m\) to \(p_0\)
and the latter from \(p_1\) to \(t_m\).
Each is stationary on both time collars. Define
\[
 D_v(t,W)=
 \begin{cases}
 c(v)k_L'(t)h(k_L(t),W),&t\in L,\\
 -c(v)(\beta(t,W)-h(t,W)),&t\in P,\\
 c(v)k_R'(t)h(k_R(t),W),&t\in R,\\
 0,&\text{elsewhere}.
 \end{cases}                                                    \tag{1}
\]
It is smooth, including if \(h(t_m,\cdot)\ne0\), because each
reverse clock has stationary collars. It has the sign of
\(-c(v)\) on every changing piece. On the image-translated
collar the added suspension Hamiltonian is
\(H_v=c(v)\beta+D_v\). This is \(c(v)h\) on \(P\) and the
two clocked reverse Hamiltonians on \(L,R\).
There is no change of the original \(A_v\).

Use \(\iota_{X_H}\omega=d_WH\). Let \(F_1(v)\) and \(F_2(v)\)
be the genuine time-ordered flow maps of \(c(v)h\) on
\([p_0,t_m]\) and \([t_m,p_1]\), respectively. All are maps on
the same absolute labels of \(\mathcal D\). Reversing a
Hamiltonian history with \(k'\) gives its inverse map, since
the whole forward flow evaluated at \(k(t)\) solves the
reverse ODE by the chain rule. In particular the left rim
has map \(F_1(v)^{-1}\) and the right rim has map
\(F_2(v)^{-1}\). Literal connectors have identity transit.
Chronological composition from right to left is
\[
      F_2(v)^{-1}\,\bigl(F_2(v)F_1(v)\bigr)\,F_1(v)^{-1}
                   =\mathrm{id}.                               \tag{2}
\]
The physical flow needs no commutation. At the split inside
the pulse the cumulative absolute map is already the
identity. The earlier and later connectors can carry
intermediate constant label maps, all inside the free
physical product.

All transverse fields are zero near the same side, so
their flows are diffeomorphisms of the closed disk and
preserve \(\omega\). Characteristics of the suspension
have unit longitudinal speed throughout the whole product.
Consequently passage is complete with the absolute labels
in (2). The combined transverse flow \(P_v(t,w)\) is the
identity on the two outer time collars and on the side
collar. Since \(c(v)=0\) on the endpoint parameter germs,
it is also the identity there.
[E88 exact transverse replay](RETURN_E88_NORMALIZATION_RIM_20261201.md#exact-marked-exit-and-full-curvature-pullback)

## Sharp common radial load in this class

Let \(a(t)=\max_{W\in\mathcal D}\beta(t,W)\), \(b=\max a>0\),
\(b_h(t)=\max_{W\in\mathcal D}h(t,W)\), and
\[
         R(m)=\int_P(a(t)-m)_+\,dt .
\]
The peak per unit absolute amplitude for (1) is
\[
 M=\max\left\{
       \|\beta-h\|_\infty,\
       \sup_{t\in L}|k_L'(t)|b_h(k_L(t)),\
       \sup_{t\in R}|k_R'(t)|b_h(k_R(t))\right\}.
\]
If \(M\le m\) for \(m>0\), then \(b_h(t)\ge(a(t)-m)_+\).
In the two rims, substitution in the reversed schedules
gives
\[
   \int_{p_0}^{t_m}b_h< m\ell_-,
   \qquad
   \int_{t_m}^{p_1}b_h< m\ell_+ .                               \tag{3}
\]
Both are strict even for a zero part, because \(m>0\),
\(\ell_\pm>0\) and the respective schedules leave whole
stationary collars. Adding proves \(R(m)<(\ell_-+\ell_+)m\).
The unique root
\[
      R(m_*)=(\ell_-+\ell_+)m_* ,\qquad 0<m_*<b                  \tag{4}
\]
exists by the two endpoint values and continuity and
monotonicity of \(R\).

For the reverse implication fix any \(m>m_*\). Choose
\(m_*<m'<m\) and \(0<\varepsilon<m-m'\), and let
\(\rho\) be a smooth increasing step from zero to one
on \([0,1]\). The smooth profile
\[
       h(t,W)=\int_0^{\beta(t,W)}
                     \rho((z-m')/\varepsilon)\,dz
\]
lies between \((\beta-m'-\varepsilon)_+\) and
\((\beta-m')_+\), and satisfies \(0\le h\le\beta\).
The pulse peak is then below \(m\), and the retained
mass \(A_h=\int_P b_h\) is strictly below
\(m(\ell_-+\ell_+)\). If \(A_h>0\), choose the
interior split by
\[
              \int_{p_0}^{t_m} b_h
                     =\frac{\ell_-}{\ell_-+\ell_+}A_h .
\]
Continuity gives such a split even for a disconnected
time support. For \(A_h=0\) any interior split works.
Both portions satisfy (3), now with strict room for
smooth scheduling. On each portion choose a smooth
positive majorant of \(b_h\) whose integral stays below
the corresponding \(m\ell_\pm\). Such a majorant exists
by compact uniform approximation. If its primitive
is \(Q_\pm\), run \(Q_\pm(k_\pm(t))\) backwards using
an almost constant rate and smooth stationary end collars.
Its sup time derivative can be chosen below \(m\) by
the same strict margin. Hence both \(|k_\pm'|b_h\)
are \(<m\). This proves that (4) is the exact infimum,
with strict loss for every smooth schedule with the
fixed collars. The argument is pointwise in the path
parameter and the sufficiency uses one shared pair of
clocks and one profile for that whole path.
[E89 one-rim saturation](RETURN_E89_ORIGINAL_AMPLITUDE_20261201.md#sharp-cost-for-partially-retaining-and-reversing-the-pulse)
· [E88 time scheduling](RETURN_E88_NORMALIZATION_RIM_20261201.md#strict-scheduling-optimal-fraction-and-actual-widths)

For fixed positive post-pulse length, the pre-pulse
length strictly lowers the root compared with E89's
one-rim value, since \(m_*>0\) and \(R\) decreases
on \((0,b)\). Let \(c_+=\max_v[c(v)]_+\),
\(c_-=\max_v[-c(v)]_+\), and \(d_-=I_0-I_-\),
\(d_+=I_+-I_0\) in the common physical product.
Since every part of (1) has sign \(-c(v)\), the two
strict tests for a common collar in this class are
\[
                    c_+m_*<d_-,\qquad c_-m_*<d_+ .              \tag{5}
\]
If a sign is absent it spends no width. A nonzero
amplitude at equality leaves insufficient margin. This
follows from (3) even if one lets the profile and clocks
vary with \(v\), by testing the appropriate maximizing
parameter. With strict room pick one \(M\) arbitrarily
close to the infimum and take reference widths inside
both leftover margins. The same graph displacement fits
over the entire common two-sided reference collar.

## Full local curvature and the primitive gauge

On that collar use
\[
      \Phi_v(I,t,w)=
        (I+D_v(t,P_v(t,w)),\,t,\,P_v(t,w)).
\]
It is an embedding since each time has a transverse
diffeomorphism and each column an \(I\)-translation.
At fixed physical \(t,W\), translating first transforms
\(A_v\) to \(I\,dt+\eta+H_v\,dt\). The subsequent
time-dependent transverse map pulls \(\omega\) back
to \(\omega+dt\wedge d_w(H_v(t,P_v(t,w)))\), which cancels
the pullback of \(d_WH_v\wedge dt\). Hence
\(\Phi_v^*dA_v=dI\wedge dt+\omega\) on the whole
reference collar. In particular the pulled-back square
is positive in the original orientation. All time ends
and transverse sides, including their corners, have
the full identity germ by (2) and the common side
margin. The same holds at both stationary parameter
ends. The physical time and radial lift are the actual
ones of the E70 column, and \((t,W)\) need not be the
same coordinates as the later slot.

The closed difference \(\Phi_v^*A_v-\lambda=dG_v\)
on this product has a smooth potential chosen zero
near the connected union of the fixed outer faces and
sides. For \(Z_v=(\partial_v\Phi_v)\circ\Phi_v^{-1}\),
Cartan differentiation gives
\[
 \iota_{Z_v}dA_v=-\partial_v A_v+d_x f_v,\qquad
 f_v=(\partial_vG_v)\circ\Phi_v^{-1}-A_v(Z_v).
\]
This is the relative Moser gauge for the unmodified
E70 path on the image collar. A cutoff of \(f_v\)
inside a larger image collar keeps it exact on the
smaller swept collar. It extends by zero past the
common lateral stationary margin. The flow equals
the specified \(\Phi_v\) throughout that collar since
it solves the same Moser equation there. The two
literal outer time faces, both parameter ends, the
separate later slot, and the original curved faces,
center, full \(C\), end and attachments retain their
germs. [E88 relative primitive and cutoff](RETURN_E88_NORMALIZATION_RIM_20261201.md#relative-gauge-isotopy-and-flux)

The integral of \(H_v\) on the two rims cancels the
retained pulse integral by one-dimensional substitution,
regardless of its absolute flow ordering. Thus
\(\int D_v\,dt\wedge\omega=-c(v)J_\beta\), with
\(J_\beta=\int\beta\,dt\wedge\omega\). The original
fixed cut retains \(V_0\). Moving only this column
changes the whole marked flux by the same
\(-2c(v)J_\beta\) as in E88, by Stokes and the constant
square. The two rims therefore use the same signed
local volume balance as E91. Writing
\(L_P=p_1-p_0\) and \(A_{\mathcal D}=\int_{\mathcal D}\omega\),
one can also check
\[
            J_\beta/A_{\mathcal D}
                \le\int_P a(t)\,dt
                < (L_P+\ell_-+\ell_+)m_* .
\]
The last strictness follows from the time collars where
\(a=0\), by integrating \(a\le m_*+(a-m_*)_+\). This is
consistent with E91's weaker necessary mean bound on
the entire physical product, including its connectors.
[E91 folded volume](RETURN_E91_RESIDUAL_TRANSPORT_20261201.md#applying-2-to-the-original-normalization-column)

The two positive time margins follow from the original
geometric and compact support hypotheses. Numerical
evaluation still requires their actual lengths, the
realized profile \(\beta\), the physical radial widths and
the two extrema of the unnormalized cut flux
\(H_{\rm pre}(v)\), since
\(c(v)=(V_0-H_{\rm pre}(v))/(2J_\beta)\). The
fixed normalized scalar \(V_0\) supplies neither
extremum. The column budget and the remaining middle
support are distinct checks on the original path.
The [sole register](../REGISTER.md) retains the E40/E41
release conditions.
