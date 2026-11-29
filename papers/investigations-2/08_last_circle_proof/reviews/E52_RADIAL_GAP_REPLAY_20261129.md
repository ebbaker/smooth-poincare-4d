# LCP-E52 · Independent replay of the Lagrangian radial obstruction

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen E52 request][request] (`b76f571b1a88`) specifies bounded non-author GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable. Checkout `7d7a0b949290` with [E48's fixed strip][strip] (`4a5b97c4a963`) and the [round 28 weak-sign extension][register]. The construction below was reconstructed independently of E51. Angular periods are \(2\pi\), the symplectic convention is \(d(P\,d\theta+Q\,d\phi)\), and the boundary orientation is outward.

**Verdict.** Every smooth admissible graph in the E48 strip with the prescribed constant axial germs fails to admit a primitive with everywhere nonnegative evaluation on the positive characteristic. This includes unrestricted angular dependence and every smooth exact gauge. The obstruction uses two full action tori in an auxiliary standard symplectic filling of the annulus. It persists under a relative ambient symplectic identification preserving the axial germs and the strict containment and exclusion margins. A pointwise trace bound alone does not establish such an identification.

## A common symplectic domain for all graphs

Take the untapered E44 primitive on \(1/4<t\), including the whole E48 strip. The exterior taper, if used, starts above \(17/8\) and plays no role here. In the notation \(x=|W|^2\) on the original unit sphere, set
\[
 P=(1-x)(t-1/4+5x/4),\qquad Q=x(1+t+5x/4).
\]
The action map to standard symplectic \(\mathbb C^2\) is
\[
 (t,Z,W)\longmapsto
 \bigl(\sqrt{2(t-1/4+5x/4)}Z,\ \sqrt{2(1+t+5x/4)}W\bigr).
\]
It is smooth on both axes because the square-root arguments stay positive. The pullback of the smooth standard radial primitive is exactly \(P\,d\theta+Q\,d\phi\). Thus the full differential is invertible everywhere, also at the axes, because the pulled-back symplectic form has volume \((1+t)dt\wedge v\), with \(v=\beta_0\wedge d\beta_0\). Away from the axes, let \(u=P+Q=t-1/4+(5/2)x\). At fixed \(u\),
\[
 Q=ux+\tfrac54 x(1-x),\qquad
 \left.\partial_xQ\right|_u=u+\tfrac54-\tfrac52 x=1+t.
\]
This is positive on the full allowed \(x\)-interval at that \(u\). The action map is injective there, since it preserves the two angles where they are defined. At \(Q=0\) one has \(x=0\) and \(P=t-1/4\); at \(P=0\) one has \(x=1\) and \(Q=t+9/4\). Each axis thus has the correct smooth one-to-one continuation. The image of the open-torus region sits in the positive quadrant of \(T^*T^2\) with primitive \(\lambda_0=P\,d\theta+Q\,d\phi\).

Use any fixed inner level \(t_{\rm fill}\in(1/4,3/8)\), for example \(5/16\). The toric phase of \(P+iQ\) on that level is strictly increasing from \(0\) to \(\pi/2\), since the constant-level evaluation \(P Q_x-Q P_x\) is positive by the [E44 computation][collar]. The image bounds a smooth strictly star-shaped domain in standard \(\mathbb C^2\). For every level \(t>1/4\), the radial Liouville vector of the target satisfies
\[
 dt(Y_0)=\frac{P Q_x-QP_x}{1+t}>0.
\]
Indeed the action determinant of the \(t,x\) derivatives is \(1+t\). This verifies that the higher levels belong to the exterior sheet of the filled domain and that the entire action strip adjoins it. Fill the inner level by this standard symplectic domain. For any admissible graph \(t=h(x,\theta,\phi)\), its bounded domain \(D_h\) is the inner fill and the region between \(t_{\rm fill}\) and that graph. This uses a smooth embedding of the full \(S^3\), including the axes, and holds regardless of the graph's derivatives or angular dependence. Only an auxiliary filling of the model strip is used.

The lower wall is \(l=3/8+(13/8)\rho(x)\) and the upper wall is \(u_{\rm wall}=l+1/8\), with \(\rho(3/8)=1\) and \(\rho(1/4)=0\). On the diagonal of the action quadrant,
\[
 P-Q=(1-2x)t-\tfrac14+\tfrac12x-\tfrac52x^2=0 .
\]
Direct substitution gives the following full Lagrangian tori.

| Torus | \(x\) | \(t\) | \(P=Q\) | Position for every admissible graph |
| --- | --- | --- | --- | --- |
| \(L_+\) | \(3/8\) | \(53/32\) | \(75/64\) | Inside, since \(l(3/8)-t=11/32\) |
| \(L_-\) | \(1/4\) | \(9/16\) | \(15/32\) | Outside the closed domain, since \(t-u_{\rm wall}(1/4)=1/16\) |

Each torus contains all angle pairs, and the strict height gaps give open neighborhoods of the whole tori contained and excluded, respectively, uniformly over the family of graphs. The period vectors of the canonical primitive on the two tori are \(2\pi(P,Q)\). Fiber dilation by \(r=2/5\) takes \(L_+\) to \(L_-\).

## Weak outward flow with an arbitrary exact gauge

Suppose a candidate primitive on the graph has nonnegative evaluation on the positive characteristic. Since the graph is an \(S^3\), the primitive is \(\lambda_0|_{\partial D_h}+df\) for a smooth function \(f\) on the graph, using the smooth standard primitive at the axes. On the prescribed constant germ \(t=7/16\) at each axis, the characteristic fixes \(x\), and the inherited primitive is strictly positive. Multiply \(f\) by a smooth cutoff \(\chi(x)\) which is zero near the axes and one elsewhere, with its two transition bands inside these germs. On each transition band \(X\chi=0\). The new evaluation is exactly the convex combination of the old and inherited evaluations with weights \(\chi,1-\chi\). It stays nonnegative, and agrees with the inherited positive evaluation near the axes. The cutoff places no bound on the size of the original function or its derivatives.

Extend this cutoff function from the graph to a smooth function \(F\) compactly supported in the open-torus chart, then by zero to \(T^*T^2\) and to the filled standard \(\mathbb C^2\). For example, in the chart take the function constant on short vertical segments about the graph where its graph support is compact, and use a smooth vertical cutoff. The support is a compact subset of \(P,Q>0\), so the extensions agree and have no axial singularities. Define \(X_F\) by \(\iota_{X_F}d\lambda_0=-dF\) and \(Y=Y_0-X_F\). Then \(\iota_Y d\lambda_0=\lambda_0+dF\), and
\[
 (\iota_Y (d\lambda_0)^2/2)|_{\partial D_h}
     =(\lambda_0+dF)|_{\partial D_h}\wedge d\lambda_0|_{\partial D_h}
\]
is a nonnegative multiple of the outward boundary volume. Therefore \(-Y\) is weakly inward on the graph. The negative flow preserves the closed domain. To check the weak case, take a smooth signed distance \(b\) near the boundary with \(b>0\) outside. On \(b=0\) one has \((-Y)b\le0\), so smoothness and compactness give \((-Y)b\le Cb\) for sufficiently small \(b>0\) by comparison along the outward normal segments. The positive part of \(b\) along a hypothetical outward crossing then has derivative bounded above by \(C b_+\) almost everywhere and starts at zero. Grönwall prevents crossing.

The field \(Y\) is complete in both ambient descriptions, as it is radial plus a smooth compactly supported field. Each axis is invariant in the standard model, and \(P=0,Q=0\) are invariant in the cotangent model, since the field is radial near them. Uniqueness prevents a point in the interior positive quadrant from reaching either axis in finite time. Thus the inward trajectory of each point of \(L_+\) stays inside the closed \(D_h\) and in the free torus chart of the filled domain. It need not stay in the original height strip.

## The compact Hamiltonian comparison and intersection

Write \(\psi_s\) for the flow of \(Y\) and \(\delta_c\) for fiber dilation by \(c>0\) on \(T^*T^2\). The map
\[
 H_s=\delta_{e^s}\circ\psi_{-s},\qquad
 0\le s\le S=\log(5/2),
\]
starts at the identity. Differentiation cancels the two radial terms, leaving the vector field \((\delta_{e^s})_*X_F\) composed with \(H_s\). As \(\delta_c^*d\lambda_0=c\,d\lambda_0\), its Hamiltonian is \(e^s F\circ\delta_{e^{-s}}\). Over this finite interval all its supports lie in the compact union of \(\delta_{e^s}\operatorname{supp}F\), which is separated from both axes. The fixed conjugation \(\delta_r H_s\delta_{1/r}\), \(r=2/5\), is again a compactly supported smooth Hamiltonian isotopy. Its final map takes \(L_-\) to \(\psi_{-S}(L_+)\). The latter is contained in the closed \(D_h\) and hence disjoint from \(L_-\).

Translation by the closed constant one-form with both coefficients \(15/32\) identifies \(L_-\) with the zero section. It is a symplectomorphism of the full cotangent bundle and conjugates the constructed Hamiltonian path to another one with fixed compact support. The zero-section intersection theorem now gives a contradiction. In the primary paper, Laudenbach and Sikorav specify in §1.1 a smooth time-dependent Hamiltonian with support in one fixed compact subset of the cotangent bundle of a closed base. Their §1.2 theorem and Corollary 1 give nonempty intersection for such an image of the zero section, including possibly nontransverse endpoints. This applies directly with base \(T^2\), after rescaling the finite time interval to \([0,1]\). No torus exactness in \(\mathbb C^2\), equality of torus components along the path, or transverse intersection is required. [Laudenbach–Sikorav, pp. 349–350, §1 and Corollary 1][primary] · [Publisher record][doi]

This contradicts even a globally nonnegative smooth characteristic primitive. The conclusion is about attainment by a smooth gauge. It does not determine whether the infimum over invariant probabilities is strictly negative on every graph or can be zero for some graph.

## Perturbations with a relative symplectic identification

The argument applies to any smooth bounded domain in the standard model that has these two strict torus separations and the prescribed positive toric neighborhoods at the two axes. It uses the graph hypothesis only to obtain those facts. In particular one may transport a genuine perturbation back by a symplectomorphism that is the identity near the axial germs and moves both tori by less than their uniform separation from the allowed graph boundaries. The transported boundary still has the required axis neighborhoods and torus positions even if it has ceased to be a graph.

A sufficient measured situation is a closed perturbation which, in the actual identified collar and its standard auxiliary fill, is \(da\) for a compactly supported smooth one-form \(a\) vanishing near the axes and the seams of the identification. In Euclidean target norms, assume \(\|da\|_{\rm op}<1/2\), where the standard symplectic form has least singular value one. Along \(\omega_s=d\lambda_0+s\,da\), the relative Moser field given by \(\iota_{V_s}\omega_s=-a\) has norm at most \(2\|a\|_\infty\), has compact support, and fixes the axial neighborhoods. If \(2\|a\|_\infty\) is less than the common metric clearance of the two tori, its time-one map has the required small displacement. These statements require an ambient symplectic chart with auxiliary filling or a relative identification on the pertinent region. A pointwise bound on the boundary two-form alone controls neither the relative primitive and axis conditions nor the two transported Lagrangian action tori. This replay supplies no unconditional stability assertion for such trace perturbations and no realization on the original Gerig sphere, an actual chamber current, or arbitrary smooth type.

[request]: ../research-progress/handoffs/REQUEST_E51_E52_LAGRANGIAN_RADIAL_GAP_20261129.md
[register]: ../research-progress/REGISTER.md
[strip]: E48_PHASE_REPLAY_20261129.md#explicit-reversed-pair-on-an-actual-collar
[collar]: E44_TORIC_ENTRY_CHALLENGE_20261129.md#actual-exact-collar-and-finite-width-to-the-standard-exterior
[primary]: https://www.academia.edu/11465445/Persistance_dintersection_avec_la_section_nulle_au_cours_dune_isotopie_hamiltonienne_dans_un_fibr_cotangent
[doi]: https://doi.org/10.1007/BF01388807
