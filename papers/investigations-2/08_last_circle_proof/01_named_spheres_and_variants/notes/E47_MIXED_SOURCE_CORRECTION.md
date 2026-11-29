# NSV-E47 · A compact mixed ASD source correction

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. This bounded E packet designated GPT-6.2 Sol at ultra effort. Actual serving variant and effort were unavailable. Checkout base `7d7a0b949290`. Inputs are the [R17/R18 freeze](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) (`7756b7259e42e194`), [B11 seed](B11_WIDER_PHYSICAL_FACE.md) (`23692da5f610d70a`), [E15a step](E15A_RESTORED_SEED.md) (`d60be0386eee51372`), [B12 correction](B12_RESTORED_SPECTRAL_CORRECTION.md) (`04fd97ce75bb87f31`) and [E06 marked geometry](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md) (`0718114604f51a00`). This producer calculation concerns the original smooth outward-oriented Riemannian singly restored \(Y\), with both coordinate framings, period-one longitude, reflected puncture and the same pole coefficient \(u_1\).

On \(1/2\le\rho\le69/100\), the squared mixed ASD residual decreases from \(>0.00186\) to \(<0.000015\) at the prescribed coefficient. Globally that coefficient raises the squared residual by \(>7931.79\). The minimizing coefficient on this line instead reduces the squared residual by more than \(0.00008607\), leaves the annular mixed floor \(>0.00186\), and contributes zero curvature on a neighborhood of the marked cradle \(W=W_o\).

## Compact support and Hodge Laplacian

