# SP4-ESD-E83a · One compression of the even annulus surface

1 December 2026 UTC. Prepared for Edward B. Baker III with OpenAI Codex
assistance under the [frozen packet][packet], base `7c644bae2097`.
The request designates gpt-6.2-sol/ultra for bounded help. Actual serving
model and effort are unavailable.

The actual unturned E91 surface has a signed collar placement in the
native puncture. One framed nonseparating compression can change its zero
boundary map to an order-three image at the level of integral surgery
data. A genus-one output would require a primitive isotropic direction of
divisibility three, selecting exactly one marked summand. The output
group must be \(C_{3k}\oplus C_3^2\), where the free class of the lifted
compression sphere is \(k\) times that direction and \(k\) is positive
and odd. An algebraic example meets the lattice, group and boundary-map
conditions. The framed embedded disk remains missing. Any such disk must
meet the support of the annulus replacement and have at least two
transverse points, of opposite signs, on each original belt.

## Signed placement and starting cover

Let \(W\) be the smooth oriented minus Miller–Schupp puncture at
\(r=1/16\). Its fixed outward mark is
\(\iota(v)=\chi(rR(v))\), where
\(R(v)=(-v_1,v_2,v_3,v_4)\). At positive inward depth \(u\) use
\[
 (v,u)\longmapsto \chi((r+f(u))R(v)),
\]
where \(f\) is increasing, \(f(0)=0\) and the image stays in a short
north-chart collar. The orientation of each inward collar is
\(-du\wedge d\mathrm{vol}_{S^3}\), with positive depth rescaling
under this map. Use \(K=D\#D\) with both copies of the positive-clasp
\(+2\)-twisted double of the right-handed trefoil, and keep the exact
oriented product germ \(\iota(K)\). [Original collar and belts][wex] ·
[Signed positive-positive sum][e02]

Use E91's actual plateau graph of the boundary-summed Seifert surface,
its unturned tube \(N\) around the core of the second companion annulus,
and the replacement by \(S^1\times J^\circ\), where \(J^\circ\) is the
proper arc from the sum of two right-handed trefoils. The angular surface
and the slightly enlarged angular support of the tube are contained in
the interior of a three-ball: choose a point of \(S^3\) off the angular
surface and the thin tube, and use a large compact ball in the resulting
stereographic chart. The product of that ball with a closed depth
interval containing the whole surface and tube, rounded away from the
surface, is a standard four-ball \(C\) in the collar. Its outer face
contains \(K\), and its interface with the rest of the filling is a
three-ball disjoint from the entire surface. The increasing depth map
carries this whole pair, including the normal coordinates and oriented
end collars of the unturned tube, to \(W\). Denote the placed surface by
\(F_-\). It is connected, properly collared, oriented, has
\(\chi(F_-)=-3\), and misses the original belts \(Q_1,Q_2\). This
placement uses only the reflected collar and makes no identification
with an original restored tube. [E91 coordinates][e91] ·
[E93 replay][e93]

For \(V_-=\Sigma_2(W,F_-)\), the complement of \(C\) in \(W\) is simply
connected and integrally acyclic by van Kampen and Mayer–Vietoris along
the three-ball interface. Its unbranched lift has two components,
attached along separate three-balls. The same decomposition with the
ordinary complement in \(B^4\) identifies the ordinary and native
homological data, the oriented free form, and the inclusion of the
entire marked boundary \(Y=\Sigma_2(S^3,K)\). In the ordinary
calculation the old covered tube is \(S^1\times B^3\), the new one
\(S^1\times M\) with \(M=\Sigma_2(S^3,J)\setminus\operatorname{int} B^3\),
and the seam is \(S^1\times S^2\). The seam-to-old-tube map is a
\(\pi_1\) isomorphism. The old cover is simply connected by the
pushed-in disk-and-four-band Seifert model, so the shared covered
exterior is simply connected. The new gluing kills the time generator
in \(\pi_1(S^1\times M)\), leaving \(C_3*C_3\) from the two trefoil
covers. The full marked \(Y\) is in the shared exterior. The integral
Mayer–Vietoris sequence kills the same primitive seam sphere in the
shared exterior on either filling and retains the new tube's
\(H_1(S^1)\otimes H_1(M)=C_3^2\). Thus, writing \(C_n=\mathbb Z/n\),
\[
 \begin{gathered}
 \pi_1(V_-)=C_3*C_3,\qquad \pi_1(Y)\longrightarrow\pi_1(V_-)=C_3*C_3
 \ \text{is trivial},\\
 T_-=H_1(V_-;\mathbb Z)=C_3^2,\qquad
 H_2(V_-;\mathbb Z)\cong\mathbb Z^4\oplus C_3^2,\qquad
 L=H_2(V_-;\mathbb Z)/\operatorname{Tor},\\
 B_L=B\oplus B,\qquad
 B=\begin{pmatrix}-2&-1\\-1&4\end{pmatrix}.
 \end{gathered}
\]
The sign of \(B_L\) uses the outward \(Y\) and the ordered clasp and
annulus bases in the two unchanged summands. [Akbulut–Kirby, §2,
pp. 113–114][ak] · [E78 integral replay][e78] ·
[E23 signed boundary presentation][e23]

## Compression trace and the marked map

Suppose there is a smooth embedded disk \(\Delta\subset\operatorname{int}W\)
with interior disjoint from \(F_-\), nonseparating rim
\(\partial\Delta\subset F_-\), and the annular width direction extending
over its normal bundle. After straightening its rim, take the product
thickening of \(\Delta\) with the given width. Replace the attaching
annulus by the two parallel disks with opposite orientations along
their gluing circles. The resulting \(F_+\) is connected and oriented
with \(\chi=-1\) and the same signed collar. The branch trace has one
index-two critical point and is stationary near \(K\). The acyclic
base \(W\times[0,1]\) supplies the meridian-one cover of the branch
complement. In the local normal squaring model the time function
\[
 t=t_0-x_1^2-x_2^2+x_3^2+\operatorname{Re}z,\qquad
 z=(a+ib)^2
\]
has one extra negative normal direction upstairs. The cover trace
\(Z\) is a single index-three handle forward and a single index-two
handle backward. Its vertical boundary is the product on the
marked \(Y\). The forward attaching sphere \(S\) is the lifted double
of the compressor, with the framing supplied by the trace. In the
critical model its attaching sphere is given by \(x_3=a=0\) and
\(x_1^2+x_2^2+b^2=\mathrm{const}\), with quotient a disk under
\(b\mapsto-b\). [E56 forward and reverse trace][e56] ·
[Owens–Strle, §7.1, local index increase][os]

Set \(V_+=\Sigma_2(W,F_+)\). It is the surgery of \(V_-\) along \(S\).
Write \(H_2(V_-;\mathbb Z)\ni s=[S]\) with free image
\(k v\in L\), with \(v\) primitive and \(k>0\) if this image is
nonzero. Let \(P=V_-\setminus\operatorname{int}\nu S\). The outgoing
cap is \(D^3\times S^1\); the map from the seam to this cap is an
isomorphism on \(H_1\). Thus \(H_1(V_+)\cong H_1(P)\).
For the pair \((V_-,P)\), the relative normal disk supplies the
generator of \(H_2(V_-,P;\mathbb Z)\) and \(H_3(V_-,P;\mathbb Z)=0\).
Use the normal disk orientation to fix \(\mu\), its boundary meridian.
The pair sequence gives
\[
 0\longrightarrow\mathbb Z/m\langle\mu\rangle
   \longrightarrow T_+\longrightarrow T_-\longrightarrow0,\qquad
 m\mathbb Z=\{x\cdot s:x\in H_2(V_-;\mathbb Z)\}.
\]
Here \(\mathbb Z/0=\mathbb Z\) provisionally. The map to \(T_-\)
agrees with going through \(H_1(Z)\), because the index-three attachment
preserves \(H_1(V_-)\), and the reverse handle kills the meridian class.
A genus-one branched cover in the integral homology ball \(W\) has
finite \(T_+\) by branched mod-two transfer. Hence \(m>0\) and the free
image of \(s\) is nonzero. Its square is zero by the normal framing.
The degree-two Mayer–Vietoris sequence for the outgoing cap gives
\[
 H_2(V_+;\mathbb Z)\cong
 \ker(x\mapsto x\cdot s)/\langle s\rangle ,
\]
since the seam sphere maps to the unique lift of \(s\) in \(H_2(P)\)
and the cap has zero \(H_2\). The free lattice is \(v^\perp/\mathbb Z v\)
with its induced form. [E56 trace and lattice surgery][e56] ·
[E23 branched transfer][e23]

Put \(\delta=\operatorname{div}_L(v)\). Choose a basis of
\(v^\perp\) starting with \(v\), and extend by \(w\) with
\(v\cdot w=\delta\). Expansion along the \(v\) row and column gives
\(|\det B_L|=\delta^2|\det Q_+|\), where \(Q_+\) is the outgoing
free form. In the signed genus-one case E19/E23 give
\(Q_+\cong\left(\begin{smallmatrix}0&3\\3&-2\end{smallmatrix}\right)\)
and an order-three image from exactly one of the two marked factors.
Here \(81=9\delta^2\), so \(\delta=3\) and \(m=3k\).
The mod-two transfer forces \(k\) odd. [E19 genus-one conditions][e19] ·
[E23 signed replay][e23] · [Tange, Proposition 2, the \(+9/2\)
surgery for each double][tange]

The boundary calculation identifies how the image can change. Since the
incoming map on \(G=H_1(Y;\mathbb Z)\) is zero, a collar representative of
\(y\in G\) bounds a relative 2-chain \(A_y\) in \(V_-\). Choose the chain
transverse to \(S\). Deleting little disks from this chain at its signed
intersections leaves a relation in \(P\), with boundary \(y\) minus
the oriented sum of the meridians. Thus the outgoing map is
\[
 j_+(y)=(A_y\cdot s)\,\mu
       =k(A_y\cdot v)\,\mu\quad\text{in }\mathbb Z/(3k)\langle\mu\rangle.
\]
Changing the relative lift alters the first coefficient by a multiple
of \(3k\). Here \(A_y\cdot v\) means evaluation on a lift of \(v\)
to absolute homology. Torsion in either group pairs to zero.
Duality and the universal coefficient theorem identify the free part
of \(H_2(V_-,Y)\) with \(L^*\). Since \(v\) is primitive, evaluation
on \(v\) ranges over \(\mathbb Z\), and this boundary map has image
\(\langle k\mu\rangle\) of exact order three. The map
\(G\cong L^*/B_LL\) uses the same signed discriminant marking as the
ordinary cover. Indeed the torsion in \(H_2(V_-)\) maps injectively
to the torsion in \(H_2(V_-,Y)\) since \(H_2(Y)=0\), and both torsion
groups have order nine, so the torsion relative lifts give zero in \(G\).
Equivalently \(B_Lv/3\) is the dual class specifying the order-three
boundary functional by the linking pairing, up to the sign convention
for \(\mu\). In the signed annulus-dual generators its evaluations
are \(v_{b_1},v_{b_2}\pmod3\). Each marked surgery meridian corresponds
to the annulus dual up to a unit in its own cyclic summand, so the
genus-one requirement is that exactly one of these residues be nonzero.
This identifies the marked axis without choosing a unit lift.
[E23 annulus-dual coordinates and axes][e23]

## Mod three and integral torsion

In the integral sequence the kernel is cyclic of order \(3k\).
Reduction modulo three gives \(r_+=\dim H_1(V_+;\mathbb F_3)\le 3\).
The E38 finite-character bound holds for every detector of the
order-three subgroup, using the actual signed axis and the
integral-homology-ball hypothesis of \(W\); E53's simultaneous argument,
replayed in E56, gives \(r_+\ge3\). Thus \(r_+=3\) and the reduced
kernel has dimension one. In particular the connecting map
\(T_-[3]\to C_{3k}/3C_{3k}\) is zero. If \(x_i\) lifts an order-three
generator of \(T_-\), then \(3x_i\) is in \(3C_{3k}\); subtract an
element of \(C_{3k}\) to make \(3x_i=0\). The adjusted lifts split
the extension in abelian groups while preserving the specified kernel.
Consequently
\[
 \begin{gathered}
 T_+\cong C_{3k}\langle\mu\rangle\oplus C_3^2,\qquad
 \operatorname{im}j_+=\langle k\mu\rangle,\qquad
 \epsilon=\operatorname{rank}_{\mathbb F_3}(j_+\bmod3)
          =\begin{cases}1&3\nmid k,\\0&3\mid k,\end{cases}\\
 \operatorname{Tor}H_2(V_+;\mathbb Z)\cong C_k\oplus C_3^2,\qquad
 \bigl(b_1,b_2,b_3\bigr)_{\mathbb F_3}(V_+)=(3,8-\epsilon,3-\epsilon).
 \end{gathered}
\]
The torsion calculation uses duality and the universal coefficient
theorem on \(H_1(V_+,Y;\mathbb Z)=T_+/\langle k\mu\rangle\). In
particular a nonzero integral boundary map can still have zero
mod-three reduction. If \(3\mid k\), a detecting character has minimum
order \(3^{1+\nu_3(k)}\). Also in that case \(s\) must vanish modulo
three in \(H_2(V_-;\mathbb Z)/3H_2(V_-;\mathbb Z)\): with any free
splitting, write \(s=k v+t\), \(t\in C_3^2\). In the presentation
of the outgoing torsion by the relation \((k,t)\) in
\(\mathbb Z\oplus C_3^2\), nonzero \(t\) would cut the mod-three
rank to two instead of three. [E38 signed detector condition][e38] ·
[E53 rank and pair groups][e53] · [E56 integral replay][e56]

For the existing E56 algebraic example use
\(v=(3,3,-2,1)\) in the signed clasp and annulus basis. It is
primitive, with \(B_Lv=(-9,9,3,6)\) and \(v^2=0\). The boundary
evaluations are \(0,1\bmod3\), hence select the second axis. In the
perpendicular quotient, eliminate the fourth coordinate using \(v\)
and then use \(x_3=3(x_1-x_2)\). The basis
\((1,1,0,0),(2,3,-3,0)\) gives the required outgoing \(Q_+\).
With \(k=1\) the group conditions permit \(T_+=C_3^3\) and
\(\epsilon=1\). This example supplies no smooth sphere or disk and
does not evaluate the requisite twisted homology of a compressed
filling. [E56 lattice control][e56] · [E78 comparison][e78]

## Belt intersections and the geometric gap

A transverse compressor with rim in \(C\) can be closed by an integral
2-chain in \(C\), disjoint from both belts. As \(H_2(W;\mathbb Z)=0\),
its signed intersection with each \(Q_i\) is zero. For sufficiently
small parallel pushes, each transverse point of \(\Delta\cap Q_i\)
gives two points of \(F_+\cap Q_i\) with opposite signs, one from
each cap. All unchanged parts of \(F_-\) are disjoint from the belts.
The one-belt transfer inequality with ordinary genus two and outgoing
genus one requires \(F_+\) to meet each \(Q_i\), so \(\Delta\) must have
at least one positive and one negative point on each. Thus a single
compression of this local source requires \(N_i(F_+)\ge4\) for
both original indices. [One-belt theorem][belt] · [Ordinary genus and
oriented comparison][e02]

If the compressor and its small thickening were disjoint from the
support \(N\) of the annulus replacement, undoing that replacement
would leave the rim nonseparating, with the same framing and the same
embedded disk on the bare local Seifert push-in. Its starting cover has
\(H_1=0\) by the disk-and-band model and the same collar gluing.
One compression would then have cyclic \(H_1\) by the reverse
index-two trace, incompatible with E38 on either axis. The new
compressor must therefore interact with the annulus replacement and
both original belts. The necessary data above determine no rim,
embedded clearance or disk extending its width. There is no genus-one
placement in this packet. [E91 local tube][e91] · [E56 single-handle
obstruction][e56] · [E38][e38]

## Input versions

SHA-256 prefixes at inspection were request `2cbbdde7270be8f7`,
E91 `0b86c2b050bf4be1`, E93 `eb8b0a7a2b66fa05`,
E78 `fd214f2397442673`, E19 `d12bb07061fd9f0f`,
E23 `3b2c08581621de09`, E38 `c7c03e66e0d7508a`,
E53 `8351037c3524a15b`, E56 `d3943a5f807e04de`,
WEX-E02 `f1e6e75d0af37e82`, and the one-belt theorem
`46bf46d6b09a223c`. The finite-character obstruction is inherited at
the E38/E53/E56 replayed scope.

[packet]: ../research-progress/handoffs/REQUEST_E81_UPPER_PUNCTURE_20261201.md
[e91]: ../../08_last_circle_proof/01_named_spheres_and_variants/notes/E91_ANNULUS_KNOTTING.md
[e93]: ../../08_last_circle_proof/01_named_spheres_and_variants/reviews/E93_ANNULUS_REPLAY.md
[e78]: ../reviews/E78_EVEN_COVER_REPLAY.md
[e19]: E19_RANK_TWO_FORM.md
[e23]: ../reviews/E23_NATIVE_FORM_REPLAY.md
[e38]: ../reviews/E38_FINITE_CHARACTER_REPLAY.md
[e53]: E53_NATIVE_CHARACTER.md
[e56]: ../reviews/E56_NATIVE_COMPRESSION_REPLAY.md
[e02]: E02_NATIVE_DOUBLE_SUM.md
[wex]: ../../07_counterexample_tests/01_examples/notes/E02_PUNCTURE_INPUT.md
[belt]: ../../07_counterexample_tests/notes/ONE_BELT_TRANSFER.md
[ak]: https://webhomes.maths.ed.ac.uk/~v1ranick/papers/akbukirb.pdf#page=3
[os]: https://arxiv.org/pdf/2207.09358#page=22
[tange]: https://arxiv.org/pdf/1504.08202#page=12
