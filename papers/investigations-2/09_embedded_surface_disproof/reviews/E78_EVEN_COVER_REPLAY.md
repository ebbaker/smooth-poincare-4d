# SP4-ESD-E78 · Independent replay of the even annulus cover

29 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Bounded E replay at
`e6c4d628cb148247432b0b9ee0932d7398b1365f`.
Helper launch requested as `gpt-6.2-sol`/ultra. Actual serving model and
effort unavailable. The two gluings, groups and homology were reconstructed
before comparison with E77. This replay uses the shared E91/E93 marked
geometry and the earlier signed Seifert form.
[Frozen request r1](../research-progress/handoffs/REQUEST_E77_E78_EVEN_COVER_20261129.md) ·
[Contact input manifest](../../../master-2/research-progress/handoffs/INPUTS_DEC_CONTACT_20261129.json).

## Covered pieces and fundamental groups

Fix E91's unturned companion-annulus chart in the second summand of the
ordinary signed Seifert push-in of
\(D_+(T_{2,3},2)\#D_+(T_{2,3},2)\). This is the same oriented ordinary ball
and the same outer signed product collar with the reflected radius-\(1/16\)
mark. The chart's time longitude deeper than the original push-in has
even local meridian character. The product annulus replacement keeps
the same arc end germs and uses the proper arc of the connected sum \(J\)
of two right-handed trefoils. The covered old tube is \(S^1\times B^3\),
the covered seam is \(L=S^1\times S^2\), and the covered new tube is
\(S^1\times M\), where \(M=\Sigma_2(S^3,J)\setminus\operatorname{int}B^3\).
In all three spaces, use the time section over the same lifted branch
endpoint. The shared covered exterior \(X\) contains all of the marked
outer boundary \(Y\). The base exterior is connected by codimension-three
general position off the circle core. Off the branch in this exterior,
normal meridians interchange sheets, so the covered exterior is connected.
Collar thickenings of the gluings give connected open sets and seam for
van Kampen.
[E91, actual chart and pieces](../../08_last_circle_proof/01_named_spheres_and_variants/notes/E91_ANNULUS_KNOTTING.md) ·
[E93, gluing replay](../../08_last_circle_proof/01_named_spheres_and_variants/reviews/E93_ANNULUS_REPLAY.md).

Akbulut–Kirby cut the ordinary ball along the track of the pushed-in
Seifert surface. Their construction joins two cut balls at the single
surface disk to form a ball, then attaches one two-handle for each
surface band. The fixed disk-and-four-band source therefore has a
simply connected cover \(Z_{\rm push}\) with \(H_2=\mathbb Z^4\) and
\(H_3=0\). This is the ordinary push-in application of their §2,
pp. 113–114. For \(Z_{\rm push}=X\cup_L(S^1\times B^3)\), the map
\(\pi_1(L)\to\pi_1(S^1\times B^3)\) is an isomorphism, since the
time section generates each group. A pushout along one isomorphism is the
group on the other side. Thus inclusion identifies \(\pi_1(X)\) with
\(\pi_1(Z_{\rm push})=1\).
[Akbulut–Kirby, §2, pp. 113–114](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/akbukirb.pdf#page=3) ·
[E56, source handle application](E56_NATIVE_COMPRESSION_REPLAY.md#the-truncated-tree-disk-and-the-outer-collar).

For \(Z_{\rm even}=X\cup_L(S^1\times M)\), the seam generator maps
to \((1,1_{\pi_1(M)})\) in \(\mathbb Z\times\pi_1(M)\), using the
actual lifted endpoint section. The pushout thus kills exactly the
time factor and gives \(\pi_1(Z_{\rm even})\cong\pi_1(M)\).
The actual inclusion of the full marked \(Y\) factors through \(X\).
Choosing the basepoint path in \(X\) gives the trivial homomorphism
\(\pi_1(Y)\to\pi_1(Z_{\rm even})\), with the same conclusion under
basepoint change.

For one right-handed trefoil the three oriented meridians \(a,b,c\) in
the three-crossing Wirtinger diagram satisfy \(c=aba^{-1}\),
\(a=bcb^{-1}\), and \(b=cac^{-1}\). Eliminating \(c\) gives
\(aba=bab\). The unbranched double cover of the knot exterior corresponds
to the even subgroup of this meridian-parity map. The attached solid
torus has meridian disk boundary the lift of \(a^2\), so branched
filling kills that element. The normal closure of \(a^2\) in the
even subgroup equals its normal closure in the knot group, since the
odd coset has representative \(a\), which fixes \(a^2\) by conjugation.
In the quotient the conjugate meridians \(a,b\) are involutions and the
braid relation becomes \((ab)^3=1\). Writing each element as a power
of \(ab\) or that power times \(a\) gives at most six elements. The
map to two distinct transpositions in \(S_3\) gives at least six.
The even kernel is the cyclic rotation group \(C_3\). The
two-point connected-sum sphere for \(J\) lifts to a sphere. Capping
each cut side uses the branched cover of a trivial-arc ball, which is a
ball. Van Kampen for this lifted sphere and then the ball puncture gives
\(\pi_1(M)=C_3*C_3\). In particular its abelianization is \(C_3^2\).

## Integral homology and signed form

All groups below use integral coefficients. The old Mayer–Vietoris
sequence has \(H_3(Z_{\rm push})=0\), \(H_2(S^1\times B^3)=0\), and
an injective \(H_1(L)\to H_1(X)\oplus H_1(S^1\times B^3)\), by the
time generator. It gives
\[
0\longrightarrow \mathbb Z[\{t\}\times S^2]
 \xrightarrow{j_X} H_2(X)\longrightarrow \mathbb Z^4\longrightarrow0.
\]
The free quotient makes the sequence split as abelian groups, so the
seam sphere is primitive in \(H_2(X)\cong\mathbb Z^5\).

The closed oriented cover of \(J\) has finite \(H_1=C_3^2\), hence
zero \(H_2\) by \(H_2\cong H^1\). Upon puncturing, the global
fundamental class maps to a generator in the relative homology of
the removed ball. Exactness at degree two gives \(H_2(M)=0\).
Künneth gives \(H_2(S^1\times M)=H_1(S^1)\otimes H_1(M)=C_3^2\),
with no Künneth torsion terms because the circle has free homology.
The seam sphere maps to zero in the new tube, where it bounds
\(\{t\}\times M\). The degree-one seam map into the new tube
has injective time component. The new Mayer–Vietoris cokernel is
therefore
\[
H_2(Z_{\rm even})=
 \bigl(H_2(X)/j_XH_2(L)\bigr)\oplus H_2(S^1\times M)
 \cong\mathbb Z^4\oplus C_3^2.
\]
The split follows from the map \((j_X,0)\) itself.

The quotient \(H_2(X)/j_XH_2(L)\) gives the free classes in both
gluings. For these classes the same representatives can be pushed
into the oriented interior of \(X\) and intersected there. The seam
sphere has zero pairing with such cycles, as its boundary-parallel
representative can be pushed closer to \(L\). Integral intersections
with torsion vanish by bilinearity. Thus the free form equals the
old push-in form, with the same sign. In the fixed ordered summands
the signed Seifert matrix has two identical blocks
\(\left(\begin{smallmatrix}-1&0\\-1&2\end{smallmatrix}\right)\).
Their symmetrization gives \(B\oplus B\) with
\(B=\left(\begin{smallmatrix}-2&-1\\-1&4\end{smallmatrix}\right)\),
\(\det(B\oplus B)=81\), and signature zero.
[Signed old form and boundary convention](E23_NATIVE_FORM_REPLAY.md#signed-cover-and-lattice-calculation).

## Algebraic comparison and placement scope

E56's \(v=(3,3,-2,1)\) is primitive and has pairing vector
\((-9,9,3,6)\) in this signed basis. Thus \(v^2=0\) and its
divisibility is three. Subtracting a multiple of \(v\) sets the
fourth coordinate to zero in \(v^\perp/\mathbb Zv\), where
\(x_3=3(x_1-x_2)\). The vectors \((1,1,0,0)\) and \((2,3,-3,0)\)
project to an integral basis of that slice and give
\(\left(\begin{smallmatrix}0&3\\3&-2\end{smallmatrix}\right)\).
This is a calculation on the free integral lattice. An embedded
framed sphere in this class and an original-chart reverse placement
remain separate geometric requirements. The local unturned bit is
attached to E91's replacement, while the original inverse-seam bit
would need evaluation in a placed original chart. The results concern
the actual ordinary genus-two pair and its cover.
[E56 lattice calculation](E56_NATIVE_COMPRESSION_REPLAY.md) ·
[E93 reverse geometry](../../08_last_circle_proof/01_named_spheres_and_variants/reviews/E93_ANNULUS_REPLAY.md#movie-bounds-and-the-unresolved-reverse-geometry).

## Comparison and inspected input identities

E77 passes on the frozen specimen. The two pushouts, marked boundary
homomorphism, integral cokernel and its splitting, sign of the free
form, and isotropic quotient agree. The comparison uses the final
producer version below. The E91, E93, E19 and E56 bytes match their
frozen contact-manifest entries.
[E77](../notes/E77_EVEN_COVER_TOPOLOGY.md) ·
[Producer return](../research-progress/handoffs/RETURN_E77_20261129.md).

| Input | SHA-256 |
| --- | --- |
| Request r1 | `142dbc20c24ec293e9812661e764e1aa96c862b25641b6714c46339cec7f82f7` |
| Contact input manifest | `b3af822001c370371fd5114fa1b722e245c1479f62dcdda38f314b8db76e94ca` |
| E91 | `0b86c2b050bf4be1867aee9468a35978a285ecf0a4ee75d54b2b246ec0fcd75a` |
| E93 | `eb8b0a7a2b66fa0513909e8f7698203fa9b4f97424ad06bf59fb472078e2b6a3` |
| E19 | `d12bb07061fd9f0f0058c6cd7ba824540930f5a9da0edcc68e5c94a61104e8a1` |
| E23 | `3b2c08581621de094c90212fa5f57e373164cbec51ea5a160fbd5bcd51c2ec35` |
| E56 | `d3943a5f807e04de732bba0d0e19f0c157d02004373af5ebfbc37a9436018dcb` |
| E77, after reconstruction | `867707bc1e2c81627c6927c68319ff9f30dc481db438b176e727b09e2143844b` |
| E77 return, after reconstruction | `208e405d887bd4b946158293dd0477fcbdb5d91ea7f1de8b977644df35b0ad11` |
