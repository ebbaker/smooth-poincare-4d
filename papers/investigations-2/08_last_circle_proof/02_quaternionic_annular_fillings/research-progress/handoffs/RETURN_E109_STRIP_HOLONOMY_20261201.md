# QAF-E109 · Relative characteristic transport on a middle face strip

1 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Bounded analytical replay under B23 on
**43da255e4eda** and the R43–R44 working files. The [R45 request](REQUEST_R45_E109_20261201.md)
is **514de3401786** and designates gpt-6.2-sol/ultra dispatch. Exact serving
variant and effort are unavailable. Inputs are [E95](RETURN_E95_SURFACE_TRANSPORT_20261201.md)
**a456cba3e7f2**, [E104](RETURN_E104_FACE_STRIPS_20261201.md) **9cdda8f98c42**,
[E107](RETURN_E107_GRID_PASSAGES_20261201.md) **77e3a8df6d68**, the
[side-face manuscript](../../manuscript/side_face_flux.tex) **5100b72876d4**
and the [parallel entry note](../../notes/INVESTIGATIONS_1_ENTRY_TOOLS_FOR_QAF_20261201.md)
**6176e679befe**. The replay uses smooth real positive-square data and no
numerical surrogate.

On a traversing disk-foliated strip the pulled-back curvature becomes
the incoming disk form in characteristic coordinates. The coordinate
change carries a prescribed far-face map. A relative comparison of
two strips requires equality of the marked holonomy at every path
parameter, plus the primitive chord and full collar jet checks for a
common gauge. E95's literal shear has explicit nontrivial holonomy,
also in a supported version preserving both face collars. The side
leakage and speed-deficit estimates hold on the same physical ball.

## Curvature and the exact face map

Keep the smooth oriented twice-punctured minus Miller–Schupp specimen,
the E38 exterior, the E57 ball in the E59 first inlet, and the unamended
E64/E70 real exact path \(A_v\) from the ball to the native primitive.
Use \(u=1-v\), \(F_v=d_xA_v\), \(I=r^2/2\), \(I_0=(1/128)^2/2\), and
the E59 orientation \(dI\wedge dt\wedge dx\wedge dy>0\). Work on a smooth
embedded trial strip \(j_u:[\ell_-,\ell_+]\times D\to Q\) with smooth
collar extensions, a disk \(D\) oriented by its positive curvature, and
joint strict radial clearance in the actual first box. The pole, end,
attachments, comparison center \(J\), rounded \(C\), later physical slot
and both curved restrictions \(\eta\mp I_0da_b\) lie outside the trial
support. Use \(\ell\) for the strip coordinate, distinct from path
parameter \(u\) and from physical elapsed side time.

Let \(\Omega_u=j_u^*F_{1-u}=\omega_{u,\ell}+d\ell\wedge\beta_{u,\ell}\),
with \(\omega_{u,\ell}>0\) on every disk. Closedness gives
\(\partial_\ell\omega=d_D\beta\). The unique characteristic with unit
strip speed is \(R_u=\partial_\ell+X_{u,\ell}\) with
\(\iota_X\omega=-\beta\); evaluating that equation on \(X\) also gives
\(\beta(X)=0\). Its leaf ODE is \(dz/d\ell=X_{u,\ell}(z)\). Full traversal
is an additional premise on a compact strip. A sufficient condition is
\(\beta|_{T\partial D}=0\), which makes the side invariant on the closed
disk. For a smaller launch disk one can instead verify that its entire
flow and its reverse from the image stay in the extended disk product.
Strict positivity on disks gives transversality to the two \(\ell\)-faces
and does not itself exclude departure at the lateral side.

For full disk traversal write \(\phi_{u,\ell}\) for the transport from
\(\ell_-\) to \(\ell\) and \(H_u=\phi_{u,\ell_+}\). The map
\(G_u(\ell,z)=(\ell,\phi_{u,\ell}(z))\) satisfies

\[
 G_u^*\Omega_u=\operatorname{pr}_D^*\omega_{u,\ell_-}.
\]

Indeed \(G_{u*}\partial_\ell=R_u\) kills the mixed component, while
\(\partial_\ell(\phi_{u,\ell}^*\omega_{u,\ell})
=\phi_{u,\ell}^*(d_D\beta+d_D\iota_X\omega)=0\). In particular
\(H_u^*\omega_{u,\ell_+}=\omega_{u,\ell_-}\). The same equalities hold on
any verified traversing smaller footprint with its transported images.

