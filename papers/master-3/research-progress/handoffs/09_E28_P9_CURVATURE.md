# 09 · SP4-M3-E28 r1 · Curvature of the matched metric at nine

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. The issue records gpt-6.2-sol/ultra as the bounded-reader configuration. Actual serving model and effort are unavailable in this reader. Baseline b23a684e7b0d, issue blob 5dfd73a4f89c, E06 blob e531bdb3e89b, E08 blob c8f82abc7ca5, third-master TeX blob 425b7617c8b8. This is the analytical curvature check on the smooth oriented Riemannian metric of the frozen issue. The separate geometry read supplies the embedded marked tube and its identification with the chosen closing. [Frozen issue](07_ISSUE_E28_MATCHED_P9.md) · [Selected frame](../../../investigations-3/05_group_trisections_and_andrews_curtis/reviews/01_B04_BEARING_AND_P9.md) · [Surgery group](RETURN_E08.md) · [Matched calibration](RETURN_E06.md)

The frozen metric has scalar curvature at least one and positive Yamabe constant. Write \(b=10^6\) and \(a=e^{v(-41)}\). Its total energy obeys
\[
 \boxed{\quad
 \frac{b^2\cosh^2(6)}{3}\ \le\ E_+(g)\ <\
 10^4+\frac{875\pi b e^{41}}{24}
       +\frac{2b^2 e^{82}}{3}+\frac{8\pi^2}{3}
       +\frac{64\pi^4}{3b^2} .\quad}
\]
The lower endpoint exceeds both the \(4\pi^2\) recognition threshold and the \(8\pi^2\) first-master entry threshold. The cap alone gives the lower bound.

## Operator convention and the calibration

