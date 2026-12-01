# DLP-E46 · A positive affine gauge on the translated Gerig sphere

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded calculation at `4e6f07a49976`. The E46 request specifies GPT-6.2 Sol/ultra. Actual serving variant and effort are unavailable. Inputs are the [E46 handoff][request] (`a83a1325843f`), [R01 handoff][r01] (`ff42afbf4ef3`), [physical pair][pair] (`e6edd1af3b87`), [dyadic orbit allowance][orbit] (`181d1ba2a4a9`), and [Appendix E][appendix] (`02f8e3fcec0a`). This calculation concerns the complex-oriented Euclidean model on the standard puncture and the full matched positive member in its affine ball marking.

For \(y=(Z,W-d)/\rho\) with real ordering \(\operatorname{Re}Z,\operatorname{Im}Z,\operatorname{Re}(W-d),\operatorname{Im}(W-d)\), the real gauge \(U=a\cdot y\) with

\[
 a=\left(0,\frac{P\rho d^2}{3\lambda},0,-\frac{P\rho d}{3}\right)
\]

gives \(\min_{H_+}(\alpha+dU)(K)\ge P\kappa\sqrt\epsilon\,\delta d^2/(8\rho)>0\). The bound includes the matching cap and uses the original displacement rule. It supplies a positive lower bound for Appendix E's degree-one optimum.

## Physical field and action in the two charts

Set \(R=\sqrt2\), \(k=R\lambda\), \(\delta=1/(100k)\), \(\eta=4/(k^2-12)+\delta\), \(h_+=(1+\eta)d^2\), and \(\rho=\sqrt{2+h_+}\). In the scaled complex coordinates write \(E=(Z,W)\), \(E_d=(Z,W-d)\), \(r=|Z|\), \(t=|W|\), \(u=\operatorname{Re}W\), \(Q=r^2+t^2\), and

\[
 q=r^2-t^2-1,\qquad A=\frac{q-1}{4},\qquad
 M=\lambda W-\bar Z\bar W,\qquad N=\frac{\lambda W}{3}-\frac{\bar Z\bar W}{4}.
\]

Let \(\sigma=dx\wedge dy_2+du\wedge dv\) for \(Z=x+i y_2\), \(W=u+iv\). The normalized matched pair with \(b(Q)=\epsilon^{-1}\beta(Q/2)\) is

\[
 \begin{split}
 \Omega&=(q+b)\sigma+\operatorname{Re}(iM\,dZ\wedge dW)+b' dQ\wedge\alpha_0,\qquad
 \alpha_0=\tfrac12\iota_E\sigma,\\
 \lambda_G&=\iota_E\big((A+b/2)\sigma+\operatorname{Re}(iN\,dZ\wedge dW)\big).
 \end{split}
\]

The constant, linear and quadratic terms of the closed raw form have Euler weights \(1/2,1/3,1/4\). The matching term has primitive \(b\alpha_0\). These are the normalized Gerig–Taubes core and first matching in the R01 marking. [Gerig, Example 1.7][gerig] · [Taubes, §2, (2.5)–(2.7)][taubes] · [Marking and completion][pair]

Write \(P=\kappa\epsilon^2\) and \(c=\kappa\sqrt\epsilon\). The physical tensors pulled back to the scaled chart are \(P\Omega,P\lambda_G\). For the normalized surface volume of the outward unit normal \(n=E_d/\rho\), the normalized characteristic is \(X^\flat=\iota_n(*_4\Omega)|_{TH_+}\). The physical surface volume in this chart has the factor \(\epsilon^{3/2}\), so \(K=cX\). Equivalently in the real coordinates of the unit-ball marking, the four coordinate drifts are \(w=Ky=(c/\rho)(\operatorname{Re}X^Z,\operatorname{Im}X^Z,\operatorname{Re}X^W,\operatorname{Im}X^W)\). The original physical rate is \(L=Pc\,\lambda_G(X)\).

