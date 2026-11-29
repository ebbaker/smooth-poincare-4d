# LCP-E01 · Scale on the marked one-circle control

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen E01 request][request] specifies bounded GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable. Working base `fe5ddadc280501b96af2b4d930a818c9c1528fdf`, with the dated [continuation][continuation] and [B01 decision][b01] as working inputs. The Gerig calculation concerns the exact standard-sphere control. The scale calculation assumes transport of the prepared tube and its current.

## Pole, residue and oriented period

Use the usual complex orientation on \(\mathbb C^2_q\), with \(z=q_1+iq_2\), \(w=q_3+iq_4\). Write \(R_G\) for the large parameter in the birth form. Gerig's control \(\Omega_\epsilon\) equals \(\kappa\omega_\epsilon\) on the radius-\(\sqrt{2\epsilon}\) ball, with \(\kappa=T^{-1}>0\) in Taubes's matching construction. The completed form has the single twisted zero \(Z_\epsilon=\{w=0,\ |z|^2=\epsilon\}\). Its exact end is \(\Omega_0=dq_1\wedge dq_2+dq_3\wedge dq_4\) beyond radius \(32\sqrt{2\epsilon}\). [Gerig, Example 1.7, arXiv v3, p. 3][gerig] · [Taubes, §2, (2.1), (2.2), (2.5), (2.16)][birth]

Take the standard smooth one-point compactification with \(p=\infty\), \(Q=\operatorname{diag}(1,1,1,-1)\), and \(I(v)=v/|v|^2\). The compact chart \(y=QI(q)\) is positively oriented. Its raw inverted chart is \(x=Qq\). The constant coefficient there is \(dx_1\wedge dx_2-dx_3\wedge dx_4\), self-dual for the inherited orientation. With a compact Riemannian representative Euclidean in \(y\) near \(p\), the numerical residue is
\[
\eta=dy_1\wedge dy_2-dy_3\wedge dy_4\in\Lambda^-_p,
\qquad |\eta|=\sqrt2.
\]
The derivative at the circle has rank three and wedge-positive image, as below. Fixed-end realization and A1 identify \(\Omega_\epsilon\) as the pole form for this residue. The zero-free round form \(\Omega_0\) has the same pole, chart and residue in its own Riemannian conformal class. [WIN E34 period][period] · [POLE realization and A1][realization]

Let \(D_\epsilon=\{w=0,\ |z|^2\le\epsilon\}\). Its complex orientation induces the counterclockwise orientation of \(Z_\epsilon\). The terms mixing \(dz\) and \(dw\) vanish on the disk, so with that orientation and \(d\alpha=\Omega_\epsilon\) on the puncture,
\[
\int_{Z_\epsilon^{\rm ccw}}\alpha
=\int_{D_\epsilon^{\mathbb C}}\Omega_\epsilon
=2\pi\kappa\int_0^{\sqrt\epsilon}(r^2-\epsilon)r\,dr
=-\frac{\kappa\pi\epsilon^2}{2}.
\]
The period is independent of the primitive since \(H^1(\mathbb R^4;\mathbb R)=0\). To check its sign in Taubes's orientation, set \(u=\sqrt\epsilon\). At \((z,w)=(u,0)\), contract the normal derivative of the birth form with the clockwise unit tangent \(-\partial_{q_2}\). In the Euclidean normal basis \((\partial_{q_1},\partial_{q_3},\partial_{q_4})\), the resulting endomorphism is
\[
\kappa\operatorname{diag}(2u,R_G-u,-R_G-u).
\]
The first entry comes from the derivative of the real coefficient and the last two from \(R_Gw-\bar z\bar w=(R_G-u)q_3+i(R_G+u)q_4\) to first order in \(w\). These derivatives span the Euclidean positive three-plane. For \(R_G>u\) the clockwise tangent gives the two positive and one negative eigenvalues in Taubes's convention. This determines the orientation on the connected zero circle. Thus \(P=+\kappa\pi\epsilon^2/2\) in that convention for the exact Gerig form, and \(P_L=L^{-2}P\) under the WIN end dilation. A cap glued outside this disk gives the same period by Stokes for the unchanged form on the disk. Unit residue divides both periods by \(\sqrt2\). [Gerig, Example 1.7][gerig] · [Taubes 1999, §2(c) and Lemma 2.1][sw] · [WIN E34 end dilation][dilation]

