# QAF-E24 · Signed helicity on the cut and the free angular disk

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded request designates GPT-6.2 Sol/ultra. Exact serving variant and effort are unavailable. Baseline **ec84b4dcc674**, R08 request SHA-256 prefix **de3fbcc61033**, E20 **addb99da2437**, and E21 **bfd4255b43e4**. This is a conditional estimate on the original oriented ordinary cut at \(q\), followed by a volume condition for a different exterior on the original native carrier. The negative exterior flux is an input. [Frozen R08 request](REQUEST_R08_E23_E24_20261201.md) · [Actual cut and held aperture](RETURN_E20_APERTURE_20261201.md) · [Aperture replay](RETURN_E21_APERTURE_REPLAY_20261201.md)

## Invariant helicity and the disk estimate

Use the outward-from-the-ball orientation on \(S_s=\partial B_s(q)\) and its unit angular mark \(j_s\). On the unit sphere put \(A_s=j_s^*A\), \(b=dA_s\), \(\mu=cs^2>0\), and \(\alpha=(\iota_E\sigma/2)|_{S^3}\), where \(\sigma=dx^1\wedge dx^2+dx^3\wedge dx^4\) in the positive \(q\)-chart. Write \(b_0=d\alpha\), \(\nu\) for the round outward volume, and \(\mathcal D\) for the open angular disk, of volume \(v>0\). In the round metric \(|\alpha|=1/2\), \(|b_0|=1\), and \(\alpha\wedge b_0=\nu/2\). The literal hold \(A_s=\mu\alpha\) off \(\mathcal D\) makes \(D=b/\mu-b_0\) a closed smooth two-form supported in \(\overline{\mathcal D}\). Let \(\delta=\|D\|_\infty\) on the whole unit sphere.

