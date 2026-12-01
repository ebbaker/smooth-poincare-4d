# B46 E2 · Physical action and moving-region flux

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. The E2 request recommends GPT-6.2 Sol/ultra.
Actual serving model and effort are unavailable. Base 9e102441525e. The
fixed input is the B45 extra-clockwise specimen at its sufficiently small
negative detuning. B45 note SHA-256 prefix 5a7f55b8aee8, integrated replay
5fcc5362cd4b, and B46 request revision 1 ce5eac632bae. This bounded analytic
replay uses the two-sided B45 passages and signed collar as shared premises.
[Request](../research-progress/handoffs/REQUEST_INTERFACE_EXCHANGE_20261130.md) · [B45 derivation](../notes/SCALAR_INTERFACE_20261130.md) · [B45 integrated replay](SCALAR_INTERFACE_FINAL_20261130.md)

The repaired annulus \([s-d,v]\) has a uniformly negative physical-time
mean for sufficiently small positive \(d\). Both endpoint circles have
positive means for every invariant probability on them. The narrower
invariant layer \([s-d,s+d/2]\) contains both crossing lobes and has
uniformly positive raw action for every complete pair of visits. The
complementary annulus \([s+d/2,v]\) carries a negative suspension.

## Actual prefix, edit and suffix

Use the fixed smooth oriented Riemannian puncture, exact self-dual form
and signed compact-frame residue of B45. On the positive tube lift put
\(b=e-t\), \(h=z_{\rm ax}\rho^2\), and \(a=P/\ell\), with \(P>0\) the
oriented core period. On a graph \(f=F\) the tube primitive is
\((F-a)\,db-h\,d\phi\). The section primitive is \(\beta=-h\,d\phi\)
with \(\omega=d\beta=d\phi\wedge dh\). The projected characteristic in
increasing \(b\) solves \((\phi',h')=(F_h,-F_\phi)\). The physical clock
uses the outward characteristic field \(\iota_K\nu=\Omega|_{\partial V}\)
for the Riemannian boundary volume.
[Taubes, (1.1)–(1.3)](https://arxiv.org/pdf/math/9901142#page=2) · [Physical orientation and clock](../notes/ROUNDED_JOINT_PASSAGE_20261130.md#passage-dwell-and-raw-action-on-a-slab)

In the fresh first-gap slab after both old tails, let \(B\) be the
physical prefix from the fixed section to the slab inlet. Let \(S\)
be the B45 physical suffix from that inlet to the next positive section
after two visits, including the background slab passage. Denote their
raw primitives by \(p,q\), respectively. Variation of the physical line
integrals gives \(dp=B^*\beta-\beta\) and \(dq=S^*\beta-\beta\), since
the interior variation pairs a tangent to the boundary against the
characteristic in \(d\alpha_0\). The maps and actions extend smoothly
to fixed neighborhoods of the relevant compact sets. Each map carries
the old annulus \(D_s=S^1\times[s,v]\) onto itself in its respective
coordinates. Near \(s\) from the scalar side both maps are shears that
preserve height. The first and second visits below \(s\) follow the
actual B45 graphs there.
[B45 composition](../notes/SCALAR_INTERFACE_20261130.md#a-cleared-change-across-the-b44-edge) · [Two-sided passage](SCALAR_INTERFACE_OUTER_20261130.md)

For \(l=s-d\) and \(D_l=S^1\times[l,v]\), write \(g(\psi),j(\psi)\)
for the lower graphs of \(BD_l\) and \(S^{-1}D_l\), in common inlet
coordinates \((\psi,h)\). Near \(s\) their graph property follows from
the nonzero angular derivative at the limiting circle and degree one.
Smoothness from the scalar side gives \(g-l,j-l=O(d^N)\) in each
fixed \(C^r\), for every fixed \(N,r\). The \(\beta\)-periods on
the two degree-one graphs are both \(-2\pi l\) by exactness. Their
height integrals consequently coincide. Both domains have top \(v\),
lower edges strictly below \(s\), and area \(2\pi d\) below \(s\).

Let \(M\) be the periodic zero-mean solution of \(M'=g-j\). Let
\(\eta_l,\eta_s\) be smooth height cutoffs supported within \(d/4\)
of \(l,s\), respectively, and equal to one within \(d/8\) of their
centers. For a fixed positive height unit \(d_*\), take
\(\varepsilon=d^3/d_*^2\), \(c_d=4\varepsilon\), and the unit-time
inlet Hamiltonian
\[
 H_d(\psi,h)=c_d\chi(h)+M(\psi)\eta_l(h)
                         +\varepsilon\eta_s(h)\cos\psi .
\tag{1}
\]
The fixed cutoff \(\chi\) is one on a slightly enlarged material band.
The matching and cosine cutoffs have disjoint supports. After allowing
for their rescaled derivatives, the matching term is \(O(d^N)\) in
any fixed \(C^r\), for every fixed \(N,r\). The cosine term tends to
zero in \(C^1\) since \(\varepsilon/d\to0\). The pedestal dominates
both terms on the enlarged band.

For the true background flow \(P_\tau^0\) from the inlet, slab length
\(D\), and nonnegative smooth time bump \(w\) of mass one, the actual
graph addition is \(w(\tau)H_d((P_\tau^0)^{-1}(\phi,h))\). Its \(C^1\)
norm tends to zero on the fixed chart. A signed vertical isotopy in
the cleared collar realizes this change of the parametrized ball.
Set \(\theta(\tau)=\int_0^\tau w(\eta)\,d\eta\), and let
\(\Phi^\theta\) denote the Hamiltonian flow of (1) with
\(\iota_{X_{H_d}}\omega=dH_d\). The actual track from \(\xi\) is
\(P_\tau^0\Phi^{\theta(\tau)}\xi\). Compact separation from the
negative deck copy on the second gap gives one insertion per pair.

Pulling the background primitive back by
\((\tau,\xi)\mapsto(\tau,P_\tau^0\xi)\) gives \(\beta+dL^0\).
Its derivative is \(\omega\) on the time cylinder and its difference
from \(\beta\) has zero periods, by retraction onto the inlet.
Choose \(L^0(0,\cdot)=0\). The changed pullback adds \(w H_d\,d\tau\).
With \(\xi'=\Phi^1\xi\), the actual slab action is
\[
 L^0(D,\xi')+I_d(\xi),\qquad
 I_d(\xi)=\int_0^1(H_d-h\partial_hH_d)(\Phi^\theta\xi)\,d\theta .
\]
The exit is \(P_D^0\xi'\), and the second pulse starts from the
remaining first-gap passage applied to this exit. The function
\(q(\xi')\) includes \(L^0(D,\xi')\) once. The exact complete
return and its raw action are
\[
 R_d=S\Phi^1B,\qquad
 A_d(z)=p(z)+I_d(Bz)+q(\Phi^1 Bz).
\tag{2}
\]
All angular terms use the continuous real lifts, including the fixed
old clockwise turns. Cartan's formula yields
\(dI_d=(\Phi^1)^*\beta-\beta\), hence
\(dA_d=R_d^*\beta-\beta\). A change of exact ambient gauge adds a
single coboundary evaluated at the true section endpoints.
[Slab conjugation and line integral](../notes/ROUNDED_JOINT_PASSAGE_20261130.md#passage-dwell-and-raw-action-on-a-slab)

## Moving domains and edge flux

At material time \(\theta\), the lower edge is
\(g_\theta=g+\theta(j-g)\). The segment at each angle lies in the
matching plateau, where \(\dot\psi=0\) and \(\dot h=j-g\).
The material line from \(s\) is \(m_\theta=s+\theta\varepsilon\sin\psi\).
It stays on the cosine plateau. The top is \(v\), so \(U_\theta=
\Phi^\theta BD_l\) is the region between \(g_\theta\) and \(v\),
and \(U_1=S^{-1}D_l\). Both directions of the physical return give
\(R_d D_l=D_l\). The material from below and above \(s\) respectively
fills \([g_\theta,m_\theta]\) and \([m_\theta,v]\) in vertical fibers.

On the cosine plateau the exact material map is
\((\psi,h)\mapsto(\psi,h+\varepsilon\sin\psi)\). Every crossing
path is in this plateau because \(|\dot h|\le\varepsilon\) in its
support and \(2\varepsilon<d/8\). The matching term has disjoint
height support. Since the prefix and suffix preserve the sides of
\(s\) on these regions, the complete return has the same two lobe
areas as this map. Integrating the height differences on the positive
and negative sine half-circles gives \(2\varepsilon\) each. Incoming
and outgoing lobes are distinct even though their signed total is zero.

With unnormalized section area \(d\sigma=d\psi\,dh\) or its
fixed-section counterpart, area preservation in (2) gives
\[
\begin{split}
 \int_{D_l}A_d\,d\sigma
 &=\int_{D_l}p\,d\sigma+\int_{S^{-1}D_l}q\,d\sigma\\
 &\quad+\int_0^1\left[2\int_{U_\theta}H_d\,d\sigma
       -\int_0^{2\pi}\{vH_d(\psi,v)-g_\theta H_d(\psi,g_\theta)\}\,d\psi
                       \right]d\theta .
\end{split}
\tag{3}
\]
In the lower transported region, integration of \(H_d-h\partial_hH_d\)
in the height variable gives the edge term
\(-m_\theta H_d(\psi,m_\theta)+g_\theta H_d(\psi,g_\theta)\).
In the upper region it gives
\(-vH_d(\psi,v)+m_\theta H_d(\psi,m_\theta)\).
The two interface terms cancel pointwise. The remaining edge terms
in (3) and the domain of the suffix integral both use the moved lower
graphs. A coboundary can have a nonzero raw integral on the old
\([s,v]\) under the new return because it now exchanges area.

The cosine contributes zero to (3) since its whole support is strictly
between the two outer edges and its angular mean is zero. The pedestal
contributes \(c_d|D_l|\). For the matching term, set
\(I_\theta^{\rm edge}=\int_0^{2\pi}g_\theta M\,d\psi\). Its bulk
integral is \(-I_\theta^{\rm edge}\) because the lower graph stays
in the unit plateau and \(M\) has zero angular mean. Its lower edge
adds \(I_\theta^{\rm edge}\) in (3). The total contribution is
\(-\int_0^1 I_\theta^{\rm edge}\,d\theta=-\int_0^{2\pi}g M\,d\psi\),
using \(\int (j-g)M=-\int M'M=0\). It is \(O(d^N)\) for every
fixed \(N\). Subtracting the old integral on \(D_s\) leaves the new
action terms and the two added regions of area \(2\pi d\) for
\(p\) and \(q\), respectively. Each added strip contributes \(O(d)\)
by boundedness on the fixed smooth neighborhoods.

## Uniform signs in physical time

The normalized numerator on \(D_l\) tends to the fixed B45 value
on \(D_s\), strictly below \(-943P/960\). This same strict bound
therefore holds for all sufficiently small positive \(d\). Put
\(k=s+d/2\) in the scalar-side affine strip. Both old maps preserve
\(C_k\), and (1) has zero vector field there. The return preserves
both \([l,k]\) and \([k,v]\). Uniformly on \([l,k]\), (2) tends
to \(A_s>0\), the constant raw B45 pair action on \(s\). The
starting heights tend uniformly to \(s\), \(\Phi^1\) tends
uniformly to the identity by \(C^1\) control, and \(I_d\) tends
uniformly to zero. The fixed-detuning functions \(p\) and \(q\)
are smooth on compact sets. Thus \(A_d>A_s/2\) on \([l,k]\),
including \(C_l\). The upper circle keeps its old positive raw
pair action with the addition \(c_d\). Subtracting the positive
unnormalized integral on \([l,k]\) leaves on \([k,v]\) a normalized
upper bound of \(-943P/960\), since this annulus has smaller area.
[B45 endpoint and annular estimates](../notes/SCALAR_INTERFACE_20261130.md#the-invariant-suspension-and-its-sign) · [Fixed-detuning positive endpoint](../notes/SCALAR_INTERFACE_20261130.md#a-periodic-return-on-the-attachment-side)

The roof \(T_d\) is the physical time of both visits at their actual
inlets. On the new slab it integrates
\[
 J_F\,db=
 \frac{\sqrt{D_N+F_b^2+F_\phi^2/\rho^2+\rho^2D_N F_h^2}}{D_N}\,db,
 \qquad D_N=\rho^2+4z_{\rm ax}^2 .
\]
The cleared working patch has positive lower bounds on \(\rho,D_N\)
and uniform graph \(C^1\) bounds. The slab has fixed positive base
duration. Its time is positive and bounded above and below uniformly.
The other actual transit times are bounded on the compact B45
passage neighborhoods by smooth dependence and transversality.
Hence there is a common finite \(T_{\max}\) for both-visit roofs.
For an invariant section probability \(m\), the suspension has
mean \((\int A_d\,dm)/(\int T_d\,dm)\). The invariant average
of the gauge coboundary vanishes. Area suspensions on \(D_l\) and
\([k,v]\) have mean \(<-943P/(960 T_{\max})\). Every invariant
section probability on either endpoint or on \([l,k]\) suspends to
a positive mean. Existence on the endpoint circles follows by
averaging iterates of any probability and taking a weak limit.
Both exchange lobes and all their iterates lie in the positive
layer. The negative area mean already occurs on its invariant
complement. [Physical clock](../notes/ROUNDED_JOINT_PASSAGE_20261130.md#passage-dwell-and-raw-action-on-a-slab)

## Fixed controls and scope

The new collar avoids the \(L\) guard and the restored radius-\(R\)
height at the fresh positive slab, and its negative deck copy is
separated from the retained flights. The original transverse disk
and the positive \(L\) and \(R\) trajectories keep their B45
actions, lifts and clocks, including both pairs in the odd \(R\)
case. The isotopy also fixes the interior spanning disk and marked
core. The lower taper of the pedestal can be fixed above the
finitely many material inlet heights of the B45 exterior cycle.
Those labels are strictly below \(s\) by side preservation on the
fixed small-detuning passages. Taking smaller \(d\) then keeps
the entire edit disjoint from this cycle as well.

The full-azimuth pedestal covers each old height of the scalar
reference in \([s,v]\) at the first encounter. The old rational-phase
test uses that reference's rotation and first-period lift. The
actual B45 prefix images \(BD_s=D_s\) are also covered. The matched
Gerig controls retain their separate normalization and clocks.
This analytic sign result pertains to the fixed prepared ball. Its
negative invariant mean excludes an outward positive primitive on
the resulting oriented three-sphere, where differences of trace
primitives are exact.
[Original disk, parity and controls](SCALAR_INTERFACE_FINAL_20261130.md) · [B45 exterior cycle](SCALAR_INTERFACE_OUTER_20261130.md) · [McDuff, Theorem 5.2 and Note 5.3](https://www.numdam.org/article/AIF_1987__37_1_107_0.pdf#page=18)
