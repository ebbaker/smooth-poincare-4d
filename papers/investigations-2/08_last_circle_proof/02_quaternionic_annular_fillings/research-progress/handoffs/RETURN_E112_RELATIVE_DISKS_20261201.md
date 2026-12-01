# QAF-E112 · Relative disk suspensions and the two signed widths

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI
Codex assistance. Bounded analytical E112 under B23 on checkout **634f5a9a4d50**.
Exact serving variant and effort unavailable. Inputs were [R45/E109](RETURN_E109_STRIP_HOLONOMY_20261201.md)
**f5270d2d8ebe**, [grid passages](../../manuscript/grid_passages.tex) **196cd8dd68c8**,
[E107](RETURN_E107_GRID_PASSAGES_20261201.md) **77e3a8df6d68**,
[E101](RETURN_E101_LAYERED_MIDDLE_CELLS_20261201.md) **23ccf43b0886**,
[E95](RETURN_E95_SURFACE_TRANSPORT_20261201.md) **a456cba3e7f2**,
[E64](RETURN_E64_BAND_PATH_20261201.md) **9df6b9b43784**, and
[E70](RETURN_E70_ISOFLUX_PATH_20261201.md) **4b76a0d54311**.

A normal graph in a cleared symplectic collar can correct the marked far-face
map of a traversing disk strip. With both face germs and a connecting held side,
the relative primitive normalization follows from the full zero jet on that
connected anchor. The correcting Hamiltonian must fit both available normal
widths. The side-normalized action of its endpoint gives a necessary signed
integral bound on those widths. A pair of opposing suspensions passes the full
test on a whole disk strip during the true E101 native interval. The proposed
extension through the active E64 middle remains conditional on the physical
strip data below.

## Setup on the same physical band