For an exact \(b\), \(H(b)=\int_{S^3}A_s\wedge b\) depends only on \(b\). Two primitives differ by \(df\), since \(H^1(S^3;\mathbb R)=0\), and \(\int df\wedge b=0\). Cartan rotation averaging produces a smooth \(\eta\) with \(d\eta=D\) and \(\|\eta\|_\infty\le\pi\delta\). The average of the two-form under \(SO(4)\) vanishes by the \(SO(3)\) isotropy, and the rotation homotopies have velocity at most \(\pi\) on the unit sphere. Thus one may compute the helicity using \(\mu(\alpha+\eta)\). [Averaging bound and smoothness](RETURN_E15_SHELL_20261201.md#tangential-primitive-at-the-inner-rim)

The two linear terms are equal after integration, since \(d(\alpha\wedge\eta)=b_0\wedge\eta-\alpha\wedge D\). Therefore
\[
 \begin{aligned}
 H(b)/\mu^2
 &=\int_{S^3}(\alpha+\eta)\wedge(b_0+D)\\
 &=\pi^2+2\int_{S^3}\alpha\wedge D+\int_{S^3}\eta\wedge D,\\
 \left|H(b)/\mu^2-\pi^2\right|&\le v(\delta+\pi\delta^2).
 \end{aligned}
\]
The identity moves the term \(\int\eta\wedge b_0\) into the disk-supported term \(\int\alpha\wedge D\) even though the averaged primitive \(\eta\) need not be supported in the disk. The quadratic term also has the support of \(D\). The bound uses the pointwise one-form/two-form product inequality in the round three-dimensional metric and \(\operatorname{Vol}(S^3)=2\pi^2\). The disk boundary has zero three-dimensional volume.

The frozen assumption \(H(b)<-L\), \(L>0\), now gives the strict estimate
\[
 v(\delta+\pi\delta^2)>\pi^2+L/\mu^2,\qquad
 \delta>\frac{\sqrt{1+4\pi(\pi^2+L/\mu^2)/v}-1}{2\pi}.
\]
For a geodesic disk of angular radius \(\theta\), \(v=4\pi\int_0^\theta\sin^2 t\,dt=\pi(2\theta-\sin 2\theta)\). At \(\theta=1/16\) this is strictly below \(\pi/3072\). In particular, if one inserts the R08 proposed \(L=\pi^2R_*^4/2\) with \(R_*=2R\ge64\), \(s=1/128\) and \(c=1\), the right-hand side of \(\delta+\pi\delta^2>(\pi^2+L/\mu^2)/v\) is greater than \(3\pi\,2^{61}\). Substitution of \(\delta=2^{31}\) gives a smaller value, so \(\delta>2^{31}\) under those hypotheses.

## Changes of the angular mark and filling tests

For any orientation-preserving angular diffeomorphism \(\varphi\), the primitive \(\varphi^*A_s\) for \(\varphi^*b\) has the same helicity by change of variables. In particular this applies to the time-one map of every angular isotopy. The disk estimate applies again with the same \(v\) and \(\mu\) when the isotopy is supported in \(\mathcal D\). An arbitrary angular isotopy need not preserve the support or the comparison scale. The same calculation with the full sphere in place of the support then gives, for every \(\widetilde\mu>0\) and \(\widetilde\delta=\|\varphi^*b/\widetilde\mu-b_0\|_\infty\),
\[
 \widetilde\delta+\pi\widetilde\delta^2>
 \tfrac12+\frac{L}{2\pi^2\widetilde\mu^2},\qquad
 \widetilde\delta>
 \frac{\sqrt{1+2\pi}-1}{2\pi}>\tfrac1{10}.
\]
Thus the \(1/10\) test fails in every such mark at every positive trial scale. An exact Hopf profile \(d(h\alpha)\), \(h>0\), has helicity \(\tfrac12\int_{S^3}h^2\nu>0\), and is excluded by the same invariant. For any smooth closed positive filling \(F_c\) on the actual closed ball, \(H^2(\overline B_s;\mathbb R)=0\) gives a primitive \(A_c\). Tangential equality \(j_s^*F_c=b\) would already force \(H(b)=\int_{\overline B_s}F_c^2>0\) by Stokes and primitive independence on the sphere. Literal collar agreement is a stronger condition and meets the same obstruction. Hence no angular isotopy can rescue the same negative-helicity cut by any of the three proposed criteria. [Exact Hopf and \(1/10\) criteria](RETURN_E19_ONE_CUT_REPLAY_20261201.md)

## Constructive challenger on the original carrier

Keep the native marked end and cap germs and the same \(q\)-sphere and angular hold. Use \(r_\infty\) for the raw inverted end radius, distinct from the \(q\)-chart radius. For any \(R_*>R\) on the prescribed end let \(K(R_*,s)\) be the original compact exterior between \(r_\infty=R_*\) and \(S_s\). Its inner boundary has orientation \(-S_s\), and its only other boundary is the outer end sphere. The two cap seams are interior. With the frozen end form \(\beta_1=(dx^1\wedge dx^2-dx^3\wedge dx^4)/\sqrt2\) and \(\lambda_\infty=\iota_E\beta_1/2\), the outer flux is
\[
 C(R_*)=\int_{r_\infty=R_*}^{\rm out}\lambda_\infty\wedge\beta_1
       =\frac{\pi^2}{2}R_*^4 .
\]
Indeed \(\beta_1^2=-d^4x\) and \(\lambda_\infty\wedge\beta_1=\iota_E(\beta_1^2)/4\). The physical outward orientation reverses the raw outward sphere orientation. Stokes on the actual carrier gives
\[
 H(b)= C(R_*)-\int_{K(R_*,s)}F\wedge F
      = C(R)-\int_{K(R,s)}F\wedge F,\qquad F=dA .
\]
In the last equality the known annulus of the held end contributes \(C(R_*)-C(R)\), so enlarging \(R_*\) provides no additional volume allowance. The limiting cut \(r_\infty=R\) takes the original end trace by continuity. [End normalization and raw orientation](RETURN_E03_OPENING_REPLAY_20261201.md#mark-primitive-and-literal-end)

For a prospective different positive exterior, take the specified disjoint compact held cap collars \(K_i\subset K(R,s)\) with \(V_i=\int_{K_i}(dA_i)^2\) known from their prescribed primitives. Count also the held aperture part \(\mathcal P=\{s\le r\le5s/4,\ n\notin\mathcal D\}\) in \(K(R,s)\), whose volume contribution is
\[
 V_{\mathcal P}=2c^2(2\pi^2-v)\int_s^{5s/4}r^3\,dr
   =\frac{c^2}{2}(2\pi^2-v)\big[(5s/4)^4-s^4\big].
\]
Count any other held subpieces by their known contributions \(V_{\rm other}\), using disjoint interiors. If the complementary compact pieces \(K_j^{\rm free}\) cover the residual region up to measure-zero boundaries and their positive volumes have upper bounds \(\int_{K_j^{\rm free}}F^2\le U_j\), a sufficient budget with margin \(\varepsilon>0\) is
\[
 \sum_i V_i+V_{\mathcal P}+V_{\rm other}+\sum_j U_j
 \ \le\ \frac{\pi^2}{2}R^4-\varepsilon .
\]
Overlaps among the free pieces are harmless for this upper estimate since \(F^2\) is positive. This gives \(H(b)\ge\varepsilon\) on that actual cut. An additional fixed ball of radius \(a\) with curvature \(k\sigma\), \(k=R_*^2/a^2\), would by itself contribute \(\pi^2 k^2a^4=\pi^2R_*^4\). A challenger using the strictly positive budget must therefore omit or change that additional prescription, while keeping the original carrier and the R07 held data. No upper control of the free pieces follows from existence of a relative exterior alone.

The budget tests only the signed flux. A remaining sufficient test is to measure the entire \(b\) in the same cut and verify the exact Hopf profile or the quantitative \(1/10\) condition, or construct a positive exact cap with the same tangential tensor and apply the two-sided collar and primitive match. For a measured comparison after angular isotopy \(\varphi_t\), the map \((r,n)\mapsto(r,\varphi_{\chi(r)}(n))\), with \(\chi=0\) near the center and \(\chi=1\) through the cut collar, gives a smooth extension of the reparametrization. Fill against the pulled-back exterior and apply the inverse pullback to recover the prescribed primitive in the original chart. A positive scalar flux supplies no such comparison. [Full collar correction](RETURN_E19_ONE_CUT_REPLAY_20261201.md#two-sided-matching-inverse-direction-and-gauge)

For an explicit fillable comparison use the ordinary punctured \(S^4\) with positive global stereographic coordinates \(z\), the usual \(\sigma_z\) and its radial primitive. The \(q=0\) ball has \(b=s^2b_0\), \(H(b)=\pi^2s^4>0\), and carries the same positive model across the center. If the same raw end normalization is desired, take \(z=2^{-1/4}(x^1,x^2,x^3,-x^4)\) on its end, which pulls the radial model back to \(\lambda_\infty\). This is a filling on the ordinary type. The native budget remains a conditional route to a different trace, and the negative-helicity estimate concerns the specified exterior and cut.
