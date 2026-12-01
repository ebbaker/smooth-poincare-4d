# Filling a quaternionic annulus from the distant sphere

1 December 2026, America/New_York. Proposed by Edward B. Baker III, worked out for him with OpenAI Codex assistance. Input revision 131bcb3, §5 and Appendix E of the branch manuscript, and DLP R32–R33. Actual serving variant and effort unavailable. This is a working brainstorm calculation. Its positive example uses the completed standard Gerig model. The inner matching estimate on an arbitrary smooth type is open.

## A single chart containing the sphere and the circle

Let \(X=M\setminus\{p\}\) be the oriented puncture of a smooth homotopy four-sphere. Fix an exact prepared form \(\omega=d\alpha\) with complete zero set one embedded circle \(Z\), positive square elsewhere, and its marked standard end. Choose a round sphere \(H_R\) sufficiently far out that a smooth ball containing \(Z\) lies strictly inside it. Such a ball follows from the embedded-circle argument in §5. Shrink the ball by an isotopy of its embedding and move it along an interior arc into a small coordinate ball just inside \(H_R\) in the standard end. Isotopy extension gives an ambient diffeomorphism fixing a collar of \(H_R\). Pull back a round annulus containing the moved ball and \(H_R\) in its interior. The result is one smoothly parametrized quaternionic annulus containing the original \(Z\) and the entire \(H_R\). Use the diffeomorphism to mark the annulus and keep the physical \(\omega\) on \(X\). Its inner rim bounds a compact region \(C\) on which \(\omega\) is already symplectic. The smooth type of \(C\) can remain unknown. [Manuscript, §§1 and 5](../../manuscript/last_circle_and_smooth_recognition.tex)

## The outer integral

Use the orientation \((1,\mathbf i,\mathbf j,\mathbf k)\) on the parameter space and normalize the standard end curvature to \(\sigma_1=dx^{01}+dx^{23}\), where \(dx^{ij}=dx^i\wedge dx^j\). Choose its radial primitive \(\lambda_1=\langle\mathbf i x,dx\rangle/2\) in the end gauge. In the conjugated coefficient convention for a real one-form, its quaternion is \(a(x)=-\bar x\mathbf i/2\). It satisfies \(D_R a=\partial_0a+\sum_{j=1}^3(\partial_j a)\mathbf e_j=0\), since \(\sum_j\mathbf e_j\mathbf i\mathbf e_j=\mathbf i\). The right Cauchy–Fueter formula gives, for \(|x|<R\),

\[
 \frac{1}{2\pi^2}\int_{|\zeta|=R}
 a(\zeta)\,n(\zeta)\,
 \frac{\overline{\zeta-x}}{|\zeta-x|^4}\,dS(\zeta)
 =-\frac12\bar x\mathbf i .
\]

