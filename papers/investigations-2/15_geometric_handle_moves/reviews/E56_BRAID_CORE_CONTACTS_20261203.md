# SP4-GHM-E56 · Core contacts along the residual braid loop

3 December 2026 UTC. Prepared for Edward B. Baker III with OpenAI Codex
assistance. Selected E routing was GPT-6.2 Sol/ultra. This reader
inherited the session configuration. The actual serving variant, effort
and tier are unavailable. Checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0`.
Working SHA-256 prefixes are B09–B10 `a31431225eb2`, E40
`b2add100ca42`, E47 `5b58975fb836`, E17 `68da8de6609e` and
the integrated relative-loop text `074f62c43996`. Use the actual
oriented smooth exchange charts, the protected collar \(K\), and
the fixed chart of the second birth.
[E56 freeze](../research-progress/handoffs/B09_B10_RELATIVE_BRAID_AND_COLLAR_20261203.md) ·
[E40](E40_PLUMBING_LOOP_20261203.md) · [E47](E47_SINGLE_CORE_SURGERY_20261203.md)

**Result.** After reversing the parametrization in time of its first
half, the two halves of the residual loop agree as full parametrized
plumbing maps wherever the moving plumbing is near the stationary
second plumbing. The middle contact lists of the crossed core pairs
are \((5,4)\) and \((2,1)\) in positive and negative counts.
The separate prepared source changes the first list to \((2,1)\).
Cutting the middle moving second core off a thin stationary first
core tube leaves a pair of pants. A based comparison of the exterior
paths remains necessary for the ambient-trace criterion.

## Full germs with the inverse charts held

Write \(P_0,Q_0,R\) for the actual symmetric exchanges and set
\(Z=RP_0R\). Here \(R\) interchanges the two born plumbings
by inverse ordered chart maps and is the identity on a neighborhood
of both old plumbings. Write \(i:N_2\hookrightarrow M_3\) for
the framed inclusion of the second plumbing, including its collar.
The E40 old-side path is
\(\zeta(t)=Q_t^{-1}R^{-1}i\), with the actual endpoints
\[
\zeta(0)=Q_0^{-1}R^{-1}i,\qquad
\zeta(1)=P_0^{-1}R^{-1}i.
\]
The latter equality holds because the old-side map \(E\)
appearing in \(Q_1=E^{-1}P_0\) fixes the collared first
birth plumbing. The first endpoint sends the two ordered
cores of \(N_2\) to the oriented \((B,T)\), and the
second sends them to \((C_3,A)\). These are parametrized
maps, with the same \(R^{-1}i\) used as input.
[E40, actual substitution and inverse tracks](E40_PLUMBING_LOOP_20261203.md#an-actual-loop-from-the-cancellation-algebra)

On the old target plumbing \(P(C_3,A)\) and its collar,
\(Z\) acts by \(RP_0\) because \(R\) fixes that
neighborhood. It carries this ordered plumbing to the
stationary \(N_2\), with the original charts.
Thus \(Z\zeta(1)=i\) as a collared embedding, and
\(R^{-1}\zeta(0)=\zeta(0)\) as a collared embedding
because the old source plumbing is also fixed by \(R\).
After dropping idle intervals let
\[
\Phi_t=Z\zeta(t),\qquad
\Psi_t=ZR^{-1}\zeta(t),\qquad H=ZR^{-1}Z^{-1}.
\]
The residual loop is \(\overline\Phi*\Psi\), based
at \(i\). Here \(\Psi_t=H\Phi_t\), and \(H\)
is identity on a fixed open neighborhood \(O\) of the
stationary \(N_2\) and its collar. This follows by
transporting the old target neighborhood on which
\(R^{-1}\) is literally identity. In particular
\[
\Phi_t^{-1}(O)=\Psi_t^{-1}(O),\qquad
\left.\Phi_t\right|_{\Phi_t^{-1}(O)}
=\left.\Psi_t\right|_{\Psi_t^{-1}(O)} .
\]
This is equality of functions of time and the original
plumbing parameters on their common open preimage, and hence
of the spatial and time germs there. It applies to the
framed normal tubes as well as the bare cores. It uses
the literal inverses on the two exchanged charts.
[E36, the common ordered exchange](E36_TWO_BIRTH_EXCHANGES_20261202.md#choose-a-shared-birth-connector)

At regular times the signed points of either moving core
against either stationary core agree in the paired tracks.
The spatial intersection signs are preserved. Traversing
the first track backwards reverses time on its contact
trace. If the crossed-core encounters are made generic by
a relative choice of the path, a birth in one traversal is
matched by a death in the other one. These comparisons
include identity of tangency germs in the common
near-plumbing region.

## The static midpoint and the three feet

At the midpoint \(\Phi_0=\Psi_0\) the moving pair is
\((Z(B),Z(T))\). Applying the actual inverse chart
\(Z^{-1}\) identifies the stationary pair \((U_2,V_2)\)
with \((C_3,A)\). List the crossed contacts by moving
core first.

| Moving core | Stationary core | Native comparison | Signed count |
| --- | --- | --- | --- |
| \(Z(B)\) | \(V_2\) | \(B\cap A\) | Five positive and four negative |
| \(Z(T)\) | \(U_2\) | \(T\cap C_3\) | Two positive and one negative |
| \(Z(T)\) | \(V_2\) | \(T\cap A\) | Empty |

The first row becomes two positive and one negative when
the source is prepared as in E17 and its inverse-exchange
charts are transported. That is a separate choice of the
placed source. Keeping the actual nine-point source and
changing only a sphere name would keep its nine contacts.
The same-family \(Z(B),U_2\) comparison is \(B,C_3\),
whose algebraic intersection is zero by the equal square-zero
classes, with no geometric count given here. All signed
counts in the table use oriented exchanges. Exchanging the
order of two oriented two-dimensional sheets in dimension four
preserves the local sign.
[E12, original nine-point inverse](E12_NECK_EXCHANGE_20261202.md#signed-intersections-and-inverse) ·
[E17, prepared inverse](E17_ACM_THREE_POINT_INTAKE_20261202.md) ·
[SHC E24, actual target signs](../../08_last_circle_proof/03_smooth_handle_cancellation/research-progress/handoffs/RETURN_E24_LAST_REVIEW.md#upper-geometry-and-actual-framing)

At the based end of either paired track the crossed core
pairs have one positive contact. If one chooses a generic
crossed-contact track, going from that end to the midpoint
has net birth count minus death count four in the first row
with the nine-point source, and one with its prepared
source. In the second row the difference is one. Each
ordinary tangency creates or removes one opposite pair.
These net counts permit further births and deaths on
either half. Homology gives algebraic intersection \(+1\)
for each crossed pair throughout the loop, without fixing
the intermediate geometric counts.

Choose the radius of a stationary \(U_2\) normal tube
sufficiently small at the midpoint. Transversality at the
three specified points gives three local graphs over
normal disks, and compactness away from them excludes
all other parts of \(Z(T)\) from that tube. The graphs
can be read in the original product coordinates, without
changing the parameter of the stationary tube. Deleting
these disk interiors from the moving sphere gives a
connected genus-zero exterior pair of pants. This cuts
the single normal tube under discussion. Its seam is
\(S^2\times S^1\) in the original chart. Relative
to the oriented normal-angle factor, the three disk
boundary degrees are \(+,+,-\). The boundary of the
oriented exterior pants uses their opposite degrees,
\(-,-,+\). In stationary-core surgery the filling
\(S^1\times D^3\) retains the normal-angle generator
of \(H_1\). The seam degrees sum to \(-1\) on the
exterior pants, so those three curves alone cannot be
filled by an oriented two-chain entirely in that surgery
filling. This checks why cutting this moving core at
midpoint does not by itself give a closed sphere track
in the surgered level. E47's component comparison instead
surgers the stationary core after taking the connecting
endpoint.
[E47, original product surgery chart](E47_SINGLE_CORE_SURGERY_20261203.md#framed-restriction-and-the-original-surgery-chart)

## What an exterior comparison would have to supply

The fixed diffeomorphism \(H\) is an ambient map
between the two tracks and is relative to the stationary
tube. Its homology action on the ambient level is a
conjugate of the transposition by \(R\), hence nontrivial.
In particular this particular comparison is outside the
ambient identity component. Keeping the two equal
near-tube restrictions alone supplies no replacement
comparison that is based at the identity.

For example, for either one moving parametrized core or
its framed tube it would suffice to produce a smooth path
of ambient comparisons \(J_t\) relative to \(K\) and
the stationary tube, with
\(J_t\Phi_t=\Psi_t\) on the chosen moving domain and
\(J_0=J_1=\mathrm{id}\). Choose an ambient lift
\(F_t\) of that restriction of \(\Phi_t\) with
\(F_1=\mathrm{id}\), by isotopy extension on the
reverse path. Then \(\overline F*(J_tF_t)\) is
an ambient loop tracing the chosen restriction of
\(\omega\). By E47 this would give \(\kappa=1\) and
the actual three-point endpoint on the once-stabilized cut.
A two-parameter homotopy of the parametrized exterior
embedding paths, with their common near-tube germs and
both times' endpoint maps fixed, would also suffice.
One can glue it to the common part inside the tube and
use parametric isotopy extension on a smaller fixed
tube collar. On intervals of transverse tube boundary
contacts this can be phrased as a comparison of
exterior surfaces with their common collared boundary
motion. Across contact changes it must glue as a
family of embeddings of the original fixed
parametrized sphere or tube. The exact contact
agreement and the static pants do not provide
this family or a relative ambient comparison.
[Hirsch, §8.1, Theorem 1.3](https://math.stanford.edu/~ralph/math215b/Hirsch.pdf#page=190) ·
[E47, bare or framed trace criterion](E47_SINGLE_CORE_SURGERY_20261203.md#bare-core-and-the-reverse-implication-for-this-loop)