For the raw control the two positive eigenvalues are distinct in the birth construction's parameter regime. Every compatible self-dual metric at the zero has the Euclidean conformal class there, since the derivative image determines its self-dual plane. Multiplying the metric by \(c^2\) scales the endomorphism by \(c^{-3}\) from the unit tangent and the raised index. The eigenvalue ratio is therefore an obstruction to exact Taubes preparation of the raw form, whose model requires eigenvalues proportional to \((1,1,-2)\). Applying that exact model to Gerig's control requires a preparation with a modified normal jet. Period preservation through such a preparation needs its own check. The punctured coordinate disk in Gerig's example is \(i\)-holomorphic in ordinary complex coordinates. With the Euclidean adapted metric in the raw core the compatible structure along its interior is \(-i\), since the form there is a negative multiple of \(\Omega_0\). The reversed disk orientation gives positive energy. This geometric observation does not identify a determinant-three chamber limit for the prepared data. [Taubes 1998, (1.1), §1(c)][tube] · [Master density input][density]

## Conditional scaling of the prepared current

On the retained exact tube of a prepared capped form write
\[
\bar\omega=dt\wedge df+d\phi\wedge dh,\qquad
f=(x_1^2+x_2^2)/2-x_3^2,\qquad h=x_3(x_1^2+x_2^2),
\qquad N^2=x_1^2+x_2^2+x_3^2.
\]
Here the \(x_i\) are normal tube coordinates, independent of the inverted pole chart. On the oriented normal double cover \(t\) is taken modulo \(2\ell\) and the deck map is \((t,x_1,x_2,x_3)\mapsto(t+\ell,x_1,-x_2,-x_3)\). The downstairs length is \(\ell\). Assume a single marked current \(C\) of signed exterior degree \(+1\), with total \(\bar\omega\)-energy \(P\), and compare it with its transport under the end-dilation construction. Put \(\lambda=L^{-2}\) and \(a=\lambda^{1/3}=L^{-2/3}\). Use the diffeomorphism \(F_L\) from WIN, the identity on the chosen core, for the identification with the old data. The new form is \(\lambda F_L^*\bar\omega\) on the transported region. First pull back the old coordinates by \(F_L\), then replace them by \((t_L,x_{1,L},x_{2,L},x_{3,L})=a(t,x_1,x_2,x_3)\) in the pulled-back chart. Indeed, \(dt_L=a,dt\), \(f_L=a^2f\), \(h_L=a^3h\), and \(\phi_L=\phi\). Both terms then have factor \(a^3=\lambda\). The product metric in the new coordinates is \(a^2F_L^*g\) on the tube and induces the transported compatible structure. The deck action becomes the same action with shift \(a\ell\). It follows that corresponding normalized radius, circumference, scale, and radial distance to the center obey
\[
R_L=aR,\qquad \ell_L=a\ell,\qquad s_L=as,\qquad r_{v_L}=a(r_v\circ F_L).
\]
In particular, \(2s<R\) and \(2s<\ell/2\) pass to the new chart. [Taubes 1998, (1.1) and §2][tube] · [Master density normalization][density]