Here \(n\) is the outward unit quaternion normal. The integral is evaluated in the parameter ball and pulled back where the actual annulus is marked. Its real connection has \(d\lambda_1=\sigma_1\) and \(\sigma_1^2=2\,d^4x\), including at the original \(Z\). Homogeneous Fueter regularity and agreement on an open outer collar determine this affine field throughout the connected chart by analyticity. One can vary the chart or introduce an interior source to change the field near the inner rim. In this calculation the quaternions encode the coefficients of an abelian connection. For an \(SU(2)\) connection the curvature includes \(A\wedge A\) and an additional construction must recover a closed real two-form. [Frenkel and Libine, §2.2, Theorem 9](https://arxiv.org/pdf/0711.2699v5#page=10) · [Branch coefficient convention](../../notes/DLP_WIDDOWS_QUATERNIONIC_POTENTIAL_20261201.md)

## Rotating the curvature through the three quaternionic directions

Identify \(u(r)\in\operatorname{Im}\mathbb H\) with a three-vector. Write \(\lambda_j=\langle\mathbf e_j x,dx\rangle/2\), \(\sigma_j=d\lambda_j\), and set \(A_u=\sum_j u_j(r)\lambda_j\). The identities \(\sigma_i\wedge\sigma_j=2\delta_{ij}\,d^4x\) and \(dr\wedge\lambda_j\wedge\sigma_i=(r/2)\delta_{ij}\,d^4x\) give

\[
 (dA_u)^2=(2|u|^2+r\,u\cdot u')\,d^4x
 =\frac{|u|}{r}\,\frac{d}{dr}\big(r^2|u|\big)\,d^4x .
\]

For a nonzero coefficient this permits arbitrary smooth rotation of its direction while \((r^2|u|)'>0\). In particular one can connect opposite Hopf directions with positive curvature square. The radial variation is an interior correction to the outer integral.

On the completed Gerig control the Cartesian marking extends across the actual inside. There is also a filling preserving the original germ near the origin. In the core, \(\omega(0)=-m\sigma_1\), \(m=\kappa\epsilon>0\). In radial gauge, \(\alpha=-m\lambda_1+O(r^2)\) and \(d\alpha=-m\sigma_1+O(r)\). On \(s\le r\le 2s\), interpolate from \(\alpha\) to \(-m\lambda_1\) using a rescaled fixed cutoff with derivative \(O(1/s)\). The curvature error from \(-m\sigma_1\) is \(O(s)\). Choose \(s\) small enough that positivity persists and \(2s<\sqrt\epsilon\). On the remaining annulus rotate \(u\) from \(-m\mathbf i\) to \(\mathbf i\), taking \((r^2|u|)'>0\) and \(u\) constant near both seams. Such a profile exists after shrinking \(s\), since the inner endpoint value of \(r^2m\) then lies strictly below the outer endpoint value of \(r^2\). The resulting curvature is positive on the old zero circle, matches the true inner germ and equals the prescribed end form on an open collar. This produces an endpoint. A path with a controlled death of the given circle has additional conditions in Appendix B. [Gerig, Example 1.7](https://arxiv.org/pdf/1905.10938v3#page=3) · [Completed model and signed disk](../../manuscript/last_circle_and_smooth_recognition.tex)

## The inner seam on the original smooth type

Choose a compact joining band in the annulus strictly between the inner rim and \(Z\). For an outward cutoff \(\chi\) from zero to one, a real gauge \(f\), and a trial \(A_u\) equal to the radial end primitive near \(H_R\), the curvature of \(\alpha+\chi(A_u+df-\alpha)\) is

\[
 F=(1-\chi)\omega+\chi\,dA_u+d\chi\wedge(A_u+df-\alpha).
\]

Extend \(f\) with support away from the far end. A sufficient test on the full band, in the same parameter metric, is

\[
 \sup\big((1-\chi)\|\omega-dA_u\|_{\rm op}
       +|d\chi|\,|A_u+df-\alpha|\big)
 <\inf s_{\min}(dA_u).
\]

Here \(s_{\min}\) is the least singular value of the skew map and \(dA_u\) has positive square. Under the bound the segment from \(dA_u\) to \(F\) stays nondegenerate, so \(F\) has positive square. A direct positive lower bound for \(F\wedge F\) suffices as well. The old form on \(C\), the joined band and the outer integral would then give a zero-free exact form on the original marked puncture. The first open measurement is the inner collar trace and its error in a specific annular marking on the given input.

There is a rigidity check on the choice of operator. If both the old and new curvature are self-dual for the same smooth metric and agree near the outer boundary, their difference \(\eta=db\) satisfies \(\int|\eta|^2dV=\int db\wedge db=\int_{\partial} b\wedge db=0\) on the compact inside. The old zero persists for that prescription. The filling above allows both old chiralities and seeks positive square, after which a compatible conformal class may be chosen. [Pole uniqueness and recognition](../../../01_chiral_transfer_and_pole_forms/manuscript/chiral_transfer_and_pole_forms.tex)

## Continuing the annular curvature across interior charts

Follow-up brainstorm, 1 December 2026. If the replacement extends throughout the compact side, its inner connection is free. Only the marked outer germ is prescribed. Let \(q_i\) be oriented charts, \(T=q_j\circ q_i^{-1}\) their actual transition, and \(A_i\) local real connection forms. The required identity on an overlap is \(F_i=T^*F_j\), where \(F_i=dA_i\). On a contractible overlap this gives \(T^*A_j-A_i=df_{ij}\). Consistency on all overlaps produces a global closed curvature. The actual compact side of the distant sphere has \(H^2=0\) by Mayer–Vietoris for the homotopy sphere and its pole ball. A smooth global primitive therefore exists, and \(H^1(S^3)=0\) permits a smooth exact gauge matching the radial primitive on the outer collar. If the common curvature has positive square everywhere, the recognition implication in §1 applies.

For a concrete two-chart filling, use the full Cartesian marking of the standard Gerig model. Choose an inner chart with coordinates \((x,y,z,w)\) such that its transition to the outer coordinates is the shear \(T(x,y,z,w)=(x,y+x^2,z,w)\). This global analytic diffeomorphism supplies an inner chart covering the center. For \(\sigma=dx\wedge dy+dz\wedge dw\) and \(\lambda=\iota_E\sigma/2\),
\[
 T^*\sigma=\sigma,\qquad T^*\lambda-\lambda=\tfrac12 x^2\,dx=d(x^3/6).
\]
Thus the radial integral in each chart supplies the same positive curvature, with explicit gauge on the overlap. The shear is nonconformal wherever \(x\ne0\).

### A test for two homogeneous flat Fueter equations

In the branch's conjugated coefficient convention the flat right Fueter equation for \(A_i\) is \(d_i^*A_i=0\), \(P_i^-dA_i=0\). A gauge can impose co-closure locally once the curvature is fixed. Suppose each chart is assigned its own Euclidean star. A common nonzero curvature must lie in \(\Lambda^+_i\cap T^*\Lambda^+_j\). At a point let \(s_1\ge s_2\ge s_3\ge s_4>0\) be the singular values of \(DT\) between these Euclidean frames. In oriented singular-vector bases, \(P_i^-T^*|_{\Lambda_j^+}\) is diagonal up to signs, with entries
\[
 \tfrac12(s_1s_2-s_3s_4),\qquad
 \tfrac12(s_1s_3-s_2s_4),\qquad
 \tfrac12(s_1s_4-s_2s_3).
\]
Indeed each self-dual basis bivector pairs complementary coordinate two-planes, and pullback scales their coefficients by the corresponding two products. With the stated ordering, vanishing of either of the first two differences also forces the third to vanish. Consequently a nonzero common value exists at this point exactly when \(s_1s_4=s_2s_3\). For a *given* incoming \(F_i\), test \(P_j^-((T^{-1})^*F_i)=0\) itself on the overlap. A stretch of a single axis by two excludes every common nonzero value for those two flat stars. The shear above admits the prescribed \(\sigma\). Transporting one geometric operator across \(T\) instead produces the transformed coefficients of that operator in the other chart. The two-flat-star test applies only when both flat equations are imposed. [Fueter and curvature identities](../../notes/DLP_WIDDOWS_QUATERNIONIC_POTENTIAL_20261201.md)

On an open set where the intersection has rank one, choose a smooth nonzero generator \(\tau\). Since \(\tau\) is nondegenerate, it determines a unique one-form \(\theta\) by \(d\tau=\theta\wedge\tau\). A positive multiple \(f\tau\) is closed precisely when \(d\log f=-\theta\). On a contractible overlap this is solvable precisely when \(d\theta=0\), with the incoming scale fixed at one point. Matching the actual incoming form still requires equality everywhere on the overlap.

### What has to continue across the center of a chart

An incoming analytic germ determines at most one analytic extension in a fixed connected analytic atlas. If the original curvature itself is globally analytic in that atlas and has the same outer germ, its continuation reproduces the old zeros. In the original flat chart agreement on an open collar fixes the homogeneous affine solution. The rotating cutoff in the preceding construction is a smooth interior correction. Even an analytic continuation of an ordinary tensor may lose rank. On an annular overlap take \(q=|x|^2x\). This is an analytic oriented coordinate change there. Its continued pullback to the inner \(x\)-ball is \(q^*\lambda=|x|^4\lambda\), with \((q^*\sigma)^2=6|x|^8\,d^4x\). The extension is analytic through the origin and has zero curvature there. This example concerns analytic tensor continuation. The two independent flat Fueter prescriptions already fail the singular-value test on this overlap.

One sufficient continuation step uses a real-analytic transition and the Taylor series of the incoming curvature in the next chart, centered at a point of the overlap. If the series \(F=\sum_\alpha F_\alpha (x-x_0)^\alpha\) converges on a neighborhood of a closed coordinate box of radii \(r_k\), the identities \(dF=0\) and any verified flat self-duality extend there by analyticity. The bound \(\sum_{|\alpha|>0}\|F_\alpha\|_{\rm op}r^\alpha<s_{\min}(F_0)\), where \(r^\alpha=\prod_k r_k^{\alpha_k}\), preserves nondegeneracy and orientation throughout the box. A finite cover of the actual compact side by such continuations, agreeing on every connected component of each overlap, would give the desired filling. A first test on a new marked input is one actual inward transition with its pulled-back curvature, a convergence region and a lower bound past the previously covered region. No such covering of a new smooth type is supplied here. [Analyticity of regular functions, §2.2](https://arxiv.org/pdf/0711.2699v5#page=10)

There is a stronger coordinate construction. If every transition is the restriction of a quaternionic Möbius map and the atlas compactifies by the prescribed end chart, the closed simply connected \(M\) has a developing local diffeomorphism to \(\mathbb H P^1=S^4\). Compactness makes it a covering, hence a diffeomorphism. This proof requires the Möbius atlas on the whole manifold. The shear calculation shows how much more freedom remains when continuing one real curvature. [Schoen and Yau, §1, pp. 49–50](https://math.jhu.edu/~js/Math646/schoen-yau.conformal.pdf#page=3) · [Project developing-map argument](../../../../investigations-1/01_chiral_metric_evolution/reviews/E01C_AUDIT_20261122.md)
