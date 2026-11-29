# NSV-E48 · Independent replay of the mixed source and its compact correction

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Actual serving variant and effort are unavailable. Fixed E replay at base 7d7a0b949290, using the [R17/R18 request](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) (as read, SHA-256 prefix `8ad8e9650759`), [B11 seed](../notes/B11_WIDER_PHYSICAL_FACE.md) (`23692da5f610`) and [B12 operator](../notes/B12_RESTORED_SPECTRAL_CORRECTION.md) (`04fd97ce75bb`). This uses the original smooth outward-oriented Riemannian marked input, compact restored metric on \(Y\), original pole and unit residue \(u_1\). The support calculation retains both belts, coordinate framing, reflected puncture and the native and restored marks.

The squared mixed ASD energy on the B11 annulus exceeds \(3/2000\) for every compact correction whose Laplacian there is an area-difference mode. The fixed mixed correction reduces the squared mixed energy on that same annulus below \(3/200000\). Its global cutoff energy is large. The one-mode global line search takes a much smaller amplitude than the shell cancellation. The fixed source test and its correction leave the actual boundary curvature on the second cradle to be determined by the full restored solve.

## Mixed coefficient of the prescribed B11 primitive

In the compact product chart write \(du,u\,d\alpha,d\phi,\sin\phi\,d\vartheta\) as \(e^1,\ldots,e^4\), in positive order. Set \(v=\phi^2\), \(t=u^2+v=\rho^2\), \(s(v)=\sin\sqrt v/\sqrt v\), \(J=1/s(v)\). The two-dimensional mixed ASD subspace is orthogonal to the area-difference line \(\mathbb R(e^{12}-e^{34})\). In this coframe \(*e^{14}=e^{23}\), and we use \(E=(e^{14}-e^{23})/\sqrt2\).

