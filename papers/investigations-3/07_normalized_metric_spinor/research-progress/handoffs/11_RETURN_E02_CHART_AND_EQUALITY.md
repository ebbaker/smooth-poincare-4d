# 11 · NMS-E02d return on chart inflations and the equality budget

4 December 2026, America/New_York. For Edward B. Baker III with OpenAI Codex assistance. Bounded E task on checkout `cb36326f658c`, reader configured as `gpt-6.2-sol`/ultra. Actual serving settings are unavailable for independent verification. The [E02d v1 issue](10_ISSUE_E02_CHART_AND_EQUALITY.md) has working blob `38dce7098517`. The [B02 radial proof](../../notes/01_B02_RADIAL_COST_AND_ATTAINMENT.md), `5307e42d1cfc`, and the [E02a return](05_RETURN_E02_BUBBLE.md), `1bb8b6d6cfcf`, match the issued blobs. The fixed-background spinor estimate and the E02a profile are shared inputs. The cumulative Poisson comparison, tail bound and first correction to the flat profile cost were recomputed for this return. [Talenti, *Elliptic equations and rearrangements*, published §2, Theorem 1(iv), pp. 702–703](https://www.numdam.org/item/ASNSP_1976_4_3_4_697_0.pdf#page=7)

## Result and scope

Fix one smooth Riemannian metric \(b\) of volume \(V=8\pi^2/3\) on a closed oriented spin four-manifold, Euclidean on the given ball \(B_D\), with \(\ker P_b^+=0\). For every smooth \(f\ge1\) equal to one off \(B_D\), use \(g=a^2b\), \(a=Af\), \(A^4=V/\int_M f^4dV_b\). Test all smooth untwisted positive half-spinors \(\psi\) of \(L^2(g)\) norm one, with self-dual action and \(c(X)^2=-|X|^2\). Write \(F=\frac12\int |P_g\psi|^2dV_g\) and \(B=C(g)-C(b)\), where \(C(g)=\int|\operatorname{Ric}_g-(R_g/4)g|^2dV_g\).

For every fixed \(0<\kappa<32\pi^2\), \(B\le32\pi^2-\kappa\) forces a strictly positive lower bound for \(F\) depending only on \(b,D,\kappa\). The sharp limiting excess cost for \(F\to0\) in this class is \(32\pi^2\). At the equality budget \(B\le32\pi^2\), the flat E02a sequence has \(F\to0\) and a separating neck, and its excess cost approaches \(32\pi^2\) from below. The conclusions concern inflations supported in the specified Euclidean chart of a fixed conformal class.

## Poisson comparison and cost of the majorant

With \(\Delta=\operatorname{div}\nabla\), conformal scalar curvature gives \(R_g^2dV_g=(R_b-6\Delta_b f/f)^2dV_b\). Chern–Gauss–Bonnet and conformal invariance of the integrated Weyl square give \(B=(\int R_g^2dV_g-\int R_b^2dV_b)/12\). The background scalar curvature vanishes on \(B_D\), and \(\Delta_b f=0\) on the exterior. Therefore

\[
B=3\int_{B_D}q^2\,dx,\qquad q=\frac{|\Delta f|}{f} .
\]

In particular the volume factor \(A\) disappears from this cost. [Gauss–Bonnet normalization](../../../../master/manuscript/chiral_weyl_energy_and_smooth_poincare.tex#L88) · [E02a scalar formula](05_RETURN_E02_BUBBLE.md)

Let \(h\) solve \(-\Delta h=qf=|\Delta f|\) with zero trace on \(\partial B_D\). Then \(-\Delta(h-(f-1))=|\Delta f|+\Delta f\ge0\) with zero boundary data, so \(h\ge f-1\ge0\). Write \(z^*\) for the decreasing spherical rearrangement on \(B_D\). The primary comparison is for a weak solution with zero Dirichlet data on the original open domain and the rearranged-data Dirichlet problem for the Laplacian on its equal-volume ball. Here the coefficient matrix is the identity, the zeroth-order coefficient is zero, the original domain already is the comparison ball, and the source is bounded, hence lies in \(L^{4/3}(B_D)\) as required in dimension four. It gives \(h^*\le w\) almost everywhere, with \(-\Delta w=(qf)^*\) in \(B_D\) and \(w=0\) on the boundary. Thus \(f^*=1+(f-1)^*\le1+w\). [Talenti, §2, Theorem 1(iv) and problems (1), (4), (16)](https://www.numdam.org/item/ASNSP_1976_4_3_4_697_0.pdf#page=7)

For any measurable set \(E\subset B_D\) with volume \(|B_s|\), the two layer integrals for \(\int_E qf\) have integrand \(|E\cap\{q>u\}\cap\{f>v\}|\) for \(u,v\ge0\). This intersection is bounded by the minimum of the three measures. The concentric rearranged sets realize that minimum. Taking the supremum over \(E\) gives, for every \(0<s\le D\),

\[
\int_{B_s}(qf)^*\,dx\le\int_{B_s}q^* f^*\,dx .
\]

Set \(S={\bf1}_{B_D}q^*f^*\), \(m(s)=\int_{B_s}S\,dx\), and \(\sigma=|S^3|=2\pi^2\). The radial zero-boundary solution with source \((qf)^*\) equals the integral of its cumulative mass against \(ds/(\sigma s^3)\) from \(\rho\) to \(D\). Hence it is bounded above by \(U(\rho)-1\), where

\[
U(\rho)=1+\int_\rho^\infty\frac{m(s)}{\sigma s^3}\,ds.
\]

This is the proposed Newtonian majorant on \(\mathbb R^4\). We have \(U\ge f^*\) almost everywhere on the ball, \(-\Delta U=S\), and \(-\Delta U/U\le q^*\) there. The negative Laplacian is zero on the exterior. The flux formula \(\sigma\rho^3U'(\rho)=-m(\rho)\) shows continuity of flux across \(\rho=D\), so there is no surface source. In particular \(3\int_{\mathbb R^4}(\Delta U/U)^2dx\le B\).

## Strict-budget lower bound for the twistor defect

For \(t=\log(\rho/D)\), put \(p=(\log U)_t\). For each fixed input \(S\) is bounded with compact support. At the origin \(U'=O(\rho)\) and \(U''=O(1)\) almost everywhere. On the exterior \(U=1+k/\rho^2\) with \(k=m(D)/(2\sigma)\ge0\). Thus \(p,p'=O(e^{2t})\) as \(t\to-\infty\) and \(O(e^{-2t})\) as \(t\to+\infty\), and \(p\) is locally absolutely continuous. The exact identity \(\Delta U/U=\rho^{-2}(p'+p(p+2))\) now gives

\[
B\ge 3\sigma\int_{\mathbb R}(p'+p(p+2))^2dt
=3\sigma\int_{\mathbb R}(p'^2+p^2(p+2)^2)dt .
\]

The cross term is a derivative of a polynomial in \(p\) and vanishes by the two endpoint limits. If \(p\) reaches \(-z\) for \(0\le z\le2\), the descent from zero and return toward zero give

\[
B\ge 6\sigma\int |p'||p(p+2)|\,dt
\ge12\sigma\int_{-z}^{0}|v(v+2)|\,dv
=12\sigma(z^2-z^3/3).
\]

At \(z=2\) this is \(32\pi^2\). The strict budget gives \(p+2\ge\delta(\kappa)>0\) everywhere and \(\|p\|_2\le K\) with \(K^2=(32\pi^2-\kappa)/(3\sigma\delta^2)\). The boundary amplitude follows from the harmonic tail at \(\rho=D\):

\[
 p(0)=-\frac{2k/D^2}{1+k/D^2},\qquad
 U(D)=\frac{2}{p(0)+2}\le\frac2\delta .
\]

Consequently \(\log U(t)\le\log(2/\delta)+K\sqrt{-t}\) for \(t\le0\). For each finite \(j>0\), rearrangement and the bound by \(U\) give a uniform bound on \(\int_{B_D}f^j\) by a constant times \(\int_0^\infty e^{-4y+jK\sqrt y}dy\). The exterior has \(f=1\). In particular \(A\) has a uniform positive lower bound, \(A\le1\), \(a\ge A\), and \(\|a\|_{10,b}\) is bounded.

Express any admissible \(\psi\) by normalized conformal transport of a positive spinor \(v\) on \(b\). The kernel-free elliptic estimate on the fixed metric gives \(\|v\|_{4,b}\le S_b\|P_bv\|_{2,b}\). Hölder's inequality in the conformal quotient yields

\[
2F=\frac{\int a^3|P_bv|^2dV_b}{\int a^5|v|^2dV_b}
\ge\frac{A^3}{S_b^2\|a\|_{10,b}^5}>0
\]

with the stated uniform dependence. [B02 fixed-background spinor estimate](../../notes/01_B02_RADIAL_COST_AND_ATTAINMENT.md) · [RTD conformal quotient](../../../06_real_time_dynamics/manuscript/spinors_and_infinity.tex#L39)

## Exact budget comparison on the flat E02a family

Choose a fixed \(d>0\) with \(2d<D\). Take the E02a \(w=r/(r^2+\rho^2)\), \(f=1+\theta w\), with the fixed cutoff \(\theta=1-H((\rho-d)/d)\). On \(B_d\), \(\Delta w=-8w^3\). On \(d\le\rho\le2d\), \(w\) and its first two derivatives are \(O(r)\), giving an \(O(r^2)\) contribution to \(B\). Off \(B_{2d}\) the integrand vanishes. Rescaling \(x=ry\) in the core gives

\[
B=192\int_{|y|<d/r}(1+|y|^2)^{-4}
       [1+r(1+|y|^2)]^{-2}dy+O(r^2).
\]

Extending the integral to \(\mathbb R^4\) costs \(O(r^4)\) by dropping the second factor in the tail bound. For \(x\ge0\), \((1+x)^{-2}=1-2x+x^2(3+2x)/(1+x)^2\), with the remainder bounded by a constant times \(\min(x^2,x)\). Split at \(r(1+|y|^2)=1\). The small-argument remainder integrates to \(O(r^2\log(1/r))\) and the large-argument remainder to \(O(r^2)\). The Euclidean radial integrals of \((1+|y|^2)^{-4}\) and \((1+|y|^2)^{-3}\) are \(\pi^2/6\) and \(\pi^2/2\). Therefore

\[
B=32\pi^2-192\pi^2r+O(r^2\log(1/r)).
\]

This is strictly below \(32\pi^2\) for all sufficiently small positive \(r\). The same compactly supported E02a spinor is flat parallel before the cutoff. The cutoff at \(\sqrt r\le\rho\le2\sqrt r\) contributes \(O(r)\) to the twistor quotient numerator since \(f\) is bounded there and the derivative is \(O(r^{-1/2})\). The denominator is bounded below by \(c/r\) from \(B_r\), and the volume normalization tends to \(A^4=16/17\). Thus \(F=O(r^2)\). The volumes on the two sides of \(\rho=\sqrt r\) tend to \(V/17\) and \(16V/17\) on a connected carrier, while the boundary area is \(O(r^{3/2})\). These follow from the \(w^4\) volume \(\pi^2/6\) inside the shrinking sphere and \(f=1+(1+r)^{-1}\) on it. For a disconnected carrier the same comparison applies on the component containing the ball. A positive uniform metric limit modulo diffeomorphisms would give a positive lower bound for the Cheeger constant on that connected component by area and volume comparison. The separating test domain forces this constant to zero. [E02a, normalized spinor and Cheeger calculation](05_RETURN_E02_BUBBLE.md)

Combining the strict lower bound with the flat E02a sequence proves \(\lim_{s\downarrow0}\inf_{F\le s} B=32\pi^2\) in the frozen chart class and gives loss of positive uniform compactness at the equality budget. The hypotheses fix the background outside the chart and require a nonnegative conformal inflation and a kernel-free positive twistor operator on that background. General metric variations and arbitrary minimizing sequences fall outside this calculation. No frozen source mismatch arose.