Keep the smooth oriented twice-punctured minus Miller–Schupp specimen, E38
native exterior \(A'\), same E57 ball \(B_U\) in the E59 first inlet and original
flat-normalized E70 path \(A_v\) from \(B_U\) to \(A'\). Write \(u=1-v\),
\(I=r^2/2\), \(I_0=(1/128)^2/2\), and use the positive orientation
\(dI\wedge dt\wedge dx\wedge dy\) and the smooth real positive-square curvature
\(F_v=d_xA_v\). Keep the full rounded \(C\), center \(J\), pole and end, both
attachments and cap germs, literal E59 face and side germs, curved restrictions
and later slot outside the support. For a candidate extension of a chosen
passage, use the E107 buffered material product and its trial map \(J_u\).
Use its previously installed physical gauge \(f_u^0\) as base, or the E107
augmented gauge wherever its old passage agrees with the trial map. With
\(V=\partial_uJ_u\circ J_u^{-1}\) put

\[
 \lambda_u=J_u^*A_{1-u},\quad G_u=d\lambda_u,\quad
 \alpha_u=J_u^*(\dot A_{1-u}-\iota_VF_{1-u}-d_xf_u^0),\quad
 b_u=J_u^*(A_{1-u}(V)-f_u^0).
\]

The dot is the forward \(v\) derivative. Thus
\(\partial_u\lambda_u=-\alpha_u+d b_u\). If reusing an old passage as a
collar anchor, first make the trial track agree there with its verified motion
or check the correction jet there directly. The reference \(J_u\) from the
initial E107 construction agrees with the cells and need not follow the
subsequently corrected passage.

## A suspension for a prescribed strip

Let \(j_u:[l,r]\times D\to\mathcal Q\) be a jointly smooth family of embedded
trial strips in the cleared interior, with extensions across their faces and
side. Here \(\mathcal Q\) is the E107 material product and \(D\) is a closed
disk. Require \(j_u^*G_u=\sigma_{u,\ell}+d\ell\wedge\beta_{u,\ell}\) with
\(\sigma_{u,\ell}>0\) and full disk traversal for
\(\partial_\ell+X_{u,\ell}\), where
\(\iota_X\sigma=-\beta\). Write \(K_{u,\ell}\) for the transport from \(l\),
\(H_u=K_{u,r}\) and \(\omega_u=\sigma_{u,l}\). The equivalent footprint
with movable side is the image of a chosen launch disk under this transport,
provided the entire forward and reverse charts fit. If one prescribes a
nested radius instead, say the side is \(\rho(z)=R(u,\ell)\), traversal on
that side requires \(\partial_\ell R=d\rho(X)\) at every boundary point.
Area matching of the disks alone does not imply this side equation.

In the characteristic coordinates \((\ell,z)\mapsto j_u(\ell,K_{u,\ell}z)\)
the form is \(\omega_u\). Extend these coordinates normally to obtain an
embedding \(T_u(p,\ell,z)\) with

\[
 T_u(0,\ell,z)=j_u(\ell,K_{u,\ell}z),\qquad
 T_u^*G_u=dp\wedge d\ell+\omega_u . \tag{1}
\]

To construct it, first choose the normal vector \(N\) along the zero section
so that \(G_u(N,\partial_\ell)=1\) and \(G_u(N,T_zD)=0\), interpreting both
tangents in characteristic coordinates. The first pairing is possible by
nondegeneracy and the second can be imposed by subtraction within the
symplectic disk plane. This makes a normal parametrization match the full
tensor of (1) at \(p=0\). Fiber contraction in \(p\) gives a primitive of
the difference that vanishes there as a full covector. The interpolating
forms remain symplectic on a smaller tube by joint compactness. The Moser
flow of the negative primitive fixes the zero section and gives (1).
Apply this on an extended chart and restrict to the compact strip. The
construction is smooth in \(u\) and can be stationary on stationary material
germs. This is the local relative argument of Cannas da Silva, revised January
2006, §7.3, Theorem 7.4, p. 45, with equality of the full tensors on the
compact strip established by the choice of \(N\). [Author-hosted primary text](https://people.math.ethz.ch/~acannas/Papers/lsg.pdf#page=53)

Choose a compactly contained correction window \(L\Subset(l,r)\) clear of
cell and protected passage tracks on the support. Measure allowed signed
widths \(w_-,w_+>0\) so that the images by \(J_uT_u\) of the corresponding
normal intervals are in the original free physical band. In (1) \(p\) is a
symplectic normal coordinate, which need not be the physical \(I-I_0\).
For instance a verified bound \(|\partial_p(I\circ J_uT_u)|\le M\) on a
chart tube gives a strict radial test \(M|p|<\min(d_-,d_+)\) using the
two physical radial margins \(d_\pm\) of its zero section. Lateral, held-set
and chart margins have to hold concurrently. Direct displaced-image
enclosures give sharper widths and can retain the asymmetry.

The graph \(p=h_u(\ell,z)\) has full pulled-back curvature
\(\omega_u+d_Dh_u\wedge d\ell\). Thus its characteristic is
\(\partial_\ell+X_{h_u}\) with the convention \(\iota_{X_h}\omega_u=d_Dh\).
Require \(h_u\) supported in \(L\times\operatorname{int}D\). All disks are
positive, the side collar is invariant, and the compact disk ODE traverses
in both directions. A smaller protected side or overlap is preserved when its
characteristic saturation misses the support and the marked label comparison
already agrees there. If \(C_u\) is the time map of \(h_u\) in characteristic
coordinates, the total marked map in the original trial coordinates is
\(H_u C_u\).

For incoming and outgoing required maps \(a_{u,-},a_{u,+}\) from the
reference parameter \(a\), take \(h_a=0\) and require
\(a_{u,\pm}^*\sigma_{u,\ell_\pm}=\sigma_{a,\ell_\pm}\). The necessary
correcting map and its order of composition are

\[
 C_u=H_u^{-1}a_{u,+}H_a a_{u,-}^{-1}. \tag{2}
\]

It preserves \(\omega_u\). On a uniform open lateral collar it must equal
the identity for this supported suspension. If the maps in (2) depend smoothly
on \(u\) and \(C_a=\mathrm{id}\), conjugating by \(a_{u,-}\) identifies the
family with a smooth symplectic path for \(\omega_a\). Traverse this path from
\(a\) to \(u\), then conjugate back by the fixed \(a_{u,-}\) for that traversal.
Its generating contraction is a closed disk one-form vanishing near the
boundary. It has a unique primitive zero on the connected boundary collar.
This gives a smooth compactly supported Hamiltonian \(\mathcal H_{u,s}\) on
\((D,\omega_u)\) for \(s\in[0,1]\). When the material maps and forms are
stationary on parameter end germs the traversed path can be made stationary
there as a function of \(u\), by freezing the path endpoint inside those
germs. The resulting initial Hamiltonian is zero there if the initial
correcting map is the constant identity. A smooth clock \(s(\ell)\) going from
zero to one inside \(L\) gives \(h_u=s'(\ell)\mathcal H_{u,s(\ell)}\).
The strict support and width test is

\[
 -w_-(u,\ell,z)<s'(\ell)\mathcal H_{u,s(\ell)}(z)<w_+(u,\ell,z) . \tag{3}
\]

For constant lower bounds \(d_\pm\) for the allowed widths in a window of
length \(|L|\), a simple sufficient test is
\(\sup[\pm\mathcal H]_+<(|L|-\epsilon)d_\pm\) for some
\(0<\epsilon<|L|\), using a nonnegative bump clock with integral one and
maximum below \((|L|-\epsilon)^{-1}\). These inequalities are for one
specific generating path. Equation (2) or existence of a generator alone
does not give (3).

## Relative jets, periods and a necessary width comparison

Now match the corrected strip to the initial one by characteristic
transport starting with \(a_{u,-}\). This preserves the whole curvature by
E109, including the mixed pairs. Equation (2) gives \(a_{u,+}\) at the far
face. Throughout the two face collars, equality to the prescribed label
germs requires their own equality to this transport. When the prescribed
collar comparison already identifies the forms and agrees at the face,
uniqueness of characteristic transport gives the collar equality.
The lateral and corner maps require the corresponding check throughout
each retained germ. Denote the resulting material embeddings by \(k_u\).

The required ambient differential of the extra material gauge on \(k_u\)
is \(\zeta_u=\alpha_u-\iota_{\partial_u k_u}G_u\). Cartan's formula gives

\[
 \partial_u(k_u^*G_u)=-d(k_u^*\zeta_u),\qquad
 \partial_u(k_u^*\lambda_u)
 =-k_u^*\zeta_u+d\bigl[b_u\circ k_u+\lambda_u(\partial_u k_u)\bigr]. \tag{4}
\]

The closed tangential restriction has zero loop periods on the disk product.
The ambient \(\zeta_u\) must be zero on open germs of each collar requiring
zero extra gauge. In particular equality of pulled-back forms alone gives
only tangential closedness. A held side joining the two held faces makes the
anchor connected and fixes the relative constant. With disconnected anchors,
every chord between an anchor pair needs the prescribed scalar difference,
zero for two zero anchors. By (4) this tests the derivative of the primitive
integral against the displayed endpoint term. If the two endpoint labels
are fixed material points the endpoint term uses only \(b_u\), giving E107's
relative action target. A disconnected two-face problem with no prescribed
side in the correction window can add a function of \(\ell\) alone to \(h_u\)
there, allowing the graph's side to move within the available chart.
The marked map is unchanged and the primitive action shifts by its integral,
spending the remaining signed widths in (3). A fixed side in that window
rules out this constant adjustment. For several patches
the potential values and full covectors must agree on all retained overlap
germs, and every closed loop in their union needs zero period.

Given these tests, integrate the tangential scalar and add the linear normal
component of \(\zeta_u\) in tubular coordinates across the closed strip.
The scalar extends smoothly up to and across the corners by using local
extensions and the collar germs. A compact cutoff can equal one near the
potential's and jet's support and vanish in every held germ. The stationary
material joins give zero additional gauge there if \(\alpha_u=0\). Pushing
forward by \(J_u\) and adding to \(f_u^0\) gives one smooth physical gauge.
Strict clearance and landing in the actual open E79 receiving set extend the
same flow to a two-sided ambient neighborhood. Along that physical flow,
\(\partial_u\Phi_u^*A_{1-u}=d[\Phi_u^*(A_{1-u}(\Xi_u)-f_u)]\) gives the
exact primitive pullback with its normal coefficient and preserves the full
curvature. Its correction vanishes on any literal held germ with zero field
and zero gauge. This adds a region to one passage whenever the proposed
footprint contains new native labels and all of these hypotheses hold on
the original path.

There is a necessary test for any fixed-disk suspension with side-normalized
Hamiltonian. Fix \(u\), let \(\theta\) be a primitive of \(\omega_u\), and
write \(S_C\) for the unique function with \(dS_C=C_u^*\theta-\theta\) and
\(S_C=0\) on the side collar. In (1), the actual primitive differs from
\(\theta+p\,d\ell\) by an exact form on the chart. For the suspension's
normalized action one consequently uses
\(S_C(z)=\int_L(h_u+\theta(X_{h_u}))(\ell,\varphi_\ell z)\,d\ell\), where
\(\varphi_\ell\) is its disk flow. Cartan's identity gives the endpoint
differential and the side condition fixes the constant. Preservation of
area and \(\theta(X_h)\omega_u=\theta\wedge dh=h\omega_u-d(h\theta)\)
give E70's action identity for this general collar. In particular,

\[
 \int_D S_C\omega_u=2\int_{L\times D}h_u\,d\ell\,\omega_u,
 \qquad
 -2\int_{L\times D}w_-\,d\ell\,\omega_u
 <\int_D S_C\omega_u<
 2\int_{L\times D}w_+\,d\ell\,\omega_u . \tag{5}
\]

The derivative and side normalization make the middle integral a property
of the marked correcting map, independent of the generator and of the disk
primitive. The latter changes the action by an exact primitive's endpoint
difference, of mean zero. This is the action normalization in Hutchings,
*Mean action and the Calabi invariant*, JMD 10 (2016), §1.1, eq. (1.3) and
the following integral, with identity near the boundary. Equation (5) uses
the physical disk area and the positive Hamiltonian contraction stated
above. It is a limit on this graph method, even if the generator is allowed
high spatial frequencies. It complements E107's unbounded signed action
realization along an individual thin arc. [Primary arXiv text](https://arxiv.org/pdf/1509.02183#page=2) · [E70 action calculation](RETURN_E70_ISOFLUX_PATH_20261201.md#characteristic-data-and-the-remaining-transport-test)

## Direct replay on the true native interval

In a strictly buffered free subproduct during the genuine E101 native
interval before sorting, use its actual reference flow with
\(G_u=dI\wedge dt+dx\wedge dy\), \(\alpha_u=0\). The material primitive
equals \(I\,dt+\eta\) up to an exact term, where \(d\eta=dx\wedge dy\).
This follows on the original E70 path by pulling back the literal native
curvature under the genuine E78 flow. The physical primitive away from the
stationary native plateau itself need not be literal. In this chart the
normal coordinate is exactly \(I-I_0\). Choose nonnegative disjointly
supported interior bumps \(\vartheta_1,\vartheta_2\) in \(t\), with the first
earlier, each of integral one. Choose \(k\) smooth and compactly supported
in the buffered transverse disk, equal to \(x+c\) on a smaller padded disk.
Put \(\delta=\vartheta_1-\vartheta_2\),
\(B(t)=\int_l^t\delta\), and \(h=e(u)\delta(t)k(z)\) for a smooth path
bump \(e\) supported strictly in the reserved native interval. The first
suspension gives the E109 shear locally, with transverse displacement
\(-e(u)\) in \(y\) on the padded plateau. The second applies its exact
inverse on the whole disk; both face collars and the side remain literal.
Require both signs of \(h\) to be strictly inside the radial margins,
which is possible for fixed bumps by taking \(e\) small. Support is away
from protected tracks and the time and disk collars.

In fact the material map on a two-sided ambient tube is explicitly

\[
 (I,t,z)\longmapsto
 \bigl(I+e(u)\delta(t)k(z),\ t,\ \varphi_k^{e(u)B(t)}z\bigr),
 \qquad \iota_{X_k}(dx\wedge dy)=d_Dk . \tag{6}
\]

It preserves the full form: the extra \(d_Dh\wedge dt\) from the radial
translation cancels the mixed pullback by the disk flow. Since the disk
flow preserves \(k\), the ambient velocity contracts with \(G_u\) to
\(e'(u)d(Bk)\) in target coordinates. The exact full material correction
is \(g_u=-e'(u)B(t)k(z)\), multiplied by a radial cutoff equal to one on
a neighborhood of the entire displaced tube. Its potentials and full jets
vanish on the anchored collars, on the parameter ends of this replay and
on any protected overlap disjoint from its support. The graph's full
primitive chord condition follows from (4), or by its connected fixed
side and identity total holonomy. As \(e\) returns to zero the entire
material map is the identity. Hence this is a verified deformation on
the whole fixed disk strip and an ambient tube within the native interval.
This replay leaves the transport after the native interval as before.

For a quantitative limit in the same literal model, choose \(k\ge0\) with
\(\int_D k\,dx\,dy>0\) and take \(e>0\) at a fixed parameter. If the first
bump is held and only the second slot \(L_2\) can be used for its inverse,
the inward width in the literal normal must satisfy
\(e\int_D k\,dx\,dy<d_-|L_2|\int_D dx\,dy\) for a constant allowed inward
width \(d_-\), by (5). One can fit the first bump into the outward width
and fail this test by choosing the second slot short enough. The reversed
amplitude exchanges the two signs. This example restricts the second
suspension to a fixed-footprint normal graph with held side; it makes no
claim about unrestricted strip deformations elsewhere.

## Evidence limit on the active middle

The branch numerics directory has intake guidance only. E64 constructs the
positive relative path by a parametric theorem and supplies no active-middle
coefficients or enclosures for a strip adjoining a certified passage. E109
supplies the true native interval and a literal trial. To run (1)–(5) across
the active middle, the first missing inputs are a jointly cleared trial
footprint with positive disk pairing and complete characteristic transport,
its actual marked far and side maps, and its allowed normal widths away from
the protected tracks. The full anchored jets and primitive tests remain part
of the same acceptance check. The explicit native replay uses the original
member, and E112 provides a conditional regional extension criterion. The
larger active-middle face strip, a common transport of the full residual,
and E40/E41 remain open. [Sole register](../REGISTER.md)
