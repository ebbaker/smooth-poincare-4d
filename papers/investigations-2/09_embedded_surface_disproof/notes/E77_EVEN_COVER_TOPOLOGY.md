# SP4-ESD-E77 · The actual even annulus cover

29 November 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex assistance at
`e6c4d628cb148247432b0b9ee0932d7398b1365f`.
Fixed E producer under [request r1][request], with bounded helper launch
requested as `gpt-6.2-sol`/ultra. Actual serving model and effort are
unavailable. The E91 geometry and the E93 cover-piece reconstruction
are shared inputs. The group and lattice calculations below are working
results pending E78 replay. [Input identities][manifest].

For the actual unturned annulus replacement the covered exterior \(X\)
is simply connected. The ordinary branched cover \(Z_{\rm even}\) has
\(\pi_1=C_3*C_3\), and the entire marked boundary induces the trivial
homomorphism on fundamental groups. Its integral second homology is
\(\mathbb Z^4\oplus C_3^2\), and its free intersection form is \(B\oplus B\),
where \(B=\left(\begin{smallmatrix}-2&-1\\-1&4\end{smallmatrix}\right)\).
These are properties of the ordinary specimen with its signed boundary.

## The two actual gluings

Fix the smooth oriented ordinary ball with the signed knot
\(K=D_+(T_{2,3},2)\#D_+(T_{2,3},2)\) and the fixed outward product
collar. Each \(D_+(T_{2,3},2)\) uses a right-handed trefoil, positive
clasp and \(+2\) twists in the Seifert longitude convention. The
collar uses the outward signed identification of the native
radius-\(1/16\) reflected north chart. Take the specific Seifert
push-in \(G_0\) and the E91 plateau strip around the core of the
companion annulus in its second summand. Its unturned tube has
coordinates \(S^1\times B^3\). The push-in meets it in \(S^1\times I\)
for \(I\) the diameter. The deeper off-branch time longitude
contracts below the plateau, so its lift has even monodromy. E91
replaces \(I\) by \(J^\circ\), the proper arc from the sum \(J\) of two
right-handed trefoils, with the same endpoint collars. The surface
keeps its signed outer collar and genus two. [E91][e91] · [E93][e93].

Write \(Z_{\rm push}\) for the old ordinary branched cover,
\(P_{\rm old}=S^1\times B^3\) for its covered tube,
\(L=S^1\times S^2\) for the covered seam, and \(X\) for the shared
covered exterior. The new tube is \(P_{\rm new}=S^1\times M\),
where \(M=\Sigma_2(S^3,J)\setminus\operatorname{int}B^3\), and
\(\partial M=S^2\) is the marked fiber of the covered seam. The
gluing maps at a deck-fixed lifted endpoint take the time section
of \(L\) to the time sections of both \(P_{\rm old}\) and
\(P_{\rm new}\). Use the two oriented gluings
\[
 Z_{\rm push}=X\cup_L P_{\rm old},\qquad
 Z_{\rm even}=X\cup_L P_{\rm new}.
\]
The entire marked boundary \(Y=\Sigma_2(S^3,K)\) lies in \(X\).
The base exterior of the tube is connected, since deleting the
circle core in dimension four and retracting along its tubular
radius preserves connectedness. A branch meridian in its connected
branch complement exchanges the two sheets. Thus \(X\) is connected,
as are \(L\) and both filled pieces. [Even cover and seam section][e91] ·
[Independent piece calculation][e93].

The prescribed Seifert surface has one disk and four bands. For its
pushed-in double branched cover, Akbulut–Kirby first join the two
balls over the surface disk, giving one zero-handle, then use one
two-handle per band. Their construction applies to a connected
oriented Seifert surface pushed into the ordinary ball with boundary
on \(S^3\), as here. The old cover is therefore simply connected,
with \(H_2(Z_{\rm push};\mathbb Z)=\mathbb Z^4\) and
\(H_3(Z_{\rm push};\mathbb Z)=0\). The signed symmetrized Seifert
matrix of the old cover in the ordered summands is \(B\oplus B\).
Each block comes from
\(S=\left(\begin{smallmatrix}-1&0\\-1&2\end{smallmatrix}\right)\),
with \(B=S+S^\mathsf T\). Use the outward orientation of the
frozen collar for this sign. [Akbulut–Kirby, §2, pp. 113–114][ak] ·
[Signed old form][e23] · [E56][e56].

## Fundamental group and the actual boundary homomorphism

Choose a basepoint on the lifted endpoint section. In the first
gluing the inclusion \(L\to P_{\rm old}\) is an isomorphism on
\(\pi_1=\mathbb Z\), since its sphere and ball fibers are simply
connected and the time section maps to the time section. The
van Kampen pushout is therefore \(\pi_1(X)\), with no hypothesis
on injectivity into \(X\). The old cover calculation gives
\(\pi_1(X)=1\). For the second gluing the inclusion
\(\pi_1(L)\to\pi_1(P_{\rm new})=\mathbb Z\times\pi_1(M)\)
maps the section generator to the first factor. The pushout kills
exactly that factor, giving \(\pi_1(Z_{\rm even})\cong\pi_1(M)\).
The inclusion homomorphism from \(\pi_1(Y)\) to this group factors
through \(\pi_1(X)=1\), after choosing a path in \(X\) between
basepoints. Its triviality is independent of that choice.

For one trefoil, the three meridians \(x,y,z\) of the standard
three-crossing diagram satisfy the cyclic Wirtinger relations
\(z=xyx^{-1}\), \(x=yzy^{-1}\), \(y=zxz^{-1}\). Eliminating \(z\)
gives \(\langle x,y\mid xyx=yxy\rangle\). The knot exterior's
connected double cover corresponds to the kernel of the map
sending every meridian to \(1\) in \(\mathbb Z/2\). Attaching the
branched cover of the knot tube kills the lifted meridian, which
projects to a meridian square. A meridian \(x\) represents the
odd coset, so the normal closure of \(x^2\) in the kernel agrees
with its normal closure in the whole knot group. Thus the filled
double cover has fundamental group the even kernel of
\[
 \langle x,y\mid xyx=yxy,\ x^2=1\rangle
   =\langle x,y\mid x^2=y^2=(xy)^3=1\rangle.
\]
Here \(y\) is conjugate to \(x\) and the braid relation becomes
\((xy)^3=1\) for involutions. The latter group has order six by
the normal form for two involutions with product of order three,
and maps onto \(S_3\) by adjacent transpositions. Its even kernel
is the cyclic subgroup \(C_3=\langle xy\rangle\). In the double
cover of the connected sum the sphere separating the summands
lifts to a sphere since it has two branch points. The small
trivial-arc ball lifts to a ball, so the two punctured trefoil
covers are glued along their sphere. Van Kampen gives
\(\pi_1(\Sigma_2(S^3,J))=C_3*C_3\). Deleting the lifted ball
to form \(M\) preserves this group. Its abelianization gives
\(H_1(Z_{\rm even};\mathbb Z)=C_3^2\), and boundary triviality
recovers the zero integral boundary map of E91/E93.

## Integral second homology and the signed pairing

In the old Mayer–Vietoris sequence, \(H_2(P_{\rm old})=0\),
\(H_3(Z_{\rm push})=0\), and
\(H_1(L)\to H_1(X)\oplus H_1(P_{\rm old})\) is injective.
Thus for \(j_X\) the inclusion of the seam sphere class there is
an exact sequence
\[
 0\longrightarrow H_2(L;\mathbb Z)=\mathbb Z
   \xrightarrow{j_X} H_2(X;\mathbb Z)
   \longrightarrow H_2(Z_{\rm push};\mathbb Z)=\mathbb Z^4
   \longrightarrow 0 .
\]
It splits as abelian groups because the quotient is free. In
particular \(H_2(X)\) is free of rank five and the seam sphere
spans a primitive cyclic subgroup.

For the new tube first compute \(H_2(M;\mathbb Z)=0\). The closed
oriented three-manifold \(\Sigma_2(S^3,J)\) has finite \(H_1=C_3^2\),
so it has zero \(H^1\) and hence zero \(H_2\) by duality.
Excision identifies the local relative fundamental class of the
removed ball as the image of the closed fundamental class. The
pair sequence therefore gives zero \(H_2\) for \(M\) as well.
The seam sphere is \(\{t\}\times\partial M\) on the new side.
It is nullhomologous there since the fiber is an oriented
three-manifold with just that boundary. By the integral
Künneth formula, the other degree-two contribution of the new
tube is
\[
 H_2(P_{\rm new};\mathbb Z)
 = H_1(S^1;\mathbb Z)\otimes H_1(M;\mathbb Z)=C_3^2.
\]
No relation from the seam sphere enters this contribution.
The time section makes
\(H_1(L)\to H_1(X)\oplus H_1(P_{\rm new})\) injective.
Consequently the new cokernel is explicitly
\[
 H_2(Z_{\rm even};\mathbb Z)
 =\frac{H_2(X;\mathbb Z)\oplus H_2(P_{\rm new};\mathbb Z)}
        {\operatorname{im}(j_X,0)}
 \ \cong\ \bigl(H_2(X;\mathbb Z)/\operatorname{im}j_X\bigr)
       \oplus C_3^2
 \ \cong\ \mathbb Z^4\oplus C_3^2.
\]
The gluing gives the two summands directly in this calculation.

Both closed-cycle pairings on the image of \(H_2(X)\) can be
computed using the same representatives, pushed off the boundary
of \(X\) and intersected in its oriented interior. The seam class
is in the radical of that pairing, since it can be represented
on the boundary parallel to \(L\) away from interior cycles.
The free second groups of the two gluings are both the quotient
of \(H_2(X)\) by that seam class. Thus the pairing on
\(H_2(Z_{\rm even})/\operatorname{Tor}\) is the actual signed
\(B\oplus B\), of determinant \(81\) and signature zero.
The torsion summand has zero integral intersection with any
class. This uses the common oriented exterior, including its
boundary collar, and fixes the sign of the form.

## Algebraic comparison and limit

E56's vector \(v=(3,3,-2,1)\) in the \(B\oplus B\) lattice is
primitive and pairs with the basis as \((-9,9,3,6)\). It has
square zero and divisibility three. In \(v^\perp/\mathbb Zv\)
subtract a multiple of \(v\) to make the fourth coordinate
zero. The perpendicular equation then reads
\(x_3=3(x_1-x_2)\), and
\((1,1,0,0),(2,3,-3,0)\) form a basis. Their pairing is
\(\left(\begin{smallmatrix}0&3\\3&-2\end{smallmatrix}\right)\).
This control is available in the free lattice of the actual
ordinary cover. Its geometric realization by a framed sphere,
and any native transport, remain open. The local bit used here
fixes the E91 unturned annulus only. The original inverse-seam
bit is a separate marked-placement question. [E56 lattice control][e56] ·
[E93 placement scope][e93].

## Versions

SHA-256 prefixes at inspection were `142dbc20c24ec293` for request r1,
`b3af822001c37037` for the manifest, `0b86c2b050bf4be1` for E91,
`eb8b0a7a2b66fa05` for E93, `d12bb07061fd9f0f` for E19 and
`d3943a5f807e04de` for E56. These scientific inputs match the
manifest. The signed ordinary form citation E23 had prefix
`3b2c08581621de09`. Primary inspection covered the Akbulut–Kirby
starting handle model in §2.

[request]: ../research-progress/handoffs/REQUEST_E77_E78_EVEN_COVER_20261129.md
[manifest]: ../../../master-2/research-progress/handoffs/INPUTS_DEC_CONTACT_20261129.json
[e91]: ../../08_last_circle_proof/01_named_spheres_and_variants/notes/E91_ANNULUS_KNOTTING.md
[e93]: ../../08_last_circle_proof/01_named_spheres_and_variants/reviews/E93_ANNULUS_REPLAY.md
[e23]: ../reviews/E23_NATIVE_FORM_REPLAY.md#signed-cover-and-lattice-calculation
[e56]: ../reviews/E56_NATIVE_COMPRESSION_REPLAY.md
[ak]: https://webhomes.maths.ed.ac.uk/~v1ranick/papers/akbukirb.pdf#page=3
