# NSV-E40 · Independent replay of the native cap witnesses

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed non-author review on base `7d7a0b949290`. Actual serving variant and effort are unavailable. The working [E40 request](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) had SHA-256 prefix `a15f67f6af22fade`, the [E32 formulas](../notes/E32_NATIVE_PAIR.md) `ffd51f064a8f1549`, and the [E31 response](../notes/E31_SOURCE_AND_RESPONSE.md) `0897aac19e4dabbd`. The geometry is the original smooth oriented Riemannian second cap with its coordinate framing, period-one longitude, outward boundary and original \(o=3/16\) cut.

The explicit product center fails the strict preliminary test. The reconstructed ratio satisfies \(D_{\min}/F_0>1.225\), and homogeneity gives the same obstruction for each nonzero scalar multiple of its trace. The available a posteriori enclosure of the original \(u_1\) field is too wide to transfer this failure to that field.

## Marked flux and primal

Write \(R=1+s\), \(R_0=17/16\), \(R_1=9/8\), \(R_2=19/16\), \(\epsilon=1/16\), and \(a=19/256\). In the actual tube \(y=\epsilon Rn=(q-c_2(t),\phi-2\pi/3)\), \(\vartheta=2\pi t\). The ambient product metric has orientation \(dX\wedge dY\wedge d\phi\wedge d\vartheta>0\), giving \(dR\wedge dt\wedge dA_n>0\) in the marked coordinates. The physical volume density in \((y,t)\) is \(b=2\pi\sin(2\pi/3+y_3)\) with respect to \(d^3y\,dt\). This determinant is independent of \(v=c_2'(t)\). On the restored solid \(W_o\), the unit response is
\[
 e_0=\sqrt2(dX\wedge dY+\sin\phi\,d\phi\wedge d\vartheta),\qquad
 A_0=(X\,dY-Y\,dX+2(1-\cos\phi)d\vartheta)/\sqrt2 .
\]
In particular \(e_0=dA_0=*e_0\) and \(|e_0|^2=4\). Cross sections of the ball in \(y\) have area \(\pi(a^2-y_3^2)\), giving
\[
 F_0=\int_{T_o} A_0|_{T_o}\wedge e_0|_{T_o}
 =16\sqrt3\pi^2(\sin a-a\cos a).
\]
Stokes and the self-dual extension show \(D_W(A_0|_{T_o})=F_0\). [Signed atlas](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md) · [Energy convention](../notes/E11_RESTORED_CRADLE.md)

With \(y_\parallel=(y_1,y_2)\), the plane determinant \(y_\parallel\times v=y_1v_2-y_2v_1\), and \(\phi_0=2\pi/3\), use on the common annulus
\[
 \beta=\sqrt2\big[(y_1dy_2-y_2dy_1)/2
 +(y_\parallel\times v+2\pi(\cos\phi_0-\cos\phi))\,dt\big].
\]
Expanding \(q=c_2+y_\parallel\) gives \(A_0-\beta=\sqrt2[d(c_2\times y_\parallel)/2+g(t)dt]\), where \(g=c_2\times v/2+2\pi(1-\cos\phi_0)\). Every original letter has the signed unit-circle integral \(\pm2\pi\) for \(c_2\times dc_2\). The second row has signed sum \(-1\), so \(g(t)dt\) is a periodic exact term plus \(2\pi dt\). This verifies the stated admissible period for \(P=H(16s-2)\beta\) continued by zero into the native inside. At the cut its primitive agrees up to the exact gauge and the one allowed longitude, and all its curvature jets agree with \(e_0\). [Letter circles and signed row](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md)

Set \(K=14\pi\), \(I_j=\int_0^1(H')^jdu\), \(I_d=\int_0^1(H'')^2du\), \(b_*=33\pi/20\), and \(b^*=2\pi\). The strict lower bound \(b>b_*\) follows from \(\sin(\phi_0+h)\ge(\sqrt3/2)(1-a^2/2)-a/2>33/40\) for \(|h|\le a\). Let \(E_P=\|dP\|_U^2\) and \(\chi=H(16s-2)\). The two chiral norms of the simple wedge \(\chi' ds\wedge\beta\) are equal, giving \(E_P=F_0+\int_U\chi'^2|ds\wedge\beta|^2\).
In physical coordinates \(d\mathbf x=(dX,dY,d\phi)\), put \(\eta=(y_1dY-y_2dX)/2\) and \(g_1=y_\parallel\times v/2+2\pi(\cos\phi_0-\cos\phi)\). Then \(\eta\) annihilates \(n\), and expansion of the wedge in the coframe \((d\mathbf x,b\,dt)\) yields
\[
 |ds\wedge\beta|^2=2\epsilon^{-2}
 \left[|\eta|^2+\frac{g_1^2+(n\cdot v)^2|\eta|^2}{b^2}\right].
\]
Horizontal reflection \(n_\parallel\mapsto-n_\parallel\) cancels the cross term of \(g_1^2\). At fixed \(t\), rotate the horizontal axes to \(v=|v|e_1\). The spherical integral of the two \(v\)-quadratic terms in the numerator is
\((\epsilon R)^2|v|^2\int (n_2^2+n_1^2(1-n_3^2))dA_n/4=(\epsilon R)^2|v|^2(3\pi/5)\).
The angular term is bounded using \(|\cos\phi-\cos\phi_0|\le\epsilon R|n_3|\). Integrating with physical volume \(\epsilon^3 R^2 b\,dR\,dt\,dA_n\), using \(\int |v|^jdt=K^j I_j\) and \(\int \chi'^2dR=16I_2\), gives
\[
 2\epsilon^3R_1^4(16I_2)\frac{3K^2 I_2}{10}
 \ \le E_P-F_0 \le\
 2\epsilon^3R_2^4(16I_2)
 \left[\frac{4\pi^2}{3}+\frac{4K^2 I_2}{11}+\frac{320\pi^2}{99}\right].
\tag{1}
\]

## Dual pairing and native norm

Use \(h=-Jv/K\), where \(J(v_1,v_2)=(-v_2,v_1)\), and embed \(h,v\) horizontally in \(\mathbb R^3\). Set \(C=\gamma(h\times y)\cdot dy/2\) on the native filling with \(\gamma=H(4R-2)\). In polar coordinates this is \(p\,\eta_h\), with \(p=\epsilon^2R^2\gamma\) and \(\eta_h=(h\times n)\cdot dn/2\). The form is zero for \(R\le1/2\). Its smooth extension \(C_W\) on \(W_o\) uses \(\gamma=1\) with Cartesian \(y\) coordinates also at \(y=0\). If \(a_h(w,z)=h\cdot(w\times z)\), direct differentiation and \(dy=d\mathbf x-vdt\) give
\[
 dC_W=a_h(d\mathbf x)+dt\wedge[-h\times v+(h'\times y)/2]\cdot d\mathbf x.
\]
The \(dX\wedge dY\) coefficient vanishes and the \(d\phi\wedge bdt\) coefficient is \(((h\times v)_3-(h'\times y)_3/2)/b\). The \(h'\) contribution to the integral cancels by planar reflection. As \((h\times v)_3=|v|^2/K\), the marked boundary moment is
\[
 m=\int_{T_o}A_0|_{T_o}\wedge dC|_{T_o}
   =\int_{W_o}e_0\wedge dC_W
   =\sqrt2\frac{4\pi a^3}{3}K I_2>0 .
\tag{2}
\]
Every allowed boundary shift pairs to zero with the exact \(dC|_{T_o}\).

In the native core \(R\le R_0\) the metric is \(dR^2+B_c^2dt^2+g_{S^2}\), with \(B_c=2\pi\sinh R\). Differentiating \(h\) on each slot gives orthogonal speed and direction terms with total \(\int |h'|^2dt=D_1=49I_d+K^2I_4\), including the flat joins. Since \(\|\eta_h\|_{S^2}^2=2\pi|h|^2/3\) and \(d_S\eta_h=(h\cdot n)dA_n\), the core energy is exactly \((2\pi/3)\int_{1/2}^{R_0}(B_c(p'^2+2p^2)I_2+p^2 D_1/B_c)dR\).
Here \(3<B_c<9\) on \([1/2,R_1]\), by the positive \(\sinh\) Taylor series and its geometric tail at \(9/8\). The derivative bound \(|H'|\le2\) gives \(|p'|\le6\epsilon^2\) on \([1/2,3/4]\) and \(|p'|\le(17/8)\epsilon^2\) on \([3/4,R_0]\). Writing \(J_k(l,u)=(u^{k+1}-l^{k+1})/(k+1)\), the core upper bound is
\[
 \frac{2\pi\epsilon^4}{3}
 \left[9I_2\{9+(5/16)(17/8)^2+2J_4(1/2,R_0)\}
 +D_1J_4(1/2,R_0)/3\right].
\tag{3}
\]

In the blend take \(A=H(16s-1)\), \(m_r=A+(1-A)/\epsilon^2\), \(m_a=A+(1-A)/(\epsilon R)^2\), and \(M=m_rnn^\mathsf T+m_a(I-nn^\mathsf T)\). Completing the spatial square in the actual tensor blend gives
\[
 g=|dy+Vdt|_M^2+L^2dt^2,\quad
 V=AM^{-1}v,\quad
 L^2=(1-A)B_c^2+Ab^2+A|v|^2-A^2v^\mathsf TM^{-1}v.
\]
In the blend \(b_*\le L\le9+|v|\), \(1\le m_a\le m_r\le R^2m_a\), and the volume is \(L\sqrt{m_r}m_a\,\epsilon^3R^2\,dR\,dt\,dA_n\). On the outer common annulus \(M=I,L=b\). The two time coefficient contributions to \(dC\) in the coframe \((dy+Vdt,dt)\) are \(-h\times V\) and \((h'\times y)/2\). Under \(Q=\mathrm{diag}(-1,-1,1)\) acting on \(n\), \(M\) becomes \(QMQ\) and \(V\) becomes \(-QV\), with \(L\) fixed. The two contributions transform by \(Q\) and \(-Q\) respectively, so the integrated mixed term vanishes for the actual norm with \(M^{-1}\). After multiplying by \(\sqrt{\det M}\), the bounds for the spatial term, the square of the shear term and the square of the \(h'\) term are respectively \(R|h|^2/\sqrt{m_a}\), \(RA^2|h|^2|v|^2/m_a^{3/2}\), and \(\sqrt{m_r}\epsilon^2R^2|h'|^2/4\). This follows for the spatial term from the degree-two inverse norm bound \(m_a^{-2}\), and for the others from the degree-one bound \(m_a^{-1}\), with \(|V|\le A|v|/m_a\).

Using \(J_B=\int_{R_0}^{R_1}R^3A^2m_a^{-3/2}dR\), the upper bounds for the three contributions are
\[
 \begin{aligned}
  &4\pi\epsilon^3\big[J_3(R_0,R_1)(9I_2+KI_3)+J_2(R_1,R_2)b^*I_2\big],\\
  &\frac{80\epsilon^3}{33}K^2I_4\big[J_B+J_2(R_1,R_2)\big],\\
  &\frac{20\epsilon^5}{33}D_1\big[16J_4(R_0,R_1)+J_4(R_1,R_2)\big].
 \end{aligned}
\tag{4}
\]
The second and third coefficients use respectively \(4\pi/b_*=80/33\) and \(\pi/b_*=20/33\). The lower bound \(E_C=\|dC\|_U^2\ge 2\epsilon^3 K^2I_4J_2(R_1,R_2)\) keeps the shear term on the outer annulus, where \(V=v\) and \(|h\times v|=|v|^2/K\). Thus all energy bounds concern the original native metric.

## Independent rational enclosures

I used interval rectangles in the flat-step parameter on a uniform grid of spacing \(2^{-14}\), restricted to \([1/32,1/2]\) and doubled by reflection. With \(x=1/u-1/(1-u)\), set \(P=1/u^2+1/(1-u)^2\), \(P'=-2/u^3+2/(1-u)^3\), and \(W=H(1-H)\). The formulas \(H'=WP\) and \(H''=W[(1-2H)P^2+P']\) allow cell bounds from endpoints. On this half interval \(W\) and \(P'\) increase, while \(P\) and \(1-2H\) decrease. Each factor in the derivative formulas was enclosed separately and combined by interval arithmetic. On \(u\le1/32\), \(W\le e^{2-1/u}\), \(P\le2u^{-2}\), and \(|P'|\le4u^{-3}\). Maximizing the resulting powers times the exponential at \(1/32\) gives \(H'<10^{-8}\) and \(|H''|<10^{-5}\), so the discarded ends add less than \(10^{-10}\) to any of these four integrals.

At each endpoint with \(0\le x<32\), the exponential enclosure sums Taylor terms through 90 and adds twice the upper term of order 91 to the upper sum. This bounds the tail since the ratio after term 91 is below \(32/92<1/2\). For an integer scale \(S=10^{24}\), multiply the preceding term bounds by the exact rational \(x/j\), rounding down or up to the integer lattice at each step. If the resulting lower and upper sums are \(L_{\exp},U_{\exp}\) in lattice units, enclose \(H\) by \([S/(S+U_{\exp}),S/(S+L_{\exp})]\). For \(x\ge32\), \(0\le H\le10^{-13}\) suffices, since \((27/10)^{32}>10^{13}\). The upper-half endpoints use reflection. Lower and upper cell integrands were rounded outward at scale \(S\) before summation.

For \(J_B\), substitute \(u=16s-1\) and use \(R^3\le(9/8)^3\), \(m_a\ge1+200(1-A)\). The function \(A^2/(1+200(1-A))^{3/2}\) increases from zero to one. Use a 4096-bin right rectangle sum with the upper endpoint for \(A\). For \(x=1+200(1-A)\), its square root was rounded down using \(\lfloor\sqrt{\lfloor S^2x\rfloor}\rfloor/S\), making every contribution an upper bound. The result after multiplying by \((9/8)^3/16\) is below \(0.01320232\).

| Input | Lower | Upper |
| --- | ---: | ---: |
| \(I_2\) | 1.63743 | 1.63911 |
| \(I_3\) | 2.87932 | 2.88304 |
| \(I_4\) | 5.22888 | 5.23687 |
| \(I_d\) | 28.23098 | 28.45277 |

Using \(3.14159<\pi<3.14160\) by Machin's formula, bounding the square roots by squaring decimal rationals, and integrating the first two and three alternating terms in \(x\sin x\) on \([0,a]\) for the flux enclosure gives the following rational bounds by substitution.

| Quantity | Lower | Upper |
| --- | ---: | ---: |
| Restored flux \(F_0\) | 0.0372528 | 0.0372534 |
| Boundary moment \(m\) | 0.174414 | 0.174597 |
| Primal energy \(E_P\) | 19.508 | 30.546 |
| Dual energy \(E_C\) | 0.41278 | 0.66639 |
| Normalized dual lower witness \(m^2/E_C\) | 0.04564 | 0.07386 |
| Primal/dual squared mismatch \(E_P-m^2/E_C\) | 19.434 | 30.501 |

For the last two rows I substituted the unrounded rational bounds from (1)–(4) before decimal rounding. For the mismatch identity, choose \(C_*=mC/E_C\). Every smooth extension \(\widetilde P\) with the allowed trace satisfies \(\int_U d\widetilde P\wedge dC=m\) by Stokes, and expansion of \(\|d\widetilde P-*_UdC_*\|^2\) gives \(\|d\widetilde P\|^2-m^2/E_C\). Taking \(\widetilde P=P\) proves the identity and taking the infimum gives \(D_{\min}\ge m^2/E_C\). Direct rational comparison gives \(D_{\min}/F_0>1.225>1+2/44799\), so the preliminary test fails even with unrestricted native extensions and optimal longitude at this trace. Multiplying the trace by a nonzero real number multiplies both optimized energies by its square.

## Transfer test for the true trace

For the true restored \(\Omega\) and \(F=\|\Omega\|_W^2\), the same fixed dual tests \(m(\Omega)=\int_W\Omega\wedge dC_W\). Self-duality and Stokes give this from its trace alone. With \(K_W=\|P^+dC_W\|_W\) the explicit transfer inequality is \(|m(\Omega)-\lambda m|\le K_W\|\Omega-\lambda e_0\|_W\). Thus for a known error radius \(e\) the method would certify failure if
\[
 \frac{\max(0,|\lambda|\,m-K_W e)^2}{E_C}>
 (1+2/44799)\bigl(|\lambda|\sqrt{F_0}+e\bigr)^2.
\]
The B11–E33 one-mode correction has \(|\lambda|=(\pi^2/2)/G<2.4\cdot10^{-6}\), so its center norm is below \(5\cdot10^{-7}\). The available residual upper enclosure of the error is \(\sqrt{21.886}\), or that ceiling reduced in its square by \((\pi^2/2)^2/G\). Both certified radii exceed the center norm. Since \(m\le K_W\sqrt{F_0}\), using either radius gives a zero lower bound in this transfer test. The true normalized moment and native ratio remain open. [One-mode Gram enclosure](../notes/E33_CONNECTED_GRAM.md) · [Restored curvature error and cap test](../notes/B10_COLLAR_CURRENT_AND_TRACE_ENCLOSURE.md)

## Native signed-shell enclosure from the shifted-bridge trial

The exact-end restored E41 trial \(A_{41}\) equals \(z_S A_0\) on a neighborhood of the outer cut. Its other two corrections and the B11 seed vanish there. The difference between \(A_0\) and \(\beta\) computed above is the sum of a smooth periodic exact term and \(2\sqrt2\pi\,dt\). Extend that exact term into the retained exterior by a collar cutoff. The closed longitude representative from E11 can be made equal to \(dt\) on an open outer collar, by an exact correction there, and vanish near the pole. Subtract the exact and closed adjustments scaled by \(z_S\) from the exterior \(A_{41}\). Its curvature and corrected end are unchanged and it equals \(z_S\beta\) near the cut. The interior native primitive \(z_SP=z_SH(16s-2)\beta\) agrees with all these jets at \(o\), since \(H\) is flat at one. This constructs one smooth native trial \(A_{\rm nat}\) across the original marking.

On the restored \(W_o\) the curvature of \(A_{41}\) is self-dual, while on the native cap the ASD energy of \(z_SP\) is \(z_S^2(E_P-F_0)/2\) by the common outward orientation and Stokes. Thus the full native squared ASD residual, including the prescribed corrected end, is exactly
\[
 E_{\rm nat}^2=\|P^-dA_{41}\|_{Y}^2+\tfrac12 z_S^2(E_P-F_0)
 <21.88596856627511835 .
\]
The last bound uses the E41 residual ceiling \(21.88596856627511834\), \(|z_S|<4.5\cdot10^{-17}\), and \(E_P<30.546\), so the added term is below \(4\cdot10^{-32}\). All comparison norms are in the original metrics. [Shifted bridge amplitudes and corrected end](../notes/E41_SHIFTED_BRIDGE.md) · [Independent restored residual assessment](E39_COMPACT_RESPONSE_REPLAY.md)

The entire native shell \(-1/16<s<1/16\) is inside the region \(s\le i=1/8\) where \(P=0\). Hence the native trial \(Q_{\rm nat}=P^+dA_{\rm nat}\) and its trial signed samples vanish identically there. The native Stokes error identity at the fixed residue \(u_1\) gives \(\|Lu_1-Q_{\rm nat}\|_2=E_{\rm nat}\). For every admissible kernel radius \(\ell\), center and physical-flat unit self-dual test form of the original shell, the same Cauchy–Schwarz estimate as E27 now yields
\[
 |m_j|<\sqrt{21.88596856627511835}\,\frac{\sqrt{24/5}}{\pi\ell^2}.
\]
The trial net allowance remains zero since \(\|Q_{\rm nat}\|_{\rm shell}=0\). The bound improves the B11 residual enclosure and still contains zero at every center. [Native same-residue identity and signed kernel](../../../../master-2/notes/B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md) · [Original shell replay](E27_WIDER_FACE_REPLAY.md)