To compare to a reference strip \(u=u_0\) with fixed face labels,
suppose the lower disk forms already coincide. The unique
slice-preserving map \(K_u(\ell,z)=(\ell,k_{u,\ell}(z))\) with
\(K_u^*\Omega_u=\Omega_{u_0}\) and \(k_{u,\ell_-}=\mathrm{id}\) has
\(k_{u,\ell}=\phi_{u,\ell}\phi_{u_0,\ell}^{-1}\). A map preserving
the curvature sends characteristics to characteristics, and the
slice-preserving condition fixes their unit strip speed. Therefore
the far-face map of this comparison is **\(H_uH_{u_0}^{-1}\)**. For
specified nonidentity face maps \(a_-,a_+\), the corresponding test is
\(a_-^*\omega_{u,\ell_-}=\omega_{u_0,\ell_-}\) and
\(H_u a_-=a_+H_{u_0}\). Necessity of the holonomy identity holds even
for a curvature-preserving reparametrization that changes the strip
coordinate in the interior, since it still sends the same marked
endpoints along each characteristic. If the strip tensors already
agree on both anchored face collars, the identity at the faces and
uniqueness of the ODE give identity on these collars. Prescribed
lateral collars require their own such agreement. If the aim is a
mixed-free form in the original marked coordinates at both ends, the
reference holonomy is the identity. In the relative comparison the
reference may have nontrivial holonomy.