For a transported current \(C_L=(F_L^{-1})_\#C\) with its multiplicity and positive orientation, put \(E_{\rm ext}(R)=\int_{C\setminus\{N<R\}}\bar\omega\), with the whole exterior of the tube understood. Under full transport, \(E_{{\rm ext},L}(R_L)=\lambda E_{\rm ext}(R)\). The same equality follows from the scaled tube energy and scaled total period if \(C_L\) is identified only on the tube but the capped degree-one current and period identities have been established for both inputs. The compulsory equatorial energy scales by \(a^3\), since it is \(\int_0^\ell\int_0^R N\,dN\,dt=\ell R^2/2\) downstairs. Hence for \(X(R)=P-E_{\rm ext}(R)-\ell R^2/2\),
\[
X_L(R_L)=\lambda X(R),\qquad
\frac{X_L(R_L)}{R_L^3}=\frac{X(R)}{R^3},\qquad
D^{C_L}_{s_L}(v_L)
=\frac{\lambda\int_C\chi(r_v/s)\bar\omega}{b_\chi a^3s^3}
=D_s^C(v).
\]
The equality passes to limiting densities. The circle mean and total variation of the dimensionless function are invariant at corresponding scales by reparametrization. The ratio \(X/(b_\chi s^3)\) is invariant as well. In the master's finite-net and axis-excision bounds \(kPd/(b_\chi s^4)\) and \(2kP\delta/(b_\chi s^4)\), the net radius \(d\) and excision radius \(\delta\) scale by \(a\), just as \(s\) does. The factor \(P\) contributes \(a^3\), so each error bound is invariant. The periodic ball and its cutoff are compared at corresponding admissible scales. A fixed numerical \(s\) in the new model would probe the old scale \(s/a\) when admissible. [Master density and error terms][density] · [Period identity][core]

## The cap and the current needed to use the calculation

In the same standard exterior coordinates one may make both cuts at one radius \(R_c\) beyond both exact tails and identify the standard projective collar and marked line there. This keeps the cap germ and line area \(\pi R_c^2\). A global constant rescaling of the original capped form would instead give line area \(\lambda\pi R_c^2\). Equivalently, where \(F_L(q)=Lq\), a cut at \(R_c\) on the new side maps under \(F_L\) to a cut of the old end at \(LR_c\). The target projective coordinates are unchanged because both numerator and denominator in \(q/\sqrt{R_c^2-|q|^2}\) acquire the same factor. Its old-side line area is \(\pi L^2 R_c^2\), which reduces to \(\pi R_c^2\) after multiplying by \(\lambda\). That target was recapped at a different cut level from the original fixed cap. Identifying the cap germs at one level does not identify the two exterior metrics, monopole sequences or selected currents. The chamber theorem on a freshly capped input supplies existence, linking and total period; it imposes no pairing identities at corresponding centers for two independently selected currents. [LINE cut and area][cap] · [LINE determinant-three chamber and cap avoidance][chamber] · [Taubes, Theorem 2.2][sw]

The missing data for an actual comparison are a prepared exact Gerig tube with tracked period, an identification of a single capped chamber current on that preparation, and an identification of its relevant exterior energies or a transport of the same current on the dilated capped input. To use the coordinate disk for any of these calculations would require proving that the prepared data retain it as the relevant positive current and that it is realized by the determinant-three chamber limit. The scale calculation shows why a dimensional period tending to zero at fixed residue cannot by itself improve a scale-invariant excess or density on a transported current. It leaves open estimates tied to additional geometric or exterior data.

[request]: ../research-progress/handoffs/REQUEST_E01_E02_20261129.md
[continuation]: ../continuation-notes/CONTINUATION_20261129.md
[b01]: ../brainstorm/notes/B01_EXTERIOR_BALANCE_20261129.md
[gerig]: https://arxiv.org/pdf/1905.10938#page=3
[birth]: https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806605523900329985-1806605523900329985-9fa5106dca972fdc95f65c34eac2bf03.pdf
[sw]: https://arxiv.org/pdf/math/9907199#page=6
[tube]: https://arxiv.org/pdf/math/9901142
[period]: ../../07_counterexample_tests/02_invariants/notes/E34_GERIG_PERIOD.md
[dilation]: ../../07_counterexample_tests/02_invariants/notes/E34_END_DILATION.md
[realization]: ../../01_chiral_transfer_and_pole_forms/notes/E04_REALIZATION.md#the-forms-that-the-result-identifies
[density]: ../../../master-2/notes/TWISTED_CIRCLE_DENSITY_20261127.md
[core]: ../../03_lines_and_broken_fibrations/notes/CORE_PERIOD.md
[cap]: ../../03_lines_and_broken_fibrations/notes/LINE_B01_MARKED_CAP.md#smooth-cut-and-its-marking--project-theorem
[chamber]: ../../03_lines_and_broken_fibrations/notes/CAP_DEGREE_AND_CHAMBERS.md
