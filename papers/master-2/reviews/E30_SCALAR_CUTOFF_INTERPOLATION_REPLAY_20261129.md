# M2-E30 · Scalar cutoff interpolation replay

29 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed independent E replay on base `7088ed5`, with exact serving variant and effort unavailable. Inputs are the final paragraph of the [frozen exterior request](../research-progress/handoffs/REQUEST_M2_EXTERIOR_AND_INTERLEAVED_JOIN_20261129.md) (`8fbb080a30afbb23b`), the [original E08 marked shell](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E08_SIGNED_COLLAR_MOMENTS.md) (`46e7747882aab77f`) and the [first exterior replay](E29_NORTH_CUTOFF_AND_EXTERIOR_MODE_REPLAY_20261129.md). The metric, orientation, normalized first pole coefficient \(u_1\), and kernel family are those of the original smooth oriented Riemannian B04 pilot.

The scalar cutoff interpolation of the changed exterior is excluded by the charged B08 bracket for all real \(\lambda,\tau\), every admissible native-shell radius and every finite seam net with a valid covering radius. The replay includes the original frozen range \(|\lambda|\le1\) and the subsequent widening to real \(\lambda\). The same proof allows arbitrary smooth cap fillings through \(s=1/8\) or \(3/16\) with the corresponding prescribed outer tangential primitive. The scalar correction cancels the original mixed cutoff coefficient at \(\lambda=1\). A radial average of the diagonal coefficient supplies the estimate near that cancellation.

## The diagonal average on the product face

