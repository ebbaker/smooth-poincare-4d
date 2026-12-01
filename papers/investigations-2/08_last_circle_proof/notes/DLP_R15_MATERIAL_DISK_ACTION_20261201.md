# A returning material disk and an obstruction in terms of its moving boundary

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Base 6945e9e9c890, selected lead retained, actual serving variant and effort unavailable. Lead E30 derivation from the [B15 request](../research-progress/handoffs/DLP_R15_MATERIAL_DISK_REQUEST_20261201.md) and the [fixed B13 face](DLP_R13_DRIVEN_FACE_ACTION_20261201.md). [Independent E31 reconstruction](../reviews/DLP_R15_MATERIAL_DISK_REPLAY_20261201.md)

Moving trajectories through a fixed circular wall leaves another possibility for negative action. The following estimate uses a section disk that moves under the physical characteristic flow and returns to itself after the base identification. It applies to general graphs on the exact prepared chart. A noncircular example on the B13 ball measures the sign while its section actually rotates.

## Flux on a moving disk

Keep coordinates \(t,p,v=(U,V)\) with the original physical volume on the boundary graph \(p=F(t,v)\), cooriented toward increasing \(p\). The primitive class on the chart is \((a-p)dt+(U\,dV-V\,dU)/2\), \(a=P/\ell>0\). Let \(D>0\) be the physical graph density. Then \(K=-(\partial_t+J\nabla_vF)/D\) and the signed numerator of this primitive at the graph is \(D\beta_0(K)=F-a-v\cdot\nabla_v F/2\). [Physical orientation and density](DLP_R13_DRIVEN_FACE_ACTION_20261201.md#oriented-characteristics-and-the-old-leaves)

Suppose the increasing-\(t\) Hamiltonian flow carries a smooth compact planar disk \(D_0\) to disks \(D_t\), staying in the chart, and \(D_\ell=-D_0\) under the deck. Smooth matching is understood on the quotient, or obtained by continuation with the smooth deck-periodic field. All sections have area \(A>0\) by planar divergence freeness. The union of the disks descends to a compact invariant solid torus \(\mathcal U\). The physical flow runs through them in decreasing \(t\). Its invariant probability is \(D|dt\,dA|/(\ell A\langle D\rangle)\) supported on \(\mathcal U\), where brackets average uniformly over all \((t,v)\) with \(v\in D_t\). Indeed the full vector field \(\partial_t+J\nabla F\) preserves \(dt\,dA\) and is tangent to the wall as a surface in space and time. The physical time change multiplies the invariant density by \(D\).

With \(n\) the planar outward unit normal, define
\[
 B_F=\frac1{2A\ell}\int_0^\ell\oint_{\partial D_t}F(t,v)\,v\cdot n\,ds\,dt .
\]
The divergence of \(Fv\) on each instantaneous planar disk is \(2F+v\cdot\nabla F\). Integrating the physical numerator against the invariant probability gives, for **every** primitive of the full boundary trace,
\[
 {\cal A}(\mathcal U)=\frac{2\langle F\rangle-a-B_F}{\langle D\rangle}.
                                                                         \tag{1}
\]
Integrals of exact differences vanish by invariance. This calculation uses the planar divergence theorem on fixed \(t\) slices; the moving wall has already entered the invariant domain and \(B_F\). No endpoint term arises from differentiating a moving-domain integral. If the numerator is negative, the same bound holds from above for the minimum of every common physical-time action average on \(\mathcal U\), by invariance and Fubini.

For \(m\le F\le M\) on \(\mathcal U\), put
\[
 \mathcal N=\frac1{2A\ell}\int_0^\ell\oint_{\partial D_t}
                   (v\cdot n)_-\,ds\,dt,\qquad x_-=\max(0,-x).
\]
The positive radial weight has mass \(1+\mathcal N\), since \(\int_{\partial D_t}v\cdot n\,ds=2A\). This gives \(B_F\ge m-(M-m)\mathcal N\) and therefore
\[
 {\cal A}(\mathcal U)
 \ \le\ \frac{2M-a-m+(M-m)\mathcal N}{\langle D\rangle}.              \tag{2}
\]
A disk star-shaped about the fixed origin in each slice has \(v\cdot n\ge0\) and \(\mathcal N=0\). Exchanging the two endpoints of the range also gives the lower bound \(\langle D\rangle{\cal A}(\mathcal U)\ge2m-M-a-(M-m)\mathcal N\). At \(M=m\) the coordinate-averaged numerator is exactly \(M-a\). The center here is fixed by the marked Darboux coordinates. For \(0<F\le3p_*/2\), \(p_*\le a/128\), nonnegative action requires
\[
 \mathcal N\ \ge\ \frac{a}{3p_*/2}-2\ \ge\ \frac{250}{3}.             \tag{3}
\]
Strictly positive action requires a strict inequality in the comparison with \(a/(3p_*/2)-2\). In particular (2) excludes a positive primitive in the presence of any returning star-shaped disk in this range, regardless of how often its wall crosses a fixed section circle. Losing one specific wall does not prove absence of other returning disks. The numerical bound is a necessary condition under the stated height hypothesis; existence of a suitably folded or escaping disk is a separate dynamical issue.

## A noncircular wall on the measured face

On the B13 graph take \(Y=R_{-\omega t}v/(b\delta)\), and within \(|Y|\le1\) write \(Y=\varrho e^{i\vartheta}\). There
\[
 H=(1-\varrho^2)(1-3\varrho^2+\varrho\cos\vartheta).
\]
Use the component containing zero of \(H\ge1/2\). It contains \(\varrho\le1/4\), with \(H\ge135/256>1/2\), and its first boundary on each ray is before \(\varrho=3/5\), where \(H\le208/625<1/2\). Throughout this annulus,
\[
 \partial_\varrho H=-8\varrho+12\varrho^3+(1-3\varrho^2)\cos\vartheta
 \le-23/25+13/16=-43/400<0 .
\]
There is exactly one root \(R(\vartheta)\) there on each ray. It is smooth by the implicit function theorem and varies with the angle, since \((1-R^2)R>0\). An off-center circular wall is excluded as well. Reflection in \(Y_2\) would put its center at \((c,0)\) with \(c\ne0\). On that circle \(Y_1\) would be affine in \(u=\varrho^2\), and \((1-u)(1-3u+Y_1)\) would equal \(1/2\) as a polynomial on an interval of \(u\). Its value at \(u=1\) rules out this polynomial identity. The filled disk \(B\) is a compact component of the displayed superlevel set. Increasing base time on the actual graph gives \(dY/dt=(\delta^2/b^2)J\nabla H\), hence carries \(B\) onto itself. In the physical \(v\) plane its sections are \(D_t=b\delta R_{\omega t}B\), different at different \(t\). Their end match is exactly \(D_\ell=-D_0\). They are star-shaped about \(0\), so \(\mathcal N=0\).

For this specific example the mean in (1) is sharper than (2). The quadratic graph \(p_*-\mu|v|^2/\delta^2\) contributes \(p_*-a\) pointwise to the numerator in its primitive. The drive contributes \(\delta^4(H-Y\cdot\nabla H/2)\). On \(\partial B\) one has \(H=1/2\), so the planar divergence theorem gives the coordinate-averaged numerator \(p_*-a+\delta^4(2\fint_B H-1/2)\). On \(B\), \(H\ge1/2\), strictly in an open neighborhood of zero, and \(H\le1+\varrho-3\varrho^2\le13/12\). It follows that
\[
 \frac{p_*-a+\delta^4/2}{\langle D\rangle}
  <{\cal A}(\mathcal U)
  \le\frac{p_*-a+5\delta^4/3}{\langle D\rangle}<0 .                  \tag{4}
\]
Here \(\delta^4\le p_*/64\). Both the noncircular moving disk and the larger circular disks covering the full taper satisfy the height hypothesis in (3). Indeed \(|v|\le\delta/2\) gives \(F_0\ge15p_*/16\), and \(\delta^4\|H\|_\infty\le p_*/4\) suffices. The values in (4) concern the original physical form and metric on the very same marked ball as the three signed Hopf means. [Taper contribution and its signed moment](DLP_R13_DRIVEN_FACE_ACTION_20261201.md#an-invariant-area-measure-in-the-physical-clock)

An attempt at a positive boundary by further changes in this chart must account for the surviving unperturbed annuli, the displaced simple returns and any material disks on the changed graph. Formula (2) applies only while an entire returning material disk stays on this one low graph, with the original period and outward sign. A passage through a different physical face could remove such a domain, and its action, flux and reentry would then need measurements on the full changed boundary.
