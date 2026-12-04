# 01 · SP4-RTH-E02 v1 · Pole profile replay

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The E packet requested `gpt-6.2-sol`/ultra. The actual serving variant and realized effort were unavailable. Baseline checkout `515d7317ac2f71698a5c8dc8d1a8cbfc98831120`. The working inputs are [E02 v1](../research-progress/handoffs/02_ISSUE_RTH_E02_20261204.md), [B01 v1](../brainstorm/notes/01_FLAT_MARKED_CAUCHY_PROBLEM_20261204.md), [E01 v1](../research-progress/handoffs/01_ISSUE_RTH_E01_20261204.md), both [E01a](../notes/01_TRUNCATED_BALL_ENERGY_20261204.md) and [E01b](../notes/02_MARKED_SUPPORT_AND_DECAY_20261204.md) returns, and the 2 December [PHI-E03 return](../../../../investigations-2/12_hypercomplex_forms_and_quaternionic_lines/01_punctured_hypercomplex_integrability/research-progress/handoffs/RETURN_PHI_E03_20261202.md). The SHA-256 digests of the issued E02 request and the PHI-E03 return are `7538b617114816a7123bf957dad628bd7ff4a24868dc82bcbb11b74a7dc61b15` and `950ba20d7e7dbf44aebf9429390d6c63ef96f95631e12aab2e0c804d65eeb29c`.

I used the frozen bracket, tensor pairings, transverse datum, marked chart and signed gluing from these inputs. I recomputed the transverse coefficient, mode estimates, nonzero metric profile, derivative bounds and attachment map. This is an analytic replay within the same research program. Its scope is one smooth datum in the damping-one flat linearization, on the positive Riemannian, oriented once-punctured round carrier and its already recognized unknotted Gluck presentation.

## Transverse symbol and finite-time pole jets

Work in \(x\in\mathbb H\) with orientation \((1,i,j,k)\), ordered left triple \(U=(L_i,L_j,L_k)\), Euclidean density and the B01 pairings. In the tangent triple \(A=([K,U_u])_u\), choose \(K\) orthogonal to all right multiplications \(R_q(v)=vq\). The fiber map \(K\mapsto A\) is onto and right multiplications form its kernel. At the unit covector \(e^0\), its preimage of \(\ker S_{e^0}\) is the sum of the right multiplications and the maps \(v\otimes e^0\). These are the shared pointwise inputs. [Flat symbol and exact kernel](../../../../master-3/brainstorm/notes/07_FLAT_TRIPLE_SYMBOL_20261204.md)

The four isometric conjugations by \(\mathrm{Id},L_i,L_j,L_k\) form a group on endomorphisms, and their average is the Hilbert–Schmidt projection onto right multiplications. Expanding \(\sum_u\|[K,U_u]\|^2\) gives \(8\|K\|^2\) for the chosen representative. Orthogonality in triple space to the coordinate-variation kernel therefore reduces to \(\langle K,v\otimes e^0\rangle=0\) for every \(v\), or \(K(1)=0\).

For each \(u=i,j,k\), put \(W_u=\operatorname{span}\{1,u\}^\perp\). The symbol on the unordered orthonormal pairs \((1,w),(u,w)\) with \(w\) in a basis of \(W_u\) is \(-U_uA_uw,-A_uw\), respectively. It vanishes on \((1,u)\) and the pair in \(W_u\). Since \(A_uU_u=-U_uA_u\), the entries on \(1,u\) have equal norm, which is \(|K(u)|\) when \(K(1)=0\). Summing gives
\[
|S_{e^0}A|^2=2|A|^2-4|K|^2=\tfrac32|A|^2
\quad\text{for }A\perp\ker S_{e^0}.
\]
Polarization and transport by unit right multiplications give \(Q(\xi)=S_\xi^*S_\xi=d|\xi|^2P_\xi\), \(d=3/2\), with \(P_\xi\) the orthogonal projection onto \((\ker S_\xi)^\perp\) for \(\xi\ne0\). The prescribed \(H=\operatorname{diag}(0,1,-1,0)\) is symmetric, trace free and satisfies \(H(1)=0\). It is orthogonal to all right multiplications, whose symmetric parts are scalar. Hence \(Q(e^0)b=db\) for \(b=([H,U_u])_u\).

