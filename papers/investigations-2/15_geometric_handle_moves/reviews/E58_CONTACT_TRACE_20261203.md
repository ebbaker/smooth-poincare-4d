# SP4-GHM-E58 · Relative homotopy of the trimmed contact trace

3 December 2026 UTC. Prepared for Edward B. Baker III with OpenAI Codex
assistance. Bounded E assignment. The selected E routing and the
explicit helper launch were GPT-6.2 Sol/ultra, as checked in the lead's
launch record. Serving model, effort and tier are unavailable
independently. Input checkout
`ca6f0cb2c713ae3720c8c4272a6b0d7b8e0ae1c7`. Input SHA-256 prefixes are
E40 `b2add100ca42`, E47 `5b58975fb836`, E56 `07f210f23658`,
E57 `aaf5dedefe70`, and the integrated relative-loop manuscript
`689b5bf97964`. Work is in the smooth oriented finite-stage model with
the original parametrized core, protected collar \(K\) and actual exchange
maps. [E40](E40_PLUMBING_LOOP_20261203.md) ·
[E47](E47_SINGLE_CORE_SURGERY_20261203.md) ·
[E56](E56_BRAID_CORE_CONTACTS_20261203.md) ·
[E57](E57_BRAID_CONTACT_REPLAY_20261203.md)

**Disposition.** The test for a coherent homotopy of exterior maps has
two stages. The degree-two obstruction is a pair of linking vectors
between preimages of the first-birth factors and the stationary contact
trace in the fixed parameter space. If both vectors vanish, the
degree-three obstruction is a well-defined element of a rank-five
subgroup of \(\pi_3\) of the dual exterior. The preceding calculations
in E40, E56 and E57 specify the endpoints and the shared germs, but the
linking vectors and conditional degree-three class have not been
evaluated. These are obstructions to a homotopy of maps with the agreed
collars held. The smooth embedding comparison of E47 remains open.

## One parameter space through all contacts

