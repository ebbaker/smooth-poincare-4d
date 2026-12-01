# QAF-E01 · Flat chirality on the marked north overlap

1 December 2026, America/New_York. For Edward B. Baker III with OpenAI
Codex assistance. The frozen E request designates GPT-6.2 Sol/ultra. The
serving variant and effort are unavailable to the executing helper. Source
baseline **ec84b4dcc674**, with POLE E07 blob **e50de55e90f5**, B04 blob
**69d0f72c93e2** and the parent control calculations blob **d8684a754be7**.
This is a bounded exact calculation on the original marked smooth oriented
minus sphere with its frozen framings and closing. [Request](REQUEST_R01_E01_E02_20261201.md)
· [Plan](../../research-plan/PLAN.md#the-first-contest-on-a-real-overlap)
· [POLE E07 §§1, 3–5](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md)
· [B04](../../../../01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md)

## Actual projection

Use one-based indices. Write \(db^{ij}=db^i\wedge db^j\) for the ordered
receiving coordinates \(b=(X,Y,\xi,\eta)\). The receiving star uses the
positive orientation and Euclidean metric of this ordered coframe.
The exterior face is outward-first in ambient order \((X,Y,z_1,z_2,z_3)\).
For \(N=(\xi,\eta,\sqrt{1-\xi^2-\eta^2})\), the determinant of
\((N,\partial_\xi N,\partial_\eta N)\) in the sphere ambient coordinates
is \(1/\sqrt{1-\xi^2-\eta^2}>0\). Moving the outward normal past the
two planar vectors preserves sign. The product exponential has positive
orientation, and inversion reverses it. Thus in the raw inverted
coordinates \(x\) the fixed \(\beta=(dx^{12}-dx^{34})/\sqrt2\) is
self-dual for the physical orientation, which is opposite to raw
\(dx^{1234}\). Its prescribed real radial primitive is
\(\lambda_\beta=\frac12\iota_{E_x}\beta\). Since \(\beta\) is constant,
\(d\lambda_\beta=\beta\) and \(d(G^*\lambda_\beta)=G^*\beta\).

Use the given \(h=\sqrt{\xi^2+\eta^2}\), \(v=\arcsin h\), and
\(c=\sqrt{1-h^2}\). On the axis \(b=(0,0,h,0)\) with \(h>0\), the
sphere part of \(b\mapsto y\) is radial. The derivatives of
\((v/h)(\xi,\eta)\) in the radial and tangential unit coordinate
directions are \(1/c\) and \(v/h\), respectively. There
\(y=(0,0,v,0)\) and \(\rho=v\). For \(I(y)=y/|y|^2\) we have
\(DI(y)=\rho^{-2}(1-2\hat y\hat y^{\mathsf T})\), giving
\[
 DG=v^{-2}\operatorname{diag}(1,1,-1/c,v/h).
\]
The one negative entry is the inversion's radial reflection. Therefore
\[
 G^*\beta=\frac{1}{\sqrt2\,v^4}
 \left(db^{12}+\frac{v}{hc}\,db^{34}\right).
\]
As a check on the \(db^{34}\) term, hold \(X=Y=0\) and write the
receiving sphere coordinates in polar angle \(\vartheta\). Then
\(db^{34}=h\,dh\wedge d\vartheta\). The inverted pair is
\(v^{-1}(\cos\vartheta,\sin\vartheta)\), so the pullback of
\(dx^{34}\) on this plane is
\(-v^{-3}dv\wedge d\vartheta=-(hc v^3)^{-1}db^{34}\).

For \(\tau^-=(db^{12}-db^{34})/\sqrt2\), the prescribed projection is
\[
 P^-_{\mathrm{prod}}(G^*\beta)
 =\frac{1}{2v^4}\left(1-\frac{v}{hc}\right)\tau^-.
\]
At \(b_0=(0,0,1/8,0)\), \(c=\sqrt{63}/8\), so the exact coefficient of
\(\tau^-\) is
\[
 \frac{1-64\arcsin(1/8)/\sqrt{63}}{2\arcsin(1/8)^4}<0 .
\]
Indeed \(v=\int_0^h(1-t^2)^{-1/2}dt>h>hc\) for \(h>0\).
The receiving flat right Fueter equation requires
\(P^-_{\mathrm{prod}}dA=0\) in the real conjugated-coefficient convention.
A change of the primitive by an exact term preserves \(dA\) and
therefore preserves the computed defect. The frozen gauge and star are
used in the test. [Local Fueter identity](../../../notes/DLP_WIDDOWS_QUATERNIONIC_POTENTIAL_20261201.md#a-direct-fueter-test-for-the-one-form-and-two-form)

## Which overlap contains the test

The coordinate overlap \(N_p\cap P_{(3,+)}\) contains every point of the
displayed axis with \(0<v<1/4\). The planar point is \(q=0\), the
sphere point lies in the north chart, and E07's normal neighborhood
misses the rounding and both enlarged attaching bands. At \(b_0\),
\(v\le(1/8)/c=1/\sqrt{63}<1/4\). Consequently \(b_0\) tests the
specified \(G^*\lambda_\beta\) on this open coordinate overlap.

The strict prescribed end \(r>R\) corresponds to \(0<\rho<1/R\).
It is disjoint from the frozen box, where
\(\rho\ge h\ge7/64>1/32\ge1/R\). The value at \(b_0\) uses the explicit
extension of the radial model through \(N_p\). The same formula also
gives a negative coefficient at physical incoming points on the axis
arbitrarily close to the pole. For example \(h=1/(2R)\) has
\(v\le h/\sqrt{1-h^2}<2h=1/R\), since \(R\ge32\). Thus the obstruction
holds on the literal prescribed overlap as well, wherever the same
axis calculation applies. The distinction between the two overlap
domains is flagged for B02.

## Controls

Use positively oriented Euclidean coordinates \((u,v,z,w)\) and
\(\sigma=du\wedge dv+dz\wedge dw\) for both controls. For the analytic
shear \(T(u,v,z,w)=(u,v+u^2,z,w)\),
\[
 T^*\sigma=\sigma,\qquad
 T^*(\tfrac12\iota_E\sigma)-\tfrac12\iota_E\sigma
 =\tfrac12u^2\,du=d(u^3/6).
\]
Both local radial primitives are Euclidean co-closed and have the same
self-dual curvature under the shear. The displayed exact difference
checks the gauge relation. The shear has determinant one and its first
two derivative columns have inner product \(2u\), so it is nonconformal
at \(u\ne0\).

For \(S(u,v,z,w)=(2u,v,z,w)\), let the three forms \(e_i^+\) have
numerators \(du\wedge dv+dz\wedge dw\),
\(du\wedge dz-dv\wedge dw\), \(du\wedge dw+dv\wedge dz\), each
divided by \(\sqrt2\). Let \(e_i^-\) reverse the sign of the term
without \(du\) in each. Pullback doubles only the term with \(du\),
giving \(P^- S^*e_i^+=e_i^-/2\) for all three. The map on the
self-dual subspace is therefore invertible onto the anti-self-dual
subspace after projection, and the common self-dual curvature space is
zero. [Frozen control source](../../../brainstorm/notes/FUETER_FILL_FROM_THE_DISTANT_SPHERE_20261201.md#continuing-the-annular-curvature-across-interior-charts)

The negative coefficient defeats the independent pair of flat
homogeneous equations for this fixed incoming curvature and these
receiving coordinates. The result concerns one native transition and
its specified end model. Broader transport, a changed metric, and the
whole compact-side filling require their own checks.
