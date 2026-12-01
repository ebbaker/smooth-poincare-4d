# QAF-E110 · Signed tests on the two auxiliary transition walls

1 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Bounded analytical E110 on checkout
**634f5a9a4d50**, continuing B23 and R45. Exact serving variant and effort
are unavailable. Inputs were the [R45 request](REQUEST_R45_E109_20261201.md)
**514de3401786**, [E104](RETURN_E104_FACE_STRIPS_20261201.md)
**9cdda8f98c42**, [E107](RETURN_E107_GRID_PASSAGES_20261201.md)
**77e3a8df6d68**, [E109](RETURN_E109_STRIP_HOLONOMY_20261201.md)
**f5270d2d8ebe**, [grid passages](../../manuscript/grid_passages.tex)
**196cd8dd68c8** and the [parallel entry note](../../notes/INVESTIGATIONS_1_ENTRY_TOOLS_FOR_QAF_20261201.md)
**6176e679befe**. The calculations use smooth real forms with positive
square in the E59 orientation and the E104 product for the unchanged
E38/E57/E64/E70 comparison on the marked twice-punctured minus
Miller–Schupp specimen.

On both E104 walls the signed normal defect has a gauge-invariant
volume average and an individual action-derivative formula. The full
traversing product admits an explicit correction up to its sharp
anchored margin. The auxiliary radial coordinate gives a normalized
characteristic one-form with a closedness test. A supported exact
example has a periodic characteristic on a product wall and a failed
closed period despite strictly positive volume average.

## Pullback to the actual walls

Use \(u=1-v\), \(G=\Psi_u^*F_{1-u}\) and
\(\alpha=\Psi_u^*(\dot A_{1-u}-\iota_V F_{1-u})\), with
\(V=\partial_u\Psi_u\circ\Psi_u^{-1}\) and dot the forward \(v\)-derivative.
Let \(L_u=\widehat\Phi_{u,a}\) be the E104 auxiliary flow of
\(\kappa Y^{g_0}\), where \(\iota_{Y^{g_0}}G=\alpha-dg_0\) and
\((1-\kappa)dg_0=0\). Write \(K\) for the initial reference coordinate
\(I\) in the unflowed product \([R_-,R_+]\times Z\), and put
\[
 \Lambda_u=L_u^*\Psi_u^* A_{1-u},\qquad
 \mathcal G_u=d\Lambda_u,\qquad
 \beta_u=L_u^*((1-\kappa)\alpha).
\]
Cartan's formula and \(\kappa\,dg_0=dg_0\) give
\[
 \partial_u\Lambda_u=-\beta_u+d B_u^0,\qquad
 B_u^0=L_u^*\big[\Psi_u^*(A_{1-u}(V))
                 +(\Psi_u^*A_{1-u})(\kappa Y^{g_0})-g_0\big],\qquad
 \partial_u\mathcal G_u=-d\beta_u.                                      \tag{1}
\]
On the fixed lateral collars \(\Lambda_u=K\,dt+\eta\),
\(\beta_u=0\), \(B_u^0=0\). The parameter joins and sorting interval
have \(\beta_u=0\) everywhere. The same holds wherever the auxiliary
image remains in the radial plateau. The E104 radial and receiving
margins carry over under \(\Psi_u L_u\) for both full walls.

