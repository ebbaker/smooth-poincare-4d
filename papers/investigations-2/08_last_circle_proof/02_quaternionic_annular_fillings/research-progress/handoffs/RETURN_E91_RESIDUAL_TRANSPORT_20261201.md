# QAF-E91 · One relative gauge and the signed volume of a folded sweep

1 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Bounded analytical E91 under B23 on checkout
**c6c8e6e93775**. The [R38 request](REQUEST_R38_E89_E91_20261201.md),
blob **374fad7c3c39**, designates GPT-6.2 Sol/ultra. Exact serving
settings are unavailable. Fixed inputs are the [R37 continuation](../../continuation-notes/RESUME_MIDDLE_AND_SIDE_CUTS_20261201.md)
**298566209ae8**, [middle transport](../../manuscript/middle_transport.tex)
**b4c867dc93be**, [E64](RETURN_E64_BAND_PATH_20261201.md)
**9df6b9b43784**, [E67](RETURN_E67_MOVING_CUT_20261201.md)
**2b62d0b6fbf2**, [E70](RETURN_E70_ISOFLUX_PATH_20261201.md)
**4b76a0d54311**, [E80](RETURN_E80_SHAPED_WALLS_20261201.md)
**07fb1035d6f9**, [E83](RETURN_E83_STATIONARY_COLUMNS_20261201.md)
**2382ae331111**, [E86](RETURN_E86_MIDDLE_SEPARATION_20261201.md)
**2f7cf4942774** and [E88](RETURN_E88_NORMALIZATION_RIM_20261201.md)
**40bd5d19379a**. Evidence consists of exact identities and conditional
clearance tests on the fixed band, and explicitly amended controls.

A prescribed smooth separator needs a strict sign only on its zero
set. An exact relative measure test there gives one smooth gauge for
the entire middle interval. The signed volume between the original
and transported cuts gives a necessary local width bound for every
box-supported sweep, including folds. The available original
interpolation data give neither a middle separator with verified
signs nor the normalization-column amplitude needed for the volume
test.

## Common-gauge separator on the compact residual

