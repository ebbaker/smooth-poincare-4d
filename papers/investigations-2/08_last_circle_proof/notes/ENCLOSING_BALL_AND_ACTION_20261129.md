# A boundary action test on a smooth ball containing the zero circle

29 November 2026. For Edward B. Baker III with OpenAI Codex assistance. Lead serving variant and effort unavailable. Working base fe5ddadc2805. B04/B05/B07, with [frozen predictions](../research-progress/REGISTER.md). The contact-type criterion specializes McDuff's Theorem 5.2. The application uses the marked standard end, the smooth type of the inner ball, and the cobordism between its boundary and the end.

## Two spheres with different jobs

Work on the original oriented puncture with its smooth closed form, single transverse circle, pole chart and fixed nonzero end coefficient. Undo the marked cap using its original straight end. Choose a smoothly embedded **closed four-ball** $B$ in the core with $Z$ in its interior and boundary $H$ away from the fixed cap and attaching collar. The form is positive on a full neighborhood of $H$ and everywhere outside $B$. A ball containing $Z$ exists. The circle in the simply connected core is ambiently isotopic into a coordinate ball by the parametric dimension count in [E04](E04_FRAMED_DISK_20261129.md). Taking an inverse image of a slightly larger ball supplies $B$. Its boundary geometry is uncontrolled. The large round sphere in the original Euclidean end has known contact geometry. The smooth type of its enclosed compact core is precisely the difficulty.

Write $\omega$ for the original form and choose a global primitive $\alpha$ on the puncture. Orient $H$ looking out of $B$. For any positive smooth volume form $v$ on $H$, let $\iota_Xv=\omega|_H$. The nowhere zero field $X$ generates the positive characteristic line. Its flow $\Phi$ preserves $v$. Put $g=\alpha(X)$. For a $\Phi$-invariant probability measure $\mu$, the integral $\int g\,d\mu$ is unchanged by $\alpha\mapsto\alpha+df$. On a sphere every other primitive on a collar differs by an exact form. The volume measure has positive total action,
\[
 \int_H g\,v=\int_H\alpha\wedge\omega=\int_B\omega\wedge\omega>0 .
\]
This identity tests one invariant measure. A closed orbit on the same boundary can have negative action.

## From a finite-time bound to an outward contact form

The following three conditions on this one $H$ are equivalent.

1. Every invariant probability has strictly positive action.
2. For some finite $T>0$, the minimum on $H$ of $G_T(x)=T^{-1}\int_0^T g(\Phi_t x)\,dt$ is positive.
3. There is a primitive of the ambient $\omega$ on a collar whose Liouville vector field points strictly out of $B$.

If condition 2 fails, choose starting points with averages at most zero at integer times tending to infinity. A weak limit of the corresponding empirical probabilities is invariant. The error against a continuous test over a fixed time shift is at most twice the absolute shift times the supremum norm divided by $T$. The limit has action at most zero. For the constructive implication take
\[
 f_T(x)=T^{-1}\int_0^T(T-t)g(\Phi_t x)\,dt .
\]
Integration by parts gives $Xf_T=G_T-g$. Extend $f_T$ smoothly to a collar. There $d(\alpha+df_T)=\omega$ and its primitive evaluates on $X$ as $G_T>0$. If $\iota_Y\omega=\alpha+df_T$, the restriction of $\iota_Y(\omega^2/2)$ is $(\alpha+df_T)\wedge\omega=G_Tv>0$, giving outward transversality. Conversely an outward primitive has a positive minimum on $X$, and invariant measures annihilate derivatives along $X$. McDuff's structural-boundary test gives the intrinsic contact-type criterion. Here the orientation is fixed and the finite-time formula specifies an observable. [McDuff, §5, Theorem 5.2 and Note 5.3](https://www.numdam.org/article/AIF_1987__37_1_107_0.pdf)

For a quantitative test fix a Riemannian metric on $H$, a time $T$ and a net of intrinsic covering radius $a$. If $\|dg\|\le K$ and $\|\nabla X\|\le L$, then a Lipschitz bound for $G_T$ is $K(e^{LT}-1)/(LT)$, read as $K$ at $L=0$. Differentiate the flow and integrate the derivative bound $e^{Lt}$. If the certified sample errors are $e_j$ (including input, trajectory and quadrature errors), it suffices that
\[
 \min_j(\widehat G_j-e_j)>aK(e^{LT}-1)/(LT).
\]
The samples use one boundary, primitive, vector field and time. The theorem uses exact data. There is no numerical sign assertion on an unknown smooth type.