Write \(q=(X,Y)\) in the planar face, \(u=|q|\), \(\alpha=\arg q\), and \((\phi,\vartheta)\) for the round sphere at the north pole. Set \(\rho=(u^2+\phi^2)^{1/2}\). The whole support \(\rho\le18/25\) lies on the unchanged product. Its planar distance to each inner boundary is at least \(3/4-18/25=3/100>1/128\); the outer circle is farther. The first attachment band begins at \(\pi/3-5/64>18/25\), and the second starts at larger latitude. Hence the metric on a neighborhood of this support is \(du^2+u^2d\alpha^2+d\phi^2+\sin^2\phi\,d\vartheta^2\), with ordered coframe \(e^1=du,e^2=u\,d\alpha,e^3=d\phi,e^4=\sin\phi\,d\vartheta\) positive. The period-one longitude yields total angle \(2\pi\) in \(\vartheta\). [E06 marking and rounding](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md#framed-handles-and-the-two-collar-identifications)

Use the nonnegative Hodge Laplacian \(\Delta=dd^*+d^*d\) of the compact metric. Set \(E_m=(e^{14}-e^{23})/\sqrt2\), and
\[
 \Xi=u\sin\phi\, E_m
 =\frac{(u\,du)\wedge(\sin^2\phi\,d\vartheta)
          -(u^2d\alpha)\wedge(\sin\phi\,d\phi)}{\sqrt2}.
\]
The displayed form is smooth through each polar axis. In the plane \(u\,du=d(u^2/2)\) and \(u^2d\alpha=X\,dY-Y\,dX=*_{\mathbb R^2}d(u^2/2)\). On the sphere \(\sin\phi\,d\phi=d(-\cos\phi)\) and \(\sin^2\phi\,d\vartheta=*_{S^2}d(-\cos\phi)\). Since \(*e^{14}=e^{23}\), \(\Xi\) is ASD and lies in the mixed plane perpendicular to the parallel area difference \(\omega_-=(e^{12}-e^{34})/\sqrt2\). For the two planar factors the Hodge Laplacian is zero, since \(\Delta_P(u^2/2)=-2\) and \(\Delta_P\) commutes with \(d\) and the planar star. The sphere factors have eigenvalue two by \(\Delta_S(-\cos\phi)=2(-\cos\phi)\) and the same commutations. The product Hodge Laplacian on separated exterior products is the sum of the two factor Laplacians (the cross terms in \(dd^*+d^*d\) cancel by the graded signs). Thus \(\Delta\Xi=2\Xi\) on this product chart.

Take \(H(s)=j(s)/(j(s)+j(1-s))\) with \(j(s)=e^{-1/s}\) for \(s>0\) and zero otherwise. Let
\[
 \chi(\rho)=H\!\left(\frac{\rho-2/5}{1/10}\right)
                H\!\left(\frac{18/25-\rho}{3/100}\right),\qquad
 \sigma_m=-c\chi\Xi/24,
\]
where \(c\) is the exact B11 normalization below. The gates have flat endpoint jets and disjoint open transition regions. The extension by zero is smooth and compact, with positive clearance from the pole, both surgery regions and \(W\). The radial vector fields \(\partial_u,\partial_\phi\) parallelize the coframe on the punctured axes' complement. There \(\nabla_{\nabla\rho}\Xi=(1+\phi\cot\phi)\Xi/\rho\), \(|\nabla\rho|=1\) and \(\operatorname{div}\nabla\rho=(2+\phi\cot\phi)/\rho\). The product rule for \(\Delta(\chi\Xi)\) gives
\[
 \Delta(\chi\Xi)=K\Xi,\qquad
 K=2\chi-\chi''-(4+3\phi\cot\phi)\chi'/\rho.
\]
Here the first-order cross term is \(-2\nabla_{\nabla\chi}\Xi\), and \(\phi\cot\phi\) extends across the north axis. The smooth compact one-form \(-2d^*\sigma_m\) changes the original seed by zero near the corrected end and near the marked collar and cradle. The compact ASD identity gives \(P^-d(-2d^*\sigma_m)=-\Delta\sigma_m\). In particular all previously prescribed scalar corrections of form \(f\omega_-\) on this support have Laplacians pointwise perpendicular to \(\Delta\sigma_m\), including any chosen cradle response of those corrections. [Compact ASD identity](B12_RESTORED_SPECTRAL_CORRECTION.md#compact-correction-and-trace-radius)

## Annular mixed residual

Set \(t=\rho^2\), \(v=\phi^2\), \(s(v)=\sin\sqrt v/\sqrt v\), and \(J=1/s\). The B11 seed uses the integrated radial gate \(g(z)=H((z-a)/\epsilon)H((b-z)/\epsilon)\) with \(a=10/7\), \(b=16\), \(\epsilon=10^{-6}\), \(D=\int_a^bz^{-5}g(z)\,dz\), and \(c=1/(4D)\). Write \(S(t)=\eta(1/\sqrt t)t^{-2}\). In compact product coordinates the inverted corrected primitive reads
\[
 A^0=\frac{S}{2\sqrt2}
   \big[F u^2d\alpha+G\phi^2d\vartheta\big],\qquad
 F=1+(t+v)/12,\quad G=-1+v/12 .
\]
This uses the actual B11 continued \(A_*\) throughout its support. On the computational region \(\rho\ge2/5\) the far-end gate is one whenever the seed is nonzero. For \(\rho\le r_s=1/(a+\epsilon)\) in this region, put \(\delta_a=\int_a^{a+\epsilon}z^{-5}(1-g(z))\,dz\), \(A=(a^{-4}-4\delta_a)c\). Then \(S=A/t^2-c\) and \(S'=-2A/t^3\). Exact bounds are
\[
 D_0-\epsilon(a^{-5}+(b-\epsilon)^{-5})\le D\le D_0,\qquad
 D_0=(a^{-4}-b^{-4})/4,\qquad
 0\le \delta_a\le\epsilon a^{-5}.
\]
In particular \(4.16<c<4.17\) and \(0<A<1.001\). [Frozen primitive](../../../../master-2/notes/E24_COUPLED_END_20261129.md#forms-and-physical-projection) · [B11 seed](B11_WIDER_PHYSICAL_FACE.md)

Writing \(R=P^-dA^0\), the differentiated \(e^{14}\) coefficient is \(u\phi\,J S'G/\sqrt2\), and the \(e^{23}\) coefficient is \(-u\phi[S'F+S/6]/\sqrt2\). The \(e^{13}\) and \(e^{24}\) coefficients vanish, so the mixed component has just the \(E_m\) coefficient
\[
 R_m=\frac{u\phi}{2}(V+U(v)S'),\qquad
 V=(tS'+2S)/12,\quad U(v)=1+v/12-(1-v/12)J.
\]
The alternating series for \(s\) through terms \(v^2/120\) and \(-v^3/5040\) gives
\[
 -v^2/180\le (1+v/12)s(v)-(1-v/12)\le0,\qquad
 -v^2/(180s(v))\le U(v)\le0\quad(0\le v\le(18/25)^2).
\]
On the full shell \(1/2\le\rho\le69/100\), \(V=-c/6\), \(K=2\), and \(s>0.92\). Therefore the mixed coefficients before and after subtraction of \(\Delta\sigma_m\), divided by \(u\phi\), are respectively
\[
 -c/12-AU/t^3,\qquad (c/12)(s-1)-AU/t^3.
\]
Here \(0\le-AU/t^3\le A/(180\cdot0.92\cdot(1/2)^2)\), and \(0\le(c/12)(1-s)\le c(69/100)^2/72\). The two contributions after correction have opposite signs, so the larger of their two individual bounds controls their sum in absolute value.

To integrate all angles put \(p=v/t\in[0,1]\). The volume after integration over \(\alpha,\vartheta\) is \(2\pi^2\rho^3s\,d\rho\,dp\), and \(u^2\phi^2=\rho^4p(1-p)\). The flat shell moment is \(\pi^2[(69/100)^8-(1/2)^8]/24\). Multiply this moment by \(0.92[c/12-A/(180\cdot0.92\cdot(1/2)^2)]^2\) for a lower bound on the initial squared mixed residual. Multiply it by the square of the larger individual bound above for an upper bound on the corrected squared mixed residual. The accompanying rational checker certifies \(>0.00186>3/2000\) and \(<0.000015<1/10000\) respectively.

## Global cutoff cost and optimal line

Let \(b_m=\langle R,\Delta\sigma_m\rangle_{g_Y}\) and \(G_m=\|\Delta\sigma_m\|^2_{g_Y}\). Both are compact support integrals. They satisfy
\[
\begin{aligned}
 b_m&=-\frac{c\pi^2}{24}\int_{2/5}^{18/25}\!\rho^7
       \int_0^1 p(1-p)s^2 K(V+US')\,dp\,d\rho,\\
 G_m&=2\pi^2(c/24)^2\int_{2/5}^{18/25}\!\rho^7
       \int_0^1 p(1-p)s^3 K^2\,dp\,d\rho .
\end{aligned}
\]
For \(r_s\le\rho\le7/10\), the seed is in its lower radial gate, with \(0\le S\le4c\epsilon a^{-5}/t^2\), \(S'=-2(S+cg(1/\rho))/t\), \(V=-cg(1/\rho)/6\); at \(\rho>7/10\), \(V=S'=0\). These bounds include the full seed transition.

For the enclosure write \(C=\cos\sqrt v\), \(N=(1+v/12)s-(1-v/12)\), \(K=h_0+h_1 C/s\), with \(h_0=2\chi-\chi''-4\chi'/\rho\) and \(h_1=-3\chi'/\rho\). The required angular moments, all weighted by \(p(1-p)\), are those of \(s^3,s^2C,sC^2\) for \(G_m\), and \(s^2,sC,sN,CN\) for \(b_m\). In each moment replace \(s,C\) by their fifth-degree alternating polynomials in \(v\). Their individual omitted pointwise errors are \(<10^{-10}\) on the whole support. Expanding products exactly, each angular error is \(<10^{-9}\), using \(|s|,|C|\le1\), the same bounds for the polynomials, and \(|N|\le 2.1\). The polynomials integrate termwise by \(\int_0^1p(1-p)(tp)^k\,dp=t^k/((k+2)(k+3))\).

The [checker](../numerics/e47_mixed_source.py) uses rational cell endpoints, outward binary64 intervals for elementary arithmetic and square root, and an outward interval from decimal exponential rounded at 40 digits. The radial splits are \(2/5,9/20,1/2,69/100,r_s,7/10,141/200,18/25\), with \(4096,4096,2048,4096,1,2048,4096\) cells respectively. For \(0<z\le1/2\), write \(y=1/z-1/(1-z)\), \(D_z=e^{-y}\), \(L=D_z/(1+D_z)^2\), \(M=y^2+2(2+\sqrt{4+y^2})\). Then \(H=D_z/(1+D_z)\), \(H'=LM\), \(H''=L[(1-2H)M^2-2y(y^2+3(2+\sqrt{4+y^2}))]\). Reflect about \(1/2\) for the other half. At an endpoint cell, bounds for \(|H'|\) and \(|H''|\) come from \(e^{-y}(y+4)^2\) and \(e^{-y}[(y+4)^4+2(y+4)^3]\) respectively, both decreasing for \(y\ge0\). For each cell the radial integral lies in the interval of the integrand multiplied by its exact width.

The outward comparisons give

| Quantity | Strict enclosure |
| --- | --- |
| \(b_m\) | \((0.83254,0.83784)\) |
| \(G_m\) | \((7933.46,8052.75)\) |
| \(G_m\) from inner cutoff | \((10.825,11.045)\) |
| \(G_m\) from the plateau | \((0.002130,0.002133)\) |
| \(G_m\) from outer cutoff | \((7922.64,8041.70)\) |
| Increase at coefficient \(1\), \(G_m-2b_m\) | \((7931.79,8051.08)\) |
| Minimizer \(\lambda_*=b_m/G_m\) | \((0.00010338,0.00010561)\) |
| Squared residual decrease \(b_m^2/G_m\) | \((0.00008607,0.00008849)\) |

In fact the global squared residual on this affine line is \(\|R\|^2-2\lambda b_m+\lambda^2G_m\). After any prior correction of scalar area-difference polarization on this support, this same formula holds with its new baseline norm and the identical \(b_m,G_m\), by pointwise orthogonality. For the original B11 trial the optimized squared residual is therefore \(<21.885914\), using B11's \(21.886\) ceiling. At \(\lambda_*\), the plateau coefficient divided by \(u\phi\) is \(-c/12-AU/t^3+\lambda_*cs/12\). Subtract \(4.17(0.00010561)/12\), or the sharper rational bound on \(c\) from \(D\), from the pre-correction lower-bound factor to check that the annular mixed squared residual still exceeds \(0.00186\). This one-dimensional result controls the actual compact trial. Evaluating the true cradle trace or optimizing over a richer family of mixed cutoffs remains outside this calculation.
