# QAF-E13 · Independent replay of the relative tangent framing

1 December 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex assistance. The E13 request designates GPT-6.2
Sol/ultra. The exact serving variant and effort are unavailable to
the executing reader. Geometry baseline **ec84b4dcc674**. This
non-author replay uses the frozen E12 return, blob **d61092f1dc2c**.
[Request](REQUEST_E13_FRAME_REPLAY_20261201.md)
· [E12 return](RETURN_E12_FORMAL_EXTERIOR_20261201.md)
· [Original signed and pole charts](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md)

**Disposition.** The unstable clutch and literal relative framing
pass with the prescribed direction and sign. Both disjoint native
cap frames can be held on open neighborhoods while holding the
original end. This supplies a smooth pointwise positive two-form
with these exact tensor restrictions. Closedness in the intervening
region remains an independent equation.

## Compact side and reference sphere

Let \(M\) be a closed smooth oriented homotopy four-sphere, and
let \(D=\{\rho=|y|\le\rho_0\}\) be a round ball in its original
positive pole coordinates. Set \(K=M\setminus\operatorname{int}D\).
The connected boundary meets one component of \(K\). Any other
component would be open and closed in \(M\), so \(K\) is connected.
Van Kampen on slightly thickened \(D,K\), whose overlap retracts
onto \(S^3\), gives \(\pi_1(K)=\pi_1(M)=0\). By excision the only
nonzero \(H_i(M,K;\mathbb Z)\) is \(\mathbb Z\) in degree four.
The restriction of \([M]\) to the oriented ball is its relative
fundamental class, so \(H_4(M)\to H_4(M,K)\) is an isomorphism.
The pair sequence gives \(\widetilde H_*(K;\mathbb Z)=0\).
Since \(K\) has finite CW type, the homological Whitehead theorem
applied to \(K\to *\) makes \(K\) contractible. Pushing the
punctured ball onto its boundary also gives \(X=M\setminus\{p\}
\simeq K\). [Hatcher, Algebraic Topology, Corollary 4.33](https://pi.math.cornell.edu/~hatcher/AT/AT-doublepage.pdf#page=188)

An oriented frame \(f_K\) over \(K\) can be chosen smooth and
orthonormal in an auxiliary metric equal to the Cartesian metric
near the cut. Let \(f_D\) be the ordered \(y\)-coordinate tangent
frame. Set \(g\) by \(f_K=f_Dg\) on the cut. Thus \(g\) takes
components in the \(K\) frame to components in the \(D\) frame. Its
domain \(S^3\) carries the outward orientation of \(D\), with
parameter \(u=y/\rho_0\).

On an ordinary sphere choose the two stereographic charts with
transition \(x=y/|y|^2\) and orient the \(y\) chart positively.
Use \(D_0=\{|y|\le\rho_0\}\) and its complementary ordinary disk
\(K_0\). Glue the two trivial oriented rank-four bundles by the
same \(g(u)\) to obtain \(E_g\). There is an explicit degree-one
map \(c:M\to S^4\). It is the given \(y\)-identification on \(D\).
On a small collar of \(\partial K\) of parameter \(\tau\ge0\) it
is \(x=b(\tau)u/\rho_0\) in \(K_0\), where \(b(0)=1\), \(b<1\)
inside the collar and \(b=0\) near its inner edge. On the rest of
\(K\) it is \(x=0\). The maps on the cut agree for every \(u\).
Excision at an interior point of \(D_0\) computes degree \(+1\):
there is exactly one preimage in the oriented coordinate ball,
with local degree \(+1\). Trivializing the pullback on the two
pieces gives exactly the \(D,K\) clutch for \(TM\), hence
\(c^*E_g\simeq TM\) as oriented bundles. Characteristic numbers
therefore agree. The degree-one comparison concerns bundles over
the original compact side and requires only the displayed map of
bases. [Hatcher, Vector Bundles and K-Theory, §1.2, Proposition 1.14](https://pi.math.cornell.edu/~hatcher/VBKT/VB.pdf#page=29)

## Characteristic numbers with a fixed clutch direction

Identify the oriented fiber with \((1,\mathbf i,\mathbf j,\mathbf k)\)
in \(\mathbb H\). Lift \(g\) to \((a,b):S^3\to S^3\times S^3\),
acting by \(v\mapsto avb^{-1}\), and set \((m,n)=(\deg a,\deg b)\).
The lift exists because \(S^3\) is simply connected. The common
antipodal ambiguity has degree \(+1\) in each \(S^3\). The two
degrees classify the clutch homotopy.

Extend the constant section \(1\) over \(K_0\) and calculate the
Euler obstruction on \(D_0\). In the \(D_0\) frame the boundary
section is \(ab^{-1}\), whose degree is \(m-n\). This uses product
multiplication on \(S^3\), which adds degrees by restricting the
degree-three class to the two factors, and conjugation on unit
quaternions, which has degree \(-1\). The sum of interior indices
on the positively oriented ball is the boundary degree. Therefore
\(\langle e(E_g),[S^4]\rangle=m-n\).

For \(a(u)=u,\ b=1\), the fiber complex structure is right
multiplication by \(\mathbf i\). If \(a=\alpha+\mathbf j\gamma\)
in right complex coordinates, its matrix for left multiplication is
\[
 \begin{pmatrix}\alpha&-\overline\gamma\\
                \gamma&\overline\alpha\end{pmatrix}\in SU(2).
\]
In this complex structure the positively oriented real basis
\((1,\mathbf i,\mathbf j,-\mathbf k)\) reverses the quaternionic
orientation. Thus the left generator has top Chern number \(-1\)
and \(c_1=0\). To check the Pontryagin sign independently, write
\(W\) for the corresponding complex bundle. The complexification
of its underlying real bundle is \(W\oplus\bar W\).
The degree-four term of \(c(W)c(\bar W)\) is
\(2c_2(W)-c_1(W)^2\), and \(p_1=-c_2\) of the
complexification. Hence the left Pontryagin number is \(+2\).
Quaternionic conjugation takes the left action of \(u\) to the
right action of \(u^{-1}\) over the same base. This is a real
isomorphism for \(p_1\), giving \(+2\) for \((0,1)\) too.
Characteristic-number evaluation is additive on clutch classes:
the classifying-space boundary isomorphism identifies clutch
addition with addition in \(\pi_4(BSO(4))\), and evaluation
factors through the Hurewicz homomorphism. It follows that
\[
 \big(\langle e(E_g),[S^4]\rangle,\langle p_1(E_g),[S^4]\rangle\big)
       =\big(m-n,2(m+n)\big).
\]
The E12 Milnor–Stasheff reading link returned 404 in this replay.
The top Chern and Pontryagin definitions used here were checked in
Hatcher. [Euler orientation and top Chern class, Proposition 3.13](https://pi.math.cornell.edu/~hatcher/VBKT/VB.pdf#page=95)
· [Pontryagin definition, §3.2](https://pi.math.cornell.edu/~hatcher/VBKT/VB.pdf#page=98)

The tangent Euler number is \(\chi(M)=2\), and the signature
theorem gives \(\langle p_1(TM),[M]\rangle=3\sigma(M)=0\) as
\(H^2(M;\mathbb R)=0\). Thus the clutch degrees are \((1,-1)\).
Both the characteristic-number equations and this pair agree with
E12 in the stated conventions. Reversing clutch direction with
the domain orientation fixed replaces the degrees by \((-m,-n)\).
Reversing the parameter-sphere orientation also negates them.
Exchanging spin factors by the fiber identification
\(v\mapsto\bar v\) swaps the entries and reverses the fiber
Euler sign. The ordered pair uses these choices, whereas the
relative matching comparison uses one common convention
throughout. [Hirzebruch, PNAS 39 (1953), §3, Theorem 3.1, p. 953](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/hirzpnas.pdf#page=3)

## Direct inversion test and actual frame agreement

At \(y=\rho u\), define \(S_u=I-2uu^{\mathsf T}\) and
\(R=\operatorname{diag}(1,1,1,-1)\). The tangent change in the
coordinate direction \(x\to y\) is \(\rho^2 S_u\).
The inversion contributes one orientation reversal and \(R\)
contributes the second. The physically oriented tangent frame
in raw inverted coordinates is therefore
\[
 f_\infty=f_D\,\rho^2 U(u),\qquad U(u)=S_uR .
\]
In quaternions \(S_u(v)=-u\bar v u\), since this sends \(u\)
to \(-u\) and fixes every perpendicular \(v\). The reflection
\(R\) equals \(S_{\mathbf k}\). Composition gives
\(U(u)v=(u\mathbf k)v(\mathbf k u)\), whose spin lift is
\((u\mathbf k,-\bar u\mathbf k)\). Right translations preserve
degree and \(u\mapsto\bar u\) reverses it, so the literal
reference clutch has \((1,-1)\).

The tangent and dual statements fit without a new reflection:
the column of \(K\)-coframe evaluations is \(g^{-1}\) times the
column of \(D\)-coframe evaluations, while the frame matrix of
ordered dual covectors is multiplied on the right by \(g^{-\mathsf T}\).
In particular \(f_\infty^{-1}=R\,dx=\rho^{-2}R S_u\,dy\) as a
coordinate-valued cotangent map.

Flatten \(f_K\) near the boundary of \(K\) to have matrix \(g(u)\)
in the \(y\)-coordinate frame using a smooth radial input equal
to \(\rho_0\) near the boundary. On
\(\rho_*\le\rho\le\rho_0\), interpolate \(U\) at the inner
rim to \(g\) at the outer rim by a smooth clutch homotopy
constant near the two endpoints. A positive scalar multiplier
equal to \(\rho^2\) near \(\rho_*\) and one near \(\rho_0\)
matches the actual two frames there. This yields a smooth
global oriented tangent frame \(f\) equal to \(f_\infty\)
for \(0<\rho\le\rho_*\) with an open margin across the inner
join. With \(\rho_*=1/R\), it gives literal equality at all
points of the prescribed \(r>R\).

Put \(\sigma=R^*\beta\) on the oriented frame fiber. For the
native \(\beta=(dx^{12}-dx^{34})/\sqrt2\), this is the
plus-sign unit form in auxiliary Euclidean components. The
pointwise positive two-form \((f^{-1})^*\sigma\) is precisely
\(\beta\) on the end, since \((R\,dx)^*\sigma=\beta\) in the
raw \(x\) chart. This matches the actual tensor and all its
derivatives on the open standard tail. [Original mark and orientation](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#4-marked-chart-and-compact-cover)

## Both caps and the differential equation

Use the actual thickened signed caps \(u=|\zeta|<1+11/64\).
They retain the disk contraction onto the center sphere in
their own signed product charts. On the exterior part
\(s=u-1\), the bound \(11/64<3/16\) is inside the signed atlas
and each latitude band has half-width \(75/1024\). The two bands
and the marked north neighborhood are disjoint, and the
atlas supplies rounding clearance. For \(j=J_-\) or
\(j=H\circ J_-\) with \(H\in\mathrm{Diff}^+(\mathbb R^4)\),
the raw determinant has sign \(-\) everywhere, because
\(J_-^*dx^{1234}=-(2+a)^2da\wedge db\wedge dS\) and \(2+a>0\).
The Cartesian derivative is invertible at every center and uses
the actual full signed chart \(s,t,n\) on the collar.
Consequently \(f_j=(Dj)^{-1}R\) is a positive frame and
\((f_j^{-1})^*\sigma=j^*\beta\). [E10 local model](RETURN_E10_CHANGED_CAP_CHART_20261201.md)

On each thickening the ratio \(f^{-1}f_j\) is a smooth map into
\(GL^+(4,\mathbb R)\). Disk contraction reduces it to a map on
\(S^2\), and polar retraction followed by the spin cover gives
\(\pi_2(GL^+(4,\mathbb R))=\pi_2(S^3\times S^3)=0\).
Thus it is homotopic to the constant identity. Choose a smooth
homotopy \(\Gamma_j(v,z)\) with constant endpoint intervals
from the identity to that ratio. Evaluating it at a cutoff
\(\chi_j(z)\) equal to one on an open neighborhood of
\(u\le1+9/64\) and supported in \(u<1+11/64\) replaces \(f\)
by \(f\Gamma_j(\chi_j,z)\). This equals the entire \(f_j\)
on the held neighborhood, including both normal and tangential
directions, and joins smoothly to \(f\) outside the support.
The two modifications have disjoint supports and miss the
original tail. In each specified frame a fixed compatible
complex structure also gives a trivial complex rank-two
bundle, so the stated \(c_1=0\) checks independently. The
pointwise argument uses the stronger frame homotopy directly.
Prescribed data on a connecting path would be an additional
relative constraint.

In the transition put
\(\Theta(v,z)=((f(z)\Gamma_j(v,z))^{-1})^*\sigma\).
Its exterior derivative after the cutoff is
\[
 d[\Theta(\chi_j(z),z)]
 = (d_z\Theta)(\chi_j(z),z)
     +d\chi_j\wedge(\partial_v\Theta)(\chi_j(z),z).
\]
Neither term is controlled by the frame homotopy. More directly,
in any free coordinate ball multiply the positive form \(F\)
by \(1+\delta\psi\), with \(\psi\) smooth and supported there,
\(\psi(z_0)=0\) and \(d\psi(z_0)\ne0\). For small \(\delta\)
this preserves all held tensors and positivity. It is still
represented by a scalar rescaling of the frame, and changes
\(dF(z_0)\) by \(\delta\,d\psi(z_0)\wedge F(z_0)\ne0\) for
nonzero \(\delta\), since \(F(z_0)\) is nondegenerate in
dimension four. The existence of a global positive closed
extension requires separate control. If closedness were shown,
\(H^2(X;\mathbb R)=0\) and \(H^1\) of the marked tail vanishes.
The open margin of literal curvature agreement then permits a
cutoff exact gauge matching the prescribed radial primitive on
the entire held tail.
