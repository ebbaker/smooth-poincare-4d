# NSV-E33 · Connected scalar and its compact Gram coefficient

29 November 2026 (UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. The fixed E packet designates GPT-6.2 Sol/ultra. Exact serving variant and effort are unavailable. Working base 7d7a0b949290 plus the named second-horizon inputs. This calculation uses the original oriented smooth Riemannian background, with the second cap restored at the \(3/16\) cut to give \(Y\), the original pole and residue, and the compact metric. It awaits non-author replay. [Request](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) · [B11 source](B11_WIDER_PHYSICAL_FACE.md) · [Restored marks](E17_NESTED_CRADLE_MARKS.md) · [Face and attaching maps](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md)

## Smooth scalar

Let \(q=(X,Y)\), \(Q(q)=|q|^2/4\) and \(x=\cos\phi\). Define \(h(u)=10u^3-15u^4+6u^5\) on \([0,1]\), extended by \(0\) below and \(1\) above. Fix \(\eta=2^{-90}\), let \(\kappa(z)\) be the probability density proportional to \(\exp(-1/(1-z^2))\) on \((-1,1)\) and zero outside, and set
\[
 h_\eta(u)=\int_{-1}^1 h\left(\frac{u-\eta z-\eta}{1-2\eta}\right)\kappa(z)\,dz,\qquad
 S_{a,b}(v)=h_\eta\left(\frac{v-a}{b-a}\right).
\]
The smooth step is strictly increasing on its open transition interval and flat at both endpoints. Write \(c_\pm=(\pm1,0)\), \(c_v=(0,13/20)\), and use
\[
\begin{aligned}
 P(q)&=\big(1-S_{(17/8)^2,(31/8)^2}(|q|^2)\big)
       \prod_{\pm} S_{(17/64)^2,(19/64)^2}(|q-c_\pm|^2),\qquad
 V(q)=1-S_{(1/50)^2,(3/50)^2}(|q-c_v|^2),\\
 \alpha(x)&=S_{3/5,3/4}(x),\qquad
 \beta(x)=S_{-4/5,-3/5}(x)(1-S_{-2/5,2/5}(x)),\\
 \gamma(x)&=S_{-3/5,-2/5}(x)(1-\alpha(x)),\qquad
 f(q,x)=PQ(\alpha+\beta)+P\beta\log(1+x)+VQ\gamma .
\end{aligned} \tag{1}
\]
The term \(\beta\log(1+x)\) is defined as zero on \(x\le-4/5\). Extend \(f\) by zero off the product region. There the outward unit ASD form is \(\omega_-=(dX\wedge dY-\sin\phi\,d\phi\wedge d\vartheta)/\sqrt2\). The global compact correction is \(\sigma=f\omega_-\) with the same zero extension. The product Hodge operators split on the two factors, where the area forms are harmonic and parallel. Thus \(\Delta(f\omega_-)=(\Delta f)\omega_-\), and \(G=\|\Delta\sigma\|_Y^2=\|\Delta f\|_Y^2\).

- In the B11 chart, \(\rho^2=|q|^2+\phi^2\). On \(\rho\le7/10\) the hole-center distances are at least \(3/10>19/64\) and \(x\ge1-(7/10)^2/2>3/4\). Hence \(f=Q\) on an open neighborhood of the full source support.
- On either radius-one circle footprint thickened by \(5/64\), both hole-center distances are at least \(59/64\) and \(|q|\le133/64<17/8\), so \(P=1\). The \(3/50\) window misses both thickened footprints by \(\sqrt{1+(13/20)^2}-1-3/50>5/64\), obtained by squaring \(1+3/50+5/64\).
- The full first latitude band \(|\phi-\pi/3|\le5/64\) lies inside \(2/5<x<3/5\) by the Lipschitz constant of cosine. There \(f=VQ\), and the window misses the removed first tube and its entire modified collar. On \(|\phi-2\pi/3|\le5/64\) one has \(-3/5<x<-2/5\), \(\beta=1\) and \(\alpha=0\). The footprint conditions then give \(f=Q+\log(1+x)\) on a neighborhood of \(W_o=\Phi_2(S^1\times\overline B^3_{19/16})\).
- The support has clearance \(1/64\) from each inner rim and \(1/8\) from the outer rim, above the \(1/128\) product rounding width. The window is in \(\{P=1\}\). The log term is separated from the south pole.

The support is connected. Let \(D=\{|q|\le31/8,\ |q-c_\pm|\ge17/64\}\), the connected planar support of \(P\). For \(3/5<x\le1\) every point of \(D\) lies in the support slice. For \(-4/5<x<2/5\) the same holds since \(\beta>0\). Outside the window \(Q+\log(1+x)\) vanishes only on a planar level set. Inside the window \(P=1\), and on arcs of fixed window radius the positive multiplier \(\beta+\gamma V\) is constant while \(Q\) varies. Hence no relatively open portion of these slices is removed from the support. The intermediate band joins the two support portions along the window. There is also a path with \(f>0\) from the source to the cradle. Follow \(q=c_v\) from \(x=1\) to \(x=1/5\), move in the interior of \(D\) to \(q=(2,0)\), and follow that coordinate to \(x=-1/2\) at a longitude with \(c_2(t)=(2,0)\). The first segment uses \(\alpha+\gamma=1\), the next \(\beta>0\) and \(\log(1+x)>0\), and the last \(1+\log(1+x)>0\). The starting point has \(\rho=13/20<7/10\).

## Separated integration

Put \(\mathcal A=(PQ,P,VQ)\), \(\mathcal S=(\alpha+\beta,\beta\log(1+x),\gamma)\). The nonnegative scalar Laplacians are \(\Delta_p=-(\partial_X^2+\partial_Y^2)\) and \(\Delta_s=-\partial_x((1-x^2)\partial_x)\) on axisymmetric functions. The product volume has positive density \(dX\,dY\,dx\,d\vartheta\). Let \(M_p,D_p,L_p\) be the pairing matrices of the planar functions, gradients, and Laplacians. Define \(M_s,D_s,L_s\) similarly for the whole sphere. Then
\[
 G=\sum_{ij}\big((L_p)_{ij}(M_s)_{ij}
       +2(D_p)_{ij}(D_s)_{ij}+(M_p)_{ij}(L_s)_{ij}\big). \tag{2}
\]
For a latitude slab \(I\) the mixed spherical pairing in (2) is \(\tfrac12\int_I(\mathcal S_i\Delta_s\mathcal S_j+\mathcal S_j\Delta_s\mathcal S_i)\,dS\). The endpoint terms from passing to the gradient pairing cancel when the slabs are summed.

To obtain rational planar entries divided by \(\pi\), replace \(h_\eta\) by \(h\) in (1). The outer transition, inner disks of radius \(19/64\), and window disk are mutually disjoint. Integrate the outer radial mask first, subtract both unrestricted inner disks, and add their true masked annuli. Entries involving \(VQ\) use the window disk with \(P=1\). In each radial piece write \(t=|q-c|^2\) about its planar center. A basis function has the form \(U(t)+(c\cdot(q-c))T(t)\). The scalar Laplacian applies \(-4(tU''+U')\) and \(-4(tT''+2T')\) to the two modes. The paired integral divided by \(\pi\) is \(\int(U_iU_j+|c|^2tT_iT_j/2)\,dt\). For \(D_p\) one can use the pairing of a Laplacian with the other basis function by integration by parts over the full plane. Spherical entries divided by \(2\pi\) use ordinary integration in \(x\). After the log replacement, rational antiderivatives give all entries exactly.

## Error bounds

The evaluator replaces the log by its degree \(N=150\) Taylor polynomial about zero wherever \(\beta\) is supported. With \(r=4/5\), the errors through second derivative are bounded by
\[
 e_0=\frac{r^{N+1}}{(N+1)(1-r)},\qquad
 e_1=\frac{r^N}{1-r},\qquad
 e_2=r^{N-1}\left(\frac N{1-r}+\frac r{(1-r)^2}\right).
\]
For the quintic steps, \(|\beta'|\le12,\ |\beta''|\le375\) on the disjoint spherical transitions. The planar \(|\Delta_pP|\) is below \(20000\). For a squared-radius step on \([a,b]\) the bound is \(4(15b/(b-a)^2+(15/8)/(b-a))\), and only one planar step varies at a point. Thus the pointwise Laplacian error from the log truncation is bounded by \(20399e_0+26e_1+e_2\). The square root of the product volume over the supports is at most \(8\pi<26\).

The unsmoothed step has \(|h'|\le2\), \(|h''|\le15\) and a globally \(60\)-Lipschitz second derivative. Within \([0,1]\) the convolution argument differs from \(u\) by at most \(4\eta\) for \(\eta\le1/4\), with affine derivative \((1-2\eta)^{-1}\). The resulting absolute perturbations of \(h,h',h''\) are bounded by \(8\eta,128\eta,1200\eta\). All planar squared-radius transition widths are at least \(2/625\) and active squared radii are at most \(16\). Each planar basis function obeys \(|\mathcal A_i|\le4,\ |\delta\mathcal A_i|\le32\eta,\ |\Delta_p\mathcal A_i|\le10^9,\ |\delta\Delta_p\mathcal A_i|\le4\cdot10^{10}\eta\). Indeed the radial step errors through second derivative are at most \(8\eta,40000\eta,117187500\eta\), and the product with \(Q\) uses \(|\nabla Q|\le2\), \(|\Delta_pQ|=1\). Each spherical component uses only one varying step at a time, with width at least \(1/10\). On the log support \(|\log(1+x)|<2\), \(|(\log(1+x))'|\le5\) and \(|(\log(1+x))''|\le25\). Together these give \(|\delta\mathcal S_i|\le16\eta,\ |\delta\Delta_s\mathcal S_i|\le3\cdot10^5\eta,\ |\mathcal S_{i,\eta}|\le2,\ |\Delta_s\mathcal S_{i,\eta}|\le4000\). The product Laplacian on the three terms yields a pointwise smoothing error below \(3\cdot10^{11}\eta\), or an \(L^2\) error below \(8\cdot10^{12}\eta\).

The norm perturbation in the two approximations is therefore bounded by \(\epsilon=26(20399e_0+26e_1+e_2)+8\cdot10^{12}2^{-90}\). The evaluator checks that the polynomial model has norm below \(1460\), so each squared energy changes by at most \(2920\epsilon+\epsilon^2\). This applies to the full product and to each slab. The endpoints for \(\pi\) use \(16\arctan(1/5)-4\arctan(1/239)\) and alternating rational series. [Exact-rational evaluator](../numerics/e33_connected_gram.py)

\[
\boxed{2\,128\,950.2365602<G<2\,128\,950.2365611.}
\]

| \(x\) interval | Lower endpoint | Upper endpoint |
| --- | ---: | ---: |
| \([-1,-4/5]\) | \(0\) | \(0\) |
| \([-4/5,-3/5]\) | \(667157.50813\) | \(667157.50814\) |
| \([-3/5,-2/5]\) | \(526723.80114\) | \(526723.80115\) |
| \([-2/5,2/5]\) | \(157976.65800\) | \(157976.65801\) |
| \([2/5,3/5]\) | \(1829.21396\) | \(1829.21397\) |
| \([3/5,3/4]\) | \(513411.77890\) | \(513411.77891\) |
| \([3/4,1]\) | \(261851.27641\) | \(261851.27642\) |

The zero slab vanishes identically. On the B11 source ball, \(\Delta f=-1\) gives the separate lower bound \(G\ge (551/600)(\pi^2/2)(7/10)^4>1\), by comparing the spherical normal density \(\sin\phi/\phi\) to \(1-\phi^2/6\). In the cradle neighborhood, \(\Delta_p Q=-1\) and \(\Delta_s\log(1+x)=1\), so \(\Delta f=0\) there. The Gram calculation uses the full compact product support.