Keep the smooth oriented twice-punctured minus Miller–Schupp specimen,
the E38 primitive \(A'\), one E57 comparison ball \(B_U\), and the
unmodified E70 path \(A_v\). Retain the original \(q\)-Cartesian
marking, \(s=1/128\), \(I=r^2/2\), \(I_0=s^2/2\), the original marked
end, both framed attachments and cap germs, comparison center \(J\),
and the whole rounded held set \(C\). Let
\(\mathcal K=[I_-,I_+]\times S^3\) be the tested closed physical band
inside the genuine path domain. Use \(F_v=d_xA_v\), \(u=1-v\), and
\[
 \iota_{\Xi^f_u}F_{1-u}=\dot A_{1-u}-d_x f_u,
\]
where the dot is the forward \(v\) derivative. Here \(f_u\) is written
in the backward parameter. Fix a middle interval \([a,b]\), the actual
compact incoming image \(H\) at \(a\) and a verified open
comparison-reachable set \(O\) at \(b\), both in the open radial band.
The zero choice of base gauge applies to the E83 regional sweep.
More generally let \(f^0\) be one smooth base gauge agreeing with all
previously certified pieces where agreement is required. Choose the
open spacetime patch \(\mathcal G\) where a correction may be
supported, inside the physical free inlet and away from any
trajectories, held collars and parameter joins kept in the base
gauge. [E78 terminal interval](RETURN_E78_TERMINAL_INTERVAL_20261201.md#the-original-e70-terminal-interval)
· [E79 relative join](RETURN_E79_COLLAR_CONTINUATION_20261201.md#transfer-and-smoothing-on-the-original-parameter-path)
· [E83 overlap](RETURN_E83_STATIONARY_COLUMNS_20261201.md#a-true-two-sided-regional-overlap-at-every-parameter)

Take a smooth real function \(P\) on a neighborhood of the slab with
\(P(a,H)<0\) and \(P>0\) on the two radial faces at every time and on
\(\{b\}\times(\mathcal K\setminus O)\). At each \(u\) write
\(Z_u=\{x\in\mathcal K:P(u,x)=0\}\) and define
\[
 \iota_{Y_u}F_{1-u}=-d_xP,\qquad
 p_u=-(\partial_u+\Xi^{f^0}_u)P .
\]
The identity \(d_xP(\Xi^f)=\dot A(Y_u)-Y_u f\) gives
\[
   -(\partial_u+\Xi^{f^0+\phi}_u)P=p_u+Y_u\phi_u .
\]
For each nonempty \(Z_u\), let \(\mathcal M_u\) be the probabilities on
\(Z_u\) annihilating \(Y_u\varphi|_{Z_u}\) for all
\(\varphi\in C_c^\infty(\mathcal G_u)\), viewed as ambient functions
extended by zero. There is one jointly smooth correction with compact
support in \(\mathcal G\) having strictly negative material derivative
on the spacetime zero set if and only if
\[
            \min_{\mu\in\mathcal M_u}\int_{Z_u} p_u\,d\mu>0
            \qquad\text{for every nonempty }Z_u .                 \tag{1}
\]
This also works for a critical zero level. The smooth Hamiltonian
field \(Y_u\) preserves \(P(u,\cdot)\) and any trajectory in \(Z_u\)
remains in that compact level away from the radial faces. The
normalized long-time averages on such a trajectory have a weak limit
along a subsequence, and the average of each \(Y_u\varphi\) tends to
zero by bounded endpoint values. Thus \(\mathcal M_u\) is nonempty and
weakly compact. At a critical point of \(P(u,\cdot)\) in \(Z_u\), the
Dirac measure tests \(-\partial_uP>0\).

For necessity integrate the positive defect against each measure.
For sufficiency at a fixed time, separate the affine space
\(p_u+\{Y_u\varphi|_{Z_u}\}\) from the open strictly positive cone in
\(C(Z_u)\) if they are disjoint. A separating real functional
annihilates the derivative space by translation, is nonnegative by
scaling inside the positive cone, and evaluates \(p_u\) at most
zero. Its probability normalization contradicts (1). On a fully
traversing regular patch, each directed chord between fixed relative
collars tests the integral of \(p_u\) individually. Closed orbits,
confined invariant probabilities and fixed points of the
characteristic field give additional tests wherever appropriate.
[E80 wall measure and chords](RETURN_E80_SHAPED_WALLS_20261201.md#exact-strict-relative-tests-on-prescribed-walls)

For each time choose the resulting ambient correction with compact
support in \(\mathcal G_u\) and use that spatial function at nearby
times. Openness of \(\mathcal G\) keeps its support admissible.
Continuity and compactness preserve the sign on nearby zero sets:
any sequence of violations with times tending to the chosen time
would have a subsequence limiting to a violation on \(Z_u\).
An empty \(Z_u\) remains empty locally. A finite time cover and a
smooth partition of unity now give a single correction. Its
spatial derivative is a convex combination of the fixed-time
corrections since the weights depend only on \(u\). Its support has a
common margin in \(\mathcal G\). In particular this construction
retains the base gauge on the whole protected overlap and on
neighborhoods of \(a,b\) when corrections there are excluded.

Along an incoming trajectory a first zero of \(P\) would require
nonnegative material derivative. The strict sign on the zero set
excludes it, and the radial and terminal signs therefore give
strict physical clearance and arrival in \(O\). The compact
incoming set has a true swept neighborhood by continuous
dependence. For a fixed realized gauge with successful transport,
E86's material-label separator gives a converse with strict
derivative on the whole slab. The restricted zero-set criterion
allows a test of a proposed separator without imposing derivative
signs off its boundary. If the derivative has a strict sign on the
zero set, compactness gives a uniform strictly signed strip
\(\{|P|\le\delta\}\) for sufficiently small \(\delta>0\). This
allows the \(C^1\) approximation argument of E86 on a genuine
supported rectangle, including an enclosure of the strip where
an approximate separator could vanish. [E86 fixed-gauge separator and approximation](RETURN_E86_MIDDLE_SEPARATION_20261201.md)

One can use the reachable tube at an entry time that depends on
the trajectory. Let \(\mathcal R\) be an open spacetime tube whose
points sweep compactly to the comparison under the base gauge,
and keep the correction off that continuing transport. The set
of tested zeros can then be
\(Z_u=\{x:P(u,x)=0,\ (u,x)\notin\mathcal R\}\). This set is compact
at fixed time, with a closed graph in time, so separation and
the finite time-cover construction still apply. With truncated
levels, the annihilating measure test is vacuous on a nonempty
level if its family of measures is empty. Failure of strict
feasibility would construct such a measure by separation. A
first zero before entry into \(\mathcal R\) is excluded by the
same argument. After entry, use the protected base transport.
This applies to a smaller verified E83 image tube whenever the
chosen support permits the required protection.

## Necessary volume balance for a sphere patch with a fixed edge

Let \(Q=[I_-,I_+]\times P_0\) be a physical product in a free box,
where \(P_0=[t_-,t_+]\times\overline D\) is an oriented
time–transverse product. Its cut patch is \(S=\{I_0\}\times P_0\).
Suppose a backward sweep \(\Phi_u\) of a full collar of \(S\)
stays strictly between the radial faces and fixes a neighborhood
of the lateral boundary of \(Q\), in common literal germs.
The admissible class here has one gauge supported away from that
lateral boundary. Cut off the flow field outside the compact sweep,
leaving it equal to the actual field near the sweep, to obtain an
ambient isotopy of the box fixing radial and lateral collars.
Let \(Q_-^0\) be the region below \(S\), and \(Q_-^v\) its image under
the ambient isotopy at \(u=1-v\). Its top \(\Phi_u(S)\) may fold over
the physical \(P_0\). It is an embedded separating cut, with the
same relative orientation as \(S\), and the region it bounds is
counted once.

Set \(H_v^{P_0}=\int_S A_v\wedge F_v\). On the transported collar
\(\Phi_u^*F_{1-u}=F_1\), and Cartan's formula gives
\[
 \partial_u(\Phi_u^* A_{1-u})
    = d_x\bigl(\Phi_u^*(A_{1-u}(\Xi_u^f)-f_u)\bigr).
\]
The integrated primitive correction vanishes near \(\partial S\)
with the relative normalization. Thus the flux on \(\Phi_u(S)\)
is \(H_1^{P_0}\). Applying Stokes to the two lower regions with the
same lower face and same below-cut lateral boundary gives
\[
   \int_{Q_-^v}F_v^2-\int_{Q_-^0}F_v^2=H_1^{P_0}-H_v^{P_0}.
\]
In particular, writing
\(\mathcal V_-^v=\int_{Q_-^0}F_v^2\) and
\(\mathcal V_+^v=\int_{Q\setminus Q_-^0}F_v^2\), positivity yields
\[
            -\mathcal V_-^v < H_1^{P_0}-H_v^{P_0}
                              < \mathcal V_+^v .                 \tag{2}
\]
Both signs are strict since there are positive-width radial
collars strictly below and above the transported cut. For a
graph in a constant density this reduces to the integral of its
signed height. The ambient region proof extends the same signed
budget to folds. The argument on products with corners uses the
common literal boundary germs on all faces.

A gauge allowed to couple this box to the rest of the inlet can
move its material boundary. For that general sweep the exact
transfer identity is
\[
 \frac{d}{du}\int_{\Phi_u(S)} A_{1-u}\wedge F_{1-u}
   =\int_{\partial\Phi_u(S)}
       \bigl(A_{1-u}(\Xi_u^f)-f_u\bigr)F_{1-u}.                    \tag{3}
\]
This follows by differentiating the transported primitive and
curvature as above before imposing the relative boundary
condition. The right side cancels for opposite orientations of
a boundary shared by two cut patches. The full-sphere flux
preservation uses this cancellation. Condition (2) with zero
transfer concerns the gauge class with a fixed lateral edge.

## Applying (2) to the original normalization column

Use E70's own physical unitary chart and the whole tested product
with the pulse supported strictly in its angular interior. Here
\(A_v=I\,dt+\eta+c(v)\beta(t,W)\,dt\),
\(F_v^2=2\,dI\wedge dt\wedge\omega\),
\(\eta=(x\,dy-y\,dx)/2\), \(\omega=dx\wedge dy\), and
\(c(1)=c(0)=0\). Set \(J_\beta=\int_{P_0}\beta\,dt\wedge\omega>0\)
and \(L_0=\int_{P_0} dt\wedge\omega>0\). Stokes on \(S\) gives
\(H_v^{P_0}-H_1^{P_0}=2c(v)J_\beta\), since the perturbation
vanishes near the lateral boundary. With
\(d_-=I_0-I_-\), \(d_+=I_+-I_0\), equation (2) becomes
\[
   \frac{J_\beta}{L_0}\max_v[c(v)]_+<d_-,
   \qquad
   \frac{J_\beta}{L_0}\max_v[-c(v)]_+<d_+ .                        \tag{4}
\]
The signs agree with the exact zero-gauge graph
\(I=I_0-c(v)\beta(t,W)\), for which the volume difference is
\(-2c(v)J_\beta\). The relative E88 reversal also gives that same
volume difference because its retained pulse and exact reverse
have opposite integrals. These are independent checks of the
factor and signs. The width bound uses the full *physical* time
and transverse area of the chosen lateral support domain.
[E70 compact pulse and flux](RETURN_E70_ISOFLUX_PATH_20261201.md#flat-cut-flux-correction)
· [E88 exact rim comparison](RETURN_E88_NORMALIZATION_RIM_20261201.md#relative-gauge-isotopy-and-flux)

## Which fixed-member data are determined

E38 constructs the actual native primitive from a relative
positive completion and relocation. E57 supplies the filled
comparison by another relative construction. E64 proves existence
of a genuine path via a relative formal homotopy, open invariant
relation and smoothing. E70 specifies the correcting coefficient
from the unnormalized cut flux and an admissible pulse. These
records fix endpoint germs, support conditions, positivity and
the normalized flux. The unnormalized path's joint coefficients
and parameter derivatives in the strict core, the two extrema of
its flux defect, and the actual chosen pulse and spare widths
have no evaluation data for the original member. In particular,
the interpolated *underlying* formal primitive of E64 is not the
genuine output of the parametric construction. The cut flux
\(\pi^2s^4\) of the normalized path gives its value after
normalization and gives no signed bound on the flux that was
corrected. [E38 native relocation](RETURN_E38_MATCHED_COMPLEMENT_20261201.md#full-native-match-and-exact-signed-flux)
· [E57 comparison](RETURN_E57_ONE_DISK_REPLAY_20261201.md#relative-extension-and-every-complementary-exit)
· [E64 path realization](RETURN_E64_BAND_PATH_20261201.md#relative-formal-homotopy-and-parametric-passage)

Two exact controls quantify the freedom in these inputs.

- On any compactly supported free core patch, add
  \(d_x(\rho(v)\psi(x))\) to the path, with \(\rho\) zero on the
  stationary endpoint germs. All curvatures and the entire closed
  cut flux are preserved by exactness. At an interior \(v_*\)
  where \(\rho(v_*)=0\), the instantaneous zero-gauge field changes
  by \((F_{v_*}^{\flat})^{-1}\rho'(v_*)d_x\psi\), where
  \(F_v^\flat Z=\iota_Z F_v\). This can realize any change at an
  interior point. The common gauge
  \(\phi_u=\rho'(1-u)\psi\) cancels this change throughout the
  path. Thus endpoint, square and flux data alone fail to
  determine even the local zero-gauge test field.

- In an admissible realization reserving a second disjoint
  literal product within the free rim, let its nonnegative
  compact pulse be \(\gamma(\hat t,\hat W)\), with
  \(J_\gamma=\int\gamma\,d\hat t\wedge d\hat x\wedge d\hat y>0\).
  Both literal products can be placed with strict margins inside
  the open angular rim, using the unitary physical product
  construction of E70 and keeping the later slot outside. Add
  \(m(v)\beta\,dt\) on the first column and
  \(-m(v)J_\beta\gamma\,d\hat t/J_\gamma\) on the second.
  The second column may equivalently carry the added term in the
  prenormalization path before the E70 correction. Here \(m\)
  is any smooth function supported away from the stationary
  parameter ends. The added fluxes cancel exactly, and each
  product keeps the positive square for every prescribed
  amplitude. This changes the first coefficient to \(c+m\), in
  either sign, with the same original ball, endpoint primitives,
  band and whole-cut flux. A large positive or negative value
  forces failure of (4) for every folded sweep supported relative
  to that first product. Formula (3) specifies the extra
  boundary term available to a gauge using the surrounding
  inlet. The control changes the interpolation and concerns
  only the stated relative box class.

For the original compact residual, one can use (1) once an
actual physical \(F_v,\dot A_v\) enclosure, the incoming image
and verified receiving set, and a separator or signed
characteristic data are available in one common gauge. For the
original normalization product, (4) is a separate signed
necessary comparison of measured amplitudes and physical
volume. Neither comparison has been evaluated on the original
member. The [sole register](../REGISTER.md) retains the E40/E41
release conditions.