The solution is transverse frequency by frequency. On it the frozen equation is the componentwise damped wave equation \(a_{tt}+a_t-d\Delta_xa=0\), with the given data \((L(\chi b),0)\). Both entries are smooth and vanish for \(|x|>1\). In a backward cone of speed \(\sqrt d\), the normal energy flux is bounded above by \(\sqrt d\) times the scalar-wave energy density \((|a_t|^2+d|\nabla_xa|^2)/2\). Thus the shrinking-ball energy from zero initial energy vanishes in the cone. Integrating the resulting zero velocity along the center shows \(a(t,x)=0\) for \(|x|>1+\sqrt d\,t\). Smoothness follows from the mode-energy estimate at each spatial Sobolev order on finite time intervals. All compactified variation jets at \(y=0\) vanish for each finite time since the variation is zero on \(|y|<(1+\sqrt d\,t)^{-1}\).

## Fourier inversion at the diffusive scale

Use \(\widehat f(\xi)=\int e^{-ix\cdot\xi}f(x)\,dx\) and inverse factor \((2\pi)^{-4}\). Put \(m=\widehat\chi(0)=\int\chi>0\). Let \(p_t(\lambda)\) be the solution value of \(q''+q'+\lambda q=0\) with \(q(0)=1,q'(0)=0\). On the positive spectrum,
\[
\widehat a(t,\xi)=p_t(d|\xi|^2)Q(\xi)b\,\widehat\chi(\xi).
\]
For \(0\le\lambda\le 1/8\), the roots \(r_\pm=(-1\pm\sqrt{1-4\lambda})/2\) have separation at least \(1/\sqrt2\). The coefficients in
\[
p_t(\lambda)=\frac{-r_-e^{r_+t}+r_+e^{r_-t}}{r_+-r_-}
\]
are uniformly bounded. Here \(r_+=-2\lambda/(1+\sqrt{1-4\lambda})\le-\lambda\) and \(r_-\le-1/2\), so \(|p_t(\lambda)|\le C e^{-\lambda t}\). For fixed \(\eta\), at \(\lambda=d|\eta|^2/t\), we have \(r_+t\to-d|\eta|^2\). The coefficient of the slow exponential tends to 1 and the fast term tends to zero.

For \(\lambda\ge1/8\) set \(\nu^2=1/4-\lambda\). The same multiplier has the form
\[
p_t(\lambda)=e^{-t/2}\bigl(\cosh(\nu t)+\sinh(\nu t)/(2\nu)\bigr)
\]
with the second quotient interpreted by continuity at \(\nu=0\). For real \(\nu\) in this region its magnitude is bounded by \((1+t/2)e^{-(1/2-1/\sqrt8)t}\). For imaginary \(\nu\) the cosine is bounded by one and the divided sine by \(t\), giving the same bound. This estimate is also uniform at the double root. The contribution of this region to \(t^3 a(t,\sqrt t\,z)\) is bounded in sup norm by \((2\pi)^{-4}t^3(1+t/2)e^{-(1/2-1/\sqrt8)t}\|Qb\widehat\chi\|_{L^1}\), which tends to zero.

In the region \(d|\xi|^2\le1/8\), substitute \(\eta=\sqrt t\,\xi\). The four-dimensional integration measure supplies \(t^{-2}\) and the quadratic polynomial \(Q\) supplies \(t^{-1}\). The integrand of the rescaled inverse transform, omitting the oscillatory factor, is bounded by \(C|\eta|^2e^{-d|\eta|^2}\), using \(|\widehat\chi|\le\|\chi\|_{L^1}\). In \(L^1(d\eta)\) it converges to \(m e^{-d|\eta|^2}Q(\eta)b\). Consequently
\[
\lim_{t\to\infty}\sup_{z\in\mathbb R^4}|t^3a(t,\sqrt t\,z)-A_*(z)|=0,
\qquad
A_*=m\,\mathcal F^{-1}\!\big[e^{-d|\eta|^2}Q(\eta)b\big].
\]
In particular \(A_*=m L(G_d b)\), with \(G_d(z)=(4\pi d)^{-2}e^{-|z|^2/(4d)}\) and \(L\) acting in \(z\). The uniform limit also gives \(\|a(t)\|_\infty=O(t^{-3})\).

