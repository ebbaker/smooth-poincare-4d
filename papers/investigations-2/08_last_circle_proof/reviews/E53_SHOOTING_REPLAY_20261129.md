# LCP-E53 · Finite replay of the reversible two-angle return

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen request][request] specifies bounded independent GPT-6.2 Sol/ultra work. Actual serving model and effort are unavailable. Working input `7d7a0b949290` with [E48's actual collar][strip], the [B31 comparison][round] and the [E50 calculation][shot]. The characteristic and half-turn bounds were reconstructed from the collar before comparison with the filed E50. This review concerns one specified two-angle graph in the separate exact annulus.

**Verdict.** The graph has a simple forward periodic characteristic with windings \((1,-1)\) and action \(<-18587\pi/64000<-\pi/4\). The finite return and its orientation hold on E50's original shooting band. The argument uses exact inequalities and no numerical trajectory or differentiable fixed-point estimate. The action is unchanged by every exact gauge.

## Actual graph and characteristic

Use \(x=|W|^2\), \(y=1-x\), the angles \(\theta,\varphi\) of period \(2\pi\), \(k=5/2\) and \(s=1+t\). The fixed ambient primitive is
\[
 \Lambda=F\,d\theta+G\,d\varphi,\qquad
 F=y(s-ky/2),\qquad G=x(s+kx/2).
\]
Its symplectic volume is \(s\,dt\wedge\nu\), where \(\nu=d\theta\wedge dx\wedge d\varphi\) is the outward-positive volume \(\beta_0\wedge d\beta_0\) of the unit three-sphere. The tested graph is
\[
 h(x,\theta,\varphi)=\frac7{16}+\rho(x)B(\theta,\varphi),
 \quad B=\frac{13}8+\frac{\cos\theta+\cos\varphi}{40},
 \quad \frac{63}{40}\le B\le\frac{67}{40}.
\]
Relative to the lower wall \(l=3/8+(13/8)\rho\), its height lies in \([1/80,9/80]\) inside the allowed width \(1/8\). The bump vanishes near the axes and prescribed seams, so the graph is smooth there and retains the two end germs. The radial embedding in E48 makes this a graph on an actual ball collar for the original form. On each slice where \(\rho>0\), the two cosine terms preclude invariance under any nontrivial circle of angular translations.

Let \(P=F(x,h)\), \(Q=G(x,h)\), and \(\alpha=P\,d\theta+Q\,d\varphi\). The positive characteristic \(X\) satisfies \(\iota_X\nu=d\alpha\), which gives \(X\theta=Q_x\), \(X\varphi=-P_x\), \(Xx=P_\varphi-Q_\theta\) with graph derivatives. In elapsed time for this field,
\[
 \dot\theta=s+x(k+B\rho'),\quad
 \dot\varphi=s-y(k+B\rho'),\quad
 \dot x=\frac{\rho}{40}\bigl(x\sin\theta-y\sin\varphi\bigr),\qquad
 s=1+h .
\]
The involution \(R(x,\theta,\varphi)=(x,-\theta,-\varphi)\) preserves \(\nu\) and pulls \(\alpha\) back to \(-\alpha\). Consequently \(R_*X=-X\), with the field on the right evaluated at the reflected point.

## Evaluated half-turn bounds

Let \(I=[5/16,319/1000]\), \(z=16(x-3/8)\), \(b=1-z^2\). In the interior of \(I\), \(\rho=e^{1-1/b}\), \(\rho'/\rho=-32z/b^2\), \(z<-7/8\), and \(0<b<1/5\). Thus \(\rho<e^{-4}<1/50\) and \(\rho'/\rho>700\), using \(e>8/3\) for the exponential bound. At the left endpoint the bump and its derivatives vanish. Uniformly on \(I\),
\[
 s\le1471/1000,\qquad
 \dot\theta>0,\qquad
 \dot\varphi\le1471/1000-(681/1000)(5/2)<0 .
\]
The left torus \(x=5/16\) is invariant by the exact equation for \(\dot x\), and cannot be crossed by uniqueness. Using \(\theta\) as time on the band interior gives
\[
 \left|\frac{dx}{d\theta}\right|
 \le \frac{\rho}{63 x\rho'}<\frac{16}{220500}.
\]
This bound extends at the left edge, where the radial speed is zero. Its integral over an interval of angular length \(\pi\) is \(<1/4000\). Since the upper shooting start \(159/500\) has clearance \(1/1000\) to the right edge of \(I\), a first-exit argument gives the full half-turn in \(I\) for all starts \(x_0\in[5/16,159/500]\). The strictly positive angular speed on the compact band also ensures finite forward elapsed time.

Shoot from \((\theta,\varphi)=(0,0)\) with both angles lifted, and write \(\psi=\theta+\varphi\). The map from \(x_0\) to the lifted \(\psi\) at \(\theta=\pi\) is continuous by the smooth angular ODE. At \(x_0=5/16\), the constant speeds are \(\dot\theta=71/32\) and \(\dot\varphi=-9/32\), giving \(\psi(\pi)=62\pi/71>0\).

For the shot \(x_0=159/500\), the drift bound keeps \(x\) in \((1271/4000,1273/4000)\). A direct lower bound on the cutoff slope in this smaller interval avoids estimating its second derivative. At the lower edge \(z=-229/250\), so
\[
 1/b-1\le \frac{52441}{10059}<\frac{21}{4},\qquad
 e^{21/4}<(11/4)^{21/4}<210.
\]
The last comparison is the rational inequality \(11^{21}<210^4\,4^{21}\), using the elementary series bound \(e<11/4\). Thus \(\rho>1/210\) throughout this shot. Throughout the same interval \(|z|>9/10\) and \(b<9/50\), giving \(\rho'/\rho>8000/9\), hence \(\rho'>800/189>4\). It follows that
\[
 \dot\psi=2s-(1-2x)(k+B\rho')
 <\frac{2942}{1000}-\frac{181}{500}
         \left(\frac52+\frac{63}{40}\,4\right)<0 .
\]
This establishes \(\psi(\pi)<0\) for the upper shot. The derivative and cutoff estimates verify the signs claimed in E50 with a separate bound on \(\rho'\) along that shot.

## Closure, action and scope

The intermediate value theorem gives a half-turn with \(\theta=\pi\) and lifted \(\varphi=-\pi\). Both endpoints of the trajectory are fixed by \(R\) modulo the angle periods. If the first half has elapsed time \(T_1\) and path \(c\), then \(R c(2T_1-\tau)\) for \(T_1\le\tau\le2T_1\) follows the same forward field and closes the orbit by uniqueness. Its angle lifts continue to \(2\pi,-2\pi\). Since \(\theta\) is strictly increasing and makes exactly one turn, the orbit is simple. The radial coordinate remains in \(I\) on the reflected half as well.

On the full band the same bounds give
\[
 F<\frac{11}{16}\left(\frac{1471}{1000}
                         -\frac54\frac{681}{1000}\right)
   =\frac{27269}{64000},\qquad
 G\ge\frac5{16}\left(\frac{23}{16}+\frac54\frac5{16}\right)
   =\frac{585}{1024}.
\]
The increasing \(\theta\) and decreasing \(\varphi\) therefore give the forward-oriented action estimate
\[
 \oint_\gamma\alpha
 <2\pi\left(\frac{27269}{64000}-\frac{585}{1024}\right)
 =-\frac{18587\pi}{64000}<-\frac{\pi}{4}.
\]
Each other primitive on the enclosing sphere differs by an exact form, whose integral is zero. A positive contact primitive for the given derivative would have positive evaluation on \(X\) everywhere and positive action on \(\gamma\). The strictly negative orbit excludes it. The argument relies on reversibility and the measured finite band for this particular graph. It supplies neither return nondegeneracy nor a periodic-orbit claim for all graphs in the width window.

[request]: ../research-progress/handoffs/REQUEST_E53_REVERSIBLE_SHOOTING_20261129.md
[round]: ../research-progress/REGISTER.md#follow-through-from-the-ordered-pair-test
[strip]: E48_PHASE_REPLAY_20261129.md#explicit-reversed-pair-on-an-actual-collar
[shot]: E50_MOMENT_REPLAY_20261129.md#a-periodic-orbit-for-the-specified-two-angle-graph