For an E104 wall with \(\iota_{Y_P}G=-dP\), the restriction of \(Y_P\) is
also characteristic. If the strip is directed so that
\(a=d\ell(Y_P)>0\), its physical characteristic time is \(d\ell/a\),
even after straightening. Thus the parallel note's chord test for
\(p+Y_P f\ge m\) reads
\[
 f_+\bigl(H_u(z)\bigr)-f_-(z)\ \ge\
   \int_{\ell_-}^{\ell_+}\frac{m-p}{a}
                      (\ell,\phi_{u,\ell}(z))\,d\ell .
\]
Use the reverse order if the prescribed orientation runs the other
way. The adjoining strip must use the same scalar value at the actual
face point. Straightening leaves both the clock factor and anchored
signed integral to be checked. [E104 wall tests](RETURN_E104_FACE_STRIPS_20261201.md#individual-chords-anchors-and-smooth-patching)
· [Parallel interface inequalities](../../notes/INVESTIGATIONS_1_ENTRY_TOOLS_FOR_QAF_20261201.md#one-set-of-boundary-values-across-the-middle-strips).

## Relative primitive and gauge jets

For \(\lambda_u=j_u^*A_{1-u}\) let \(S_{u,\ell}(z)\) be the integral of
\(\lambda_u\) along the characteristic from \((\ell_-,z)\) to
\((\ell,\phi_{u,\ell}z)\). Since \(\iota_{R_u}d\lambda_u=0\), variation
of the integral gives \(G_u^*\lambda_u=\lambda_{u,-}+dS_{u,\ell}\), with
the lower form pulled back from \(D\). In particular
\(d_D S_{u,+}=H_u^*\lambda_{u,+}-\lambda_{u,-}\). When the face
holonomies and face primitives match those of the reference, the
difference \(S_{u,+}-S_{u_0,+}\) is constant on the connected disk.
The closed discrepancy \(K_u^*\lambda_u-\lambda_{u_0}\) is exact on a
disk times interval. If the full discrepancy already vanishes on the
two open face collars, its potential is zero on both after one
normalization precisely when this constant is zero.
If a held side connects the two faces and the discrepancy vanishes on
that connected collar, its joining chord already fixes the constant.
For patches joined into a noncontractible strip union, exactness also
requires the closed discrepancy's integrals along the union's loops
to vanish. Neither leafwise areas nor equality of holonomies supplies
these relative conditions in general.

For a prescribed family of reparametrized embeddings \(\widetilde j_u\)
let \(V=\partial_u\widetilde j_u\) at fixed material label and take the
correction to an existing gauge \(f^0\). Its required full spatial
covector on the strip is \(\zeta=\dot A_{1-u}-\iota_VF_{1-u}-d_x f^0\),
with dot the forward \(v\)-derivative. Cartan's formula gives

\[
 \partial_u\widetilde j_u^*F_{1-u}=-d(\widetilde j_u^*\zeta),\qquad
 \partial_u\widetilde j_u^*A_{1-u}
  =-\widetilde j_u^*\zeta+d\bigl[(A_{1-u}(V)-f^0)\circ\widetilde j_u\bigr].
\]

The first equality is E95's mixed test on the full strip. If the
restriction is written \(B\,d\ell+d_Dg_\ell\) by solving on each disk,
the missing identity is \(d_D(B-\partial_\ell g_\ell)=0\). Closedness
is sufficient for a tangential potential on the disk product. On held
collars requiring a zero added gauge, the *ambient* \(\zeta\) must vanish
on their open sheet germs. Between distinct anchored components its
directed integral along a material chord must equal the prescribed
scalar difference, zero for two zero anchors. Equivalently the
primitive action derivative includes the displayed endpoint term.
A tangential primitive match alone gives no normal jet. With the full
jet and scalar anchor conditions, integrate tangentially from an anchor
and add the normal linear component of \(\zeta\) in a smooth tubular
extension across the closed strip. Use cutoffs equal to one near its
nonzero jets and supported away from held collars, with the same literal
germs at parameter ends. Compact clearance, smooth extensions across
the edges and compatibility with neighboring prescribed jets are needed
for one supported physical scalar. [E95 full relative jet](RETURN_E95_SURFACE_TRANSPORT_20261201.md#the-full-relative-surface-jet-and-boundary-action)
· [E107 multiple anchors](RETURN_E107_GRID_PASSAGES_20261201.md#full-jets-additional-anchors-and-relative-primitive).

## E95 literal shear and the scope of the trial

On the E101 true native reference interval, a compact flat strip in
the E59 regular inlet is already an actual cleared example. With the
true flow used for its reference embedding the restriction is
\(dx\wedge dy\), the marked holonomy is the identity, and the relative
covector for that actual motion vanishes. This certifies the true
interval and provides its reference data. It gives no estimates on
the active E64 middle. [E104 reference interval](RETURN_E104_FACE_STRIPS_20261201.md#fixed-geometric-data-and-conventions).

In the actual literal stationary source germ \(A=I\,dt+\eta\), E95
instead proposes \(j_u(\ell,x,y)=(I_0+\varepsilon q(u)x,\ell,x,y)\).
All curvatures on disks are \(dx\wedge dy\), while
\(\beta=-\varepsilon q\,dx\), \(X=-\varepsilon q\partial_y\). On
the padded substrip of launches that stay inside the physical product,
\(H_u(x,y)=(x,y-\varepsilon q(u)(\ell_+-\ell_-))\). One must allow the
lateral footprint to slide for this uncut shear. Its characteristic
action is \(I_0(\ell_+-\ell_-)+\varepsilon q(u)x(\ell_+-\ell_-)/2\),
whose differential agrees with the endpoint primitive difference
\(H_u^*\eta-\eta\). The trial fails the E95 mixed test where \(q'\ne0\).

In the same literal product one can test both face anchors with the
same shear supported in the interior. Replace the displacement by
\(\varepsilon q(u)\vartheta(\ell)h(x,y)\), where \(\vartheta\) is a
smooth interior time bump of nonzero integral and \(h=x\) on a padded
interior disk, smoothly cut off to zero in the lateral collar. The
embedded graph and all tracked labels have both radial margins for
small \(\varepsilon\). The physical primitive and path are unchanged.
Now \(\iota_X(dx\wedge dy)=\varepsilon q\vartheta\,d_Dh\); the field
fixes the lateral collar and has full disk traversal. The exact far
map is the time-\(\varepsilon q(u)\int\vartheta\) map of the fixed field
with contraction \(d_Dh\). On the padded interior it translates \(y\)
by \(-\varepsilon q(u)\int\vartheta\). Both face germs are literal,
yet fixed holonomy fails wherever this translation is nonzero compared
to the reference. In the stationary primitive the required gauge
covector of the proposed motion pulls back as
\(-\varepsilon q'(u)\vartheta h\,d\ell\), so its mixed derivative
also fails where \(q'\,d_Dh\ne0\). If instead one chooses displacement
\(\varepsilon q(u)\vartheta(\ell)\) constant across a smaller disk with
only its two face collars anchored, \(\Omega_u\) and \(H_u\) are already
fixed but the primitive chord changes by \(\varepsilon q(u)\int\vartheta\).
This checks independence of the relative chord test for disconnected
anchors. These are calculations of proposed sheets where the original
form is literal. The actual active middle remains unmeasured. Its strip
would need a measured positive disk restriction, a traversing normalized
field, compatible marked holonomies and the relative gauge jets.
[E95 shear](RETURN_E95_SURFACE_TRANSPORT_20261201.md#obstruction-to-joining-only-leafwise-tests).

## Fixed-x side leakage and speed defect

At fixed \(x\) the physical side field on the original E57 ball preserves
\(\mu_x=h\,dI\,dt\,dy\), with density-weighted components
\((q,-p_y,p_t)\). Use the guard radii \(j_-<j_+\) strictly inside the
original two tested radial faces and keep the literal \(y=a,b\) rims.
The incoming flux measure is exactly \(dI\,dT\). The smooth map from a
first reached radial-face point back to its lower entry exists locally
by lower transversality, even when the radial contact grazes. Its
absolute area Jacobian is \(|q|\), by invariance of
\(\iota_Z\mu_x\), whose restriction to that face is \(q\,dt\wedge dy\).
At first contact the radial component is outward or zero. The area
formula on the reached subsets therefore bounds the measure of these
failed launches by \(\int([q(j_+)]_++[-q(j_-)]_+)\,dt\,dy\); grazing
has zero projected area even if the grazed subset of a face has positive
area. On either whole guard face Stokes gives \(\int q\,dt\,dy=0\),
since its boundary sees the literal primitive with fixed \(I,x\).
This converts the outward flux to half the sum of the two absolute
face integrals. The full relative calculation keeps both signs.

For labels still strictly inside through \(H>b-a\), integrate
\((1-p_t/h)_+\) along the true elapsed-time flow. Its integral on
each such label is at least \(H-(y(H)-a)\ge H-(b-a)\), including
when \(y\) turns. The disjoint incoming tubes pull \(\mu_x\) back to
elapsed time times incoming area. Thus, writing \(A_x(H)\) for the
area still in the guard slab at \(H\) before any face hit,
\[
 (H-(b-a))A_x(H)\le\int_{[j_-,j_+]\times J_t\times[a,b]}
                                (h-p_t)_+\,dI\,dt\,dy .
\]
The alternative volume bound is \(H A_x(H)\le\mu_x(\mathrm{slab})\).
Taking their minimum and adding the two escape terms bounds the area
of labels without a strict guard return by \(H\). This is the side
version of the parallel note's positive speed deficit with its own
invariant density and guard-face losses. The fixed \(x\) estimate
does not directly control a one-dimensional launch in \((I,T)\).

The manuscript's transverse comparison supplies that step. The
launch disk has area \(\pi r^2\) in \(dI\,dT\) for the stated Euclidean
norm in the unscaled physical coordinates. A rescaled metric would
require its area conversion in the first inequality and consistent
conversion of radial and upper overshoot distances in the second.
If the bad area is strictly smaller, a good seed in the disk reaches
the upper section by \(H\), retaining at least \(d_g\) margin from
each original radial face. Following it a further \(\gamma\) in the
actual straight upper rim raises \(y\) by \(\gamma\) and leaves \(I,t\)
fixed. The Grönwall bound \(r e^{K(H+\gamma)}<\min(d_g,\gamma)\) for
the actual field then precludes an original radial contact of the
target and forces its upper hit, with the literal time faces invariant.
No such guard estimate or jet bound has been evaluated on the frozen
core, and the upper-arc derivatives and inverse budgets remain separate.
[Side-face estimate](../../manuscript/side_face_flux.tex)
· [Parallel native speed deficit](../../notes/INVESTIGATIONS_1_ENTRY_TOOLS_FOR_QAF_20261201.md#an-integrated-native-speed-deficit-that-can-certify-full-return).

The replay certifies the strip reduction with traversing and relative
hypotheses, rejects the doubly anchored literal shear as a material
strip, and confirms the side estimates. It provides no full middle
bridge or core side-return result on the unamended E64/E70 member.
E40 and E41 remain held. [Sole register](../REGISTER.md).
