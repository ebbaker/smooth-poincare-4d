# Base-window action replay on the swept-disk ball

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded E assignment specifies GPT-6.2 Sol/ultra. Actual serving variant and effort are unavailable to the reviewer. Checkout \(\texttt{797cedb6ec4a}\). SHA-256 prefixes are \(\texttt{e690efa7a4ea}\) for the request, \(\texttt{528d17ede173}\) for the displaced-ball note and \(\texttt{10d90268e672}\) for the continuation. This replay uses the original prepared pair, its positive core period, the known compact ball, and the prescribed embedded collar germs as shared inputs. [Frozen request](../research-progress/handoffs/REQUEST_BASE_WINDOW_RETURN_20261130.md) · [Displaced-ball note](../notes/DISPLACED_LATITUDE_20261130.md) · [Continuation](../continuation-notes/DISPLACED_PERIODIC_LATITUDE_20261130.md)

**Assessment.** The window intercepts every old phase on the two test tori and makes their transported rotations irrational. A nearby torus in the prescribed \(L\)-band carries simple closed characteristics with the original winding \((-2\ell,-2\pi n)\) and action strictly below \(-551P/512\). The normalized elapsed-time probability on any such orbit obstructs a nonnegative boundary primitive on this ball.

## Marked data and the two graph germs

