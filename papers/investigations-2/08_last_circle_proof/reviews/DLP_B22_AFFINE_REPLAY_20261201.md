# DLP-E47 · Independent replay of the affine action test

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Actual serving variant and effort unavailable. The working base is `4e6f07a49976`. The frozen request `a83a1325843f`, R01 `ff42afbf4ef3`, the marked physical input `e6edd1af3b87` and Appendix E `02f8e3fcec0a` supply the data. I fixed the characteristic formulas, raw point sign and negative-orbit comparison before receiving the affine coefficients. The enclosure below independently checks those coefficients on the original dyadic displacement. [Frozen request][request] · [R01][r01] · [Physical data][pair] · [Appendix E][appendix]

For the degree-one correction \(U=P[d^2\operatorname{Im}Z/(3\lambda)-d\operatorname{Im}W/3]\), the physical rate everywhere on \(H_+\) obeys

\[
 (\alpha+d_HU)(K)\ \ge\ \frac{P\kappa\sqrt\epsilon}{4\rho}\,\delta d^2\ >0,
 \qquad \rho=\sqrt{2+h_+}.
\]

The untouched Euler primitive has a strictly negative rate at the prescribed real point. The neighboring \(H_-\) has strictly negative circulation over its own closed orbit, which persists under all exact corrections.

## Outward physical characteristic and drifts

On each member use its own radius \(\rho=\sqrt{2+h}\). Write \(x=(Z,W)\in\mathbb C^2\) with its complex orientation, \(n=(Z,W-d)/\rho\) for the scaled Euclidean unit normal, and \(K=cX\) with \(c=\kappa\sqrt\epsilon\). Indeed \(\iota_X\nu=\omega_G|_{TH}\) for the scaled Euclidean outward volume \(\nu\). The physical form pulls back with factor \(P=\kappa\epsilon^2\) and the physical volume with factor \(\epsilon^{3/2}\). Thus \(X^\flat=\iota_n(*_4\omega_G)|_{TH}\). Define

\[
 A=|Z|^2-|W|^2-1,\qquad C=(A-1)/4,
 \qquad M=\lambda W-\bar Z\bar W,\qquad N=\lambda W/3-\bar Z\bar W/4.
\]

Use the real Euclidean scalar product on complex pairs, \(p\cdot q=\operatorname{Re}(\bar p_Zq_Z+\bar p_Wq_W)\). The globally smooth complex pair \(F\) is defined by \(\rho X=iF\) and satisfies

