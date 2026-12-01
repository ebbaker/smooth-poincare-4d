# QAF-E113 · A rectangular amplitude measurement and moving-edge width test

1 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Bounded analytical E113 under B23. Checkout
**634f5a9a4d50**, [R45 register](../REGISTER.md#r43r45--passages-through-the-grid-and-two-radial-face-fluxes)
**afed6a85e25c**. Exact serving model variant and effort unavailable. Fixed
inputs are [E64](RETURN_E64_BAND_PATH_20261201.md) **9df6b9b43784**,
[E70](RETURN_E70_ISOFLUX_PATH_20261201.md) **4b76a0d54311**,
[E91](RETURN_E91_RESIDUAL_TRANSPORT_20261201.md) **998d94ebbbfd**,
[E100](RETURN_E100_TWO_TIME_RIMS_20261201.md) **fc6ff2d1ecc8**,
[E106](RETURN_E106_ORIGINAL_FLUX_20261201.md) **8ca0930f7a2c**, and the
[middle transport manuscript](../../manuscript/middle_transport.tex)
**669c925e4ed1**.

One closed rectangle in the actual E70 product measures both signed
amplitudes from line integrals of its normalized primitive. This dispenses
with pointwise curvature data on the first box. For a moving edge the
local width test uses the transfer and the ribbon after subtracting the
known volume primitive. Even the complete normalized radial flux function
and pointwise squares would leave both amplitudes indeterminate under the
recorded qualitative premises. The original member has no recorded line
integrals or signed enclosures to decide either width test.

## Amplitudes from the original physical rectangle

Keep the smooth oriented twice-punctured minus Miller–Schupp specimen,
the fixed exterior \(A'\), E57 ball \(B_U\) in its E59 placement, E64
prenormalization \(P_v\) and unamended flat-normalized E70 path \(A_v\),
\(0\le v\le1\). Keep \(q=((0,3),e_3)\), \(s=2^{-7}\), \(I=r^2/2\),
\(I_0=2^{-15}\), and \(V_0=\pi^2s^4\), with outward cut orientation.
Use the marked end, both attachments and cap germs, the ball center \(J\)
and the entire rounded held set \(C\). All primitives and curvatures are
smooth and real. On the normalization product in its own physical
coordinates,
\[
 A_v=(I+c(v)\beta(t,W))\,dt+\eta,\qquad
 \eta=(x\,dy-y\,dx)/2,\quad \omega=d\eta=dx\wedge dy,
 \quad \nu=dt\wedge\omega,
 \quad F_v^2=2\,dI\wedge\nu .                       \tag{1}
\]
Here \(F_v=dA_v\), \(\beta\ge0\) has compact support, and
\(2c(v)J_\beta=V_0-H(v)\), where \(J_\beta=\int\beta\,\nu\) and
\(H(v)=\int_{S_s}P_v\wedge dP_v\). The two parameter end germs have
\(c=0\). The earlier and later rims are physical intervals in this
product, disjoint from the later E59 comparison slot.

Take \(t_a\) in the early literal rim and \(t_b\) in the late literal
rim of E100. In the closed round disk \(\mathcal D\) of that product
choose a literal side label \(W_b\) outside the transverse support of
\(\beta\). For \(W\in\mathcal D\), let \(\Gamma_W\) be the rectangle at
\(I=I_0\) whose forward time side is at \(W\) and whose backward time side
is at \(W_b\). Its horizontal sides use the same disk chord in opposite
directions. The two \(I_0\,dt\) integrals cancel and the two \(\eta\)
integrals cancel. The pulse contributes only on the forward time side.
Thus the gauge-invariant circulation and its transverse integral are
\[
 M(v,W)=\oint_{\Gamma_W}A_v=c(v)L_\beta(W),\qquad
 L_\beta(W)=\int_{t_a}^{t_b}\beta(t,W)\,dt,
 \qquad
 \int_{\mathcal D}M(v,W)\,\omega=\frac{V_0-H(v)}{2}.  \tag{2}
\]
The formula also holds on a smooth gauge representative because an
exact differential integrates to zero around the circuit. The rectangle
with any interior \(W_*\) at which \(L_*=L_\beta(W_*)>0\) suffices
when that single calibration is available. It exists by compact support
and nonnegativity with \(J_\beta>0\). Put \(M_*=M(\cdot,W_*)\).
The genuine signed amplitudes and E106 defects are
\[
 c_+=\frac{\max_v M_*(v)}{L_*},\qquad
 c_-=\frac{-\min_v M_*(v)}{L_*},\qquad
 (\Delta_-,\Delta_+)=2J_\beta(c_+,c_-).              \tag{3}
\]
The maxima on the right are nonnegative since both stationary ends
have zero circulation. Formula (2) also computes \(\Delta_\pm\) directly
from the transverse mean over all labels if the profile calibration is
unavailable. The physical \(W\) chords stay inside the same disk on the
whole tested product.

Both time endpoints can instead be arbitrary in the same physical
column. If one parameter \(v_\bullet\) has \(M_*(v_\bullet)\ne0\), all
subinterval rectangles at that one parameter determine the interval
integrals of
\(b(t,W)=\beta(t,W)/L_*\) by dividing their signed circulation by
\(M_*(v_\bullet)\). Continuous functions are determined by their
interval integrals. In particular this determines the E100 profile up to
the harmless common scaling. It suffices to recover
\(a_b(t)=\max_{W\in\mathcal D} b(t,W)\). For example, if the time
modulus of continuity of \(b\) is bounded by \(\rho\), then over a time
cell \(J\) the maximum over \(W\) of the measured cell average differs
from \(a_b(t)\) there by at most \(\rho(|J|)\). An evaluation on a finite
transverse net adds the corresponding transverse modulus. Taking the
supremum over \(W\) preserves each uniform error.

For physical rim lengths \(\ell_-,\ell_+>0\) and pulse interval
\(P=[p_0,p_1]\), let \(m_b\) solve
\[
 \int_P(a_b(t)-m_b)_+\,dt=(\ell_-+\ell_+)m_b.
\]
Then \(m_b=m_*/L_*\), where \(m_*\) is the E100 root for \(\beta\).
On the actual closed product with \(d_-=I_0-I_-\) and \(d_+=I_+-I_0\),
the E100 two-rim class admits a common collar exactly when
\[
 m_b\max_v M_*(v)<d_-,\qquad m_b[-\min_v M_*(v)]<d_+ .            \tag{4}
\]
The first test charges inward width and the second outward width. With
strict room the original E100 split proportions for the two rims give
one smooth scheduling choice across the family. If the full function
\(M_*\) vanishes then the pulse vanishes identically and requires no
replay. With nonzero pulse the root lies strictly above zero. Enclosing
\(a_b\) by an upper and lower profile and using the actual rim lengths
bounds the root by monotonicity. A uniform error \(\varepsilon_M\) on
\(M_*\) changes each signed extremum by at most \(\varepsilon_M\). For
an approximate genuine primitive on this circuit, a uniform one-form
error \(\varepsilon_A\) in the coordinate Euclidean norm gives
\(\varepsilon_M\le 2(t_b-t_a+|W_*-W_b|)\varepsilon_A\), before
integration error. Finite samples in \(v\) also need a uniform
parameter modulus or a certified interval enclosure. These are local
measurements of the normalized path, including at intermediate
parameters. [E100 profile and full collar](RETURN_E100_TWO_TIME_RIMS_20261201.md#sharp-common-radial-load-in-this-class)

## A width test with both boundary terms

Use one forward relative Moser sweep \(\Psi_v\), with Eulerian field
\(Z_v\) satisfying \(\iota_{Z_v}F_v=-\partial_v A_v+d f_v\). Let
\(S_0^P\) be the flat normalization patch containing the whole pulse,
\(S_v^P=\Psi_v(S_0^P)\), and let \(K_v\), \(E_v\) be its sweep and
edge ribbon, oriented by \(\partial K_v=S_v^P-S_0^P-E_v\). The transfer
is
\[
 T(v)=\int_0^v\int_{\partial S_w^P}(A_w(Z_w)+f_w)F_w\,dw.
\]
Cartan differentiation and Stokes give the E106 balance
\(\int_{K_v}F_v^2=-2c(v)J_\beta+T(v)-\int_{E_v}A_v\wedge F_v\).
In the actual E70 product let \(\mu=2(I-I_0)\nu\). This is a volume
primitive for (1) at every parameter and vanishes on the reference cut.
If the swept patch and ribbon lie in the product, Stokes for \(\mu\)
gives the exact projected load
\[
 Q(v):=\int_{S_v^P}\mu
      =-2c(v)J_\beta+T(v)-\int_{E_v}(A_v\wedge F_v-\mu).       \tag{5}
\]
Here the \(\mu\) ribbon also accounts for the change of physical
footprint. If \(S_v^P\) is a positive graph over its actual footprint
\(D_v\) in the \((t,W)\)-space, strict radial clearance implies
\[
       -2d_-\int_{D_v}\nu<Q(v)<2d_+\int_{D_v}\nu .              \tag{6}
\]
For a folded patch use the positive and negative projection masses
\(L^{\mathrm{pos}},L^{\mathrm{neg}}\) of the pullback of \(\nu\) to
the oriented patch. The integrand of \(Q\) is the signed projection
times \(2(I-I_0)\). Consequently (6) generalizes to
\[
 -2d_-L^{\mathrm{pos}}-2d_+L^{\mathrm{neg}}
       <Q(v)<2d_+L^{\mathrm{pos}}+2d_-L^{\mathrm{neg}}            \tag{7}
\]
when the projection has nonzero absolute mass. Strictness follows from
strict radial clearance on the compact patch. These are necessary
scalar conditions. For a fixed relative edge in the product, \(T=0\)
and both ribbon terms vanish. The E91 region argument in that case
remains stronger for a folded separating cut because it avoids
projection multiplicity. On a shared edge the adjacent patch has
opposite orientation and the same material edge under the same sweep.
The transfers and the \(A_v\wedge F_v\) ribbons cancel separately in
the sum. The \(\mu\) ribbons cancel as well wherever a common volume
primitive applies. The exterior patch elsewhere has its own actual
volume density. Whole-cut cancellation leaves a local width condition
on each patch, with its own transfer. [E91 relative volume proof](RETURN_E91_RESIDUAL_TRANSPORT_20261201.md#necessary-volume-balance-for-a-sphere-patch-with-a-fixed-edge)

There is a further simplification when the moving edge stays in one
four-dimensional region literal for the entire path. Write its
primitive and curvature \(\lambda,F\). On that material edge,
\(\iota_{Z_w}F=df_w\), and the ribbon pullback is
\(\iota_{Z_w}(\lambda\wedge F)=\lambda(Z_w)F-\lambda\wedge df_w\).
Each closed edge surface has
\(\int\lambda\wedge df_w=\int f_w F\) by Stokes on \(f_w\lambda\).
Thus
\[
 T(v)-\int_{E_v}\lambda\wedge F
       =2\int_0^v\int_{\partial S_w^P} f_w F\,dw               \tag{8}
\]
when all relevant edge surfaces lie in that region. The same formula
applies to a single face with boundary if the side collars are fixed
and \(f_w\) vanishes there, since the boundary integral of
\(f_w\lambda\) is then zero. A common literal germ makes this a single
weighted gauge integral. It gives zero if \(f_w\) vanishes near the
material edge. The next two local tests exhibit the other possibilities.

### Two literal seam tests

In a free literal product straddling a constant-time face \(t=t_*\),
let \(\chi(W)\ge0\) be nonzero and supported strictly inside its
transverse disk, and write \(J_\chi=\int\chi\,\omega\). Use the
orientation of the outgoing face of the earlier patch. Let
\(\zeta(t)\) rise from zero to one in an interval of length \(L_L\)
below \(t_*\), fall from one to zero in an interval of length \(L_R\)
above, and be stationary near their ends and the shared face. These
are literal times for this seam construction. For a smooth scalar
\(g(v)\) zero on the stationary parameter germs, choose
\(f_v=g'(v)\zeta(t)\chi(W)\) on the swept collar. With
\(\iota_{X_\chi}\omega=d\chi\), the ambient flow there is
\[
 (I,t,W)\longmapsto
 \big(I+g(v)\zeta'(t)\chi(W),\ t,
             \phi_{X_\chi}^{g(v)\zeta(t)}(W)\big).              \tag{9}
\]
Indeed \(\chi\) is constant along \(X_\chi\). Strict radial room
permits a cutoff in a slightly larger collar, without changing (9)
on the smaller sweep. The face remains at \(I_0,t_*\) as a set and the
ribbon there has rank at most two. Its transfer is \(2g(v)J_\chi\)
by (8). Direct integration of the height on the earlier and later
patches gives the corresponding opposite volumes, since \(\zeta\)
changes by \(+1\), then by \(-1\). If \(g_+=\max[g]_+\),
\(g_-=\max[-g]_+\), and \(b_\chi=\max\chi\), the sharp strict
conditions in this ramp class are
\[
 g_+ b_\chi<\min(d_+ L_L,d_- L_R),\qquad
 g_- b_\chi<\min(d_- L_L,d_+ L_R).                            \tag{10}
\]
Each ramp has integrated absolute derivative one, so its maximum rate
strictly exceeds the reciprocal of its length with stationary time
collars. With slack on both rates, smooth ramps arbitrarily close to
constant rate in the interiors give both inequalities with a smaller
common collar. This constructs a local adjustment of either sign when
there is a free literal rectangle for it. Its charge sums to zero on
the union of the patches.

For a genuinely moving face take instead
\(f_v=g'(v)(I-I_0)\kappa(t)\chi(W)\) with a time cutoff \(\kappa=1\)
along the whole face motion, supported strictly inside a literal time
interval. Choose \(\|g\|_\infty b_\chi\) below the time clearance.
On the original cut \(I=I_0\) this yields
\(Z_v=-g'(v)\kappa(t)\chi(W)\partial_t\), so the face becomes
\(t=t_*-g(v)\chi(W)\) while staying at \(I_0\). On the moving face
\(F=\omega\) and \(f_v=0\). The transfer is \(-I_0g(v)J_\chi\),
from \(\lambda(Z_v)\), and the ribbon integral is the same
\(-I_0g(v)J_\chi\), from \(I_0\,dt\wedge\omega\) at \(I=I_0\).
Both are nonzero when \(g(v)\ne0\). The swept four-volume is zero
there. This verifies the sign of the cancellation for actual moving
edges. Neither test assumes or constructs a transport in the unknown
complementary core.

## Limits of the recorded realization data

E64 chooses an absolute homotopy of positive symbols, makes the jet
relative, then holonomizes it and smooths the resulting genuine family.
The common angular region, stationary endpoints and positivity are
controlled. The formal underlying primitive is prior to holonomization.
The relative theorem gives the stated existence with free radial exits.
Neither its recorded application nor the subsequent smoothing specifies
the resulting intermediate trace. The E70 profile and true product
sizes are given by an admissible bump and strict geometric clearance.
The manuscript, R45 handoffs and computation index supply no realized
profile or rim lengths, intermediate circuit values, or uniform error
enclosure for this member. [E64 realization](RETURN_E64_BAND_PATH_20261201.md#relative-formal-homotopy-and-parametric-passage)
· [E70 product and support](RETURN_E70_ISOFLUX_PATH_20261201.md#a-literal-column-on-the-actual-band)
· [Computation index](../../numerics/README.md)

There is an exact information obstruction even if all normalized
radial slice fluxes and all volume densities were supplied. In the
common literal angular collar inside \(U_0\) from E106, take a disjoint
physical product with a nonnegative compact bump \(\gamma\) and
\(J_\gamma=\int\gamma\,dt'\wedge\omega'>0\). As an alternative to
the original prenormalization, add \(\theta(v)\gamma\,dt'\)
there, with the same physical product lift across the whole closed
band. Its square equals the original square pointwise. It shifts
each prenormalization radial slice flux by \(2\theta(v)J_\gamma\)
by the same exact suspension calculation as E70. Applying the original
flat normalization rule with the same \(\beta\) gives coefficient
\(\widetilde c=c-\theta J_\gamma/J_\beta\) in the original
normalization product. The two changes of normalized radial slice flux
cancel at every radius. The normalized squares are pointwise unchanged
also there. All original endpoint and held germs and both literal rims
persist for \(\theta\) zero on the endpoint plateaus. Taking
\(\theta=J_\beta(c-\widetilde c)/J_\gamma\) realizes any smooth
\(\widetilde c\) with those plateaus, including independent positive
and negative peaks supported on two disjoint parameter intervals.
Thus the same listed data allow either of (4) to pass or fail. This
compares different admissible realizations and makes no change to the
original path used in (1)–(8).

The circuit \(M_*(v)\) on the actual normalized product with a profile
calibration and actual widths and rim lengths would decide the local
E100 test. A coupled moving-edge test needs one common sweep and its
actual edge and projection data, or verified relative sign and
clearance conditions of its own. The normalization result alone
leaves the complementary core, native seed and E40/E41 held gates
at their existing evidence scope. The [sole register](../REGISTER.md)
owns the release conditions.
