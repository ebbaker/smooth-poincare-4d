# QAF-E106 · The signed flux of the original normalization

1 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Bounded analytical E106 under B23, [R43 revision
1](REQUEST_R43_E104_E106_20261201.md), baseline **43da255e4eda**. The request
designates GPT-6.2 Sol/ultra. The actual serving variant and effort are
unavailable.

Two tangential time coefficients of the genuine E64 curvature determine its
signed flux defect on the original cut. The endpoint cancellations are exact.
The recorded construction gives no intermediate coefficient values or
enclosures, leaving both signed extrema and the full-column clearance open.

## Native input, ball and path

Use the smooth oriented twice-punctured minus Miller–Schupp specimen, fixed
native primitive \(A'\), E57 ball \(B_U\) after E59 placement, and unamended
E64 family \(P_v\) from \(B_U\) to \(A'\), \(0\le v\le1\). The smooth real
exact curvatures have positive square. Keep \(q=((0,3),e_3)\), the marked
pole and end, both framed attachments and cap germs, the ball center \(J\)
and the full rounded set \(C\). Use \(s=2^{-7}\), \(I=r^2/2\),
\(I_0=2^{-15}\) and the outward cut orientation. The flat cut is \(S_s\),
with common endpoint flux \(V_0=\pi^2s^4=\pi^2 2^{-28}\).
[E38, **472a0bb38806**](RETURN_E38_MATCHED_COMPLEMENT_20261201.md#full-native-match-and-exact-signed-flux)
· [E57, **12152287c43a**](RETURN_E57_ONE_DISK_REPLAY_20261201.md)
· [E59, **80cc1450a497**](RETURN_E59_INLET_FACTORIZATION_20261201.md#placement-and-complete-closed-germs)

E38 pulls back a genuine native seed by the inverse of a volume relocation
at its first flux hit. E57 uses a genuine auxiliary seed and a separate
first-hit relocation. Those first-hit equations certify \(V_0\) at both
ends. E59 places the entire ball discrepancy on the cut in the first literal
native box \(Q_0=[t_0,t_1]\times D_R\), where \(A'|_{S_s}=I_0\,dt+\eta\),
\(\eta=(x\,dy-y\,dx)/2\), and \(\omega=d\eta=dx\wedge dy\). The unmeasured
native seed at the original gate is part of the common term that cancels
outside \(Q_0\). E64 forms an interpolated underlying section with a formal
derivative, holonomizes using the free radial ends and smooths in \(v\).
The genuine cut coefficients after those steps enter the calculation.
Eliashberg–Mishachev, first edition, p. 64, Theorem 7.2.4, supplies relative
parametric existence for an open diffeomorphism-invariant relation on an open
manifold when each complementary component of the closed relative set has an
exit. Its application here gives no flux error on the intermediate cut.
[E59 signed scalar](RETURN_E59_INLET_FACTORIZATION_20261201.md#trapping-and-the-signed-scalar-on-the-residual-box)
· [E64, **9df6b9b43784**](RETURN_E64_BAND_PATH_20261201.md#relative-formal-homotopy-and-parametric-passage)
· [Primary theorem](https://nzdr.ru/data/media/biblio/kolxoz/M/MD/MDdg/Eliashberg%20Y.%2C%20Mishachev%20N.%20Introduction%20to%20the%20h-Principle%20%28AMS%2C%20Graduate%20Studies%20in%20Math.%2C%20vol.%2048%2C%202002%29%28216s%29_MDdg_.pdf#page=78)

## Exact reduction at the cut

Let \(u=j_s^*(P_v-A')\) in the E59 coordinates, compactly supported in the
interior of \(Q_0\). Write the cut curvature of \(P_v\) as
\(b=b_{xy}\omega+dt\wedge(p_x\,dx+p_y\,dy)\), so \(du=b-\omega\).
Hold \(v\) fixed and define
\[
 G(t,W)=\int_{t_0}^t (p_x,p_y)(\tau,W)\,d\tau,\qquad
 z=W-w_*,\qquad H(v)=\int_{S_s}P_v\wedge dP_v .
\]
Then
\[
 \boxed{\quad H(v)-V_0=\int_{Q_0}
     (z\cdot p+G_y p_x-G_x p_y)\,dt\,dx\,dy .\quad}           \tag{1}
\]
Only the two scalar curvature fields \(p_x,p_y\) on the physical cut enter
(1). There are no radial or parameter derivatives or characteristic
traversal hypotheses. [E89 primitive readout, **4eeafa5a0489**](RETURN_E89_ORIGINAL_AMPLITUDE_20261201.md#identifying-the-two-amplitudes-on-the-original-path)

To prove (1), put \(\phi(t,W)=\int_{t_0}^t u_t(\tau,W)\,d\tau\).
The temporal-gauge primitive \(u-d\phi\) has transverse coefficient \(G\)
because it is zero initially and its time derivative is \(p\). On the upper
time collar \(u=0\), so \(G(t_1,\cdot)=-\nabla_W\phi(t_1,\cdot)\).
The function \(\phi(t_1,\cdot)\) vanishes near the transverse side. Stokes
gives \(H-V_0=\int_{Q_0}(2u\wedge\omega+u\wedge du)\).
The linear term is \(2\int_{D_R}\phi(t_1,W)\omega\), which equals
\(\int_{D_R}z\cdot G(t_1,W)\omega\) by \(\operatorname{div}_W z=2\)
and integration by parts. The time integral of \(p\) gives the first
term of (1). In the quadratic term replace \(u\) by \(u-d\phi\),
since \(du=0\) near the boundary, and expand the wedge product. It yields
\(G_y p_x-G_x p_y\). The genuine \(p\) is zero at the native endpoint.
At the ball endpoint (1) vanishes by the E59 scalar, including through
the stationary parameter germ.

For a uniform enclosure, let \(L_0=t_1-t_0\). If
\(\|p-\widehat p\|_\infty\le\varepsilon\) in Euclidean norm and \(M,\widehat M\)
bound the norms of \(p,\widehat p\) respectively over the cut and parameter
interval, substituting \(\widehat p\) changes (1) by at most
\[
 \pi R^2\varepsilon\left(RL_0+\tfrac12 L_0^2(M+\widehat M)\right).
\]
Use \(|G-\widehat G|\le(t-t_0)\varepsilon\) and bound the difference of
the determinants by \((t-t_0)\varepsilon(M+\widehat M)\). This is an
enclosure of coefficient error before any integration error.

## Both rims and both radial widths

In E70's own unitary physical product, the normalized primitive is
\(A_v=I\,dt+\eta+c(v)\beta\,dt\). Its curvature has square
\(F_v^2=2\,dI\wedge dt\wedge\omega\). For the chosen nonzero compact
profile \(\beta\ge0\), put \(J_\beta=\int\beta\,dt\,\omega\).
The linear cross term against \(\omega\) and the vanishing quadratic
term of the pulse give
\[
 c(v)=\frac{V_0-H(v)}{2J_\beta},\qquad
 c_+=\frac{\Delta_-}{2J_\beta},\quad c_-=\frac{\Delta_+}{2J_\beta},
 \qquad \Delta_-=V_0-\min H,\quad \Delta_+=\max H-V_0 .
\]
A direct normalized evaluator at one fixed label with
\(\partial_x\beta\ne0\) alternatively reads
\(c(v)=-F_v(\partial_t,\partial_x)/\partial_x\beta\) for all \(v\).
A nonzero derivative in \(x\) or \(y\) exists by compact transverse support.
[E70, **4b76a0d54311**](RETURN_E70_ISOFLUX_PATH_20261201.md#flat-cut-flux-correction)

Use the physical widths \(d_-=I_0-I_-\) and \(d_+=I_+-I_0\) on the
closed product containing the pulse, both literal time rims, the
connectors, transverse disk \(\mathcal D\) and full side and corner
germs. On a common \(r\)-band \([a,b]\) they are
\((s^2-a^2)/2\) and \((b^2-s^2)/2\), subject to actual product clearance.
Let \(a_\beta(t)=\max_{\mathcal D}\beta(t,\cdot)\) on the pulse
interval \(P\). The sharp E100 profile infimum \(m_*\) solves
\(\int_P(a_\beta-m_*)_+dt=(\ell_-+\ell_+)m_*\) for the two chosen
physical lengths. A peak bound \(m\) leaves at least the integral on the
left to replay. The stationary clocks together replay strictly less than
\((\ell_-+\ell_+)m\). With strict room the retained mass splits in the
ratio \(\ell_-:\ell_+\), and the two inverse clocks fit. Thus (1)
feeds the exact split-profile test
\[
       \Delta_-<\frac{2J_\beta d_-}{m_*},\qquad
       \Delta_+<\frac{2J_\beta d_+}{m_*}.                    \tag{2}
\]
Positive \(c\) spends inward width and negative \(c\) spends outward
width. For fixed-edge sweeps, even with folds in this column, the weaker
necessary bounds are \(\Delta_-<2d_-V\) and \(\Delta_+<2d_+V\), where
\(V=\int dt\,\omega\) over the support product.
Indeed \(J_\beta/m_*<|\mathcal D|(|P|+\ell_-+\ell_+)\le V\) when the
product uses \(\mathcal D\), by integrating
\(a_\beta\le m_*+(a_\beta-m_*)_+\) with strictness on the time collars.
The rim lengths belong to the normalization product. The separate E59
later slot belongs to the comparison inverse.
[E88, **40bd5d19379a**](RETURN_E88_NORMALIZATION_RIM_20261201.md)
· [E100, **fc6ff2d1ecc8**](RETURN_E100_TWO_TIME_RIMS_20261201.md#sharp-common-radial-load-in-this-class)
· [E91, **998d94ebbbfd**](RETURN_E91_RESIDUAL_TRANSPORT_20261201.md#applying-2-to-the-original-normalization-column)

## Moving edges

Use a common forward Moser sweep \(\Psi_v\) with Eulerian field \(Z_v\),
\(\iota_{Z_v}F_v=-\partial_v A_v+d f_v\). For the flat normalization
patch \(S_0^P\) let \(S_v^P=\Psi_v(S_0^P)\). Cartan differentiation
gives the material flux change
\[
 T(v)=\int_0^v\int_{\partial S_w^P}(A_w(Z_w)+f_w)\,F_w\,dw .
\]
At fixed \(v\), write \(K_v\) for a swept chain and \(E_v\) for its
side ribbon with \(\partial K_v=S_v^P-S_0^P-E_v\).
Stokes gives the local signed volume
\[
 \int_{K_v}F_v^2
    =-2c(v)J_\beta+T(v)-\int_{E_v}A_v\wedge F_v .            \tag{3}
\]
Here the flux of the *flat* patch changes by \(2c(v)J_\beta\) and the
material flux changes by \(T(v)\). At a relative fixed edge both
boundary terms vanish. The graph then has integrated signed height
\(-c(v)J_\beta\); for a fold the same comparison uses its ambient lower
region. With a moving edge both terms cancel against the oppositely
oriented adjacent patch under the same sweep and shared ribbon.
They enter a local width calculation separately, and outside the column
the swept volume uses the actual \(F_v^2\) there. Moving only the
normalization column by E100 changes the total cut flux by
\(-2c(v)J_\beta\). A full relative comparison needs the complementary
sweep to supply the opposite change.
[E91 transfer and region argument](RETURN_E91_RESIDUAL_TRANSPORT_20261201.md#necessary-volume-balance-for-a-sphere-patch-with-a-fixed-edge)

## First missing input

For a test of the qualitative premises alone, E64's common literal
neighborhood of \(\partial U_0\) admits a small physical subcolumn
inside \(U_0\) distinct from the E70 pulse. Adding
\(\theta(v)\gamma(t,W)\,dt\) there to an admissible prenormalization
keeps its square pointwise, with the end germs fixed when \(\theta\)
vanishes there. The shift in \(H(v)\) is
\(2\theta(v)\int\gamma\,dt\,\omega\), of either sign and arbitrary size
at an interior parameter for a nonzero compact \(\gamma\ge0\).
This tests the premises on a different interpolation. Equations (1)–(3)
use the unamended path.
[E89 control](RETURN_E89_ORIGINAL_AMPLITUDE_20261201.md#what-the-generators-specify)

The first missing input is the jointly smooth pair \(p_x,p_y\) on
\(Q_0\) from the genuine smoothed E64 path, or certified signed
enclosures of (1). The chosen E70 profile, closed rim lengths and two
usable widths would determine the thresholds (2). A coupled moving-edge
test additionally needs the transfer and ribbon of one common sweep in
(3). The exact reduction leaves both clearances unresolved on this member.
The [sole register](../REGISTER.md) owns the release conditions.
