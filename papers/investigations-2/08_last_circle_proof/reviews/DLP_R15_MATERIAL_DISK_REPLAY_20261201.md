# DLP-E31 · Independent replay of a moving material disk

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E check requested as Sol 6.2/ultra. Actual serving variant and effort unavailable. Base `6945e9e9c890`. Frozen inputs are [B15](../research-progress/handoffs/DLP_R15_MATERIAL_DISK_REQUEST_20261201.md) (`64270d1b0511`) and its [explicit section](../research-progress/02_DIRAC_LIOUVILLE_PRIMITIVES.md#r15--b15-moving-the-invariant-wall-1-december-2026), the [B13 marking](../research-progress/handoffs/DLP_R13_DISK_FACE_REQUEST_20261201.md) (`49658b503500`), the [B14 taper](../research-progress/handoffs/DLP_R14_EXPLICIT_FACE_REQUEST_20261201.md) (`f7c8a61a16dd`) and the [original primitive period](../notes/SWEPT_TUBE_BALL_20261130.md#fix-the-marked-input-and-the-compact-side) (`bb18c683a308`). The following calculation uses the existing smooth oriented puncture and its prescribed metric and exact form.

## Outward characteristic field and primitive

In the Darboux face put \(dA=dU\wedge dV\), \(v=(U,V)\), and let \(J(U,V)=(-V,U)\). The ambient orientation is \(dt\wedge dp\wedge dA=\Omega^2/2\). The outward direction on the graph \(p=F(t,v)\) from \(p\le F(t,v)\) has the sign of \(\partial_p\). The physical boundary volume in graph coordinates is therefore \(\nu=-\rho(t,v)\,dt\wedge dA\) with \(\rho>0\). The graph trace is \(\eta=dt\wedge d_vF+dA\). Define \(X_F=J\nabla_vF\) and \(W=\partial_t+X_F\). With \(\iota_{X_F}dA=-d_vF\),
\[
\iota_W(dt\wedge dA)=\eta,\qquad K=-W/\rho .
\]
Thus the physical clock follows decreasing \(t\).

On the entire chart a representative of the original primitive modulo exact forms is
\[
\alpha_0=(a-p)dt+\lambda,\qquad
\lambda=\tfrac12(U\,dV-V\,dU),\qquad a=P/\ell .
\]
It is invariant under \((t+\ell,-v)\) and \(d\alpha_0=\Omega\). At \(v=0\) the chart is on the extended radial disk, where \(f=p\) and \(h=0\) in the prepared tube. The original primitive there has period \(\ell(a-p)\) on the positively oriented \(t\)-circle, by the tube formula \((a-f)dt-h\,d\phi\) up to an exact form. This circle generates the first homology of the face chart. Hence the closed difference of the two primitives is exact there. On the graph,
\[
\alpha_0(K)=\frac{F-a-\tfrac12 v\cdot\nabla_vF}{\rho}.
\]

## Material sections and the height-range bound

Suppose smooth planar disks \(D_t\) stay in this chart, are transported by \(dv/dt=X_F(t,v)\), and satisfy \(D_{t+\ell}=-D_t\). Their area \(A\) is constant because \(\operatorname{div}_v X_F=0\). The material wall is tangent to \(W\) and hence to \(K\). The deck preserves \(dt\wedge dA\) and the physical density. Put
\[
\mathcal Q=\int_0^\ell\int_{D_t}\rho\,dA\,dt,\qquad
\bar\rho=\frac{\mathcal Q}{A\ell}.
\]
The density \(\rho\,dt\,dA/\mathcal Q\) is a physical invariant probability on the suspension because \(\operatorname{div}(\rho K)=-\operatorname{div}W=0\) and the wall is material. Its mean is unaffected by the exact primitive correction. Integrating the displayed evaluation and using \(\operatorname{div}_v v=2\) at each fixed \(t\) gives the exact physical mean
\[
\mathcal A_D=\frac{1}{\mathcal Q}\int_0^\ell
  \left[\int_{D_t}(2F-a)\,dA
         -\tfrac12\int_{\partial D_t}F(v\cdot n)\,ds\right]dt ,
\]
where \(n\) is the outward unit normal in the actual moving section. The integration by parts is planar on each section. Its moving-wall term is the displayed integral, and the two ends of the suspension are identified by the deck.

Use \(s_- =\max(-s,0)\) and define
\[
B=\frac{1}{2A\ell}\int_0^\ell\int_{\partial D_t}(v\cdot n)_-\,ds\,dt .
\]
The normalized positive part is \(1+B\) since the signed normal integral is \(2A\) on each section. For any \(m\le F\le M\) throughout the material disks, the range estimate is
\[
2m-M-a-(M-m)B\ \le\ \bar\rho\,\mathcal A_D\ \le\ 2M-m-a+(M-m)B .
\]
For the upper bound, the bulk uses \(F\le M\) and the signed boundary integral divided by \(2A\ell\) is at least \(m(1+B)-MB\). Reversing the two endpoint bounds gives the lower estimate. When \(M>m\), a nonnegative mean requires \(B\ge(a+m-2M)/(M-m)\). When \(M=m\), the exact mean is \((M-a)/\bar\rho\). Star-shaped sections about the fixed Darboux origin have \(v\cdot n\ge0\), so \(B=0\) even when their wall moves.

If \(0<F\le3p_*/2\) and \(0<p_*\le a/128\), use the uniform range \(m=0\), \(M=3p_*/2\). A nonnegative mean requires
\[
B\ge \frac{2a}{3p_*}-2\ge\frac{250}{3}.
\]
For star-shaped sections this same range gives \(\bar\rho\,\mathcal A_D\le3p_*-a\le-125a/128\).

## Moving noncircular disk on the driven face

Write \(Y=R_{-\omega t}v/(b\delta)\), \(b=1/4\), \(\omega=-2\mu/\delta^2\), and \(F_0=p_*-\mu|v|^2/\delta^2\). On the full support \(|Y|\le3/2\), the unshifted marking has base disk radius \(\sqrt{1-|v|^2/\delta^2}\ge\sqrt{55}/8>3/4\). Also \(|F_0-p_*|\le9\mu/64<\mu/4\), so the ambient shift samples the plateau \(\chi(F_0)=1\). Thus \(F=F_0+\delta^4 H(Y)\) on the support, including the entire \(\zeta\) taper, and equals \(F_0\) just outside it. On \(|Y|\le3/2\),
\[
|H(Y)|\le (5/4)(23/4+3/2)=145/16.
\]
Take the allowed sufficiently large \(N_0\) so \(\delta^4(145/16)\le p_*/64\) as well as the B13/B14 chart requirements. Over the full taper the resulting height satisfies
\[
243p_*/256\le F\le65p_*/64 .
\]
This also puts the shifted height in the plateau \(|F-p_*|<\mu/4\). It gives the uniform range used in the threshold test, over the taper as well as the driven interior.

On the unit \(Y\)-disk set \(\mathcal D=\{H(Y)\ge1/2\}\), the prescribed origin component. With \(Y=r(\cos\theta,\sin\theta)\), the interior formula is
\[
H=(1-r^2)(1-3r^2+r\cos\theta).
\]
For \(r\le1/4\) it is at least \(135/256>1/2\). For \(3/5\le r\le1\) it is at most \(208/625<1/2\). The latter bound uses the decreasing upper factor \(1-3r^2+r\) until that factor becomes nonpositive. On \([1/4,3/5]\) the quantity \(8r-12r^3\) is concave and at least \(29/16\), and \(|1-3r^2|\le13/16\). Hence \(\partial_r H\le-1\) on the interval. There is exactly one smooth radial wall in \(1/4<r<3/5\). The angular term rules out a circle centered at the origin. Any off-center circle would, by the reflection symmetry in \(Y_2\), have center \((c,0)\), \(c\ne0\), and its equation would make \(Y_1\) affine in \(u=r^2\). Then \((1-u)(1-3u+Y_1)\) would be a polynomial identically \(1/2\) on the interval of \(u\) attained there, which is impossible because the polynomial vanishes at \(u=1\).

For \(dv/dt=X_F\), the coordinate \(Y\) satisfies \(dY/dt=(\delta^2/b^2)J\nabla_Y H\). The angular velocity from \(F_0\) cancels the rotating frame and the remaining field preserves \(H\). Thus \(D_t=b\delta R_{\omega t}\mathcal D\) is a material family of area \(A=b^2\delta^2|\mathcal D|\). It moves in the fixed Darboux plane since \(\mathcal D\) is noncircular, and returns as \(D_{t+\ell}=-D_t\) since \(\omega\ell=-(2N_0+1)\pi\). Physical time runs through this same invariant family in the reverse base direction already included in \(K\).

For the exact mean, the quadratic term of \(F_0\) cancels in \(F-a-v\cdot\nabla_vF/2\). The constant wall trace \(H=1/2\) and planar divergence in \(Y\) give
\[
\bar\rho\,\mathcal A_D=p_*-a+\delta^4\left(2\fint_{\mathcal D}H\,dA_Y-\tfrac12\right).
\]
Since \(1/2\le H\le13/12\) on \(\mathcal D\), this is at most \(p_*-a+5\delta^4/3<0\) with the height choice above. The upper bound \(13/12\) follows from \(1-3r^2+r\le13/12\). This disk has \(B=0\).

The fixed unit circle remains material since \(H=0\) on it, and \(\fint_{|Y|\le1}H\,dA_Y=0\), giving \(\bar\rho\,\mathcal A_D=p_*-a\) on that disk. For a circular disk \(|Y|\le s\) with \(s\ge3/2\) in the same collar, the wall is again material, with \(B=0\) and \(H=0\) on the wall. Its exact mean uses its own area and physical denominator and satisfies
\[
\bar\rho\,\mathcal A_D
=p_*-a+\frac{2\delta^4}{s^2}\int_0^{9/4}\zeta(u)(1-u)(1-3u)\,du .
\]
The linear term in \(Y_1\) integrates to zero over whole circles. The correction is bounded in magnitude by \(2\delta^4(145/16)\le p_*/32\), including the taper. Each disk supplies an invariant probability with negative action mean on the prescribed actual boundary. Exact boundary gauges preserve these means. The argument applies to material disks known to stay in the chart, and gives a necessary distortion bound under the specified height restriction for any such disk with nonnegative mean.