\[
 F=(A+b)(Z,W-d)+\bar M(\bar W-d,-\bar Z)+F_b,
 \qquad F_b=-i\rho\Big(*_H[(b'x^\flat)|_{TH}\wedge((ix)^\flat)|_{TH}]\Big)^\sharp.
\]

The self-dual terms follow from contraction with \(n\). The last term follows from \(dQ\wedge\alpha_0=x^\flat\wedge(ix)^\flat\), where \(\alpha_0=\iota_E\sigma/2\). The tangential projection of \(x\) is that of the center displacement \(d e_W\), so \(|F_b|\le\rho d |b'|\sqrt Q\le3d|b'|\) on both spheres. This uses the outward three-dimensional star. Since \(*_4(x^\flat\wedge(ix)^\flat)=Q\sigma-x^\flat\wedge(ix)^\flat\), its contraction with \((Z,W-d)\) also gives \(F_b=db'(\bar W Z,-|Z|^2)\). Define \(G_{\mathrm{raw}}=(C+b/2)(Z,W)+\bar N(\bar W,-\bar Z)\), so the normalized primitive has dual vector \(iG_{\mathrm{raw}}\). Then

\[
 L=\alpha(K)=\frac{Pc}{\rho}G_{\mathrm{raw}}\cdot F,
 \qquad w=Ky=\frac{c}{\rho^2}iF,
 \qquad y=(Z,W-d)/\rho.
\]

The real coordinate order for \(w\) is \((\operatorname{Re}Z,\operatorname{Im}Z,\operatorname{Re}W,\operatorname{Im}W)\). These formulas apply on all of each sphere, including \(Z=0\). In the chart \(Z=r e^{i\theta}\) with \(W=u+iv\), the surface volume is \(\rho\,d\theta\wedge du\wedge dv\), obtained by using \(d(|Z|^2+|W-d|^2)\) as the outward transverse differential. The tangential matching term is \(d b'(r^2du\wedge d\theta+u\,du\wedge dv)\). The chart equations give a second expression for the same field.

\[
\begin{split}
 \rho X^\theta &=A+b+du-|W|^2+\frac{\lambda}{r}\operatorname{Re}[e^{i\theta}(W^2-dW)]+du\,b',\\
 \rho X^W &=-i\lambda r e^{-i\theta}\bar W+i r^2W+i(A+b)(W-d)-id r^2b'.
\end{split}
\]

On the other chart \(W-d=\rho e^{i\varphi}\sqrt{1-|Z|^2/\rho^2}\) the global normal formula applies directly. The fixed charts \(|Z|/\rho\ge1/2\) and \(|W-d|/\rho\ge1/2\) cover the boundary. Both have \(Q=2+h+2du-d^2\) and \(1<Q<3\). The range \(Q=(\rho\pm d)^2\) at the two extremes meets both \(Q<2\) and \(Q>2\). Thus each boundary meets the actual first matching, and the bounds apply through its cap \(Q>2\). The affine bounded side contains the zero circle since \(1+d^2<2\). The existing ambient transport keeps the marked end, pole and projective cap fixed. [Physical chart and matching][pair] · [Ambient transport][return]

## The frozen real point

Let \(u=-d/(4\lambda)\), \(Z=x_0>0\) and \(W=u\) on \(H_+\). Put \(\eta=a+\delta-1\). Since \(0<\eta<1/\lambda\) and more precisely \(\eta\le3/\lambda^2+1/(100\lambda)<1/(2\lambda)\), this point has \(Q=2+(\eta-1/(2\lambda))d^2<2\). It has \(1<x_0<2\), \(x_0^2<2\), and \(A=Q-2u^2-1>3/4\). At this point \(M=u(\lambda-x_0)<0\), \(N=u(\lambda/3-x_0/4)<0\), and the field and primitive pair have real \(F,G_{\mathrm{raw}}\). In fact \(F=(A x_0+M(u-d),A(u-d)-Mx_0)\) and \(G_{\mathrm{raw}}=(C x_0+Nu,Cu-N x_0)\). Multiplication gives

\[
 G_{\mathrm{raw}}\cdot F
  =C[A(Q-du)-M x_0d]
     -N[M\{u(u-d)-x_0^2\}+A x_0(2u-d)].
\]

The first term is negative since \(C<0\), \(Q-du>0\) and \(M<0\). In the second bracket the positive part of the \(M\)-term is at most \((-M)x_0^2<d/2\). The other term is less than \(-3d/4\). Since \(-N>d/16\), the physical raw rate satisfies \(L<-Pc\,d^2/(64\rho)\). In particular \(dQ(K)=0\) here, as \(K\) is purely imaginary in the complex coordinates. [Prescribed real point][request]

## The displacement already in R01 and the matching bound

The dyadic rule gives \(d<1/256\). It also gives \(d<2/\lambda\) directly from the original orbit allowance. To see this, on the E30 box \(K_{1/32}\) use \(\theta=0\), \(W=u=1/64\), \(d=h=0\). All matching jets there vanish and \(R f=1-3u^2+\lambda u^2/r\), with \(f=X^\theta\), \(R=\sqrt2\) and \(r=\sqrt{2-u^2}\). Hence \(R\partial_u f=-6u+\lambda(2u/r+u^3/r^3)>\lambda/128\). In E30's notation this gives \(M_f>\lambda/(128R)\) and \(t<32/\lambda\). The E30 auxiliary radius called \(\rho\) there is at most \(t/2\), so its \(\delta\) is at most \(t/2\) and \(r_*\le t/4\). The orbit allowance has \(d_{\rm orb}\le r_0/4\le r_*/4\). Thus \(d\le d_{\rm orb}<2/\lambda\). The radii \(\rho,\delta\) in the rest of this review refer to the fixed positive sphere and positive shape coefficient. [Common dyadic rule][selection] · [E30 radii][return] · [Orbit allowance][orbit]

Let \(q=Q-2=\eta d^2+2d\operatorname{Re}W\) on \(H_+\) and \(s=|W|\). The derivative estimate of the fixed cutoff gives \(\|\beta'''\|_\infty<2^{20}\). In its displayed formula take \(H_1<9/2\), \(H_2<162\) and \(2e^{16/3}<2\cdot3^6\). Since \(b(Q)=\epsilon^{-1}\beta(Q/2)\), this gives \(\|b'''\|_\infty<2^{77}\). Flatness at \(Q=2\) and \(|q|<1\) imply \(0\le b,b'\le\lambda |q|^2\), with \(b=b'=0\) for \(q\le0\). From \(|q|\le2d(s+d)\) and \(d<2/\lambda\) we get the all-boundary bound

\[
 0\le b,b'\le\frac{32}{\lambda}(s^2+d^2)<1.
\]

The inequalities need only the specified bump and its original scale. They also yield the estimates below when the boundary moves across \(Q=2\). [Cutoff and derivative bound][pair]

## Whole-boundary affine enclosure

Write \(\Delta=(d^2/(3\lambda),-d/3)\) and \(G=G_{\mathrm{raw}}+\Delta\). The coefficients frozen by E46 agree with the independently supplied trial. [E46 derivation][author] In the real coordinate marking this gauge corresponds to \(a=P\rho(0,d^2/(3\lambda),0,-d/3)\). It gives \(L+a\cdot w=(Pc/\rho)G\cdot F\). The proof uses the two closed regions \(\lambda s\le100d\) and \(\lambda s\ge100d\).

In the first region let \(B=1+\lambda ZW/d\) and \(r=|Z|\). We have

\[
 |q|\le201d^2/\lambda,\qquad |r^2-2|,|A-1|\le202d^2/\lambda,
 \qquad b,b'\le d^2/\lambda^2,
 \qquad 1<r<3/2.
\]

For the matching bound use \(\lambda |q|^2\le40401d^4/\lambda\) and \(d^2<4/\lambda^2\). The exact expressions for the \(W\) components now read

\[
 \begin{split}
 F_W&=-d\bar B+(A+b+r^2)W-(A+b-1)d+(F_b)_W,\\
 G_W&=-d\bar B/3+(C+b/2+r^2/4)W.
 \end{split}
\]

The two remainders after the leading terms are bounded by \(350d/\lambda\) and \(60d/\lambda\), respectively. For example \(|A+b+r^2|<3.3\), \(|C+b/2+r^2/4|<0.6\), and \(|(F_b)_W|\le3db'\). This yields

\[
 \operatorname{Re}(\bar G_W F_W)\ge
 d^2\left[|B|^2/3-177|B|/\lambda-21000/\lambda^2\right].
\]

In the \(Z\) components the exact formulas give \(|F_Z-Z|\le300d^2\) and \(|G_Z|\le4000d^2/\lambda\). Indeed the mixed terms there have magnitudes at most \((\lambda+r)s(s+d)\) and \((\lambda/3+r/4)s^2\), respectively. The exact pairing with \(Z\) is

\[
 \operatorname{Re}(\bar G_Z Z)
 =r^2\eta d^2/4+(r^2/2-1/3)d\operatorname{Re}W
    +d\operatorname{Re}(BW)/3+d^2\operatorname{Re}Z/(3\lambda)
    -3r^2s^2/4+b r^2/2.
\]

The terms linear in \(\operatorname{Re}W\) and \(\operatorname{Re}Z\) combine to

\[
 \frac{d^2}{\lambda}\left[(r^2/2-1/3)\operatorname{Re}(B/Z)
                      +\frac{(2-r^2)\operatorname{Re}Z}{6r^2}\right].
\]

This cancellation controls the region where \(B=0\). The first term in the pairing is at least \(\delta d^2/2-51d^4/\lambda^2\), the \(B\)-dependent terms have sum bounded in absolute value by \(36|B|d^2/\lambda\), and the remaining term from the paired expression has magnitude at most \(34d^4/\lambda^2\). Also \(3r^2 s^2/4<17000d^2/\lambda^2\), \(br^2/2\ge0\), and the replacement of \(Z\) by \(F_Z\) costs at most \(1200000d^4/\lambda<d^2/\lambda^2\). Consequently

\[
 \operatorname{Re}(\bar G_Z F_Z)\ge
 d^2\left[\delta/2-36|B|/\lambda-18000/\lambda^2\right].
\]

The two blocks together give \(G\cdot F\ge d^2[\delta/2+|B|^2/3-213|B|/\lambda-39000/\lambda^2]\). Completing the square reduces the bound by less than \(74000d^2/\lambda^2\) from \(\delta d^2/2\). This gives \(G\cdot F\ge\delta d^2/4\), since \(74000/\lambda^2<\delta/4\) at \(\lambda=2^{80}\).

In the second region use \(S=(\bar W,-\bar Z)\), \(S'=(\bar W-d,-\bar Z)\) and decompose

\[
 G=G_0+(\lambda/3)\bar W S,\quad F=F_0+\lambda\bar W S',
\]

where

\[
 \begin{split}
 G_0&=(C+b/2)(Z,W)+(-Zs^2/4,r^2W/4)+\Delta,\\
 F_0&=(A+b)(Z,W-d)+(-ZW(\bar W-d),r^2 W)+F_b.
 \end{split}
\]

The leading product is \((\lambda^2/3)s^2(Q-d\operatorname{Re}W)\ge(\lambda^2/3)s^2\). For the cross terms use the complex Hermitian pairings \(\langle S,(Z,W-d)\rangle=dZ\) and \(\langle S',(Z,W)\rangle=-dZ\). The two mixed parts of the pairings \(\langle S,F_0\rangle\) and \(\langle S',G_0\rangle\) are respectively \(-ZW(Q-dW)\) and \((-ZWQ+dZs^2)/4\). Here \(r\le3/2, s<2, |A|<5, |C|<5/4\). These identities, the seam bound \(|F_b|\le3db'\), and the bound \(|\langle S',\Delta\rangle|<d\) give

\[
 |\langle S,F_0\rangle|\le15d+5s,
 \qquad |\langle S',G_0\rangle|\le4d+2s.
\]

Thus both cross terms together cost at most \(\lambda s(9d+4s)\). For the remaining product, \(|C|\le s^2+d^2\) follows from the identity \(4C=q-2s^2\). Using \(b\le s^2+d^2\) for the \(Z\)-component of \(G_0\) and \(b,b'<1\) elsewhere gives

\[
 |(G_0)_Z|\le3(s^2+d^2),\quad |(G_0)_W|\le3s+d/3,
 \qquad |(F_0)_Z|\le16,\quad |(F_0)_W|\le9(s+d).
\]

These bound \(|G_0\cdot F_0|\) by \(90(s^2+d^2)\). Dividing the total loss by \(\lambda^2s^2\) gives at most \(9/100+4/\lambda+90/\lambda^2+90/10000<1/3-1/5\). It follows that \(G\cdot F\ge\lambda^2 s^2/5\ge\delta d^2/4\) also in this region. The two bounds include the first matching cap and use a common physical clock on \(H_+\).

## The neighboring negative orbit in physical time

On \(H_-\) use the exact chart equations above with \(h=0\). At the centered orbit the linearized angular equation is \(W'=3iW-ik e^{-i\theta}\bar W-id\) to first order, with \(k=R\lambda\). The negative return multipliers \(-e^{\pm2\pi\sqrt{k^2-(7/2)^2}}\) follow by conjugating the homogeneous system by \(e^{-i\theta/2}\). The fixed E30 bounds continue the simple forward graph, with \(W=dV+O_{C^1}(d^3)\), \(V=p_0+p_1e^{-i\theta}\), \(p_0=-4/(k^2-12)\), \(p_1=-k/(k^2-12)\). The equations \(3p_0-kp_1=1\), \(4p_1-kp_0=0\) give this first variation. The prescribed \(C_Qd^2\le m_Q/2\) bound keeps the entire graph in the plateau because \((Q-2)/d^2=2\operatorname{Re}V-1+O_{C^1}(C_Qd^2)\) and \(m_Q\le1-2\|V\|_\infty\). [Continued graph and uniform remainder][return] · [Fixed orbit allowance][orbit]

Expanding the original primitive on the full angular tangent of that graph, the second-order pure term has angular mean \(-1/2+p_0-(p_0^2+p_1^2)\). The mixed mean is \(kp_0p_1-(p_0^2+2p_1^2)/2\). Their sum is \(-a/2\), using \(a=1-p_0\) and the two first-variation equations. The common allowance \(C_A d^2\le\pi\delta/8\) controls the fourth-order action remainder. Thus the full physical circulation satisfies

\[
 \int_{\gamma_-}\alpha\le-P\pi(a-\delta/8)d^2<0,
 \qquad \mathcal T_-=\frac{1}{c}\int_0^{2\pi}\frac{d\theta}{X^\theta(\gamma_-(\theta))}.
\]

The angular speed is positive. More explicitly the fixed bound \((M+C_F)d^2\le1/8\) yields \(16\pi R/(9c)\le\mathcal T_-\le16\pi R/(7c)\). The normalized physical-time probability on this orbit has mean \((\int_{\gamma_-}\alpha)/\mathcal T_-<0\). Integrating \(KU\) over \(\mathcal T_-\) is the integral of an ordinary derivative around the closed graph and gives zero. This comparison uses the full physical orbit on \(H_-\). [Angular action and physical period control][orbit]

The affine coefficients therefore certify a strictly positive degree-one minimum on the specified \(H_+\) in the sense of Appendix E. Every degree-one moment-balanced probability on \(H_+\) has raw mean at least \(Pc\,\delta d^2/(4\rho)\) by integrating the corrected rate against that probability. The independently computed bounds agree with E46 on the sign and give a larger certified margin. The optimum in Appendix E remains undetermined. [E46 derivation][author] · [Affine criterion][appendix]

[request]: ../research-progress/handoffs/DLP_R24_AFFINE_ACTION_20261201.md
[r01]: ../research-progress/handoffs/DLP_R01_REQUEST_20261201.md
[pair]: ../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres
[selection]: ../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#testing-the-geometric-estimate-without-an-exact-return-map
[author]: ../notes/DLP_B22_AFFINE_ACTION_20261201.md
[appendix]: ../manuscript/quaternionic_boundary_potentials.tex
[return]: ../notes/E30_TRANSLATED_CRITICAL_RETURN_20261129.md
[orbit]: ../notes/ACTION_ORBIT_STEPS_20261130.md#a-common-upper-bound-for-both-controls
