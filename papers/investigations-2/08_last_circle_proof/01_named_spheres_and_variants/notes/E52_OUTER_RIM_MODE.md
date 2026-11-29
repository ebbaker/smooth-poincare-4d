# NSV-E52 · A primitive across the outer face

29 November 2026 (UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded E packet designates GPT-6.2 Sol/ultra. Actual serving variant and effort are unavailable. Working base \(\texttt{7d7a0b949290}\) with the [frozen packet](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) (\(\texttt{90558df12086}\)), the [B11 seed](B11_WIDER_PHYSICAL_FACE.md) (\(\texttt{23692da5f610}\)), the [E33 masks](E33_CONNECTED_GRAM.md) (\(\texttt{69e6d2feaf6d}\)) and the [E41 shifted bridge](E41_SHIFTED_BRIDGE.md) (\(\texttt{ff6c3426478a}\)). This is a producer calculation on the original oriented smooth Riemannian \(M\) and the singly restored \(Y\) at \(o=3/16\), with the original coordinate framings, reflected puncture, residue \(u_1\) and period-one belt longitude.

## Geometry, sign and cost

Write \(r=|q|\), \(\theta_q=\arg(q)\) (its differential has period \(2\pi\)), \(a_P=dX\wedge dY\), \(a_S=\sin\phi\,d\phi\wedge d\vartheta\), and \(\beta_-=(a_P-a_S)/\sqrt2\). The compact product metric is used for this unit ASD form. For each transition \([a,b]\), use \(\eta=\chi(r)d\theta_q\) with
\[
 v=\frac{r^2-a^2}{b^2-a^2},\qquad
 \chi(r)=h_\delta(v),\qquad \delta=2^{-90},
\]
where \(h_\delta\) is the E33 smoothed quintic step with its constant extensions. Use the narrow transition \([209/100,53/25]\) and the taper transition \([5/2,11/4]\). Every enlarged marked chart lies at \(r\le 2+5/64<209/100\). The primitive pulled back by projection onto \(q\) on the retained face is zero near both marked charts, the puncture and the inner rims. It extends by zero through both original caps on \(M\) and through the common first cap and the restored cradle on \(Y\). Near the actual rounded outer face and on the entire vertical outer face it is the smooth pullback of \(d\theta_q\); its curvature there is zero. Every transition annulus lies in the unchanged product, contains full planar circles and full spheres, and lies within \(r<4-1/64\). These checks use the rounding width \(1/128\) and the actual bound on the marked chart footprints. [Signed attachment and rounding](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md) · [Original metric across the faces](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#3-exterior-faces-and-rounded-charts)

Take \(D=(F_{1/64}\times S^2)\setminus\operatorname{int}W_{1,o}\) on \(Y\), with \(W_{1,o}\) the first marked tube through \(o\) as in the E51 interface test. On its outer boundary \(\partial D\) has orientation \(d\theta_q\wedge a_S\). The other three components have zero trace of \(\eta\). Since \(a_P\) restricts to zero on the outer boundary,
\[
 B(\eta):=\int_{\partial D}\eta\wedge\beta_-=-4\sqrt2\,\pi^2,\qquad
 T_\eta:=P^-d\eta=\frac{\chi'(r)}{\sqrt2\,r}\beta_-,\qquad
 G:=\|T_\eta\|^2=4\pi^2\int_a^b\frac{\chi'(r)^2}{r}\,dr .
\]
Equivalently \(\int_D\langle T_\eta,\beta_-\rangle=4\sqrt2\pi^2\) by radial integration. The two-form energies are conformally invariant, so this computation applies with the original puncture conformal factor. The scalar primitives below have zero trace on \(\partial D\). The E33 planar cutoff is flat at the inner boundary circles of \(F_{1/64}\), and the primitives vanish on neighborhoods of the outer boundary and the first marked cut by the outer clearance and window exclusion. The seed vanishes near all four components. Thus \(B(A)=\lambda B(\eta)\) for a trial with rim coefficient \(\lambda\).

On the punctured \(D\), closedness of \(\beta_-\), the ASD sign, Stokes and E31's inward pole-boundary integral \(+\pi^2/2\) give
\[
 \int_D\langle P^-dA,\beta_-\rangle\,dV=-B(A)-\pi^2/2.
\]
In particular the trace of the true restored primitive has \(B=-\pi^2/2\). The exact coefficient for this transfer is \(\lambda_*=1/(8\sqrt2)\). The rim-only energy increment is \(G/128\), since the B11 residual \(R=P^-dA^0\) has disjoint support from \(T_\eta\). [Pole sign and normalization](E31_SOURCE_AND_RESPONSE.md#source-pairing) · [E51 interface test](../research-progress/handoffs/REQUEST_R17_R18_20261129.md)

## Coupling to the compact corrections

Use the E41 scalar order \(N=(PQ)\alpha,\ B=(VQ)(\gamma+\beta(1-\beta)),\ S=(PQ)\beta+P\beta\log(1+x)\), \(Q=|q|^2/4\), \(x=\cos\phi\), with the E33 masks. Let \(H\) be their ASD energy Gram and \(b_0\) their signed source pairing, with the convention \(P^-dA=R-\sum_i z_i\Delta(f_i\beta_-)+\lambda T_\eta\) before applying the exact-end cutoff. Write \(D_i=\langle\Delta(f_i\beta_-),T_\eta\rangle\). The bridge misses the rim annulus, giving \(D_B=0\). Integrating the spherical Laplacian over the full sphere gives zero. Define \(I_A=\int\chi'\Delta_p(PQ)\,dr,\ I_P=\int\chi'\Delta_pP\,dr,\ L_\beta=\int_{-1}^1\beta\log(1+x)\,dx\). Reflection symmetry of the smoothed steps gives \(\int\alpha\,dx=13/40,\ \int\beta\,dx=7/10\). Therefore
\[
 D_N=\frac{4\pi^2}{\sqrt2}\frac{13}{40}I_A,\qquad
 D_S=\frac{4\pi^2}{\sqrt2}\bigl(\tfrac7{10}I_A+L_\beta I_P\bigr).
\]
On the narrow annulus \(P=1\) and \(I_A=-1,\ I_P=0\). In the second annulus the inner-hole masks are identically one and \(P=1-h_\delta(u)\) with \(t=r^2,\ u=(t-(17/8)^2)/L,\ L=21/2\). For the nonnegative planar Laplacian,
\[
 \Delta_p(PQ)=-1+h_\delta(u)+3(t/L)h_\delta'(u)+(t/L)^2h_\delta''(u),\qquad
 \Delta_pP=\frac4L\bigl(h_\delta'(u)+(t/L)h_\delta''(u)\bigr).
\]
Here \(111/672\le u\le195/672\) lies within \([4/25,3/10]\). The quintic derivatives \(30u^2(1-u)^2\) and \(60u(1-u)(1-2u)\), with the E33 smoothing errors, give \(h_\delta'>3/8,\ h_\delta''>5/2\) throughout. With \(t\ge25/4\) this gives \(\Delta_p(PQ)>1/2\) on the full taper transition, so the normal coupling changes sign on the actual geometry.

| Transition | \(G\) | \(D_N\) | \(D_S\) |
| --- | ---: | ---: | ---: |
| Narrow | \(893.07584219788\)–\(893.07584219789\) | \(-9.072523459531\)–\(-9.072523459530\) | \(-19.540819758989\)–\(-19.540819758988\) |
| Taper | \(85.9394124720706\)–\(85.9394124720707\) | \(30.703284210762\)–\(30.703284210763\) | \(49.763058651222\)–\(49.763058652185\) |

For these intervals \(G=(8\pi^2/(b^2-a^2))\int_0^1(h_\delta')^2\,dv\). The unsmoothed integral is \(10/7\), with absolute smoothing allowance \(640\delta\) from the E33 derivative bound \(128\delta\). On the taper \(t/L<2\). The E33 bounds \((8,128,1200)\delta\) on the step and its first two derivatives give absolute smoothing errors at most \(5576\delta\) for \(\Delta_p(PQ)\) and \(1000\delta\) for \(\Delta_p P\). The polynomial Laplacians have absolute bounds \(74\) and \(13\); including the change in the weighting \(h_\delta'(v)\) costs at most \(20000\delta\) in either mean. The polynomial means are rational integrals in \(v\). For \(L_\beta\) the degree-100 log polynomial has uniform error at most \((4/5)^{101}/(101(1-4/5))\) on the support. Multiply by the support length \(6/5\) and add \(20\delta\) for smoothing \(\beta\). The checker uses these enclosures, rational square-root comparisons and E38's Machin bounds for \(\pi\). [Exact-rational evaluator](../numerics/e52_outer_rim.py)

## Independent amplitude optimization

Apply the E38 exact-end cutoff to the north primitive with \(\tau=2^{-80}\). The ASD derivative difference has norm \(\le80\tau^2\), by the north local primitive estimate in E38. Only \(H_{NN}\) and the north source coefficient can change, since the perturbation is supported where all other corrections vanish. Each change lies within \(10^{-42}\) using \(\sqrt{H_{NN}}<2000\) and \(\|R\|<5\). Use \(b_0=(\pi^2/2,0,0)\) with this allowance on the first entry and \(H\) with the stated allowance on \(NN\). Now the exact quadratic is
\[
 \|R\|^2+z^{\mathsf T}Hz-2(b_0+\lambda D)^{\mathsf T}z+\lambda^2G .
\]
Its two-parameter restriction uses just \(N\) and the rim. The minimizing \(z_N=b_{0,N}/(H_{NN}-D_N^2/G)\), with \(\lambda=D_N z_N/G\). In the full four-parameter fit the minimum is at
\[
 \lambda=\frac{D^{\mathsf T}H^{-1}b_0}{G-D^{\mathsf T}H^{-1}D},
 \qquad z=H^{-1}(b_0+\lambda D).
\]
The evaluated Schur denominators are positive. For a prescribed \(\lambda_*\), evaluate the same \(z\) at \(\lambda_*\); the optimized increment in squared residual relative to B11 is \(\lambda_*^2G-(b_0+\lambda_*D)^{\mathsf T}H^{-1}(b_0+\lambda_*D)\). [E38 exact-end cutoff](E38_THREE_MODE_RESPONSE.md#optimization-and-true-flux) · [E41 Gram](E41_SHIFTED_BRIDGE.md#gram-matrix-and-interval-solve)

| Fit | Free \(\lambda\) enclosure | Free gain in squared residual | Increment at \(\lambda_*\) |
| --- | ---: | ---: | ---: |
| Narrow \(N\) and rim | \([-6.470919,-6.470918]\,10^{-8}\) | \([3.143372861988,3.143372861989]\,10^{-5}\) | \([6.9771329693598,6.9771329693599]\) |
| Narrow E41 and rim | \([-6.470921,-6.470920]\,10^{-8}\) | \([3.143372862122,3.143372862123]\,10^{-5}\) | \([6.9771307494468,6.9771307494469]\) |
| Taper \(N\) and rim | \([2.2757507771669,2.2757507771670]\,10^{-6}\) | \([3.143416995781,3.143416995782]\,10^{-5}\) | \([.6713261469035,.6713261469036]\) |
| Taper E41 and rim | \([2.2757995775655,2.2757995775657]\,10^{-6}\) | \([3.143416996870,3.143416996871]\,10^{-5}\) | \([.6713117501515,.6713117501516]\) |

For the two-mode solutions the north coefficient is in \([6.369805180117,6.369805180118]\,10^{-6}\) on the narrow annulus and \([6.369894613880,6.369894613881]\,10^{-6}\) on the taper. For the full taper fit the three scalar amplitudes lie in \([6.369894616086,6.369894616087]\,10^{-6}\), \([3.31522013631,3.31522018863]\,10^{-10}\) and \([8.4275564731,8.4275564734]\,10^{-11}\). The full narrow fit has \(z_S\in[9.41000661,9.41000662]\,10^{-13}\). The exact-end fits have \(B\in[0.0000036127738811,0.0000036127738812]\) on the narrow annulus and \(B\in[-0.0001270599695795,-0.0001270599695794]\) on the taper. The first fit increases the signed deficit \(|B+\pi^2/2|\). The second reduces it by the indicated small amount.

An explicit broader ramp reduces the cost of exact interface transfer. Set \([a,b]=[209/100,127/32]\), retain \(v=(r^2-a^2)/(b^2-a^2)\), and on \(0\le v\le1\) take
\[
 w(v)=h_\delta(100v)h_\delta(100(1-v)),\qquad
 \chi(v)=\frac{\int_0^v w(s)\,ds}{99/100}.
\]
It has smooth flat constant extensions and lies in the same permitted product region. Symmetry and disjointness of its end ramps give \(\int w=99/100\). Since \(0\le w\le1\), Cauchy–Schwarz and \(w^2\le w\) give \(1\le\int_0^1(\partial_v\chi)^2\le100/99\). At \(\lambda_*\) the rim-only increment lies in \([.0541910712710,.0547384558294]\), with no overlap with \(R\).

## The actual trace and the residual threshold

On a neighborhood of \(W=W_o\) the north, bridge, rim and seed vanish. In the two-variable fits the trial trace is zero. In the four-variable fits the trace is \(z_S\) times the E31 marked product trace and the curvature is \(2z_S\omega_+\), with outward helicity equal to \(4\operatorname{Vol}(W)z_S^2\). For the taper the center helicity is in \([2.64584320,2.64584321]\,10^{-22}\). The B10 true-trace error and \(e^2\le21.886-\mathrm{gain}\) give
\[
 \sqrt{F_o}\le 2\sqrt{\operatorname{Vol}(W)}\,|z_S|+e .
\]
This gives \(F_o<21.88596856583004219\) in the taper two-mode fit and \(F_o<21.88596856598222439\) in the taper four-mode fit. The common annulus has zero ASD trial curvature, so the E15b bound in the native trace energy norm is \(274000 e\) about the indicated center. E32's strict failure at the unit product center applies to its nonzero multiples by homogeneity. These estimates leave the strict native ratio of the actual \(u_1\) field undecided. The two-mode primitive extends directly on \(M\); for the four-mode trace E32 gives a smooth native extension with the matching exact gauge and allowed longitude. [Marked center and helicity](E31_SOURCE_AND_RESPONSE.md#unit-amplitude-response-and-energy) · [Actual restored error](B10_COLLAR_CURRENT_AND_TRACE_ENCLOSURE.md#both-energies-of-the-same-trace) · [Native center bounds](E32_NATIVE_PAIR.md#certified-comparisons-and-scope)

The two specified finite spans cannot yield a restored residual \(e^2<F_o/44799\) for any choice of their amplitudes. Indeed \(\operatorname{Vol}(D)\le127\pi^2/2\), so such a trial would need \(|B(A)+\pi^2/2|<14/25\), using \(F_o<22\) and the interface identity above. This implies \(3/40<\lambda<1/10\). In either span \(G>85\), \(H\) has smallest eigenvalue above \(12000\) by diagonal dominance, and \(\|b_0+\lambda D\|^2<(5+31/10)^2+5^2<91\). Minimizing in the scalar coefficients at that \(\lambda\) gives \(e^2>85(3/40)^2-91/12000>.46\), contradicting the threshold. This conclusion concerns the two tested finite spans. The broad ramp calculation evaluates the rim-only exact transfer.