For complex pairs use the real Euclidean product \(V\cdot T=\operatorname{Re}(V_Z\bar T_Z+V_W\bar T_W)\). The skew map for \(f\sigma+\operatorname{Re}(iM\,dZ\wedge dW)\) sends \((Z_0,W_0)\) to \(i(fZ_0+\bar M\bar W_0, fW_0-\bar M\bar Z_0)\). The first matching derivative has \(dQ\wedge\alpha_0=E^\flat\wedge(iE)^\flat\) and \(*_4(dQ\wedge\alpha_0)=Q\sigma-dQ\wedge\alpha_0\). Its skew map annihilates \(E\). Applying this star term to \(E_d\) gives the \(b'\) contributions below. Put \(Y=\rho X/i\) and let \(B=(\lambda_G+d(U/P))^\sharp/i\). With \(f=q+b\) and \(A_b=A+b/2\), their complex pairs are

\[
 \begin{aligned}
 Y_Z&=f Z+\bar M(\bar W-d)+d b'\bar W Z,&
 Y_W&=f(W-d)-\bar M\bar Z-d b' r^2,\\
 B_Z&=A_b Z+\bar N\bar W+d^2/(3\lambda),&
 B_W&=A_b W-\bar N\bar Z-d/3 .
 \end{aligned}
\]

Thus \(L+a\cdot w=PcF/\rho\) for \(F=B\cdot Y\). For \(L\) alone omit the last constant in each component of \(B\). The first chart uses \(Z=\rho e^{i\theta}\sqrt{1-|w'|^2}\), \(W=d+\rho w'\) for \(|Z|/\rho\ge1/2\). The second uses \(Z=\rho z'\), \(W=d+\rho e^{i\varphi}\sqrt{1-|z'|^2}\) for \(|W-d|/\rho\ge1/2\). The formulas in \(Z,W\) apply to both charts and agree on the overlap. In both, \(Q=2+\eta d^2+2du\).

On the real plane \(Z=x,W=u\), \(Y\) and \(B\) are real, so the characteristic drifts in the two imaginary coordinates and \(KQ=0\). At \(u=-d/(4\lambda)\), \(x=\sqrt{\rho^2-(u-d)^2}>0\), one has \(Q<2\), \(1<x<3/2\), \(q>7/8\), and \(A<-7d^2/(64\lambda)\), using \(\eta<1/(16\lambda)\). Here \(-d/4<M<0\) and \(-d/12<N<-d/16\). The original covector divided by \(i\) has \(Z\) component \(Ax+Nu<0\) and \(W\) component \(Au-Nx>d/16\). Also \(Y_Z>0\) and \(Y_W<-d/2\). Thus \(L<-Pc d^2/(32\rho)\) there, consistent with the earlier radial-phase test. The affine gauge contributes through both imaginary components and the bound below applies at this point. [Radial-phase test][point]

## Raw estimate away from \(W=0\)

The R01 convention requires \(d\le d_{\rm orb}\) evaluated for the same two members. The \(C_S\) allowance in its definition gives \(d^2\le\delta/[16(1+C_S)]\le\delta/16\). In particular \(d<2^{-43}\) at \(\lambda=2^{80}\). Also \(0<\delta\le\eta<1/\lambda\), and \(1<Q<3\), \(r,t,\rho,|E|<2\), \(|q|<4\) on the sphere. Use \(B^0,Y^0\) for the displayed expressions with \(b=b'=0\), and \(F_0=B^0\cdot Y^0\).

Put \(m=\lambda t\). On \(m\ge128d\), the term before translating the normal and adding the gauge is

\[
 Q\big(Aq+\operatorname{Re}(N\bar M)\big).
\]

This identity follows by contracting the two self-dual forms with \(E\). Since \(q=1+4A\), one has \(Aq\ge A\ge-(dt+t^2)/2\). Direct multiplication gives

\[
 \operatorname{Re}(N\bar M)=(\lambda^2/3+r^2/4)t^2-\tfrac{7\lambda}{12}\operatorname{Re}(ZW^2)
 \ge (\lambda^2/3-2\lambda)t^2.
\]

Using \(dt/m^2\le(128\lambda)^{-1}\) and \(t^2/m^2=\lambda^{-2}\), the centered term is at least \(m^2/4\). For the normal translation use \(|A|+|N|\le m\), which follows from \(|N|\le m/2\) and \(|A|\le(dt+t^2)/2+d^2/(4\lambda)\le m/2\) in this region. The translated contribution has magnitude at most \(d\,2m(4+2m)\le m^2/12\), since \(|M|\le2m\). The gauge contribution has magnitude at most \(2d^2+2dm<m^2/48\), from \(|Y_W^0|\le 4d+5m\), \(|Y_Z^0|\le 8+4m\). In consequence

\[
 F_0\ge m^2/8 \qquad (m\ge128d).
\]

## Raw estimate through the planar rim

On \(t\le128d/\lambda\), use \(D=d+\lambda\bar Z\bar W\). The exact transverse components are

\[
 B_W^0=(A+r^2/4)W-D/3,\qquad
 Y_W^0=(q+r^2)W-D-d(q-1).
\]

Here \(|r^2-2|,|q-1|\le258d^2/\lambda\), \(|A|\le65d^2/\lambda\), \(r^2>1\), \(|M|\le256d\), and \(|N|\le64d\), by the sphere equation. In particular \(|Y_Z^0-Z|\le513d^2\) and \(|B_Z^0|\le8323d^2/\lambda\). The real product with \(Z\) expands to

\[
 \begin{split}
 B_Z^0\cdot Z={}&\frac{\eta d^2}{2}+\frac{2du}{3}+\frac{d^2}{3\lambda}\operatorname{Re}Z
       +\tfrac13\operatorname{Re}(W\bar D) -(1+r^2/4)t^2+(r^2-2)A,\\
 \frac{2du}{3}+\frac{d^2}{3\lambda}\operatorname{Re}Z={}&
       \frac{2d}{3\lambda r^2}\operatorname{Re}(ZD)
       +\frac{d^2}{3\lambda}(1-2/r^2)\operatorname{Re}Z .
 \end{split}
\]

The second identity uses \(\operatorname{Re}(ZD)=d\operatorname{Re}Z+\lambda r^2u\). The two terms carrying the radius discrepancy contain a factor of \(r^2-2\). The products and identities give

\[
 B_Z^0\cdot Y_Z^0\ge\eta d^2/2-44(d/\lambda)|D|-2^{15}d^2/\lambda^2-2^{24}d^4/\lambda .
\]

For the \(W\) block use \(|A+r^2/4|\le2\), \(|q+r^2|\le5\), \(|d(q-1)|\le d/\lambda\). The terms linear in \(D\) have total absolute value at most \(470(d/\lambda)|D|\) by the bound on \(t\). The remaining error has magnitude at most \(2\cdot128(5\cdot128+1)d^2/\lambda^2<2^{18}d^2/\lambda^2\). Adding both blocks and minimizing the resulting quadratic in \(|D|\) yields

\[
 \begin{aligned}
 F_0&\ge\eta d^2/2+|D|^2/3-2^{10}(d/\lambda)|D|-2^{19}d^2/\lambda^2-2^{24}d^4/\lambda\\
 &\ge\eta d^2/2-2^{21}d^2/\lambda^2-2^{24}d^4/\lambda
 \ge\delta d^2/4 .
 \end{aligned}
\]

The last inequality follows from \(2^{21}/\lambda+2^{24}d^2<2^{-10}<\delta\lambda/4\), using \(d<2^{-43}\), \(\lambda=2^{80}\), and \(100\sqrt2<256\). The far-region bound also exceeds \(\delta d^2/4\).

## First matching and physical margin

Put \(x_b=(Q-2)/2\). For \(x_b\le0\), \(b=b'=0\). Where \(x_b>0\), one has \(x_b\le3d<1\). The prescribed bump with \(I\ge e^{-16/3}/2\) gives

\[
 \beta'(1+x_b)\le 2e^{16/3}e^{-1/x_b}<2^{10}e^{-1/(3d)},\qquad
 \beta(1+x_b)\le 2^{10}e^{-1/(3d)}.
\]

Using \(b'=\epsilon^{-1}\beta'(Q/2)/2\), \(\epsilon^{-1}=2^{60}\), and \(e^{-1/(3d)}\le12!\,(3d)^{12}\), gives \(b+b'\le2^{120}d^{12}<1\). These are bounds on the actual coefficients in the matching cap. The differences in the full action satisfy

\[
 \begin{gathered}
 |B-B^0|\le b,qquad |Y-Y^0|\le2b+4db'\le4(b+b'),\\
 |B^0|\le3\lambda,\qquad |Y^0|\le9\lambda,\qquad
 |F-F_0|\le32\lambda(b+b')\le2^{125}\lambda d^{12}<\delta d^2/8 .
 \end{gathered}
\]

Indeed \(2^{125}\lambda d^{12}/(\delta d^2)<2^{133}\lambda^2d^{10}<2^{-137}\). This gives \(F\ge\delta d^2/8\) at every point of the matched sphere and the claimed physical lower bound after restoring \(Pc/\rho\). In particular, every degree-one moment-balanced probability on \(H_+\) has raw mean at least this bound, by integrating the certified rate and using its four zero moments. This excludes the proposed finite-atom obstruction on this marking.

The separate \(H_-\) control keeps its own orbit period \(\mathcal T(d,0)>0\) and physical action at most \(-\pi(a_0-\delta/8)P d^2<0\), with \(a_0=1+4/(k^2-12)\) and the original dyadic allowance. Any exact gauge integrates to zero over that orbit. [Physical own-period bound][orbit]

[request]: ../research-progress/handoffs/DLP_R24_AFFINE_ACTION_20261201.md
[r01]: ../research-progress/handoffs/DLP_R01_REQUEST_20261201.md
[pair]: TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres
[orbit]: ACTION_ORBIT_STEPS_20261130.md#a-common-upper-bound-for-both-controls
[appendix]: ../manuscript/quaternionic_boundary_potentials.tex
[point]: DLP_B19_RADIAL_FRAMES_20261201.md#a-point-where-every-surviving-radial-phase-has-negative-action
[gerig]: https://arxiv.org/pdf/1905.10938v3#page=3
[taubes]: https://doi.org/10.4310/MRL.2006.V13.N4.A6