## Metric variation in the original chart

Conjugation of the ordered triple by \(D_\epsilon=\exp(\epsilon K)\) induces the compatible metric \((D_\epsilon^{-1})^*\delta_x\), multiplied by \((\det D_\epsilon)^{1/2}\) to hold \(d^4x\) fixed. Thus the trace-free first variation is \(h(A)=-2(\operatorname{sym}K)_0\), independent of right multiplication added to \(K\). The Fourier transform of \(h(A_*)\) is \(m e^{-d|\eta|^2}h(Q(\eta)b)\). At \(\eta=e^0\), \(h(Q(e^0)b)=-3H\ne0\). Since this transform is smooth and Fourier inversion is injective, the trace-free metric profile is nonzero. By continuity choose \(z_*\ne0\) with \(h(A_*(z_*))\ne0\).

The chart transition to the original pole is \(x=\iota(y)=y^{-1}\). For \(y\ne0\),
\[
d\iota_y(v)=-y^{-1}v y^{-1}=|y|^{-2}O_yv,
\qquad O_y\in SO(4).
\]
Indeed the two unit quaternion multiplications and \(-\mathrm{Id}\) are orientation-preserving isometries. The matrix \(O_y\) is constant on each positive radial ray. Multiplying by the round conformal factor \(4(1+|x|^2)^{-2}\) and pulling back gives the round-normalized linearized tensor
\[
k(t,y)=\frac{4}{(1+|y|^2)^2}\,O_y^{\mathsf T}h(a(t,y^{-1}))O_y.
\]
It is smooth across the pole by finite propagation. Orthogonality gives \(\|k(t)\|_{C^0(B)}=O(t^{-3})\) on any fixed pole ball \(B\). In the affine chart the pointwise norm of the variation in the round metric equals \(|h(a)|_{\delta_x}\), since the variation and the background carry the same positive factor. This gives the same rate in the intrinsic \(C^0\) norm on the closed carrier. Set \(y_t=t^{-1/2}z_*^{-1}\). These points approach the original pole on one ray, with \(y_t^{-1}=\sqrt t\,z_*\), and
\[
t^3 k(t,y_t)\longrightarrow 4O_{z_*^{-1}}^{\mathsf T}h(A_*(z_*))O_{z_*^{-1}}\ne0.
\]

Take a fixed unit vector \(w\) with nonzero evaluation of this limiting matrix on \((w,w)\), and \(v=z_*^{-1}/|z_*^{-1}|\). For sufficiently large \(t\), the scalar function \(f_t(r)=k(t,rv)(w,w)\) satisfies \(|f_t(|y_t|)|\ge c_0t^{-3}\) for a constant \(c_0>0\). Its finite-time jets at \(r=0\) vanish. Integrating its \(j\)th derivative \(j\) times then gives, for \(j=6,7\),
\[
\sup_{0\le r\le |y_t|}|f_t^{(j)}(r)|\ \ge\ j!c_0 t^{-3}|y_t|^{-j}.
\]
Every fixed pole ball contains the segment for all sufficiently large \(t\). With the chart component sup norms this gives \(\|D_y^6 k(t)\|_{L^\infty(B)}\ge C_6>0\) and \(\|D_y^7 k(t)\|_{L^\infty(B)}\ge C_7\sqrt t\), where norm equivalence only changes the constants. Thus even a subsequence with times tending to infinity cannot converge in \(C^6\) there. The points \(y_t\) also rule out exact agreement with the round metric variation on a single open pole neighborhood for all times.

## Signed unknotted Gluck transport

