# QAF-E71 · Optimal signed chord bounds for backward cut clearance

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded analytical check under B23 on checkout **e44375e3bdc3**. The [R27 request](REQUEST_R27_E71_20261201.md), blob **32849c584ea8**, designates GPT-6.2 Sol/ultra. Exact serving variant and effort are unavailable. Inputs are [E64](RETURN_E64_BAND_PATH_20261201.md) (**9df6b9b43784**), [E67](RETURN_E67_MOVING_CUT_20261201.md) (**2b62d0b6fbf2**), [E68](RETURN_E68_CALIBRATED_GRAPH_20261201.md) (**b87b4145386b**) and [E69](RETURN_E69_GRAPH_TRANSPORT_20261201.md) (**bdf0902bd153**), on the fixed E38 exterior and an E57 comparison in the E59 placement.

Under full traversal in the fixed larger free inlet for every tested radius and parameter, the positive and negative normalized chord means give simultaneous sharp infima for the corresponding radial drift bounds. One smooth relative gauge approximates both bounds by any prescribed factor greater than one, even when chord integrals have both signs and the marked exit has a folded mixed projection. These bounds give a sufficient test for a compact backward sweep and the E67 full collar. Neither the required traversal nor the bounds have been verified on the chosen band path.

## Chords and the signed gauge obstruction

