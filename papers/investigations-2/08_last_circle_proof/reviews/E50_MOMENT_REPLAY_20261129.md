# LCP-E50 · Moment return and reversible two-angle shooting

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen E50 request][request] (`c8c615980e54`) specifies bounded independent GPT-6.2 Sol/ultra work. Actual serving model and effort are unavailable. Checkout `7d7a0b949290` with [E48][strip] (`d358dbe2bac9`) and the [round 27 prediction][round] (`e8c25ff0b01a`). This review uses the separate E48 exact toric annulus, including its width, fixed end germs and unchanged finite continuation. The negative orbit for the specified two-angle trial is proved by a half-turn shooting argument with evaluated bounds.

**Verdict.** Every admissible anti-diagonal-invariant graph has a simple positive characteristic orbit of action less than \(-\pi/16\). The prescribed two-angle graph breaks that circle symmetry and still has a simple positive characteristic with action less than \(-\pi/4\). Both statements concern every primitive of the actual graph two-form.

## Moment, orientation, and the fixed height strip

Put \(x=|W|^2\), \(y=1-x\), \(k=5/2\), \(s=1+t\) and write
\[
 \Lambda=F\,d\theta+G\,d\varphi,\quad
 F=y(s-ky/2),\quad G=x(s+kx/2),\quad
 \beta_0=y\,d\theta+x\,d\varphi.
\]
The exact ambient form is \(\Omega=d\Lambda\). On the open tori the Jacobian \(F_tG_x-G_tF_x=s>0\), so \(F,G\) give local moment coordinates. The generator of the anti-diagonal circle is \(Y=\partial_\theta-\partial_\varphi\), acting by \((Z,W)\mapsto(e^{ia}Z,e^{-ia}W)\). Its moment in the convention \(\iota_Y\Omega=-dJ\) is
\[
 J=\Lambda(Y)=F-G=s(1-2x)-\frac54(x^2+y^2).
\]
This identity follows from invariance of \(\Lambda\) and holds at both axes. The action is free throughout the annulus, including the axes, because the surviving nonzero coordinate always has weight \(1\) or \(-1\).

For an arbitrary smooth graph \(t=h\), orient its domain by \(\nu=\beta_0\wedge d\beta_0\), since \(\partial_t\) is outward transverse in the ambient volume \(s\,dt\wedge\nu\). Let \(K\) be the characteristic specified by \(\iota_K\nu=d(i_h^*\Lambda)\). The graph differential is the fixed-level tangential differential evaluated at \(h\), plus \(dh\wedge\beta_0\). It follows that \(\beta_0(K)=s=1+h>0\), since the second term wedges to zero with \(\beta_0\). This fixes the orientation and shows rank two everywhere.

For \(h=h(x,\theta+\varphi)\), \(Y\) is tangent and the intrinsic contraction identity on the graph is \(\iota_Y d(i_h^*\Lambda)=-d_H(J|_H)\). The E48 width is \(l<t<l+1/8\), with \(l=3/8+(13/8)\rho(x)\). At \(x=1/4\) it gives \(-3/32<J<-1/32\). At \(x=3/8\) it gives \(11/128<J<15/128\). At the fixed left axis \(t=7/16\), \(J=3/16\). Thus the graph moment has a negative minimum at an interior point of \(0<x<3/8\), by minimizing over the compact region \(0\le x\le3/8\). The right axis, with \(J=-43/16\), lies outside this region. At that axis the sign of \(\beta_0(Y)\) is negative, so the negative moment there corresponds to positive action for the oriented characteristic. At the chosen interior critical point, \(Y\) spans the characteristic kernel and \(\beta_0(Y)=1-2x>0\), giving
\[
 K=\frac{s}{1-2x}Y
\]
along the entire circle orbit by invariance. No second derivative or nondegeneracy of the minimum is required. The \(Y\)-parameter has minimal period \(2\pi\) and the positive characteristic time is \(2\pi(1-2x)/s\). The primitive action is \(2\pi J<-\pi/16\). On the sphere every other primitive differs by an exact one-form, whose integral vanishes on this circuit. In particular all admissible anti-diagonal-invariant graphs fail to admit a positive contact primitive for this trace.

## A periodic orbit for the specified two-angle graph

The other graph in the packet is
\[
 h=\frac7{16}+\rho(x)A(\theta,\varphi),\qquad
 A=\frac{13}8+\frac{\cos\theta+\cos\varphi}{40},
 \qquad \frac{63}{40}\le A\le\frac{67}{40}.
\]
Its separation from both height walls is at least \(1/16-1/20=1/80\), and it agrees with the prescribed ends away from the support. It is smooth at the axes, is an embedded graph in the original radial annulus, and breaks all nontrivial continuous subgroups of angular torus translations on every interior slice with \(\rho>0\). The toric levels outside the support have \(t=7/16\) and positive contact evaluation by E44. The adverse orbit lies inside the support.