In the conventions of E56 use the moving second core of
\(\gamma(t)=ZQ_t^{-1}R^{-1}i\). Pull the entire calculation back by
\(Z^{-1}\). Write \(F:S^2\times I_t\to M_3\setminus K\) for this
unconjugated core trace, so its endpoints are the actual parametrized
\(T\) and \(A\). The stationary \(U_2\) pulls back to \(C=C_3\),
the competing trace becomes \(R^{-1}F\), and \(F\) misses the literal
\(N_2\) and its fixed collar. The two traces agree near both end images
and on the preimage of a common neighborhood of \(C\). The first
statement here uses the collared old plumbings, as in E57. The last
uses the actual fixed region of \(R\), in the coordinates before
conjugation. [E40 path](E40_PLUMBING_LOOP_20261203.md#an-actual-loop-from-the-cancellation-algebra) ·
[E36 exchange placement](E36_TWO_BIRTH_EXCHANGES_20261202.md#choose-a-shared-birth-connector)

Make \(F\) transverse to \(C\) as a map on the total three-dimensional
parameter space \(\Sigma=S^2\times I_t\), with the given transverse end
frames fixed. A small time-dependent ambient perturbation of
\(Q_t^{-1}\) off \(K,N_2\) achieves this, with support disjoint from
small end intervals. Such a perturbation is allowed in the original
relative diffeomorphism path. Apply the same perturbation before
postcomposing by \(R^{-1}\), retaining the literal coincidence near
\(C\). Transversality of the total map is compatible with critical
times of the projection of the contact set to \(I_t\).

The contact set \(\mathcal L=F^{-1}(C)\) is a smooth, compact, properly
embedded 1-manifold. Use a sufficiently small fixed-radius product
normal tube \(V\) of \(C\) inside the fixed region of \(R\). The normal
coordinate of \(F\) is a submersion along \(\mathcal L\), including
on the two end slices at their contacts. The inverse function theorem
along the compact contact set gives a normal disk neighborhood
\(T_{\mathcal L}=F^{-1}(V)\), with the end disks in the end faces.
Compactness outside a neighborhood of \(\mathcal L\) excludes any
other preimage for sufficiently small radius. This choice makes the
side cut regular for the total map. Corners on the end slices can be
retained or rounded in small common collars. Put
\[
 W=\overline{\Sigma\setminus T_{\mathcal L}},\qquad
 X=M_3\setminus(\operatorname{int}K\cup\operatorname{int}V),
 \qquad f_0=F|_W,\qquad f_1=R^{-1}F|_W .
\]
The common inverse image of the tube and a thin collar follows from
\(R^{-1}|_V=\mathrm{id}\), with the same equality in a larger open
set. Thus both end faces and a side collar of \(W\) carry the common
map. The relative calculation can use \(\partial W\), by doing it on
a slightly smaller domain when literal collars are prescribed.

At \(t=0\) the exterior slice is the literal pair of pants after
removing the three disk graphs at \(T\cap C\), with signs \(+,+,-\).
These disk graphs persist near that end. At \(t=1\) the exterior slice
is a disk, with one positive contact. The four endpoints of
\(\mathcal L\) give one arc through both end faces and one arc returning
to the \(t=0\) face, plus \(c\) circles. The through arc starts at a
positive contact and ends at the final positive contact. The other arc
joins the opposite-sign start contacts. This follows from the induced
orientation on the boundary of the contact 1-manifold. The side
annuli of the two arcs join the pants and disk into one boundary torus.
Each contact circle contributes a further boundary torus. The
complement \(W\) is connected by general position off a
one-dimensional submanifold in the connected three-manifold \(\Sigma\).

The Thom sequence of \((\Sigma,W)\) has
\(H_2(\Sigma,W)=\mathbb Z^{2+c}\), generated by normal disks to the
components of \(\mathcal L\), and
\(H_3(\Sigma,W)=\mathbb Z^c\). The generator of \(H_2(\Sigma)\)
maps to the through-arc generator, with sign fixed by the coorientation.
Indeed a slice near \(t=1\) meets that arc once positively and all
other components zero times. Hence
\[
 H_1(W)=\mathbb Z^{1+c},\qquad H_2(W)=\mathbb Z^c.
\]
The first group is generated by meridians of the returning arc and
the circles. The second is generated by the circle-component boundary
tori.

## The degree-two obstruction in the actual exchange

The exterior \(X\) is simply connected. A meridian of \(C\) normally
generates its fundamental group by general position in the simply
connected uncut level. The punctured geometric dual \(A\) gives a
disk killing that meridian. Excision and Thom give an injection
\(H_2(X)\hookrightarrow H_2(M_3\setminus K)\) with image the kernel
of intersection with \([C]\). Denote the generators by
\(a,u_1,v_1,u_2,v_2\), where \(a\) is a normal push-off of \(C\) and
\(u_j,v_j\) are the oriented birth classes, all in the unconjugated
coordinates.

Let \(G=\pi_2X=H_2(X)\) by Hurewicz. The relative primary difference
of \(f_0,f_1\) lies in
\[
 H^2(W,\partial W;G)\cong H_1(W;G).
\]
It can be computed by evaluation on relative two-cycles using the
difference of the two maps glued along their common boundary, or by
their difference in the second Postnikov stage \(K(G,2)\). For each
first-birth factor \(U_1,V_1\), choose a transverse total preimage
under \(F\) and read its cooriented 1-cycle in \(\operatorname{int}W\).
Denote their integral classes by \(b_U,b_V\in H_1(W)\). They are
Poincaré dual to the pulls of the respective Thom classes. The normal
orientations are induced by the ambient and factor orientations.
This additional transversality can be arranged off the end frames
and off \(K,N_2\); the first-birth factors are disjoint from the
stationary tube and the end images.

For \(f_1-f_0\), the relative difference is
\[
 b_U\otimes(v_2-v_1)+b_V\otimes(u_2-u_1).
\]
The evaluation dual to \(u_1\) is the Thom class of \(V_1\), and the
evaluation dual to \(v_1\) is the Thom class of \(U_1\). The analogous
duality holds in the second birth. The trace \(F\) misses \(N_2\);
the ordered inverse exchange takes its first-birth contribution to the
corresponding second-birth one. The \(a\)-coordinate difference is
zero, since it is evaluated by a Thom cocycle of \(A\) supported in the
fixed old plumbing. Supports for the birth Thom classes miss the
common end and side images. This allows their two relative pullbacks
to compute the difference directly.

For an explicit evaluation of either \(b\), bound its representative
cycle by a two-chain in \(\Sigma\) and take algebraic intersections
with the returning contact arc and each contact circle. Changing the
chain changes its intersection vector by a multiple of the through-arc
coordinate, which is zero in \(H_1(W)\). The movie counts at regular
times and the net creation of a pair at one end give no such linking
calculation. A primary obstruction is possible even when \(c=0\),
because the returning arc remains. [E57 framewise calculation](E57_BRAID_CONTACT_REPLAY_20261203.md#what-an-exterior-comparison-would-have-to-establish)

## The degree-three class when the linkings vanish

Let \(P=W\times I_s\), with the boundary map given by \(f_0,f_1\)
and the shared map on \(\partial W\times I_s\). When the primary
vanishes, extend its projection to \(K(G,2)\) over \(P\).
The obstruction to extending the prescribed lift to the third
Postnikov stage gives
\[
 d_3(f_0,f_1)\in H^4(P,\partial P;\pi_3X)\cong\pi_3X .
\]
A vanishing lift obstruction suffices for a map into \(X\), since
the problem has dimension four and the homotopy fiber of the map to
the third stage is 3-connected. Equivalently, sum the \(\pi_3X\) values on the
boundaries of the relative 4-cells after a compatible extension to
their 3-skeleta, using the orientation of \(P\).
[Hatcher, *Algebraic Topology*, §4.3, Postnikov towers and lifting](https://pi.math.cornell.edu/~hatcher/AT/ATch4.pdf#page=74)

For this \(W\) the class has no residual indeterminacy. The absolute
degree-two class of each \(f_i\) is zero. The generators of \(H_2(W)\)
are the tori around the closed contact components. A torus maps into
\(\partial V\) and extends over its removed solid torus into \(V\).
Since \(H_2(\partial V)\to H_2(V)\) is an isomorphism for the product
tube, its class in \(X\) is zero. The groups \(H_1(W)\) and \(G\)
are free. Hence the absolute \(G\)-valued degree-two class on
\(P\simeq W\) of any second-stage extension is also zero. Compare two
extensions by gluing them over the oriented double of \(P\). The
common boundary lift makes the difference of their lift obstructions
the evaluation of the third-stage \(k\)-invariant on this double. On
\(K(G,2)\simeq(\mathbb{CP}^\infty)^5\) it is a sum of products of
degree-two generators with \(\pi_3X\) coefficients. The pulls of these
generators vanish separately on each half of the double. Any product
of two of them is zero. Lift the first to cohomology relative to one
half and the second to cohomology relative to the other, so their cup
product is relative to the whole double.
Additivity under concatenation and naturality under target maps follow
by gluing the relative 4-cell obstructions. The same argument applies
to the exteriors \(X_0,X_1\) below, with their respective free
second homology groups.

The literal exchange restricts the possible coordinates of \(d_3\).
Use \(X_1=X\setminus\operatorname{int}N_2\) and the old exterior
\(X_0\subset X_1\) cut at the first birth seam, fixed by \(R\).
Both are simply connected. The inclusion \(X_1\to X\) injects
\(H_2\), with image generated by \(a,u_1,v_1\); this is
Mayer–Vietoris across the second plumbing boundary \(S^3\).
The group \(H_2(X_0)\) is generated by \(a\), and its inclusion also
injects. The common boundary map of \(f_0,f_1\) has image in \(X_0\).
Its degree-two class into \(X_0\) is zero by the injectivity on
\(H_2\) and the absolute calculation in \(X\). Each boundary component
is a surface. Nullhomotope its map into \(X_0\) and use the collars
to extend to a reference map \(h:W\to X_0\). The old relative primary
coordinate of \(h\) can be adjusted to match \(f_0\): prescribe the
change in \(K(\mathbb Z,2)\) and lift into \(X_0\), keeping the common
boundary map. The map \(X_0\to K(\mathbb Z,2)\) has a 2-connected
homotopy fiber, and the dimensions of the pair allow this lift.

When \(b_U=b_V=0\), \(h,f_0\) therefore have zero relative primary
already into \(X_1\). The two birth evaluations vanish using the
same supported Thom cocycles, and the old coordinate agrees by
construction. The resulting \(d_3(h,f_0)\) in \(\pi_3X_1\) is
well-defined, since the absolute class of either map is zero there
by injectivity. Writing \(j_1:X_1\hookrightarrow X\) for inclusion,
and using \(R^{-1}h=h\), gives
\[
 d_3(f_0,f_1)=(R^{-1}_*-1)(j_1)_*d_3(h,f_0).
\]
The formula is independent of the choice of adjusted reference \(h\)
by its equality to the relative obstruction for the original pair.

For clarity, \(H_3(X)=\mathbb Z\) generated by the protected boundary
sphere. The Thom sequence gives the generator as \([\partial V]\),
and the boundary relation identifies it with \(\pm[\partial K]\).
In \(X_1\) there is the additional generator \([\partial N_2]\).
Represent these homology generators by their spheres and choose
\(\pi_2\) representatives of the second homology bases. The wedge
maps are simply connected homology equivalences, so yield the
wedge types of these exteriors. In dimension three the generators are
the copies of the Hopf map on the degree-two generators, their
pairwise Whitehead products, and the degree-three sphere generators.
Under \(j_1\) the sphere \(\partial N_2\) maps to
\(\pm[u_2,v_2]\), the product 4-cell attaching map in its punctured
\(S^2\times S^2\). The class of \(\partial K\) is fixed by \(R\).
Thus, with \(\eta\) the Hopf generator, the exact remaining secondary
class belongs to the free subgroup generated by
\[
 \begin{gathered}
 u_2\eta-u_1\eta,\qquad v_2\eta-v_1\eta,\\
 [a,u_2]-[a,u_1],\qquad [a,v_2]-[a,v_1],\qquad
 [u_2,v_2]-[u_1,v_1].
 \end{gathered}
\]
An exterior homotopy through maps with the prescribed collars exists
exactly when the two linking classes vanish and this class is zero.
[Hatcher, §5.A, Whitehead's exact sequence and Proposition 5A.1](https://pi.math.cornell.edu/~hatcher/AT/ATch5.pdf#page=89)

## Scope of the remaining comparison

The E40 path \(Q_t\) comes from equality of relative components. It
does not provide a movie for the preimages of the first-birth factors
or the relative 4-cell maps above. A change of \(Q_t\) that kills
their obstructions requires additional path information. At map
level one can see the extra freedom even with all collar germs
and every framewise difference kept: on an interior 3-ball of
\(W\), pinch in a Hopf representative \(u_1\eta\) on the first side,
and its exchanged representative on the other. This preserves
the relative degree-two classes and changes the degree-three
difference by \((R^{-1}_*-1)u_1\eta\). For any individual slice the
insert is supported on a disk and its change factors through a
map from the capped disk \(S^2\) to the pinched \(S^3\).
It therefore supplies no slice-wise obstruction. This control is
an operation on maps, with no claimed realization by \(Q_t\).

The obstruction calculation keeps the entire original source surface
as parameter, with the common near-tube map glued back across all
critical times of the time projection. It leaves the framed and
bare ambient-trace tests of E47 exactly at the embedding step, even
if both map obstructions vanish. It yields no bound for the native
one-birth minimum.