Write \(\mathcal G_u=dK\wedge\gamma_{u,K}+b_{u,K}\) and let
\(a_{u,K}=\Lambda_u|_{K}\), \(n_{u,K}=\Lambda_u(\partial_K)\). Then
\[
 b=d_Za,\qquad \gamma=\partial_Ka-d_Zn,\qquad
 d_Z\gamma=\partial_Kb,\qquad
 \partial_u b=-d_Z(\beta|_K),                                            \tag{2}
\]
where the last derivative holds at fixed \(K\).
Use \(\sigma=-1,+1\) for the lower and upper walls and
\(c_\sigma(u)=I_0+\sigma\rho_\sigma(u)\). Define the pulled-back
wall field by \(\iota_{X_\sigma}\mathcal G=-\sigma\,dK\) at
\(K=c_\sigma(u)\). It is tangent and obeys
\(\iota_{X_\sigma}b=0\), \(\gamma(X_\sigma)=\sigma\).
For an extra scalar correction \(\varphi\) to \(g_0\), expressed
after pullback by \(L_u\), the inward defect of the true gauge is
\[
 D_\sigma=p_\sigma+X_\sigma\varphi,\qquad
 p_\sigma=\rho_\sigma'-\beta(X_\sigma)|_{K=c_\sigma}.                     \tag{3}
\]
In the literal collars \(X_+=\partial_t\), \(X_-=-\partial_t\).
The clocks on the two walls therefore have opposite directions
at the held rims. The two wall tracks are separated on the
compact parameter interval, so admissible trace corrections can
extend in disjoint thin normal tubes inside the physical margins.
Equation (3) uses only the traces. A prescribed full material
jet also constrains the normal derivative. [E104 wall geometry](RETURN_E104_FACE_STRIPS_20261201.md)
· [E109 relative jets](RETURN_E109_STRIP_HOLONOMY_20261201.md#relative-primitive-and-gauge-jets)

## Characteristic clock and sharp margin

The one-form \(\sigma\gamma\) on a wall evaluates to one on
\(X_\sigma\). It comes from contraction with the chosen transverse
coordinate. Changing the transverse extension of \(\partial_K\)
by a wall-tangent field adds a form annihilating the characteristic.
By (2) this particular form is closed precisely when
\(\partial_K b=0\). If closed throughout the contractible wall
product, it has an exact potential, unique up to a constant.
This holds in the literal product and through the verified sorting
interval, where \(\mathcal G_u\) is the stationary literal form
by (1). Other clock potentials may exist even when
\(\partial_K b\ne 0\).

On a verified full traversal from a transverse incoming disk,
elapsed \(X_\sigma\)-time gives an exact clock after setting it to
zero at entry. Let \(H_\sigma(z)\) be the marked exit and
\(T_\sigma(z)>0\) its elapsed time. Clock values prescribed at
both ends must differ by \(T_\sigma(z)\) between \(z,H_\sigma(z)\),
with the required collar germs. If only unit speed in a strip
coordinate \(\ell\) has been straightened, the elapsed time
still uses \((d\ell(X_\sigma))^{-1}d\ell\) on the directed strip.
Positive curvature on every coordinate disk together with lateral
invariance would give complete traversal in the compact disk
product. E104 supplies the literal invariant side, while the disk
positivity in the active middle is unmeasured. The ambient product
alone supplies no exact clock. [E109 disk transport](RETURN_E109_STRIP_HOLONOMY_20261201.md#curvature-and-the-exact-face-map)

At fixed \(u\) every oriented chord of \(X_\sigma\)-time \(T\)
must satisfy, for \(D_\sigma\ge m\),
\[
 \varphi_{\rm out}-\varphi_{\rm in}\ \ge\
       (m-\rho_\sigma')T+\int_{\rm chord}\beta.                          \tag{4}
\]
Use each chord separately, including each gap between consecutive
held anchors. A closed trajectory has zero endpoint difference.
A closed chain has zero sum of endpoint differences when every
shared actual interface point uses its one common value. The
literal held collars, plateau, sorting interval and parameter
joins already have defect \(\rho_\sigma'\) under the old gauge.

For a compact traversing product with two end anchors and
invariant side collars, take \(D_0=p_\sigma+X_\sigma\varphi_0\)
for a smooth extension of the anchored scalar germs. When each
free chord has only the two end anchors, its full free gap
between the inner ends of the fixed collars has length \(T_z\)
and endpoint values \(\varphi_{\rm in/out}\). The supremal
margin is the smaller of \(\inf D_0\) on the fixed germs and
\[
 \inf_z \frac{\int_0^{T_z}p_\sigma\,ds+
                   \varphi_{\rm out}(z)-\varphi_{\rm in}(z)}{T_z}.       \tag{5}
\]
This assumes a smooth compact family of such gaps and a lateral
transition among labels whose old defect already meets the trial
margin on their whole chord. For any \(m\) strictly below both
bounds, choose a nonnegative time cutoff \(\chi\) across each
free gap, equal to one outside sufficiently thin ends and zero
on a neighborhood of both endpoints. The strict slack and
compactness give \(q(z)=\int\chi D_0\,ds/\int\chi\,ds>m\).
Integrating \(\chi(q-D_0)\) from the gap entry gives a correction
zero at both ends and changes \(D_0\) to a convex combination
with \(q\). The end transitions lie where \(D_0>m\).
A lateral label cutoff is constant along each characteristic and
retains the held side germ under the stated overlap condition.
The proof is smooth in parameters with a compact smooth family
and strict slack. Finitely many smooth gaps can be treated
individually in the same way. Using a full chord in place of a
gap can miss its anchored obstruction.

For a general support region let \(\mathscr M_\sigma\) be the
probability measures on the wall annihilating
\(X_\sigma\varphi\) for every allowed supported correction and put
\[
 \mathscr C_\sigma(u,c_\sigma)
     =\sup_{\mu\in\mathscr M_\sigma}\int\beta(X_\sigma)\,d\mu.
                                                                         \tag{6}
\]
The exact supremal margin is \(\rho_\sigma'-\mathscr C_\sigma\).
Integration gives its upper bound. Separating the affine
defects from the open cone of functions above a proposed margin
gives a measure in \(\mathscr M_\sigma\) if that strictly smaller
margin cannot be achieved. This family contains every confined
invariant probability and the normalized time measures of
anchored chords. It also includes the normalized volume density
below. Thus both widening rates must separately dominate their
costs inside their respective radial budgets. Strict choices at
each \(u\) patch by a parameter partition and the disjoint wall
extensions, if the supports clear all protected jets and joins.
[E104 separation and relative measures](RETURN_E104_FACE_STRIPS_20261201.md#individual-chords-anchors-and-smooth-patching)

## Signed partition and action periods

On each same physical wall let \(\sum_i\chi_i^2=1\),
\(f_i=\varphi_i-c_i(u)\), and \(\bar\varphi=\sum_i\chi_i^2 f_i\).
Then
\[
 p_\sigma+X_\sigma\bar\varphi
   =\sum_i\chi_i^2(p_\sigma+X_\sigma\varphi_i)+E,\qquad
 E=2\sum_i\chi_i(f_i-\bar\varphi)X_\sigma\chi_i.                           \tag{7}
\]
Cauchy–Schwarz, \(\sum_i\chi_i X_\sigma\chi_i=0\), and the variance
bound by one quarter of the squared range give
\[
 |E|\ \le\ \operatorname{osc}_{i:\chi_i\ne0} f_i
               \Big(\sum_i|X_\sigma\chi_i|^2\Big)^{1/2}.
\]
On every individual chord its signed integral is
\([\bar\varphi]_{\rm in}^{\rm out}
-\int\sum_i\chi_i^2 X_\sigma\varphi_i\,ds\). It gives (4) with
the common endpoint values upon adding the weighted local defects.
A cutoff cannot change a closed period or an anchored inequality
with fixed values. Anchor-compatible constants are part of the
test. The four open launch sets supply neither the oscillation
nor the derivative bounds on the two wall overlaps.
[Parallel partition test](../../notes/INVESTIGATIONS_1_ENTRY_TOOLS_FOR_QAF_20261201.md#one-set-of-boundary-values-across-the-middle-strips)

Let \(a_\sigma(u)=a_{u,c_\sigma(u)}\) and
\(B_\sigma^0=(B_u^0+c_\sigma'n)|_{K=c_\sigma}\). Equations (1)–(2)
give
\[
 \partial_u a_\sigma=-\beta|_{K=c_\sigma}
                       +c_\sigma'\gamma+d_Z B_\sigma^0.                 \tag{8}
\]
Let \(\Gamma_u\) be a smooth family of material-coordinate curves,
an actual characteristic at the parameter being tested, with
endpoints \(z_{\rm in/out}(u)\). The variation gives
\[
 \int_{\Gamma_u}p_\sigma\,ds
  =\partial_u\int_{\Gamma_u}a_\sigma
   -[B_\sigma^0+a_\sigma(\dot z)]_{\rm in}^{\rm out}.                     \tag{9}
\]
The interior term \(b(\partial_u\Gamma,\dot\Gamma)\) vanishes
at that parameter since \(\dot\Gamma\) is characteristic.
In a literal anchor \(B^0_\sigma=0\), although a moving marked
exit can still contribute its endpoint velocity. For a closed
characteristic the endpoint term vanishes. One may hold the
material curve fixed for this derivative at one parameter, without
assuming a family of closed orbits. For a closed curve, or a
chord joined by a return path entirely in the connected
zero-\(\beta\) lateral collar, Stokes also recovers \(\int\beta\)
as \(-\int_\Sigma\partial_u b_{u,K}\) at fixed
\(K=c_\sigma(u)\), for a spanning two-chain \(\Sigma\) in \(Z\).
A disconnected pair of protected neighborhoods still requires
its directed relative integral.

For an exact material sheet with angular reparametrization
velocity \(W\), its tangential gauge covector is
\(\beta|_{K=c_\sigma}-c_\sigma'\gamma-\iota_W b\).
Its evaluation on \(X_\sigma\) is \(-p_\sigma\).
Exactness needs the closedness test for the full mixed curvature,
vanishing periods of this covector and the prescribed scalar
differences at all anchors. The marked face maps and the full
ambient jets are separate conditions for an exact material
realization. The two wall inequalities are sufficient for the
barrier argument: a strict sign on both prevents first contact.
The actual Moser flow in the enclosed slab then reaches the
genuine E79 collar and supplies full curvature and relative
primitive transport by Cartan's formula. [E109 exact strip checks](RETURN_E109_STRIP_HOLONOMY_20261201.md)

## Necessary volume drift on both walls

The positive wall density is \(\mathfrak m_{u,K}=\gamma\wedge b\)
in the orientation \(dt\wedge dx\wedge dy\), because
\(\mathcal G^2/2=dK\wedge\gamma\wedge b>0\).
Also \(\iota_{X_\sigma}\mathfrak m=\sigma b\), so it is locally
invariant and \(\int_Z X_\sigma\varphi\,\mathfrak m
=\sigma\int_{\partial Z}\varphi b=0\) for the allowed relative
corrections. Its probability normalization is in (6). Set
\[
 V_{\rm lit}=\int_Z dt\wedge dx\wedge dy,\qquad
 \mathcal H(u,K)=\int_Z a_{u,K}\wedge b_{u,K},\qquad
 \mathcal V(u,K)=\tfrac12\big(\mathcal H(u,K)+K V_{\rm lit}\big).
\]
Then
\[
 \partial_K\mathcal V=\int_Z\mathfrak m>0,\qquad
 \partial_u\mathcal V=-\int_Z\beta|_K\wedge b.                            \tag{10}
\]
Indeed radial differentiation of \(\mathcal H\) gives
\(2\int_Z\gamma\wedge b-\int_{\partial Z}a\wedge dt\).
The \(d_Z n\) term vanishes after integration since \(n=0\) on
the boundary. The boundary integral equals \(V_{\rm lit}\)
by the literal boundary primitive. The parameter boundary terms
in the variation of \(\mathcal H\) vanish by (1) and the fixed
lateral primitive. Combined with (3) this gives the signed identity
\[
 \int_Z D_\sigma\,\mathfrak m_{u,c_\sigma}
        =\sigma\,\frac d{du}\mathcal V(u,c_\sigma(u)).                   \tag{11}
\]
A margin \(m\) requires a right hand side at least
\(m\int_Z\mathfrak m\). At any parameter a nonpositive signed drift
rules out strict sign by any relative gauge. Thus \(\mathcal V\)
must decrease on the lower wall and increase on the upper wall.
Its radial range on the allowed interval gives a necessary
signed width test. One can prescribe mean slopes by inverting
\(\mathcal V(u,\cdot)\) within this range, subject to the two
widths' monotonicity and physical constraints. That enforces
only one measure test in (6). E70 fixes flux on the marked
original cut, and (10)–(11) use the two auxiliary walls.

Subtracting the two radial values in (10) identifies the
difference with the symplectic volume
\(\int_{[c_-(u),c_+(u)]\times Z}\mathcal G_u^2/2\) of the
physical slab. Hence two strictly inward walls must give
strictly increasing slab volume. More precisely its rate is
at least \(m\big(\int_Z\mathfrak m_{u,c_-}+
\int_Z\mathfrak m_{u,c_+}\big)\) for a common margin \(m\).
This provides a combined endpoint obstruction if the permitted
receiving slab lacks the requisite volume, in addition to each
separate signed test in (11).

## Supported obstruction in a literal product

In a literal exact band take a transverse circle of radius
\(a_*>0\) inside \(Z\) and choose \(K=c\) strictly inside one
\(\kappa=0\) radial collar off the central cut. In a thin tube
use \(k=K-c\), \(v_*=r_\perp-a_*\), \(t\), and the circle coordinate
\(\phi\). Rotate \((k,v_*)\) by \(\pi/2\) near the tube core, fading
to zero near the tube boundary, while fixing \(t,\phi\).
Choose the angle dependent only on \(k^2+v_*^2,t,u\), zero near
the parameter joins and stationary near a chosen \(u_*\).
The opposite angle gives the inverse. Pullback of \(K\,dt+\eta\)
gives an exact positive path, literal on all collars and the
central cut. With \(g_0=0\) and all varying support in
\(\{\kappa=0\}\), the auxiliary flow is the identity. Choose the
wall \(c_\sigma(u)\) to pass through \(c\) at \(u_*\).

At the quarter turn the curvature is
\(dt\wedge dv_*+(a_*+k)\,dk\wedge d\phi\) near the core.
The wall characteristic on \(v_*=0,t=t_*\) is
\(X_\sigma=\sigma\partial_\phi/a_*\). Its positive elapsed
period \(2\pi a_*\) rules out an exact unit clock. Now add
\(b_*(u)Q\) to the primitive, with \(Q=d\phi\) on that core
and supported in the same free off-cut collar. Take
\(b_*(u_*)=0\) and prescribed \(b_*'(u_*)\). A narrow smooth
parameter bump keeps the amplitude small enough for positivity
with arbitrarily chosen derivative. At \(u_*\) the curvature
is unchanged and \(\beta=-b_*'(u_*)Q\) in the stationary
product. If \(-\sigma b_*'(u_*)/a_*>\rho_\sigma'(u_*)\),
the period of \(p_\sigma\) is negative and (4) fails.
To retain a positive mean at \(u_*\), choose
\(Q=\chi_1d\phi-C\chi_2dt\) with the second bump in a disjoint
literal angular patch and choose \(C\) so \(\int_Z Q\wedge b=0\).
The second bump has \(\int_Z\chi_2dt\wedge b>0\), so this
choice exists. Equation (11) now gives mean \(\rho_\sigma'\)
while the individual closed period still fails. The two
opposite wall signs can be realized simultaneously in disjoint
radial collars by the separate choices of \(b_*'\).
The example tests what follows from local exact positivity,
fixed collars and central flux. It does not evaluate any
orbit or sign on the frozen E64/E70 path.

## First missing native data

E104 and E107 supply the geometry, held jets, joins and sorting
certificates. The first missing input on the active middle transition
is an actual jointly smooth E64/E70 holonomic primitive with spatial
and parameter derivatives on the compact physical trial collar,
together with the \(\Psi_u\) maps and derivatives. These determine
the auxiliary flow and its derivatives, \(\gamma,b,\beta\), and both
wall fields. A favorable pointwise enclosure of the two signed
defects would suffice. A traversing test needs full hits, their
times and marked maps, all free-gap scalar integrals and the
admissible side germs. The general test needs a bound for the
relative measure costs, or an exhibited obstructing chord or
period. The volume drift supplies a necessary check with the
same inputs. The qualitative E64 construction, fixed E70 cut
flux and E107's finite open passages leave these quantities
unevaluated. E40 and E41 remain held. [E64 path output](RETURN_E64_BAND_PATH_20261201.md#relative-formal-homotopy-and-parametric-passage)
· [E104 missing coefficient data](RETURN_E104_FACE_STRIPS_20261201.md#evaluation-on-the-original-e64e70-middle)
· [Sole register](../REGISTER.md)