Keep the genuine smooth positive path of real one-forms \(A_v\), \(0\le v\le1\), on a neighborhood of the compact physical band \([r_-,r_+]\times S^3\) with \(r_-<s<r_+\). Here \(s=1/128\) is the fixed outward-oriented cut in the original \(q\)-marking of the smooth twice-punctured minus Miller–Schupp specimen. The initial endpoint is the E57 filled ball \(B_U\), the terminal endpoint is the E38 primitive \(A'\), and the two parameter plateaus are literal. Take one larger closed angular inlet \(Z=[t_-,t_+]\times D\) with a smooth transverse disk \(D\), contained in the free region and disjoint from the held \(C\) and center \(J\) throughout the tested band. Assume the common literal face and side collars and compact support of all primitive variation in \(\operatorname{int}Z\), uniformly on the band and parameter interval. It is the larger \(Z\), including the collars beyond the original residual disk, on which the gauge may be supported.

Use the physical radius \(r\), the E67 notation
\[
 A_v=q_v\,dr+a_v,\quad F_v=d_x A_v=dr\wedge p_v+b_v,\quad
 \iota_{Y_v}\nu=b_v,\quad h=p_v(Y_v)>0,\quad
 g=(\partial_v a_v)(Y_v).
\]
Here \(d_x\) fixes \(v\), \(\nu\) is a fixed positive angular density, and positivity is \(F_v^2=2h\,dr\wedge\nu\). Subscripts \(r,v\) on the fields evaluated at fixed radius are suppressed. Assume every characteristic in \(Z\) at every \((r,v)\) has a finite transverse entry and exit in the two literal faces, with side rays in their common straight germs. Let \(\phi^\ell_{r,v}(t_-,w)\) be the chord at physical characteristic time \(\ell\), for entrance label \(w\in D\), and \(\tau(r,v,w)>0\) its first exit time. Write
\[
 J(r,v,w)=\int_0^\tau g(\phi^\ell_{r,v}(t_-,w))\,d\ell,\qquad
 M(r,v,w)=\int_0^\tau h(\phi^\ell_{r,v}(t_-,w))\,d\ell>0,\qquad
 \alpha=\frac{J}{M}.
\]
Equivalently \(J\) and \(M\) are integrals of \(\partial_v a_v\) and \(p_v\) along the oriented chord at fixed radius. The sign convention is unchanged by any positive reparametrization of characteristic time. Transverse first hits and smooth flow dependence give smooth \(\tau\), flow coordinates, \(J\) and \(M\), jointly in the radius, parameter and closed entrance disk. Compactness supplies a common finite time bound and a positive minimum for \(h\) on the tested domain. The flow coordinate \(\ell\) is independent of the physical angular coordinate \(t\); \(t\) can turn in the interior.

For a real smooth relative gauge \(f\) vanishing near \(\partial Z\) and extended by zero off \(Z\), solve
\[
 \iota_{X_v}F_v=-\partial_v A_v+d_x f,\qquad
 D_f=\frac{g-Y_v f}{h}=-dr(X_v).
\]
The weighted chord integral satisfies \(\int_0^\tau hD_f\,d\ell=J\), because the \(Y_vf\) integral is its terminal value minus its initial value and both are zero. For fixed \((r,v)\) set
\[
 B_+(r,v)=\max_{w\in D}[\alpha(r,v,w)]_+,\qquad
 B_-(r,v)=\max_{w\in D}[-\alpha(r,v,w)]_+.
\]
Then every such gauge has
\[
                    \max_Z[D_f]_+\ge B_+,\qquad
                    \max_Z[-D_f]_+\ge B_- . \tag{1}
\]
A nonzero signed bound is in general an infimum. A chord realizing a positive mean at the maximum has zero defect on an initial face interval of positive \(h\)-mass. Keeping its maximum at that mean would force its average strictly below the mean. The negative assertion follows by reversing the sign. This argument allows either sign on any chord.

## One smooth gauge for both signs

Given a small \(\delta>0\), choose a common smooth \(0\le \beta_\delta\le1\) on \([0,1]\), zero near both ends and one on \([\delta,1-\delta]\). Evaluate it on the normalized true flight time \(u=\ell/\tau\), and define
\[
 M_\delta(r,v,w)=\int_0^\tau h(\phi^\ell_{r,v})\,
                              \beta_\delta(\ell/\tau)\,d\ell>0 .
\]
With \(h_{\min}>0\) and \(h_{\max}\) the compact extrema,
\(M_\delta/M\ge 1-2\delta h_{\max}/h_{\min}\). In particular \(M/M_\delta\le 1+\epsilon\) uniformly for any fixed \(\epsilon>0\) after choosing \(\delta\) sufficiently small. Define \(f\) by integration in the actual chord coordinates,
\[
 f(\phi^\ell_{r,v}(t_-,w))
    =\int_0^\ell \left(
          g(\phi^\xi_{r,v}(t_-,w))
           -\frac{J(r,v,w)}{M_\delta(r,v,w)}
                h(\phi^\xi_{r,v}(t_-,w))\beta_\delta(\xi/\tau)
                \right)d\xi .
 \tag{2}
\]
The integral over the entire chord vanishes. At each face both integrands vanish on a common collar. For the cutoff term, the literal transverse fields and the common positive lower bound of \(\tau\) give a thin face collar where normalized time is in its zero interval. The gauge starts at zero and returns to zero, so it vanishes in those collars. A common straight side collar has \(g=J=0\) throughout every ray there, so (2) also vanishes there. Strict support of \(g\) and the collars keep one common compact angular support inside \(Z\). The full chord coordinates give a smooth gauge, including at the marked ends and in \((r,v)\); it extends by zero in the angular complement. The parameter end plateaus give \(g=J=0\) and hence zero gauge there. For a neighborhood of the tested radial faces, smooth first-hit coordinates persist on a slightly wider band by transverse crossings, compactness and the literal side collar. A radial derivative of \(f\) can change the angular component of the Moser field, and the radial formula above holds with that full derivative.

For this gauge the normalized defect is exactly \(D_f=J\beta_\delta/M_\delta\). The **same** \(\delta\) therefore gives
\[
              \max_Z[D_f]_+\le(1+\epsilon) B_+,\qquad
              \max_Z[-D_f]_+\le(1+\epsilon) B_- . \tag{3}
\]
A zero bound for either sign stays zero. The angular support of the gauge can extend along a chord outside the original residual disk, which is why the larger free inlet is needed. Neither the time smoothing nor the gauge uses an inverse of a mixed projection of the absolute exit. In particular a fold of that projection is allowed. [E69 absolute exit variation](RETURN_E69_GRAPH_TRANSPORT_20261201.md#absolute-exit-action-and-the-flux-constraint)

## Backward budgets and one refinement using the radius

The backward variable \(u_b=1-v\) gives \(dr/du_b=D_f(r,v,\text{angular point})\). Thus a positive chord mean spends **outward** backward width; a negative chord mean spends **inward** backward width. Combining (1) and (3), the strict E67 bounds by integrated global extrema on the band can be achieved by one relative gauge **if and only if**
\[
 \int_0^1 \max_{r\in[r_-,r_+]} B_-(r,v)\,dv<s-r_-,
 \qquad
 \int_0^1 \max_{r\in[r_-,r_+]} B_+(r,v)\,dv<r_+-s .
 \tag{4}
\]
For sufficiency choose the factor in (3) close enough to one for both strict margins. Necessity here concerns passing this particular sufficient test with global extrema. If (4) fails, a compact sweep could still follow a region with smaller actual drift. The flux bracket of E68 is a separate necessary condition for the localized geometry. [E67 backward signed test](RETURN_E67_MOVING_CUT_20261201.md#signed-radial-motion) · [E68 flux bracket](RETURN_E68_CALIBRATED_GRAPH_20261201.md#localized-necessary-bracket)

A scalar comparison can use the variation of \(B_\pm\) with radius. They are uniformly Lipschitz because \(\alpha(r,v,w)\) is smooth on the compact set, and taking a positive part and a maximum over a fixed disk preserves a uniform Lipschitz bound. Extend by clamping the radius outside the tested band. Solve
\[
 R_-'(u_b)=-B_-(R_-(u_b),1-u_b),\qquad
 R_+'(u_b)= B_+(R_+(u_b),1-u_b),\qquad R_\pm(0)=s .
\]
If \(R_-(1)>r_-\) and \(R_+(1)<r_+\), the same strict inequalities hold after multiplying both right sides by \(1+\epsilon\) for sufficiently small \(\epsilon>0\), by continuous dependence. Use (3) with that factor. One-dimensional differential comparison, applied up to any putative first radial escape of the actual backward trajectory, then keeps the trajectory between the inflated envelopes. As each envelope is monotone in its respective direction, the terminal inequalities give a uniform positive clearance throughout. This can improve over the global bound (4).

With either strict clearance test certified, E67 gives the compact sweep and the backward pullback of the comparison primitive on a terminal physical collar. Its relative exact gauge recovers the full native primitive on a smaller collar in the original marking, while keeping the center and the whole \(C\). The compact native carrier, original marked end and both attachments then enter only through that already specified reconstruction. [E67 pullback and full seam](RETURN_E67_MOVING_CUT_20261201.md#inverse-pullback-and-the-literal-seam)

## Relation to exact chord transport and the remaining data

If \(J=0\) on every chord of every parameter and radius under test, (2) reduces to the entrance integral of \(g\), with zero defect and hence zero radial velocity everywhere. More locally \(J=0\) on the fixed physical cut suffices for exact tracking of that cut by the E69 criterion, with an ambient extension of its gauge. The signed test allows nonzero chord integrals within the available allowances, since the initial backward cut may move off the physical radius \(s\). For a full traversing trace the identity \(d_wJ=\psi_{r,v}^*(\iota_{\dot\psi_{r,v}\circ\psi_{r,v}^{-1}}\omega_r)\), with the common marked area on the faces at each fixed radius, identifies \(J\) with the normalized parameter Hamiltonian of the absolute exit in its entrance labels. Calibration on the physical cut gives only the integral of \(J\) against the marked entrance area there. It does not bound the individual ratios \(J/M\), and data only on the cut need not control a backward path that leaves that radius.

The E64 path and its flux normalization provide genuine positive germs. The first required additional evidence for this test is full local traversal in the fixed larger free box at all radii and all parameters of a selected path, or a suitable compact through-family carrying all of the varying primitive. A common validated local exit horizon or a strict positive longitudinal field on this box would certify the full-traversal premise. The chord integrals and radii-dependent signed bounds on that same path still need to be evaluated. The old native trapping outside the larger box plays no role in these estimates. No E40/E41 release follows from the conditional bounds. [E43 local horizon test](RETURN_E43_CLOCK_AND_EXIT_20261201.md#finite-certificate-and-exit-derivative)
