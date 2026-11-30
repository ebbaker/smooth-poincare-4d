# Independent action replay of the azimuth window

Project date 30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded E-A packet specifies GPT-6.2 Sol/ultra. Actual serving variant and effort are unavailable to the reviewer. Revision 1 specifies checkout \(\texttt{024650ca71a7}\). The reading checkout was \(\texttt{c74de3a1b7e4}\). The SHA-256 prefixes for the frozen request, base-window calculation and continuation are \(\texttt{55f76ace32007}\), \(\texttt{db148feb35207}\) and \(\texttt{f606e7c4137ec}\), respectively. The marked ambient pair, embedded collar and guarded graph germs are shared inputs. [Frozen E-A request](../research-progress/handoffs/REQUEST_AZIMUTH_WINDOW_20261130.md) · [Base-window input](../notes/BASE_WINDOW_RETURN_20261130.md) · [Continuation](../continuation-notes/BASE_WINDOW_AND_CONSERVED_LEVELS_20261130.md)

**Result.** The replacement boundary carries a simple hyperbolic characteristic on the \(L\) sheet with \((\Delta t,\Delta\phi)=(-2\ell,-2\pi n)\). It leaves its entrance \(h\)-level in each visit and returns to that level at the visit's exit. Its primitive action is strictly below \(-535P/512\). Its elapsed-time probability gives a negative invariant mean on the whole replacement boundary.

## Physical orientation and transport