Inverting the two rotation covectors of the corrected end gives respectively \(u^2\,d\alpha/t^2\) and \(\phi^2\,d\vartheta/t^2\), with unchanged signs. Thus \(A^0=S(F_* u^2d\alpha+G_*\phi^2d\vartheta)/(2\sqrt2)\), where \(F_*=1+(t+v)/12\), \(G_*=-1+v/12\) and \(S(t)=\eta(1/\sqrt t)t^{-2}\). The \(e^{14}\) entry comes from the planar derivative of \(SG_*\), and the \(e^{23}\) entry is minus the spherical derivative of \(SF_*\). Their difference divided by \(\sqrt2\) gives
\[
 \langle R,E\rangle=\frac{u\phi}{2}\left[S'(F_*+JG_*)+\frac{S}{6}\right],
 \qquad R=P^-dA^0.
\]
The other mixed ASD coordinate vanishes. The compact coframe projection agrees with the exterior projection because the two-form star in dimension four is conformally invariant. The expression extends in squared norm over the two polar axes. [Wider seed and the corrected-end input](E27_WIDER_FACE_REPLAY.md#physical-support-orientation-and-arithmetic)

Define \(a=10/7\), \(b=16\), \(\varepsilon=10^{-6}\), \(L(z)=H((z-a)/\varepsilon)H((b-z)/\varepsilon)\) and \(D=\int_a^b z^{-5}L(z)\,dz\). On \(1/2\le \rho\le69/100\) the entire interval \(1/\rho\) lies in the plateau of \(L\). There \(S=A/t^2-c\), where
\[
 c=(4D)^{-1},\qquad
 A=\frac{\int_a^{a+\varepsilon} z^{-5}L(z)\,dz+(a+\varepsilon)^{-4}/4}{D}.
\]
Using \(D_+=(a^{-4}-b^{-4})/4\) and \(D_-=D_+-\varepsilon[a^{-5}+(b-\varepsilon)^{-5}]\) as upper and lower bounds for \(D\) gives \(4<c<417/100\), \(0<A<101/100\) by rational comparison. Set \(U(v)=1+v/12-(1-v/12)J\). In the bracket \(F_*+JG_*=t/12+U(v)\), the \(At^{-2}/6\) terms cancel. The remaining bracket is
\[
 B=-c/6-2A U(v)/t^3.
\]
The sinc series gives \(s\ge1-v/6>91/100\), and
\[
 s\,U=-v^2/72+(1+v/12)(s-1+v/6).
\]
The series bounds \(v^2(1/120-v/5040)\le s-1+v/6\le v^2/120\) give \(-v^2/(180s)\le U\le0\) throughout this shell. In particular \(|U|<v^2/100\) off the axis. Since \(v\le t\), the magnitude of the bracket is uniformly at least \(4/6-2(101/100)/(25)>0\), where \(25=100(1/2)^2\).

Write \(y=v/t\). The positive volume integrated over both angular circles is \(2\pi^2 \rho^3 s(v)\,d\rho\,dy\). The corresponding flat integral of \(u^2\phi^2=\rho^4 y(1-y)\) is \(\pi^2[(69/100)^8-(1/2)^8]/24\). Thus
\[
 \int_{1/2\le\rho\le69/100}|\langle R,E\rangle|^2\,dV
 >
 \frac{91}{400}\frac{(157/50)^2[(69/100)^8-(1/2)^8]}{24}
              \left(\frac46-\frac{2(101/100)}{25}\right)^2
 >\frac3{2000}>\frac{22}{44799}.
\]
The total residual of \(A^0-2d^*\sigma\) obeys this lower bound whenever the mixed projection of \(\Delta\sigma\) vanishes on the shell. In particular, on an open product neighborhood of the shell, any locally smooth \(f(e^{12}-e^{34})/\sqrt2\) has that property, since the area-difference form is parallel and the curvature term annihilates it. With the true \(F<22\) from B11, the resulting residual is above \(F/44799\) throughout this class. This bounds the B12 approximation error of the specified trials. The actual native infimum over all fillings and the uncomputed spectral correction in B12 have a wider domain. [E46 floor replay](E46_SOURCE_POLARIZATION_REPLAY.md)

## Mixed correction on the same end

The proposed \(\Xi=u\sin\phi\,E\) is smooth in Cartesian product coordinates. Indeed \(u\,du=d(u^2/2)\), \(u^2d\alpha=X\,dY-Y\,dX\), \(\sin\phi\,d\phi=-d(\cos\phi)\), and \(\sin^2\phi\,d\vartheta=-*_{S^2}d(\cos\phi)\). The two planar one-forms are Hodge-harmonic in the flat product factor. The sphere one-forms have eigenvalue \(2\) since \(\Delta_{S^2}\cos\phi=2\cos\phi\), and \(d\) and the spherical star commute with the Hodge Laplacian. On a product the Hodge Laplacian on exterior products of factor forms is the sum of the factor Laplacians. This gives \(\Delta\Xi=2\Xi\), with the same nonnegative Laplacian as in B12.

Take \(\chi=H((\rho-.4)/.1)H((.72-\rho)/.03)\) and \(\sigma_m=-c\chi\Xi/24\). The support extends to \(\rho=.72\). Its planar distance to either hole boundary is at least \(.75-.72=.03>1/128\), and \(\phi\le.72<\pi/3-5/64\) clears the first modified band. The support therefore lies in an open product chart on \(Y\) and \(M\). The smooth flat endpoints of \(H\) give smooth zero extension, with an open zero neighborhood of the pole and of the whole second cradle and physical collar. The Hodge Laplacian, codifferential and curvature calculations use the unblown compact product metric on this support. [Physical chart and rounding](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md) · [Original marked pole](../../../01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md)

The B12 identity \(2P^-dd^*\sigma=\Delta\sigma\) for ASD \(\sigma\) gives new residual \(R-\Delta\sigma_m\). On the shell its mixed component is \((u\phi/2)B_m E\), where
\[
 B_m= -\frac{c}{6}(1-s)-\frac{2A U(v)}{t^3}.
\]
The two terms have opposite weak signs. Hence \(|B_m|\le\max\{(417/100)(69/100)^2/36,\;2(101/100)/(180(91/100)(1/2)^2)\}\le .05514825\). Using \(s\le1\) and \(\pi<22/7\), the inclusive angular volume yields
\[
 \int_{1/2\le\rho\le69/100}|\langle R-\Delta\sigma_m,E\rangle|^2\,dV
 <
 \frac{(22/7)^2[(69/100)^8-(1/2)^8]}{96}\, (.05514825)^2
 <\frac3{200000}.
\]
The corrected curvature and primitive on the marked cradle agree with the same trial before adding this mode, since the correction is supported in the source chart. A parallel-area scalar correction remains orthogonal to this mixed mode on its support, even when its scalar coefficient varies in all four variables.

## Global cutoff cost and the line search

Set \(r=\rho\) in this section, \(m=u\sin\phi\), and \(X_m=\chi\Xi\). Let \(K\) be the pointwise scalar satisfying \(\Delta X_m=K\Xi\). The coframe is parallel in the respective planar and spherical radial directions. Along their combined radial direction, \(\nabla_{\partial_r}\Xi=(1+\phi\cot\phi)\Xi/r\). The product volume gives \({\rm div}\,\partial_r=(2+\phi\cot\phi)/r\). The product rule with the nonnegative Laplacian therefore gives
\[
 K=2\chi-\chi''-\frac{4+3\phi\cot\phi}{r}\chi'.
\]
In the same coordinates the measure \(m^2dV\), integrated over both circles, is \(2\pi^2r^7s(v)^3 y(1-y)\,dr\,dy\). Differentiating the prescribed B11 cutoff on its entire support gives \(S'=-L(1/r)/(2Dr^2)-2S/r^2\). Thus the scalar multiplier \(P\) for the mixed residual, \(\langle R,E\rangle=mP\), is
\[
 P=\frac{-L(1/r)/(24D)+S' U(v)}{2s(v)}.
\]
This form retains the actual \(10^{-6}\) cutoff in the inverted coordinate. The two needed integrals with unscaled mode \(X_m\) are
\[
 b_X=\int P K\,m^2dV,\qquad G_X=\int K^2\,m^2dV.
\]
The squared global residual changes by \(-2\alpha b_X+\alpha^2G_X\) for an addition \(\alpha X_m\) to \(\sigma\). Orthogonality gives the same quadratic after adding any fixed correction whose Laplacian on the support of \(X_m\) has only the area-difference polarization. This includes the previously tested smooth scalar modes there.

An independent interval enclosure gives \(-5.007<b_X<-4.622\) and \(241038<G_X<291953\). The method used interval evaluation in both \(r\) and \(y\), independently of the angular moment expansions of the [producer's checker](../numerics/e47_mixed_source.py). The following intervals are rounded outward further.

| Radial interval | Contribution to \(b_X\) | Contribution to \(G_X\) |
| --- | ---: | ---: |
| \([.4,.5]\) | \([-.020635,.017551]\) | \([301.81,434.40]\) |
| \([.5,.69]\) | \([-.012638,-.012418]\) | \([.07026,.07125]\) |
| \([.69,(a+\varepsilon)^{-1}]\) | \([-4.97320,-4.62767]\) | \([114055.59,128646.22]\) |
| \([(a+\varepsilon)^{-1},.7]\) | \([-.000129,-.000125]\) | \([4.25296,4.29935]\) |
| \([.7,.72]\) | \(0\) | \([126676.39,162867.81]\) |

For reproducing the enclosure, cut each of the five rows into 400 equal radial subintervals, and \(0\le y\le1\) into 32 equal subintervals. For a cell \(I\times J\) take \(r=I,\ v=I^2J\) and accumulate interval values of \(P K\) and \(K^2\) multiplied by \(2[157/50,22/7]^2 I^7 s(v)^3 |I|\int_J y(1-y)\,dy\). Evaluate interval operations outward on the \(10^{-32}\) lattice. Use six Taylor terms after the constant for the cosine and sinc, bounding the remaining alternating tail by the first omitted term. For \(U\) use \(v^2[-1/72+(1+v/12)(s-1+v/6)/v^2]/s\), expanding the quotient in powers of \(v\) before evaluating. On the first three radial rows, evaluate \(S'=-2A/r^6\) with \(A\) bracketed by \([(a+\varepsilon)^{-4}/4,(a+\varepsilon)^{-4}/4+\varepsilon a^{-5}]/[D_-,D_+]\). On the narrow fourth row take \(0\le S\le\varepsilon a^{-5}/(D_-\inf(I)^4)\), and on the fifth take \(P=0\).

Evaluate each active step from \(H(x)=1/(1+\exp(x^{-1}-(1-x)^{-1}))\), using monotonicity for its interval of values. Evaluate its derivatives using \(p=x^{-2}+(1-x)^{-2}\), \(H'=H(1-H)p\), and \(H''=H(1-H)[(1-2H)p^2+p']\). Split off \(x\le1/128\) and \(x\ge127/128\) by reflection. Near zero, \(H,H'\in[0,10^{-28}]\), \(|H''|\le10^{-28}\). For example if \(z=1/x\ge128\) then \(H(1-H)\le e^{4/3-z}\). The derivative bounds follow using \(p\le z^2+16/9\), \(|p'|\le2z^3\), and that \(z^j e^{-z}\) decreases there for \(j\le4\). For an interior endpoint with \(x\le1/2\), set \(q=(x^{-1}-(1-x)^{-1})/128\in[0,1]\). Bracket \(e^q\) by its degree-12 Taylor polynomial and that polynomial plus \(2q^{13}/13!\), then raise the bracket to power 128. Reflection provides \(H\) for \(x>1/2\). This computation requires only integer arithmetic for directed bounds.

The fixed shell correction uses \(\alpha=-c/24\). This independent enclosure puts its global squared residual increment between 7258 and 8792. The minimizing amplitude is \(\alpha_*=b_X/G_X\), between \(-2.078\times10^{-5}\) and \(-1.583\times10^{-5}\), with an exact gain \(b_X^2/G_X\) between \(7.31\times10^{-5}\) and \(1.041\times10^{-4}\). The [E47 correction](../notes/E47_MIXED_SOURCE_CORRECTION.md) uses the normalized mode \(\sigma_m\), so its \(b_m=(-c/24)b_X\) and \(G_m=(c/24)^2G_X\), with the same gain. Direct Gauss–Legendre replay in \(r\) and the product polar angle gives the diagnostic values \(b_X\simeq-4.81234576\), \(G_X\simeq265372.357\), hence \(b_m\simeq .83518297\), \(G_m\simeq7992.91687\), and gain \(\simeq8.72686\times10^{-5}\). The diagnostics lie inside the producer's interval bounds as well as the independent enclosure. The signs and orders of magnitude follow from the intervals alone.

For the producer's tighter numbers, write \(d=2\chi-\chi''-4\chi'/r\), \(e=-3\chi'/r\), \(g=\cos\phi\) and \(N=sU\). Expansion under the angular integral gives \(d^2s^3+2de\,s^2g+e^2sg^2\) for \(G_X\), after removing \(2\pi^2r^7y(1-y)\). For \(b_X\), removing \(\pi^2r^7y(1-y)\) leaves
\[
 -\frac{c L(1/r)}6(d s^2+e s g)+S'(d s N+e g N).
\]
These are the script's seven angular moment polynomials. The cosine and sinc truncations at degree five in \(v\) each have absolute remainder below \(10^{-10}\) on \(v\le.72^2\). The remainder for \(N\) is at most \((1+v/12)10^{-10}\). The included \(10^{-9}\) remainder for each angular moment covers the product errors, since the factors are bounded by \(2\) and \(\int_0^1y(1-y)\,dy=1/6\). The step bounds on the two half-intervals use the same \(H'\) and \(H''\) identities, in the logit variable. The one-sided first-cell envelopes use that \(e^{-z}(z+4)^j\) decreases for \(z\ge0,\ 0\le j\le4\). The script treats the very thin seed taper with \(0\le L\le1\), as required. Its outward-rounded interval replay passed, giving reported enclosing intervals \(0.83254<b_m<0.83784\), \(7933.46<G_m<8052.75\), \(8.607\times10^{-5}<b_m^2/G_m<8.849\times10^{-5}\), and a global unit-amplitude cost increase \(7931.79<G_m-2b_m<8051.08\).

The optimum for this one radial mode still leaves the squared mixed shell residual above \(186/100000\). Indeed \(c>4.16,\ A<1.001,\ s>.92\) on the shell and
\[
 \frac{|\langle R-\alpha_*\Delta X_m,E\rangle|}{u\phi}
 \ge \frac{4.16}{12}-\frac{1.001}{180(.92)(1/2)^2}
                    -2(2.078\times10^{-5})>0 .
\]
Squaring and integrating with the same angular volume and \(\pi>3.14\) gives the stated floor. The line-search gain applied to B11 alone gives \(F<21.885927\) from the independent grid and \(F<21.885914\) with the tighter audited bounds, because \(A^0\) and the mixed correction vanish on \(W\), and the B12 projected-error identity applies with the same exact end. For a pre-existing scalar trial with nonzero response on \(W\), the gain improves its global squared residual while its trial trace remains the same. The strict native cap inequality for the original \(u_1\) remains open.