In the frozen presentation write the round carrier as \(\{(u,w)\in\mathbb R^3\times\mathbb C:|u|^2+|w|^2=1\}\). Let \(a_*=1/\sqrt2\) denote the cut radius in this paragraph. The exterior \(E\) has coordinates \((u,\phi)\) for \(|u|\le a_*\) and \(w=\sqrt{1-|u|^2}e^{i\phi}\). The tube \(N\) uses \((z,w)\) with \(z=u/|u|\), and the attaching map from \(N\) to \(E\) rotates \(z\) by \(+\phi\). This direction is the one specified in the [PHI signed-collar return](../../../../investigations-2/12_hypercomplex_forms_and_quaternionic_lines/01_punctured_hypercomplex_integrability/research-progress/handoffs/RETURN_PHI_E02_20261202.md). The smooth Gluck construction uses a trivialized normal disk bundle of the sphere and one full axial rotation of the boundary sphere over its angular circle. [Gabai–Naylor–Schwartz, arXiv:2307.06388v1, Definition 2.1](https://arxiv.org/pdf/2307.06388v1#page=2)

For the diffeomorphism \(F\) from the twisted source to the round target, take the identity on \(N\) and on \(E\) use \((u,\phi)\mapsto(R_{\theta(u,\phi)}u,\phi)\) with \(\theta=-\phi+\chi_E(|u|^2)b_E(\phi)\) and the frozen PHI cutoffs. On changing the angular lift by \(2\pi n\), \(\theta\) changes by \(-2\pi n\), so the rotation descends smoothly on the circle. Dependence on \(|u|^2\) is smooth in Cartesian coordinates at \(u=0\). Both \(|u|\) and \(\phi\) are preserved, and the inverse on \(E\) uses \(-\theta\). The map is the identity on the prescribed open neighborhood of the marked far ball, since there \(\chi_E=1\) and \(b_E(\phi)=\phi\) on the principal arc. The map on the connected exterior therefore has positive Jacobian sign.

Near the cut \(\chi_E=0\). On the band the twisted transition sends \((z,\phi,s)\) to \((R_\phi z,\phi,s)\) with \(s=a_*-|u|\), while the comparison on the exterior side sends \((z,\phi,s)\) to \((R_{-\phi}z,\phi,s)\). The composition in that order is the identity on the entire open band. The maps carry \(\partial_s\) to \(\partial_s\) and preserve the product orientation. Crossing the seam changes the sign in the two inward variables \(r_E=s\) and \(r_N=-s\). Comparing source exterior to target exterior has normal sign \(+1\) in their common inward coordinate. This proves smooth gluing of the full map and its inverse, including the normal derivatives. [PHI-E03, extension, inverse and signed collar](../../../../investigations-2/12_hypercomplex_forms_and_quaternionic_lines/01_punctured_hypercomplex_integrability/research-progress/handoffs/RETURN_PHI_E03_20261202.md)

The marked affine chart on the twisted source is stereographic projection composed with \(F\). Pull back the entire frozen model, including density, reference triple and tensor variations, from target to source. Its coefficient equation in that chart is exactly the original flat calculation. The source and target pole charts agree on a fixed open ball about \(p\) because \(F\) is the identity there, so the same values and derivative estimates hold in the original smooth marking on the twisted carrier. The fixed comparison of charts still permits the evolving tensor to vary inside that ball. The points of nonzero variation \(y_t\) lie in the ball for all sufficiently large \(t\) and tend to \(p\).

## Disposition

The fixed-density compactified metric variation converges uniformly to zero and fails to converge in \(C^6\) on every fixed marked ball. The first failed implication in the proposed argument is passage from affine decay and smooth finite-time compactification to smooth convergence in the original chart. The background at the limiting tangent state is the constant integrable triple in the affine coordinates. Its conformal class has the explicit positive smooth representative \(g_{\rm rd}\), or \(F^*g_{\rm rd}\) on the attachment. This conclusion uses the known marked round carrier. The test concerns the first variation of the conformal tensor in this fixed equation, density and marking, with the one frozen datum. Nonlinear evolution, time-dependent comparisons, other data, and any unknown smooth type remain outside its scope. [PHI-E01, smooth marked recognition criterion](../../../../investigations-2/12_hypercomplex_forms_and_quaternionic_lines/01_punctured_hypercomplex_integrability/research-progress/handoffs/RETURN_PHI_E01_20261202.md)

The lead analysis became available after the reconstruction. The diffusion multiplier, metric and attachment conclusions agree. The lead detects the nonzero shear by a positive integral at the scaled origin. This replay detects it by Fourier injectivity after applying the trace-free metric map. The shared inputs are the frozen datum, flat symbol kernel, compactifying coordinates and PHI extension formulas. [Lead analysis, Fourier estimate, derivative test and transport](../notes/03_DAMPED_PROFILE_AND_MARKED_ATTACHMENT_20261204.md)