Use the positive product coframe \((d\rho,\rho d\alpha,d\phi,v d\theta)\), with \(v=\sin\phi\), \(c=\cos\phi\), \(D=\rho^2+2(1-c)\), and \(\alpha\) the planar polar angle. Put \(f=-1/(4\sqrt2 D)\), \(d^cg=\rho g_\rho d\alpha-v g_\phi d\theta\), \(\chi=1-S(8\rho-1)\), and \(\kappa=1-S(8\rho-4)\). Direct differentiation gives \(d^cf=K/(2\sqrt2D^2)\). Outside the north blend and the two cap bands, the trial is
\[
 G_{\tau,\lambda}=\chi d^cf+\tau M+\lambda f d^c\chi,
 \qquad M=\frac{\kappa K}{2\sqrt2}.
\]
The two patches used below lie wholly in this region. The support of \(d^c\chi\) lies in \(1/8\le\rho\le1/4\), with flat endpoints. There is no angular-coordinate singularity in the added smooth form, which vanishes near the planar axis. At \(\lambda=1\) the sum of the first and third terms is \(d^c(\chi f)\). On this planar annulus \(\kappa=1\), and the old mixed coefficient \(-v\chi'/(4D^2)\) along \((e^{14}-e^{23})/\sqrt2\) receives the added coefficient \(\lambda f_\phi\chi'/\sqrt2=\lambda v\chi'/(4D^2)\). Hence that coefficient alone gives no uniform lower bound in \(\lambda\).

For \(G_{\tau,\lambda}=L\,d\alpha+W\,d\theta\), the ASD diagonal coefficient along \((e^{12}-e^{34})/\sqrt2\) is \(R_D=(\rho^{-1}L_\rho-v^{-1}W_\phi)/\sqrt2\), with
\[
 L=\chi\rho f_\rho+\lambda f\rho\chi'+\frac{\tau\kappa\rho^2}{2\sqrt2},\qquad
 W=-\chi v f_\phi-\frac{\tau\kappa v^2}{2\sqrt2}.
\]
Set \(a=1/8\), \(b=1/4\), \(J=\int_a^b\rho\,d\rho=3/128\) and take \(1/2\le\phi\le5/8\). The normalized weighted average of \(R_D\) is
\[
 \overline R_D=\frac{1}{\sqrt2 J}\left(L(b,\phi)-L(a,\phi)
                  -\int_a^b\frac{\rho}{v}W_\phi\,d\rho\right).
\]
The correction \(\lambda f\rho\chi'\) has zero endpoints, and \(W\) contains no \(\lambda\) term. The \(B=\chi d^cf\) contribution from the planar endpoints is \(-a^2/(4J D(a,\phi)^2)\). Its sphere part has pointwise coefficient \(\chi(c\rho^2-2(1-c))/(2D^3)\), which is nonpositive on the strip because \(1-\cos\phi\ge\phi^2/3\) there and \(\rho^2\le1/16\). Since \(D(a,\phi)\le a^2+\phi^2\le13/32\), it follows that
\[
 \overline R_D\le-\frac{512}{507}+\frac{\tau(1+c)}2 .
\]
For \(|\tau|\le1/4\) the right side is at most \(-1541/2028<-3/4\). Weighted Cauchy–Schwarz gives \(\int_a^b\rho R_D^2d\rho\ge J(\overline R_D)^2\). After both angles are integrated the volume is \(4\pi^2\rho v\,d\rho\,d\phi\). Using \(v>2/5\) and the \(\phi\)-interval of length \(1/8\), the squared ASD residual on this strip exceeds \(27\pi^2/10240>1/50\).

On \(1/3\le\rho\le1/2\), \(1/2\le\phi\le3/4\) only \(\tau M\) remains, with ASD diagonal \(\tau(1+c)/2\). The squared residual there is at least \(\pi^2\tau^2/64\) by the volume calculation in E29. Denote by \(E_{\rm ext}^2\) the sum of the integrals over the two full disjoint E29 patches, each with \(1/2\le\phi\le3/4\). For \(|\tau|\le1/4\), the narrower strip above gives \(E_{\rm ext}^2>1/50\). For \(|\tau|\ge1/4\), the other patch gives \(E_{\rm ext}^2\ge\pi^2\tau^2/64\). The chiral projection and the integrated two-form energy are unchanged by the original conformal blow-up.

For the widened family at \(|\lambda|>2\), the mixed coefficient on the full first patch is \((1-\lambda)(-v\chi'/(4D^2))\). Here \(|1-\lambda|>|\lambda|/2\). The E29 squared mixed estimate on that patch exceeds \((1-\lambda)^2/8\), and the second patch still contributes at least \(\tau^2/8\). This gives \(E_{\rm ext}^2>\lambda^2/32+\tau^2/8\).

## An elementary enclosure of the scalar correction

For \(0<u<1\) set \(A_0=1/[u(1-u)]\), \(F(u)=e^{4-A_0}\), and \(I=\int_0^1F(u)\,du\). Then \(S'=F/I\). On \(|x|=|u-1/2|\le1/4\) one has \(A_0-4=16x^2/(1-4x^2)\le(64/3)x^2\). Use the order-three Taylor polynomial as a lower bound on \(e^{-t}\) for \(t\ge0\) and integrate on that middle interval. This gives
\[
 I\ge\frac12-\frac29+\frac4{45}-\frac{16}{567}>\frac13.
\]
In particular \(S'<3\) on the open interval. Differentiating \(S'\) gives
\[
 |S''|=I^{-1}e^{4-A_0}A_0^2\sqrt{1-4/A_0}
 \le24\sqrt{A_0-4}\,e^{-(A_0-4)/2}\le24e^{-1/2}<15.
\]
Here \(A_0^2e^{-A_0/2}\le16e^{-2}\) for \(A_0\ge4\), and \(\sqrt{1-4/A_0}\le\sqrt{A_0-4}/2\). The last strict inequality follows from \(e^{1/2}>13/8\). The endpoint extensions are flat. Therefore \(|\chi'|,|\kappa'|<24\) and \(|\chi''|<960\).

On either restored second cradle \(W_*\) of E29, \(D>11/4\), and wherever \(dB\) or \(d(f d^c\chi)\) is supported, \(\rho\le1/4\), \(|K|<9/8\) and \(|dD|<9/4\). The coframe identities \(|dK|<3\) and \(|K|^2=\rho^2+v^2\) also give \(|K|<6/5\) on the support of \(dM\), where \(\rho\le5/8\). The product rule gives
\[
 |dB|<\frac38\left(\frac{24(9/8)+3}{(11/4)^2}
                 +\frac{2(9/4)(9/8)}{(11/4)^3}\right)<4,
 \qquad
 |dM|<\frac38\left(24\cdot\frac65+3\right)<12.
\]
Writing \(T=d(f d^c\chi)=d(f\rho\chi')\wedge d\alpha\) shows \(T\wedge T=0\) across its support. Since \(\rho\ge1/8\) there, the same product coframe gives
\[
 |T|\le |f|\big(|\chi'|/\rho+|\chi''|\big)+|df|\,|\chi'|
 <\frac{3}{44}(192+960)+\frac{27}{484}\,24<80.
\]
Here \(|f|<3/44\) and \(|df|<27/484\) follow from \(D>11/4\) and \(|dD|<9/4\). The estimate uses the decomposability of \(T\) to remove its squared term from the outward flux calculation.

## Flux comparison at the two cuts

For \(s_*=1/8\) or \(3/16\), use the second cap and signed collar \(U_*\) and the restored solid \(W_*\) of E29. The positive product volume pulls back to \(-2\pi\epsilon^3v\,dt\wedge d^3w\), which gives positive \(ds\wedge dt\wedge dA_n\) at \(w=(1+s)n\). This is the physical cap-sided sign, so both outward boundary orientations are \(dt\wedge dA_n\). The north blend equals the identity on the prescribed exterior form there. By Stokes and the prescribed tangential trace, including exact boundary gauge changes, the physical integral on \(U_*\) equals the restored integral on \(W_*\). Use \(\operatorname{vol}_0(W_*)\le(8\pi^2/3)(19/256)^3<11/1000\). Write \(x=|\tau|\) and \(y=|\lambda|\). Since \(T\wedge T=0\),
\[
 \left|\int_{U_*}dA\wedge dA\right|
 <\frac{11}{1000}\left[(4+12x)^2+160y(4+12x)\right].
\]
For the original range \(y\le1\), this gives a bound below 13 when \(x\le1/4\) and below \(206x^2\) when \(x\ge1/4\). For the widened range \(y\le2\), these bounds become 26 and \(403x^2\), respectively. The small-\(x\) estimate uses \(4+12x\le7\). The large-\(x\) estimate uses \(4+12x\le28x\) and \(x\le4x^2\). For \(y>2\), use \(4+12x\le2y+12x\) and \(2xy\le x^2+y^2\), giving
\[
 (4+12x)^2+160y(4+12x)\le1288y^2+1248x^2.
\]
The flux is therefore below \(15y^2+14x^2\) in this last range. All three bounds for the widened family are strictly below \(44{,}799 E_{\rm ext}^2\) on their respective ranges.

The E29 full-space kernel translation and the 44,800 disjoint balls apply unchanged to every admissible radius and seam net. All the balls are in the original shell inside either \(U_*\). A positive charged bracket would require more than \(E^2\) of self-dual energy in each ball, where \(E=\|P_h^-dA\|_2\). Subtracting the ASD energy on \(U_*\) would require an outward flux larger than \(44{,}799 E^2\ge44{,}799 E_{\rm ext}^2\), contradicting both comparisons. The larger cut permits arbitrary changes through \(s=3/16\) that preserve the tangential primitive there. The two product patches and the shell geometry are fixed throughout.

For a concrete smooth global trial, replace \(G_\tau\) by \(G_{\tau,\lambda}\) in both E29 band cutoffs. The added term is smooth, supported in the original planar annulus, and multiplied by \(\theta_N\) in the north blend, so the exact E24 tail and its residual bound remain in force. The shell choice \(C=F^*(\iota_Z\gamma/2)\) and its moments are unchanged in this concrete trial. No family member survives the necessary outward flux comparison, so no further compact integration for a surviving trial is required. The sign of the true A1 scalar on the seam remains undetermined by this calculation.

## Annular balance without an axial symmetry assumption

On a full product annulus \(r_0\le\rho\le r_1\), \(\phi\in I\subset(0,\pi)\), with \(r_0>0\) and both angles unrestricted, let \(A\) be any smooth real one-form. Set \(a(\rho,\phi)\) and \(b(\rho,\phi)\) equal to the normalized averages of its \(d\alpha\) and \(d\theta\) coefficients over both angles. Its ASD diagonal coefficient in the positive coframe is
\[
 R_D=\frac1{\sqrt2}\left(
  \frac{\partial_\rho A_\alpha-\partial_\alpha A_\rho}{\rho}
  -\frac{\partial_\phi A_\theta-\partial_\theta A_\phi}{\sin\phi}
  \right).
\]
The two angular derivatives average to zero by periodicity. For \(m=(r_1^2-r_0^2)/2>0\), apply Cauchy–Schwarz first over both angles and then in \(\rho\) with weight \(\rho\) at each fixed latitude. The annular squared ASD residual satisfies
\[
 E_{\rm ann}^2\ \ge\ \frac{2\pi^2}{m}\int_I\sin\phi\left|
 a(r_1,\phi)-a(r_0,\phi)-
 \int_{r_0}^{r_1}\frac{\rho\,\partial_\phi b(\rho,\phi)}{\sin\phi}\,d\rho
 \right|^2d\phi .
\]
The factor \(2\pi^2\) is the angular measure \(4\pi^2\) times the squared diagonal normalization \(1/2\). The calculation is conformally invariant and exact gauge terms vanish under angular averaging. An exact self-dual form satisfies the resulting balance for any smooth primitive, at every latitude by continuity. In particular the [A1 primitive](../notes/B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md) of the actual first-column solution satisfies it on every such product annulus in the retained face. This is a necessary balance on two averaged components. It supplies no signed seam margin.