Use the real rank-three self-dual Weyl block with squared Hilbert–Schmidt norm and unit round curvature operator \(+\mathrm{Id}\). If the curvature operator is diagonal in the six coordinate two-planes, its self-dual compression has diagonal entries
\[
 \frac{K_{01}+K_{23}}2,\qquad
 \frac{K_{02}+K_{13}}2,\qquad
 \frac{K_{03}+K_{12}}2.
\]
The Weyl eigenvalues are their deviations from the mean \(\mathrm{Scal}/12\). This follows by compressing in the basis formed by the normalized self-dual combinations of complementary planes. When the first complementary sum exceeds the two equal others by \(d\), the Weyl eigenvalues are \(d(1/3,-1/6,-1/6)\), giving density \(d^2/6\). The anti-self-dual compression has the same diagonal in this situation. On the homotopy sphere, the signature formula also gives \(E_+=E_-\) on the closed manifold. Hence the full tensor integral in Theorem A is \(8E_+\), and \(\chi=2\) gives the stated \(4\pi^2\) bound. [First-master convention](../../../master/manuscript/chiral_weyl_energy_and_smooth_poincare.tex#L53) · [Chang–Gursky–Yang, Theorem A and Remark 2, p. 107](https://numdam.org/item/10.1007/s10240-003-0017-z.pdf#page=3)

For the constant-frame unknot, use the join metric \(dr^2+A_\delta(r)^2d\theta^2+\sin^2r\,g_{S^2}\), with \(A_\delta(\delta)=\cos\delta\) and \(A_\delta'=-\sin r\,\eta(r/\delta)\) for the E06 cutoff \(\eta\). The radial-circle curvature is \(k_0=-A_\delta''/A_\delta\). The circle-sphere curvatures are \(k_1=-A_\delta'\cot r/A_\delta\). The other three sectional curvatures are one, since the radial and tangential curvatures for the sphere radius \(\sin r\) are one. Thus the difference of complementary sums is \(d=k_0-k_1=\sin r\,\eta'(r/\delta)/(\delta A_\delta)\), and \(\mathrm{Scal}=6+2k_0+4k_1\ge6\). The orbit volume factor is \(8\pi^2 A_\delta\sin^2r\,dr\), giving
\[
 E_+(g_\delta)=\frac{4\pi^2}{3\delta^2}
   \int_0^\delta\frac{\sin^4 r}{A_\delta(r)}\eta'(r/\delta)^2\,dr
 \ \le\ \frac{4\pi^2\delta^3}{3\cos\delta}
                  \int_0^1 u^4\eta'(u)^2\,du .
\]
This recovers the E06 factor and the subcritical small-\(\delta\) calibration. The round join \(A=\cos r\) gives zero. The constant-frame calibration has varying sphere radius in the disk-ending region. [E06 curvature and bound](RETURN_E06.md#curvature-and-bound) · [Master §7](../../manuscript/homotopy_four_spheres_by_cases.tex#L1446)

## Retained product and the shift

The original host, including the Fermi overlap and the constant outer cutoff band, is locally the unit round \(S^3\times\mathbb R\). Its scalar curvature is six and it is conformally flat by \((y,\tau)\mapsto e^\tau y\). The shift field in the moving chart follows by differentiating \(p(t)A(t)yA(t)^{-1}\) at fixed \(y\), since \(A(t)\) commutes with \(j\). Its cutoff is constant on open collars at \(\rho=1/100,1/50\). On the inner constant collar the shift is zero. Thus these joins preserve the appropriate product germs.

On the full shell \(1/100\le\rho\le1/50\), take physical time \(\tau=bt\), \(h=g_{S^3}\), \(f=\Theta(100\rho-1)\), \(X=fV/b\) and \(N=\partial_\tau-X\). The metric is \(d\tau^2+h(dy+X\,d\tau)^2\). The frame \(N\) followed by an \(h\)-orthonormal frame on the fibres is orthonormal for this metric. Write \(K=\frac12\mathcal L_N h=-\frac12\mathcal L_Xh\) on the fibres. The vector field \(V(y)=(\alpha-\pi/2)jy+(\pi/2)yj\) is Killing and comes from an ambient skew linear operator of norm at most \(5\pi/6<3\). The tangential projection of its ambient derivative gives \(|V|<3\) and \(\|\nabla V\|_{\rm op}<3\).

For the normalized bump, its rescaled normalizing integral on \([-1,1]\) is at least \(e^{-4/3}\) by restriction to \([-1/2,1/2]\). Its peak is \(e^{-1}\) before normalization, so \(\|\eta_\sigma\|_\infty\le e^{1/3}/\sigma<2/\sigma\) for bump radius \(\sigma\). For the smoothed ramp this gives \(0\le\Theta'\le2\) and \(|\Theta''|\le32\). In fact \(\Theta''\) is twice the difference of translates of \(\eta_{1/8}\) with disjoint supports. The radial Hessian formula on the unit sphere gives \(|df|\le200\) and \(\|\nabla^2 f\|_{\rm op}\le340000\), using \(\cot\rho\le100\) on the shell. Since \(V\) is Killing,
\[
 K=-\frac{df\otimes V^\flat+V^\flat\otimes df}{2b}.
\]
With operator norms on the fibres and the supremum over unit derivative directions for \(\nabla K\), it follows that
\[
 \begin{split}
 |X|&<3\cdot10^{-6}, & \|\nabla X\|_{\rm op}&<10^{-3},
 &\|K\|_{\rm op}&<10^{-3},\\
 \|\nabla K\|&<2, & \|\mathcal L_XK\|_{\rm op}&<8\cdot10^{-6}.
 \end{split}
\]
The derivative of \(K\) uses \((340000\cdot3+200\cdot3)/b<2\). The Lie derivative bound uses \(|X|\,\|\nabla K\|+2\|K\|\,\|\nabla X\|\).

Locally flow by \(-X\) to eliminate the shift, writing the metric as \(d\tau^2+h_\tau\) with \(h_\tau=\phi_\tau^*h\) for that flow. Then \(K_\tau=\frac12\partial_\tau h_\tau\) and \(\partial_\tau K_\tau=-\phi_\tau^*(\mathcal L_XK)\). In these coordinates the normal-normal curvature entries are those of \(-\partial_\tau K_\tau+K_\tau^2\). The tangential entries differ from the fibre operator by the Gauss term with two products of entries of \(K_\tau\). The normal-tangential entries are the Codazzi differences of entries of \(\nabla K_\tau\). These follow from the mixed Christoffel symbols \(\Gamma^0_{ij}=-K_{ij}\), \(\Gamma^i_{0j}=K^i{}_j\) and the fibre Christoffel symbols. The three blocks therefore differ entrywise from the product curvature operator \(\mathcal R_0\) by less than \(9\cdot10^{-6}\), \(2\cdot10^{-6}\), and \(4\), respectively. Only the first two bounds enter the scalar contraction, so
\[
 |\mathrm{Scal}-6|<66\cdot10^{-6}.
\]
The self-dual trace-free compression is an orthogonal projection in operator Hilbert–Schmidt norm, and it vanishes on \(\mathcal R_0\). The shell curvature thus satisfies
\[
 |W^+|_{\mathrm{HS}}^2\le |\mathcal R-\mathcal R_0|_{\mathrm{HS}}^2
  <9(9\cdot10^{-6})^2+9(2\cdot10^{-6})^2+18\cdot16
  <289 .
\]
The shell volume is at most \(4\pi b(1/50)^3/3=32\pi/3<34\), since the shift preserves the product volume form and \(\sin\rho\le\rho\). Its energy is less than \(10^4\). The constant regions outside this shell and above the neck contribute zero.

## Neck and its two product germs

Write \(w(x)=e^{v(x)}\) and \(d\ell=w(x)dx\). The neck is the product of the time circle and a three-dimensional round-sphere warped metric \(d\ell^2+w^2g_{S^2}\). The unsmoothed function defining \(q\) has slope zero for \(x<-40\), \(1/4\) for \(-40<x<-8\), and \(-1\) above \(-8\). Thus \(0\le q\le8\) on \([-41,-6]\) and \(-1\le q'\le1/4\). On the inner end \(q=0\) for \(x\le-40-1/4\). On the outer end \(q=-x\) for \(x\ge-8+1/4\) by evenness of the mollifier. This and the value \(v(-6)\) give \(w=\operatorname{sech}x\) on that end. The round spatial metric in \(x=\log\tan(\rho/2)\) has this factor. The spherical radius there is \(\rho(-6)=2\arctan(e^{-6})<1/100\), so a nonempty round interval joins the shift. The inner end has \(w=a\) and can join the cap in outward proper length. The bounds \(0\le v'\le1\) give
\[
 e^{-41}\ \le\ e^{-35}\operatorname{sech}6\ \le\ a\ \le\ w(x)\ \le\ \operatorname{sech}6 .
\]

The mixed time sectional curvatures vanish. The radial-sphere and sphere-plane curvatures are, respectively,
\[
 k_r=-\frac{w_{\ell\ell}}w=-q'\frac{\operatorname{sech}^2q}{w^2},\qquad
 k_s=\frac{1-w_\ell^2}{w^2}=\frac{\operatorname{sech}^2q}{w^2}.
\]
Indeed \(w_\ell=v'=\tanh q\). The scalar curvature is \(2(1-2q')\operatorname{sech}^2q/w^2\). Since \((\log(w\cosh q))'=(1+q')\tanh q\ge0\) and \(w(-6)\cosh q(-6)=1\), we have \(1\le\mathrm{Scal}\le6/a^2\) throughout. The complementary-plane difference is \((1+q')\operatorname{sech}^2q/w^2\). The volume integral in angular and time variables gives \(4\pi b\,w^3dx\). Therefore
\[
 E_+(\text{neck})=\frac{2\pi b}{3}\int_{-41}^{-6}
       \frac{(1+q')^2\operatorname{sech}^4q}{w}\,dx
 \le \frac{875\pi b}{24a}.
\]
This integral charges both mollified transitions and the cylinder germ within the neck.

## Disk cap and its lower bound

Evenness of the mollifier and reflection symmetry of the ramp give \(\Theta(1-u)=1-\Theta(u)\). For \(D=b/\pi\) this makes \(F(D)=D/2=b/(2\pi)\). The function \(F\) equals \(s\) for \(s\le D/8\) and is constant for \(s\ge7D/8\). The cap is smooth at the disk origin and joins the neck on the product germ, with \(\theta=2\pi t\) giving the same circle metric. On the support of \(F''\) one has \(F\ge D/8\), so its disk curvature satisfies
\[
 0\le K_D=-F''/F=\Theta'(s/D)/(D F(s))\le 16/D^2 .
\]
Both curvatures in the nonzero complementary sum are those of the factors \(K_D\) and \(a^{-2}\). The scalar curvature is \(2(K_D+a^{-2})\), between \(2/a^2\) and \(2/a^2+32/D^2\). The cap energy consequently is
\[
 E_+(\text{cap})=\frac{2\pi}{3}\left(a^2\int_{D^2} K_D^2\,dA+4\pi+\frac{A_D}{a^2}\right),
 \qquad A_D=2\pi\int_0^D F(s)\,ds .
\]
Here \(\int_{D^2} K_D\,dA=2\pi(F'(0)-F'(D))=2\pi\). Concavity and monotonicity give \(s/2\le F(s)\le D/2\), hence \(\pi D^2/2\le A_D\le\pi D^2\). The square integral is at most \((16/D^2)2\pi\). Thus
\[
 \frac{b^2}{3a^2}\ \le\ E_+(\text{cap})\ \le\
 \frac{2b^2}{3a^2}+\frac{8\pi^2}{3}+\frac{64\pi^4a^2}{3b^2} .
\]
Adding the three region bounds and using \(e^{-41}\le a\le\operatorname{sech}6\) gives the stated total enclosure. On the entire smooth metric \(1\le\mathrm{Scal}\le6/a^2\), using \(a\le\operatorname{sech}6<1/2\), \(D>4\), and the individual bounds. The numerator of the Yamabe quotient dominates the squared \(H^1\) norm, and the compact four-dimensional Sobolev inequality bounds its \(L^4\) denominator by a constant times that squared norm. The resulting positive infimum is for the same metric's conformal class. [Yamabe quotient in the first master](../../../master/manuscript/chiral_weyl_energy_and_smooth_poincare.tex#L68)

## Scope of the product obstruction

For any Riemannian product of a smooth disk \((D^2,g_D)\) with geodesic boundary and a smooth closed sphere \((S^2,g_S)\), the block calculation gives the pointwise density \((K_D+K_S)^2/6\) in either orientation. By Gauss–Bonnet, \(\int_{D^2}K_D\,dA_D=2\pi\) and \(\int_{S^2}K_S\,dA_S=4\pi\). Thus the exact regional identity is
\[
 E_+(D^2\times S^2)=\frac{16\pi^2}{3}
     +\frac16\int_{D^2\times S^2}(K_D-K_S)^2\,dA_D\,dA_S .
\]
A product boundary collar gives the geodesic-boundary hypothesis. It also gives positive area on which \(K_D=0\), so the second term is strictly positive for a spherical factor. Every smooth metric containing such an isometric cap region is excluded from \(E_+<4\pi^2\). This family bound alone lies below \(8\pi^2\). The fixed area-to-radius estimate decides the \(8\pi^2\) comparison for the frozen cap. It also applies to this same rotational disk profile with \(D=b/\pi\) at other positive \(b,a\), with a sufficient condition \(b/a\ge4\pi\) obtained by retaining the \(8\pi^2/3\) cross term. A cap with a varying sphere radius, as in the unknot join, falls outside the product calculation. The result leaves open the infimum over other matched positive-scalar-curvature metrics and the diffeomorphism type of the selected closing.