Use the positively oriented flat product metric on the normal double cover of the marked smooth Riemannian puncture and the original closed self-dual \(\Omega\). With \(\rho^2=x^2+y^2\), \(f=\rho^2/2-z^2\), \(h=z\rho^2\) and \(\phi=\arg(x+iy)\), the form reads \(\Omega=dt\wedge df+d\phi\wedge dh\). The deck involution sends \((t,\phi,h)\) to \((t+\ell,-\phi,-h)\). The positive-sheet guarded graph will be written \(f=\widehat f(t,\phi,h)\), with the compact side locally \(f\le\widehat f\). Set \(D=\rho^2+4z^2\). The Jacobian of \((f,h)\) with respect to \((\rho,z)\) is \(\rho D\), so ambient volume is \(D^{-1}dt\wedge df\wedge d\phi\wedge dh\). The covectors \(dt,d\phi,df,dh\) are mutually orthogonal with squared norms \(1,\rho^{-2},D,\rho^2D\). All ensuing metric quantities are evaluated on the new surface. [Taubes, §1, equations (1.1)–(1.2), p. 222](https://arxiv.org/pdf/math/9901142#page=2)

Contracting the ambient volume with the unit outward normal defined by \(d(f-\widehat f)\) gives the induced volume \(\nu\). Its characteristic field \(K\), normalized by \(\iota_K\nu=\Omega|_{TH}\), is
\[
 \nu=-J\,dt\wedge d\phi\wedge dh,\qquad
 J=\frac{\sqrt{D+\widehat f_t^2+\rho^{-2}\widehat f_\phi^2+
                 \rho^2D\widehat f_h^2}}{D},\qquad
 K=\frac{-\partial_t+\widehat f_h\partial_\phi-\widehat f_\phi\partial_h}{J}.
\]
In particular physical time runs toward decreasing \(t\). Using \(t\) as a parameter gives \(\phi'=-\widehat f_h,\ h'=\widehat f_\phi\).

For either radius \(r=R,L\), put \(h=r^3q(1-q^2)\), \(F_r(h)=r^2(1-3q^2)/2\) and \(W_r(t,h)=F_r(h)+\epsilon B(t)(1+h/L^3)\). At each entrance \(e=c+w\), use \(S(t,h)=\int_e^t W_r(v,h)\,dv\), \(\psi=\phi+S_h\), \(u(t)=(t-c)/w\) and \(G(t,\psi)=\lambda B(t)(3+\cos 2\psi+u\sin 2\psi)\). The graph is \(\widehat f=W_r+G\). Since \(S_{ht}=W_{r,h}\), the characteristic equations in the visit become
\[
 \psi'=0,\qquad h'=G_\psi=\lambda B(t)\big(-2\sin 2\psi+2u\cos 2\psi\big).
\]
Thus the exit at \(t=c-w\) is reached with
\[
 h_{\mathrm{out}}=h_{\mathrm{in}}+\lambda I\sin 2\phi_{\mathrm{in}},
 \qquad \psi=\phi_{\mathrm{in}} .
\]
Here \(B\) is even around \(c\), \(\int_{c-w}^{c+w} B=I/2\), and \(\int_{c-w}^{c+w}Bu=0\). The total deviation from the initial \(h\) over both visits is at most \(4\lambda I<d\), since \(|h'|\le4\lambda B\) and \(h'=0\) between visits. Applied up to a hypothetical first exit from the exact enlarged interval, this bound excludes the exit for every entrance datum in either original closed interval.

From the exit to the next entrance \(e-\ell\), \(h=h_{\mathrm{out}}\) and \(\phi'=-W_{r,h}\). Adding the angular contribution accrued during the visit gives
\[
 \phi_{\mathrm{next}}
   =\phi_{\mathrm{in}}+\int_{e-\ell}^{e}W_{r,h}(t,h_{\mathrm{out}})\,dt
   =\phi_{\mathrm{in}}-\pi\big(m_r(q(h_{\mathrm{out}}))-\eta\big),
 \qquad
 m_r(q)=\frac{3\ell q}{\pi r(1-3q^2)} .
\]
Here \(F'_r=-3q/[r(1-3q^2)]\) and \(\epsilon I/L^3=2\pi\eta\). The \(2\ell\) return on each positive sheet is the square of this entrance map in the \((h,\phi)\) coordinates. This uses both visits since the positive sheet projects injectively to the quotient and its deck mate has \(h<0\).

## Closed orbit and its return derivative

On the \(L\) sheet, choose the unique \(q_*\) with \(m_L(q_*)=n+\eta\). The function \(m_L\) is strictly increasing for \(0<q<1/\sqrt3\). At \(q=1/4\) it equals \(nR/L\le n\), while at \(q=(L/R)(1+\eta/n)/4\) it is at least \(n+\eta\). The upper endpoint is at most \(2313/8192<2/7\) by \(L/R\le9/8\) and \(0<\eta<1/256\). Thus \(q_*\) lies in the interior of the original \(L\) band and \(q_*^2<1/12\). Write \(h_*=L^3q_*(1-q_*^2)\).

Choose the first entrance phase \(\phi_{\mathrm{in}}=\pi/2\). The two visit phases are \(\pi/2\) and \(\pi/2-\pi n\). Both have \(\sin 2\psi=0,\ \cos 2\psi=-1\). In each visit,
\[
 h_\gamma(t)=h_*-2\lambda\int_e^t B(v)\frac{v-c}{w}\,dv,\qquad
 \phi_\gamma(t)=\psi-S_h(t,h_\gamma(t)).
\]
The integral from \(e\) to \(t\) is strictly negative for \(c-w<t<e\) and vanishes at both ends. For \(t\ge c\) this follows by integrating backwards over the positive half, and for \(t<c\) by using the zero total integral and the remaining negative half. Accordingly \(h_\gamma(t)>h_*\) throughout each open visit. Between visits \(h=h_*\) and the next angular entrance is shifted by \(-\pi n\). The closed orbit has the stated double-base and angular windings. It is simple because \(t\) decreases strictly and the entire orbit stays on the positive sheet.

Write \(k(\phi)=\lambda I\sin 2\phi\) and \(g(h)=-\pi(m_L(q(h))-\eta)\). The entrance map \((h,\phi)\mapsto(h+k(\phi),\phi+g(h+k(\phi)))\) has the same derivative at both entrances:
\[
 M=\begin{pmatrix}1&k'\\ g'&1+g'k'\end{pmatrix},\qquad
 k'=-2\lambda I<0,\qquad g'(h_*)<0 .
\]
Its determinant is one and its trace exceeds two. The derivative of the full \(2\ell\) Poincaré return is \(M^2\). It has two distinct positive real multipliers, one above and one below one. In a neighborhood of this orbit, small \(C^2\) perturbations of the graph with the same local outward side and fixed ambient form yield \(C^1\)-nearby return maps by transverse flow. Since \(M^2-\mathrm{Id}\) is invertible, the fixed point persists locally, and hyperbolicity and strict negative action persist by continuity. This persistence concerns a neighborhood of the exhibited periodic characteristic.

## Primitive action and elapsed-time probability

The tube primitive \(\alpha_0=(a-f)dt-h\,d\phi\) descends and extends smoothly across the axis because \(h\,d\phi=z(x\,dy-y\,dx)\). It has core period \(P=a\ell\). Thus it differs from the ambient primitive by an exact differential on the tube, which retracts to the zero circle. On a visit the change of phase gives the differential identity
\[
 \alpha_0=(a-G)\,dt-h\,d\psi+d(hS_h-S).
\]
The physical path integrates from \(e\) to \(c-w\). The terminal value of \(hS_h-S\), with \(h=h_*\), is \(\int_{c-w}^{e}(W_L-h_*W_{L,h})(t,h_*)\,dt\), and its entrance value is zero. Since \(d\psi=0\) on the orbit, the cost beyond the constant-\(h_*\) base-window segment is \(\int_{c-w}^e G(t,\psi)\,dt=\lambda I\) per visit. Summing the two visits and intervening arcs gives the exact closed action
\[
 \begin{aligned}
 A=\oint_\gamma\alpha
 &= -2P+2\ell(F_L(h_*)-h_*F'_L(h_*))+\epsilon I+2\lambda I\\
 &= -2P+\ell L^2\frac{1+3q_*^4}{1-3q_*^2}+\epsilon I+2\lambda I .
 \end{aligned}
\]
Using \(L^2\le81a/128\), \(q_*^2<1/12\), \(\epsilon I\le P/16\), and \(2\lambda I\le P/32\) gives
\[
 A<\left(-2+\frac{81}{128}\frac{49}{36}+\frac1{16}+\frac1{32}\right)P
   =-\frac{535}{512}P .
\]

The physical period is the following positive finite quadrature:
\[
 T=\frac{2\ell-4w}{L(1-3q_*^2)}
     +2\int_{c-w}^{c+w}
       \frac{\sqrt{D+\widehat f_t^2+\rho^{-2}\widehat f_\phi^2+
                 \rho^2D\widehat f_h^2}}{D}\,dt .
\]
In the integral use \(h=h_\gamma(t)\), \(\widehat f=W_L+2\lambda B\), and
\[
 \widehat f_t=W_{L,t}+2\lambda B'-2\lambda BuW_{L,h},\qquad
 \widehat f_\phi=-2\lambda Bu,\qquad
 \widehat f_h=W_{L,h}-2\lambda Bu(t-e)F''_L(h).
\]
The value \(\rho^2\) is the unique positive \(x\) with \(x/2-h^2/x^2=\widehat f\), and \(D=x+4h^2/x^2\). On the unaltered arcs the clock factor is \(1/[L(1-3q_*^2)]\). The two visits have identical clock factors since the graph and its derivatives are \(\pi\)-periodic in phase.

The probability that assigns \(ds/T\) to the orbit in physical time \(s\in\mathbb R/T\mathbb Z\) is invariant, with \(\int\alpha(K)\,d\mu=A/T<0\). A second primitive on the whole replacement three-sphere differs there by an exact differential and gives the same mean. This single orbit obstructs a globally nonnegative evaluation on the physical characteristic field of the prescribed replacement. The calculation uses the two exact visited germs on the original marked ball.
