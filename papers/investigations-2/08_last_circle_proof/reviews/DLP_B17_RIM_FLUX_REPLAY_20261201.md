# DLP-E54 · Independent replay of the rim flux on the folded ball

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded review was requested as Sol 6.2/ultra, with actual serving variant and effort unavailable. Base `7c644bae2097`. Frozen inputs are the [R27 comparison](../research-progress/handoffs/DLP_R27_RIM_FLUX_20261201.md) (SHA-256 `ade2305454a7`), the [R26 folded target](../research-progress/handoffs/DLP_R26_SECOND_FACE_20261201.md) (`feaa456f0605`), the [original disk and frame](../notes/DLP_R13_EXTENDED_DISK_AND_MOMENTS_20261201.md#an-inside-with-its-marking-fixed-before-measuring-the-form), and the [E24 graph and action](../notes/DLP_R13_DRIVEN_FACE_ACTION_20261201.md#oriented-characteristics-and-the-old-leaves). The calculation concerns the same prescribed smooth oriented Riemannian puncture and exact form \(\Omega=d\alpha\).

## The two boundary circles and the full strip

Write \(s\) for the material longitude, \(u=(U,V)\) for the material transverse coordinate and \(r=|Y|\) on the selected ray. The period of the longitude downstairs is \(\ell\), with \((s+\ell,u)\sim(s,-u)\) and \(R_{\omega\ell}=-I\). In the tracked chart the B13 boundary has material height
\[
 F(s,u)=p_*-\mu |u|^2/\delta^2+\delta^4 H(Y),\qquad
 Y=R_{-\omega s}u/(b\delta),\qquad b=\tfrac14,\quad \omega=-2\mu/\delta^2.
\]
Its inside is \(p\le F\). Contraction of \(ds\wedge dp\wedge dU\wedge dV\) by the outward \(\partial_p\) gives the boundary orientation \(-ds\wedge dU\wedge dV\). Thus \(X=\partial_s+J\nabla_u F\), with \(J(U,V)=(-V,U)\), points opposite to the physical characteristic \(K=-X/D\) for the positive physical density \(D\). At \(r=7/4\), \(H\) and its derivatives vanish, so \(X\) follows the constant rotating coordinate and returns after one longitude turn under the deck. Its physical orientation is decreasing \(s\). The positive orientation of the extended central disk is the original orientation of its parameter disk, whose rim has increasing \(s\). The oriented disk flux on the driven B13 ball is \(\Phi_0=P-\ell(p_*+\delta^4)\), since \(H(0)=1\) and the drive changes the unshifted rim height from \(p_*\) to \(p_*+\delta^4\). [Original sign and rim marking](../notes/DLP_R13_EXTENDED_DISK_AND_MOMENTS_20261201.md#moving-the-outer-face-and-measuring-the-entire-trace)

The strip \(S\) is the graph over \(u(s,r)=b\delta R_{\omega s}(r,0)\), \(0\le r\le7/4\). It lies inside the tracked transverse radius because \(7b\delta/4=7\delta/16<\delta/2\), and the deck gives a smooth embedded annulus including its rim at \(u=0\). Orient it by \(ds\wedge dr\). Its boundary at \(r=7/4\) then has orientation \(-ds\) and that at \(r=0\) has orientation \(+ds\). Thus the oriented boundary is the physical orbit plus the positively oriented disk rim.

On the strip, \(ds\wedge dp\) contributes \(-2\mu b^2r+\delta^4\partial_rH(r,0)\) and \(dU\wedge dV\) contributes \(-\omega b^2\delta^2r=2\mu b^2r\), both in the \(ds\wedge dr\) coefficient. Equivalently the chart primitive \(\alpha_0=(a-p)ds+\lambda\), where \(a=P/\ell\) and \(\lambda=\det(u,du)/2\), restricts to \((a-p_*-\delta^4 H(r,0))ds\). Here the longitudinal cutoff is one on the support of \(H\). Integrating the radial derivative across the whole strip gives
\[
 \int_S\Omega=\ell\delta^4\bigl[H(7/4,0)-H(0)\bigr]=-\ell\delta^4 .
\]
Through \(0\le r\le1\) the contribution is \(-\ell\delta^4\). On \([1,3/2]\) the taper changes the local integrand, but its signed integral is zero because both endpoint values of \(H\) are zero. On \([3/2,7/4]\) it vanishes identically. This is a radial strip integral. The nonzero taper term in the E24 area-weighted mean comes from integration over the rotating disk with its planar area density. Stokes gives \(A_0+\Phi_0=-\ell\delta^4\), with \(A_0=-P+\ell p_*\) as on the original undriven annulus. [Drive and taper definitions](../notes/DLP_R13_DRIVEN_FACE_ACTION_20261201.md#an-invariant-area-measure-in-the-physical-clock)

## The actual folded image and its signed action

On an open neighborhood of the entire tracked strip and its edges, the frozen embedding first applies
\[
 \Psi_1(s,p,u)=(s,p+g(s)-\det(q'(s),u),u+q(s))
\]
and then the shear \(\Psi_2(s,p,u)=(s+B(p),p,u)\). The two-form term \(-ds\wedge d_u\det(q',u)\) from the height change cancels the translation term \(ds\wedge\det(q',du)\). The shear preserves the two-form because it adds a multiple of \(dp\) to the longitude differential. These identities apply on both legs and through the turnaround. Antiperiodicity of \(q,q'\) and periodicity of \(g\) give the original deck identification. As the cutoffs agree with the displayed maps near the track, their transition regions enter neither the marked strip nor its edges. The full oriented annulus is the image of \(S\) in the folded sphere and has the same integral \(-\ell\delta^4\). Its inner edge is the rim of the actual central disk carried by the ambient marking. The orientation of the disk is carried with it. [Frozen second face and protected markings](../research-progress/handoffs/DLP_R26_SECOND_FACE_20261201.md)

The isotopy carries the compact side. The target physical volume pulls back to \(-D_*ds\wedge dU\wedge dV\) in material graph coordinates, with \(D_*>0\) computed from the original metric on the actual embedding. The pulled-back characteristic is \(-X/D_*\). Consequently the outer edge of the strip is still a simple, physically oriented closed return. Its physical period is \(T_*=\int_0^\ell D_*(s,u(s,7/4))\,ds>0\). The numerical time period of the original orbit and the target physical period would require a separate equality check. The trace transport fixes the characteristic lines and the return in material coordinates. At the prescribed middle critical point the projected derivative at \(s_0\) is \(dt/ds=1+B'(p_0)g'(s_0)=-1\) since \(q'=0\) on the raised segment and the original critical-point height is constant. This reversal changes neither the material orientation nor the rim comparison, which does not require a projection reversal on the selected annular orbit itself.

Independently, the change in the chart primitive under \(\Psi_1\) is
\[
 \Psi_1^*\alpha_0-\alpha_0=
 \left(-g+\tfrac12\det(q,q')\right)ds+\tfrac12 d\det(q,u).
\]
The determinant in the exact term is single-valued under the deck. The shear adds \((a-p)B'(p)\,dp\), also exact, before pulling back by \(\Psi_1\). With \(q=\delta(1-\cos\theta,\sin\theta)\), \(\det(q,q')=\delta^2(\cos\theta-1)\theta'\), whose integral over one increasing material turn is \(-2\pi\delta^2\). Symmetry of the two steps on intervals of length \(\ell/8\) gives \(\int_0^\ell g\,ds=\ell p_*/8\). Hence the common gain on a decreasing-material orbit and loss on the increasing-material rim is \(\Gamma=\ell p_*/8+\pi\delta^2\). The two signed values on the B17 sphere are
\[
 A_*=-P+\ell p_*+\Gamma,\qquad
 \Phi_*=P-\ell(p_*+\delta^4)-\Gamma,\qquad
 A_*+\Phi_*=-\ell\delta^4.
\]
With \(\mu=p_*/4\) the resonance gives \(\pi\delta^2=\ell p_*/(2(2N_0+1))\). Using \(N_0\ge0\), \(\delta^4\le p_*/64\), and \(\ell p_*\le P/128\), one gets \(\Phi_*\ge P-(105/64)\ell p_*>0\) and \(A_*<0\). Every smooth primitive of the target boundary trace has this closed action, since the boundary is a three-sphere. The physical invariant probability supported on the orbit gives negative mean \(A_*/T_*\). [Original thickness and normalization](../notes/DLP_R13_EXTENDED_DISK_AND_MOMENTS_20261201.md#moving-the-outer-face-and-measuring-the-entire-trace)

## Comparison with another marked return

Let a smooth comparison carry the strip with its boundary multiplicities, the outer circle once in the direction of the new outward physical characteristic and the inner circle as the positively oriented rim of the specified new disk. Let \(A'\) and \(\Phi'\) be the measured physical closed action and signed disk flux for the target exact form. For the signed strip error \(e=\int_S(f^*\eta'-\eta)\), where \(\eta,\eta'\) are the respective boundary traces, Stokes gives
\[
 A'= -\ell\delta^4+e-\Phi'.
\]
Exact strip preservation forces positive closed action precisely when \(\Phi'<-\ell\delta^4\). For a measured error, positivity is equivalent to \(e>\Phi'+\ell\delta^4\). If only \(|e|\le\varepsilon\) is known, \(\Phi'\ge-\ell\delta^4+\varepsilon\) rules out positive action, and \(\Phi'<-\ell\delta^4-\varepsilon\) guarantees it for this orbit. In particular, if the signed disk flux is nonnegative, any positive action requires an error bound strictly larger than \(\Phi'+\ell\delta^4\). For any fixed strip metric one can take \(\varepsilon=\int_S |f^*\eta'-\eta|\,d\mathrm{area}\) or use the uniform two-form error times the area of the strip.

For the identity it suffices to preserve the total signed strip integral and the oriented boundary data. To use it as an action test, the return, its sign and its marking must be verified separately whenever the comparison is given only on the two-dimensional strip. Preservation of the boundary trace on an open neighborhood of the outer circle by an outward orientation-preserving boundary diffeomorphism carries the oriented characteristic automatically. The comparison constrains this one return and its actual spanning disk. It leaves open new embeddings that break the return, change its marking, or change the net curvature on the intervening strip.