Keep the oriented smooth Riemannian one-circle puncture, its original pole and signed coefficient, the cap and disk, the original closed self-dual form \(\Omega=d\alpha\), and the frozen metric. Its product tube metric on the normal double cover has volume \(dt\wedge dx\wedge dy\wedge dz\), with \(t\bmod 2\ell\) and deck action \((t,x,y,z)\mapsto(t+\ell,x,-y,-z)\). Use \(\rho^2=x^2+y^2\), \(\phi=\arg(x+iy)\), \(f=\rho^2/2-z^2\) and \(h=z\rho^2\). In these coordinates \(\Omega=dt\wedge df+d\phi\wedge dh\). Write \(P=\int_Z\alpha>0\), \(a=P/\ell\), \(R=12\ell/(13\pi n)\) with \(n\ge1\) and \(R^2\le a/2\), and \(L=R+\delta\) with \(0<\delta\le R/8\). [Taubes, §1, equations (1.1)–(1.2), p. 222](https://arxiv.org/pdf/math/9901142#page=2) · [Signed core period](../../03_lines_and_broken_fibrations/notes/CORE_PERIOD.md)

On the positive sheet of each old band at radius \(r\in\{R,L\}\), use \(q=z/r\) to label the old points. The value \(h=r^3q(1-q^2)\) strictly increases with \(q\) on either band. Define \(F_r(h)=r^2(1-3q^2)/2\), so \(F'_r(h)=-3q/[r(1-3q^2)]\). The radial cutoff is one on both old bands. The prescribed collar field keeps \(t,\phi,h\) fixed and increases \(f\) at speed \(1+h/L^3\). Where the embedded collar realizes these germs, the new graph and its inside are

\[
 f=W(t,h)=F_r(h)+\epsilon B(t)(1+h/L^3),\qquad f\le W(t,h).
\]

These formulas use each entire test band, including points outside the base window where the graph is unchanged. They also hold through the endpoints of the base window by smoothness. The deck map preserves \(f\) and sends \((t,\phi,h)\) to \((t+\ell,-\phi,-h)\). The factor \(1+|h|/L^3\) and \(\ell\)-periodic \(B\) give the mate of the same graph. Every torus here has \(h>0\) on its representative, so its positive sheet projects injectively to the quotient and has periods \(2\ell\) in \(t\) and \(2\pi\) in \(\phi\).

## Outward sign and physical clock

Set \(D=\rho^2+4z^2\) at the new point, and \(S=f-W(t,h)\). In the product metric \(\nabla f\perp\nabla h\), \(|\nabla f|^2=D\), and \(|\nabla h|^2=\rho^2D\). The Jacobian \(\partial(f,h)/\partial(\rho,z)=\rho D\) gives the ambient volume \(-dt\wedge d\phi\wedge df\wedge dh/D\). Contracting it with \(\nabla S/|\nabla S|\) and restricting to the graph gives the outward induced volume and trace

\[
\begin{split}
 \nu&=-J(t,h)\,dt\wedge d\phi\wedge dh,\qquad
 J(t,h)=\frac{\sqrt{W_t^2+D(1+\rho^2W_h^2)}}{D},\\
 \Omega|_{TH}&=W_h\,dt\wedge dh+d\phi\wedge dh,\qquad
 K=\frac{-\partial_t+W_h\partial_\phi}{J(t,h)},\quad \iota_K\nu=\Omega|_{TH}.
\end{split}
\]

In particular \(h\) is conserved and \(t\) decreases. The \(t\)-derivative disappears from the trace and enters the induced volume through \(W_t=\epsilon B'(t)(1+h/L^3)\). The time for one decreasing \(2\ell\) turn is \(T_r(h)=\int_0^{2\ell}J(t,h)\,dt\), independent of phase. When \(\epsilon=0\), \(J=1/[r(1-3q^2)]\), recovering the old round time \(2\ell/[r(1-3q^2)]\).

## Section map, phase coverage and the restored windings

Put \(I=\int_0^{2\ell}B(t)\,dt>0\) and let \(m_r(q)=3\ell q/[\pi r(1-3q^2)]\) denote the old unsigned rotation in turns per decreasing \(2\ell\) traversal. At fixed \(h\) the equation \(d\phi/dt=-W_h\) gives

\[
 \Delta\phi=\int_{t_0-2\ell}^{t_0} W_h(t,h)\,dt
             =-2\pi m_r(q)+\epsilon I/L^3
             =-2\pi\big(m_r(q)-\eta\big).
\]

Use \(s=t/(2\ell)\) and \(v=\phi/(2\pi)\) on the old positive representatives. On the old \(L\)-torus at \(m_L(q)=n\), the phases are \(v-ns\bmod1\). At \(R/7\) the old unsigned rotation is \(91n/184=p/k\), where \(d=\gcd(n,184)\), \(p=91n/d\) and \(k=184/d\). There the phases are \(kv-ps\bmod1\), since \(p,k\) are coprime. Every old phase meets any section \(s=\mathrm{const}\), and every point of the section in either torus moves strictly outward where \(B>0\). The old phases on both tori are therefore all intercepted. The old original \(R/4\) and critical tori were already interior to the displaced ball. On the transported \(h\)-tori corresponding to the old \(L\) resonance and \(R/7\), the new rotations \(n-\eta\) and \(p/k-\eta\) are irrational. On a fixed section the old phase functions advance by \(\eta\) and \(k\eta\) respectively modulo one.

The function \(m_L\) is strictly increasing. The old root \(q_\delta\) with \(m_L(q_\delta)=n\) lies in \((1/4,9/32]\), since \(q/(1-3q^2)=4(L/R)/13\) there and its value at \(q=(L/R)/4\) bounds that target from above. On the range \(0<q<1/\sqrt3\),

\[
 m_L'(q)=\frac{3\ell}{\pi L}\frac{1+3q^2}{(1-3q^2)^2}
           \ \ge\ \frac{26n}{9}.
\]

Consequently the unique root \(q_+\) with \(m_L(q_+)=n+\eta\) satisfies

\[
 \frac14<q_+\le q_\delta+\frac{9\eta}{26n}
   <\frac9{32}+\frac9{6656}<\frac27 .
\]

It lies strictly inside \([6/25,3/10]\) with \(q_+^2<1/12\). On the new torus labelled by \(q_+\) each orbit closes after one decreasing double base turn with \(\Delta\phi=-2\pi n\). Monotone \(t\) and injectivity of the positive representative give simplicity. The \(R\)-band also restores its old rational at the unique root of \(m_R(q)=p/k+\eta\). Here \(m_R'\ge13n/4\), so this root lies in \((1/7,1/7+1/(832n))\subset(7/50,3/20)\). Its simple leaves close after \(k\) traversals with total angular change \(-2\pi p\).

## Primitive action and uniform bounds

The tube primitive \(\alpha_0=(a-f)dt-h\,d\phi\) descends smoothly, with \(h\,d\phi=z(x\,dy-y\,dx)\). It has the given core period \(P\), so \(\alpha-\alpha_0\) is exact on the tube by retraction to \(Z\). In this gauge the action numerator satisfies

\[
 J\,\alpha_0(K)=W-a-hW_h
                 =F_r-a-hF'_r+\epsilon B(t).
\]

Its integral over one decreasing double base traversal, in the physical clock, is independent of phase and equals

\[
 \mathcal A_r(q)
 =-2P+2\ell(F_r-hF'_r)+\epsilon I
 =-2P+\ell r^2\frac{1+3q^4}{1-3q^2}+\epsilon I .
\]

On the restored \(L\)-torus this is the action of each simple closed orbit. Since \(q_+^2<1/12\), the rational factor is \(<49/36\). Using \(L^2\le81a/128\) and \(\epsilon I\le P/16\) gives

\[
 \mathcal A_L(q_+)
       <\left(-2+\frac{81}{128}\frac{49}{36}+\frac1{16}\right)P
       =-\frac{551}{512}P .
\]

Throughout both test bands \(q\le3/10\), so the factor is at most \(10243/7300<10/7\). Hence \(\mathcal A_r(q)<-463P/448\) throughout, and the restored \(R\)-orbit has action \(k\mathcal A_R(q)\). Even on the irrational transported old tori, the probability with density \(J(t,h)\,dt\,d\phi/(2\pi T_r(h))\) in the positive-sheet coordinates is invariant. The coordinate divergence of \(JK\) on that torus is zero. Its mean is \(\mathcal A_r(q)/T_r(h)<0\). Every other boundary primitive differs by an exact form as the new boundary is a three-sphere. Closed actions and invariant means thus have the asserted signs in every gauge.

For a fixed profile one also gets a bound on the original physical time. Along the positive \(f\)-flow at fixed \(h>0\), \(\rho\) increases and \(z\) decreases, and \(d(N^2)/df=2(\rho^2-2z^2)/D>0\) over the test bands. Thus \(D\ge N^2\ge r^2\). The square-root formula gives \(J\le |W_t|/D+D^{-1/2}+|W_h|\). Using \(1+h/L^3\le13/10\), \(|F'_r|\le90/(73r)\) and \(\epsilon I/L^3=2\pi\eta\) yields the common upper bound

\[
 T_r(h)\le C_B:=
       \frac{326\ell}{73R}+\frac{\pi}{128}
       +\frac{13P}{160R^2 I}\int_0^{2\ell}|B'(t)|\,dt .
\]

In particular the restored \(L\)-orbit has mean \(<-551P/(512C_B)\). The profile dependence comes from the induced metric of the \(t\)-dependent graph.

## Realized transitions in the physical clock

On any tested torus the physical step \(\tau>0\) takes a lift \((t_0,\phi_0)\) to \((t_1,\phi_1)\), determined by \(\int_{t_1}^{t_0}J(t,h)\,dt=\tau\) and \(\phi_1=\phi_0+\int_{t_1}^{t_0}W_h(t,h)\,dt\), followed by reduction modulo the two periods. At \(\tau=T_L(h(q_+))\) this is the identity on the restored \(L\)-torus. In a finite closed cover of the whole boundary, every cell meeting this torus has a realized self-transition of action \(\mathcal A_L(q_+)\). Its certified lower edge weight is at most that action.

For arbitrary physical step \(\tau>0\), let \(\mu\) be the elapsed-time probability on one simple restored \(L\)-orbit with period \(T\) and action \(\mathcal A\). Its mean segment action is \(\tau\mathcal A/T\) by flow invariance. Choosing the least-index cover cell at each point defines Borel labels and stationary transition probabilities \(p_{ij}\) on realized edges. Their incoming and outgoing sums agree at every vertex. The finite circulation decomposes into directed cycles, and \(\sum p_{ij}w_{ij}\le\tau\mathcal A/T\) for certified lower weights \(w_{ij}\). Thus some graph cycle has mean at most \(\tau\mathcal A/T<0\). The elapsed-time probability supplies the actual obstruction for every step, and the time-\(T\) self-loop is a realized closed itinerary. These conclusions use the two prescribed patch germs on the single new ball. [Finite-cover proposition](../manuscript/last_circle_and_smooth_recognition.tex)