## Tightness and an endpoint on the same puncture

Take the region $W$ between $H$ and a large standard contact sphere in the straightened end. An outward primitive at $H$ makes $H$ the **negative** end of $W$. The radial primitive makes the outer sphere the positive end. This gives a strong symplectic cobordism. Topologically $W$ is the original homotopy sphere with two smooth parametrized balls removed, namely $B$ and the end ball containing the pole. A parametrized ball has a product shell after shrinking in its own coordinates. Thus Gerig's small-ball convention applies. In particular $W$ is an integral homology cobordism with unique spin-c structure. Gerig records that its three ordinary monopole Floer maps are the identity. Over the field of two elements there is no sign ambiguity. Echeverria's Theorem 1, on the same oriented cobordism read from the negative of its positive end to the negative of its negative end, sends the nonzero standard contact element to the contact element of $H$. Corollaries 2 and 4 give overtwisted vanishing and strong-filling nonvanishing. Hence the inner contact structure is tight. The bounded return also derives the tower calculation from Kronheimer and Mrowka. [Gerig, v3, p. 4](https://arxiv.org/pdf/1905.10938#page=4) · [Echeverria, Theorem 1 and Corollaries 2 and 4](https://arxiv.org/pdf/1808.06564#page=3) · [bounded reading](E06_CONTACT_SPHERE_20261129.md)

Eliashberg's Theorem 2.1.1 identifies the positive tight structure on the parametrized three-sphere with the standard one. For a coorientation-preserving contactomorphism $h$ from the unit sphere to $H$, $h^*((\alpha+df_T)|_H)=k\lambda_0$, where $k>0$ is smooth and $\lambda_0$ is the radial primitive restricted to the unit sphere. Simultaneous complex conjugation reverses the standard contact coorientation if an initial identification reverses it. The radial graph $u\mapsto\sqrt{k(u)}\,u$ pulls back the standard primitive to $k\lambda_0$. Its star-shaped inside is a smooth four-ball, for instance by ambient isotopy of the positive radial graph from the unit sphere. The outward Liouville flows give matching collar primitives $e^t k\lambda_0$. Identify a two-sided collar via the flows, truncate at an inner level, and extend the induced sphere map over the parametrized smooth balls using product collars and extension of a three-sphere diffeomorphism. Pull back the standard positive form on this ball. It equals the original on an open collar, so the exterior, marked projective cap and line, gluing collar, pole chart and residue are all preserved. [Eliashberg, Theorems 2.1.1 and 2.4.1](https://www.numdam.org/item/10.5802/aif.1288.pdf)

The resulting smooth closed positive endpoint gives recognition on this puncture after choosing the compactifying conformal class. Linear interpolation is a path of smooth closed forms fixed outside the filling. Transversality, intermediate near-symplectic rank and a single birth/death model along that path remain uncontrolled. The construction works independently of the topology of the chamber current. [Pole recognition](../../01_chiral_transfer_and_pole_forms/manuscript/chiral_transfer_and_pole_forms.tex)

## A stable obstruction near a thin tube

Write $N^2=\rho^2+z^2$, $f=N^2/2-3z^2/2$, $h=z(N^2-z^2)$ and $\omega=dt\wedge df+d\phi\wedge dh$ on the exact tube. Traversing the lifted tube once downstairs identifies $(\phi,z)$ with $(-\phi,-z)$. On $N=R$ away from the poles the boundary orientation is represented by $-dt\wedge d\phi\wedge dz$. A positive characteristic generator is
\[
 X_R=(3z^2-R^2)\partial_t-3z\partial_\phi .
\]
The equatorial orbits at $\phi=0,\pi$ return in one downstairs turn with decreasing $t$. The global primitive restricts to $(P/\ell)dt-fdt-z\rho^2d\phi+df_0$. Their action is $-P+\ell R^2/2$. The projected measure lower bound at any retained $R'>R$ gives $P\ge\ell R'^2/2>\ell R^2/2$. On a sphere agreeing along this orbit with the cooriented tangent data the negative action rules out an outward primitive. The bare tube admits additional closed primitives of nonzero longitudinal period. [Orbit and primitive calculation](../reviews/E05_ORBIT_ACTION_20261129.md)

The simple orbit persists when the boundary moves. In a transverse section at $t=0$ put $\theta=\phi-\phi_0$ near either fixed angle. Over one decreasing traversal with small $z$ the upstairs angular change is $-3\ell z/(R^2-3z^2)$. The deck map gives the actual return
\[
 (\theta,z)\longmapsto\bigl(-\theta+3\ell z/(R^2-3z^2),-z\bigr).
\]
Both eigenvalues at the origin are $-1$, so $\det(I-D\mathcal P)=4$. The simple orbit is nondegenerate. Its double return has eigenvalue $+1$. A sufficiently small $C^2$ graph perturbation of a cooriented boundary on a fixed neighborhood of the whole simple orbit gives a $C^1$-close characteristic field and return on a smaller section. The nondegenerate fixed point persists. Its period integral of the fixed ambient primitive remains negative by continuity. The rest of the sphere can change freely. The permitted neighborhood and margin depend on $R,\ell,P$ and the chosen chart. This obstructs the contact-boundary test in that class of shapes.

On Gerig's matched standard end take a round sphere outside the matching region and inside the cap cut. Its inside is a known smooth ball. The radial primitive is positive on the positive Hopf field, with simple-orbit integral $\pi r^2$. Both the ball identification and action condition hold. The next search therefore needs a sphere that changes the geometry at **both** short equatorial orbits and independently certifies its enclosed ball. [Gerig, Example 1.7](https://arxiv.org/pdf/1905.10938#page=3)

## A restriction on the replacement itself in Gerig's core

Keep the original Gerig form in its matched chart $(z,w)\in\mathbb C^2$, with core factor $\kappa>0$. On the fixed plane $w=0$ it restricts to $\kappa(|z|^2-\epsilon)dA_z$. For a round orbit on that plane at $\sqrt\epsilon<r\le\sqrt{2\epsilon}$ the oriented action is $\kappa\pi r^2(r^2/2-\epsilon)$. More generally on any enclosing smooth ball inside the exact core invariant under $(z,w)\mapsto(z,-w)$, an outer Jordan curve of its fixed-plane slice is a positive characteristic. The outward normal at a fixed point belongs to the fixed plane. Hence the tangent space of the boundary there consists of the planar tangent and the full $w$-plane. The outer curve runs counterclockwise since the coefficient of $dA_w$ there is positive. Its Jordan disk contains the entire radius-$\sqrt\epsilon$ disk and is contained in the radius-$\sqrt{2\epsilon}$ disk. Integrating the planar form over the larger disk gives zero; the omitted annulus has nonnegative density. Thus the action is nonpositive even if the planar slice has holes. [Derivation](E10_GERIG_BALLS_20261129.md) · [independent check](../reviews/E11_GERIG_REPLAY_20261129.md)

For a stronger conclusion consider **any** smooth closed positive endpoint $\Omega'$ equal to the original on a collar and outside the full core ball $B_*=\{|z|^2+|w|^2\le2\epsilon\}$. No symmetry of the intervening deformation or its support is imposed. The difference has a primitive supported in the interior of $B_*$ since $H^2_c(\operatorname{int} B_*)=0$; alternatively, primitives on the ball differ by a closed, hence exact, one-form on the boundary collar. Thus the endpoint has the same zero integral over $\Delta=\{w=0,\ |z|^2\le2\epsilon\}$. In oriented Cartesian coordinates on the two planes write
\[
 \Omega'=a\,dx_1\wedge dx_2+b\,dy_1\wedge dy_2+
             \sum_{i,j=1}^2 A_{ij}\,dx_i\wedge dy_j .
\]
Since $a>0$ at the rim and $\int_\Delta a\,dA_z=0$, $a<0$ somewhere and $a=0$ somewhere in the interior. Positivity is $ab-\det A>0$. At every point of the disk where $a=0$, the mixed matrix must have negative determinant. An invariant endpoint has $A=0$ at every fixed point, hence cannot be positive throughout. This excludes **every invariant positive endpoint with the specified support**, including constructions which never use a contact boundary. A possible nonsymmetric replacement must mix both real normal directions along the zero-level of the planar coefficient. Matching fixes the numerical pole residue throughout; the argument uses no chamber disk and no approximation. The distant standard endpoint on this same control changes the form on a larger region. [Gerig, Example 1.7](https://arxiv.org/pdf/1905.10938#page=3) · [endpoint replay](../reviews/E12_ENDPOINT_REPLAY_20261129.md)