With \(s=1+h\) on the graph and dots in \(\nu\)-characteristic time, its characteristic equations on the open tori are
\[
 \dot\theta=s+x(k+A\rho'),\qquad
 \dot\varphi=s-y(k+A\rho'),\qquad
 \dot x=\frac{\rho}{40}\bigl(x\sin\theta-y\sin\varphi\bigr).
\]
These follow by pulling back \(\Lambda\) and contracting its full differential. The involution \(\mathcal R(x,\theta,\varphi)=(x,-\theta,-\varphi)\) reverses this field: the radial speed is odd, and both angular speeds are even under simultaneous reversal. Both \((\theta,\varphi)=(0,0)\) and \((\pi,-\pi)\) are fixed by \(\mathcal R\) modulo \(2\pi\). A trajectory joining these two angular points yields a closed trajectory by reflecting and reversing its first segment.

Use the shooting band
\[
 I=[5/16,319/1000],\qquad z=16(x-3/8),\qquad b=1-z^2.
\]
In its interior \(\rho=e^{1-1/b}\) and \(\rho'=-32z\rho/b^2>0\). On \(I\) we have \(z\le-112/125<-7/8\), \(b\le1/5\), and \(\rho\le1/50\). For the last inequality, monotonicity gives the largest \(\rho=e^{-12544/3081}<e^{-4}<1/50\), using \(e>8/3\). It follows that \(s\le1471/1000\) and throughout the band
\[
 \dot\theta>0,\qquad
 \dot\varphi\le1471/1000-(681/1000)(5/2)<0 .
\]
The left endpoint is an invariant torus since \(\rho\) and its derivatives vanish there. On the rest of \(I\), using \(\theta\) as time,
\[
 \left|\frac{dx}{d\theta}\right|
  \le \frac{\rho}{63x\rho'}
  \le \frac{16}{315}\frac1{700}=\frac{16}{220500},
\]
as \(\rho/\rho'=b^2/(-32z)\le1/700\). The bound extends to the left endpoint by the zero radial speed. The drift in a half-turn is less than \(1/4000\), since \(16\pi/220500<1/4000\).

Shoot from initial angles \((0,0)\) and initial \(x_0\in[5/16,159/500]\). Each trajectory reaches \(\theta=\pi\) inside \(I\), by the drift bound at the upper edge and uniqueness at the invariant left edge. The lifted final \(q=\theta+\varphi\) depends continuously on \(x_0\). At \(x_0=5/16\) it is positive, since \(\dot q=2(23/16)-(3/8)(5/2)=31/16\). At \(x_0=159/500\), during the full half-turn the drift bound retains \(x>127/400\). On this part of the band \(\rho'>4\): indeed
\[
 \partial_z\log\rho'=\frac1z+\frac{2|z|(1-2b)}{b^2}>0,
\]
using \(|z|>7/8\), \(0<b\le1/5\). At \(x=127/400\), \(z=-23/25\), \(b=96/625\), and \(\rho=e^{-529/96}>1/300\), so \(\rho'>32(23/25)/(300(96/625)^2)>4\). For the exponential inequality, \(529/96<28/5\) and \(e^{28/5}<(11/4)^5(15/8)<300\), using \(e<11/4\) and \(e^{3/5}<15/8\) from the first four Taylor terms and a geometric bound on the tail. Therefore during the high shot
\[
 \dot q = 2s-(1-2x)(k+A\rho')
  < \frac{2942}{1000}-\frac{181}{500}
                  \left(\frac52+\frac{63}{40}4\right)<0 .
\]
Its lifted final \(q\) is strictly negative.

An intermediate initial radius has \(q=0\) at \(\theta=\pi\), hence \(\varphi=-\pi\). Reversibility and uniqueness close this segment into an orbit with windings \((1,-1)\), remaining in \(I\). It is simple because \(\theta\) increases strictly and makes a single turn. The positive characteristic is the one used in the shooting. On all of \(I\), the same elementary bounds give
\[
 \begin{split}
 F&\le\frac{11}{16}\left(\frac{1471}{1000}-\frac54\frac{681}{1000}\right)<\frac7{16},\\
 G&\ge\frac5{16}\left(\frac{23}{16}+\frac54\frac5{16}\right)>\frac9{16} .
 \end{split}
\]
Since \(\theta\) increases and \(\varphi\) decreases on both halves, the action of this orbit is strictly less than \(2\pi(7/16-9/16)=-\pi/4\). This excludes a positive contact primitive on the actual two-angle graph, including after any exact gauge. The proof uses the imposed reversal symmetry and the measured shooting band for this trial. A claim for all smooth heights with both angular modes requires another argument. The calculation is on the separate E48 annulus and supplies no marked collar on a Gerig or native chamber input.

[request]: ../research-progress/handoffs/REQUEST_E49_E50_MOMENT_RETURN_20261129.md
[round]: ../research-progress/REGISTER.md
[strip]: E48_PHASE_REPLAY_20261129.md
