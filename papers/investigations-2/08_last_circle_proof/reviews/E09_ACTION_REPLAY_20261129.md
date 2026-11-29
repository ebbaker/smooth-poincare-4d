# E09 · Replay of the enclosing contact sphere and its local obstruction

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded request specifies Sol 6.2/ultra and the actual serving variant and effort are unavailable. Checkout fe5ddadc2805. The [request](../research-progress/handoffs/REQUEST_E09_ACTION_REPLAY_20261129.md) has SHA-256 prefix 78fff0afb997 and the [master model input](../../../master-2/notes/TWISTED_CIRCLE_DENSITY_20261127.md) has prefix 65ba47652506. This non-author replay reconstructs the contact and orbit arguments with the marked preparation and the master current and sign data as shared inputs.

**Assessment.** The invariant-measure condition on the boundary of a specified smoothly embedded ball suffices for a positive closed replacement. The exterior Floer input is Gerig's identity assertion for the three monopole Floer maps of a homotopy sphere with two balls removed. The smooth gluing requires matching a whole inward collar, which follows from the contact parametrization and a relative extension of the boundary diffeomorphism. In the exact twisted tube, the simple deck-fixed characteristic has one-turn eigenvalues \(-1,-1\) and strictly negative ambient-primitive action. It obstructs the criterion for sphere boundaries sufficiently close around its entire orbit.

## From invariant measures to a smooth collar primitive

Let \(X=M\setminus\{p\}\) with the prepared exact two-form \(\omega=d\alpha\), symplectic outside its entire zero set and standard in the marked end. Let \(B\subset X\) be a smooth embedded standard closed four-ball in the interior of the uncapped marked core containing the zero set in its interior. Give \(S=\partial B\) the outward boundary orientation. For any smooth positive volume form \(\nu\) there, define the positive characteristic field \(K\) by \(\iota_K\nu=\omega|_{TS}\). It is smooth and nowhere zero, since restriction of an ambient symplectic form to a hyperplane has rank two. Let \(\Phi_t\) be its flow on the compact \(S\), and put \(F=\alpha(K)|_S\).

Suppose \(\int_S F\,dm>0\) for every flow-invariant Borel probability measure \(m\). Invariant probabilities are a nonempty weakly compact set. Time averages of a point have limit points by compactness, and shifting a time interval by a fixed amount changes their pairings against a bounded function by a quantity tending to zero. Since \(F\) is continuous, its minimum average over this set is some \(\delta>0\). For every sufficiently large \(T\),
\[
 F_T(x)=\frac1T\int_0^T F(\Phi_t(x))\,dt>\delta/2
 \qquad (x\in S).
\]
Indeed, points \(x_j\in S\) and times \(T_j\to\infty\) with \(F_{T_j}(x_j)\le\delta/2\) would give an invariant empirical limit with average at most \(\delta/2\).

For such a finite \(T\), the function
\[
 g_T(x)=\frac1T\int_0^T (T-t)F(\Phi_t(x))\,dt
\]
is smooth and \(Kg_T=F_T-F\) by integration by parts. Extend \(g_T\) to a smooth function on a two-sided collar, and extend with a cutoff supported there when using a global primitive on the exterior. Then \(\lambda=\alpha+dg_T\) on the collar satisfies \(d\lambda=\omega\) and \(\lambda(K)>0\) on \(S\). The associated Liouville field \(U\) obeys
\[
 \iota_U(\omega^2/2)|_{TS}=\lambda\wedge\omega|_{TS}
 =\lambda(K)\nu>0.
\]
Thus it is outward for \(B\). Conversely, a primitive near \(S\) with this sign restricts to \(\alpha+dg\) on \(S\) because \(H^1(S;\mathbb R)=0\). Every invariant measure integrates \(Kg\) to zero, by differentiating invariance of \(\int g\circ\Phi_t\,dm\). The contact sign therefore implies the stated measure condition as well.

## The exterior cobordism makes this contact sphere tight

Choose the outer sphere \(S_\infty\) in the exact marked standard end, prior to capping, outside \(B\). Its outside in \(M\), together with \(p\), is the original coordinate ball truncated at that radius. Let \(W\) be the compact region between \(S\) and \(S_\infty\). The form on \(W\) is symplectic since all zeros lie inside \(B\). The Liouville collar at \(S\) points into \(W\), and the standard radial Liouville field at \(S_\infty\) points out of \(W\). These are strong collars since \(\mathcal L_U\lambda=\lambda\) and \(\mathcal L_U\omega=\omega\), with the corresponding identities on the standard end. The exact primitive on \(W\) can agree with the prescribed primitives on both collars by exact adjustments there, since both boundaries are spheres. Thus \(W\) is a strong symplectic cobordism from \((S,\ker(\lambda|_{TS}))\) to \((S_\infty,\xi_{\rm std})\), with \(\partial W=(-S)\sqcup S_\infty\).

As a smooth manifold \(W\) is \(M\) with two disjoint open standard balls removed. In particular \(H^2(W;\mathbb Z)=0\), by the cohomology sequence of the pair and excision, so the canonical symplectic spin\(^{c}\) structure is the unique one. If a small inner ball is used to apply the Floer input, the disk theorem takes the given inner embedded ball to that small ball by a compactly supported ambient diffeomorphism of the interior of the outer ball's complement. Extension by the identity fixes the outer ball. This diffeomorphism identifies the cobordisms for Floer theory. The subsequent replacement uses the original marked ball. [Gerig, arXiv:1905.10938v3, Theorems 1.2–1.3](https://arxiv.org/pdf/1905.10938v3#page=1) · [Palais, *Extending diffeomorphisms*, Proc. AMS 11 (1960), Theorem B and Corollary 1, p. 276](https://doi.org/10.1090/S0002-9939-1960-0117741-0)

Echeverria's Theorem 1 uses the tilde flavor with \(\mathbb F_2\) coefficients. With \(\xi=\ker(\lambda|_{TS})\), it gives
\[
 \widetilde{HM}(W^\dagger,\mathfrak s_\omega)c(\xi_{\rm std})=c(\xi),
 \qquad W^\dagger\colon -S_\infty\longrightarrow -S.
\]
The turned-around cobordism has the same four-dimensional orientation, with incoming and outgoing roles interchanged and the three-dimensional orientations reversed. Gerig's p. 4 assertion gives the identity in all three flavors for the doubly punctured homotopy sphere, so it applies in the tilde flavor to this unique spin\(^{c}\) summand. Identifying the negative oriented end spheres with oriented copies of \(S^3\) is harmless for nonvanishing. The standard contact class is nonzero and the overtwisted class vanishes. Therefore \(\xi\) is tight. This replay imports Gerig's map statement. The companion E06 calculation obtains injectivity directly from the homology cobordism and the Floer exact sequence. Both inputs apply to the twice-punctured smooth homotopy sphere without a product identification. [Gerig v3, p. 4](https://arxiv.org/pdf/1905.10938v3#page=4) · [Echeverria, Algebr. Geom. Topol. 20 (2020), pp. 1797, 1800–1801, Theorem 1 and Corollaries 2 and 4](https://msp.org/agt/2020/20-4/agt-v20-n4-p06-p.pdf#page=3) · [E06 direct Floer calculation](../notes/E06_CONTACT_SPHERE_20261129.md)

## The star-shaped filling extends the given collar on the original ball

The tight-sphere theorem gives an isotopy of cooriented contact structures to the standard one. For a smooth family of positive defining forms \(\lambda_t\), the field \(V_t\in\ker\lambda_t\) solving \((\iota_{V_t}d\lambda_t)|_{\ker\lambda_t}=-\dot\lambda_t|_{\ker\lambda_t}\) integrates to a coorientation-preserving contactomorphism \(h\colon S^3\to S\). Write \(h^*(\lambda|_{TS})=f\lambda_{\rm std}|_{S^3}\) with \(f>0\), where \(\lambda_{\rm std}=\tfrac12\sum_{j=1}^2(x_j\,dy_j-y_j\,dx_j)\) on \(\mathbb C^2\). Use the Liouville flow coordinate \(s\), with \(s=0\) at \(S\), positive outward and negative on the inner collar. In these coordinates \(\lambda=e^s\lambda|_{TS}\). The map
\[
  (s,h(\theta))\longmapsto e^{s/2}\sqrt{f(\theta)}\,\theta
\]
pulls \(\lambda_{\rm std}\) back to \(\lambda\) on the whole collar. The factor \(\sqrt f\) follows from quadratic scaling, and the radial derivative contributes zero since the primitive annihilates radial vectors. Thus the exact collar agrees with that of the star-shaped domain \(D_f=\{r\theta:0\le r\le\sqrt{f(\theta)}\}\), with the \(s<0\) side mapping inward. This domain is a smooth standard ball. For an explicit smooth diffeomorphism from the unit ball, fix \(0<m<\min\sqrt f\), and replace a radial coordinate \(r\) by \(mr+\kappa(r)(\sqrt f-m)\) for a smooth nondecreasing \(\kappa\) equal to zero near zero and one near one. The radial derivative is at least \(m\) and the map is linear near the origin. [Eliashberg, Ann. Inst. Fourier 42 (1992), §2.1, Theorem 2.1.1](https://aif.centre-mersenne.org/item/10.5802/aif.1288.pdf#page=6)

The induced oriented boundary map \(S\to\partial D_f\) extends to a diffeomorphism \(B\to D_f\) by the extension theorem for oriented diffeomorphisms of \(S^3\). An extension agreeing with the displayed map on a smaller inner collar follows by relative collar uniqueness. After an initial extension, compare the prescribed collar and its image collar in \(D_f\) with the same boundary parametrization. Interpolate their generating inward vector fields on a common smaller collar. The interpolated fields still point inward and their flows give an isotopy of collars fixing the boundary. Extend its generator with a cutoff to an ambient isotopy of \(D_f\) relative to its boundary. Composing with the initial extension realizes the full prescribed inward germ. This uses that \(B\) is already a specified smooth standard ball. [Gerig v3, Theorem 1.2](https://arxiv.org/pdf/1905.10938v3#page=1) · [Eliashberg, Theorem 2.4.1](https://aif.centre-mersenne.org/item/10.5802/aif.1288.pdf#page=8)

Pull \(d\lambda_{\rm std}\) back by this extension on \(B\) and retain \(\omega\) off \(B\). The forms coincide on an entire collar of \(S\), giving a smooth positive closed endpoint on the same puncture. The change is supported in the interior of \(B\), so it leaves the cap and pole germ fixed and its closed-form difference is exact with compact support in \(\operatorname{int}B\), since \(H^2_c(\operatorname{int}B;\mathbb R)=0\). Affine interpolation gives a fixed-class path of closed forms whose changes are supported inside \(B\). Its intermediate positivity and near-symplectic genericity would need separate arguments. Contact positivity on an enclosing sphere is the unresolved existence premise of this route.

## The simple downstairs orbit persists under local shape changes

In the exact retained tube use \(\rho^2=N^2-z^2\), \(f=(\rho^2/2)-z^2\) and \(h=z\rho^2\), with the deck map \((t,\phi,z)\mapsto(t+\ell,-\phi,-z)\). Work on \(N=R\) near the equator, with \(R<R_{\rm exact}\) and a larger retained exact tube. Its outer orientation has volume form \(-R\,dt\wedge d\phi\wedge dz\), and the restricted two-form and positive characteristic are
\[
  \bar\omega|_{N=R}= -3z\,dt\wedge dz+(R^2-3z^2)\,d\phi\wedge dz,\qquad
  K=-(R^2-3z^2)\partial_t/R-3z\partial_\phi/R.
\]
For small \(z\), parameterize one turn by \(t\) decreasing by \(\ell\), during which \(z\) is constant and \(\phi\) changes by \(-3\ell z/(R^2-3z^2)\). At the fixed meridians \(\phi_0=0,\pi\) write \(q=\phi-\phi_0\) locally and identify the end section by the deck map. The return and its derivative are
\[
  (q,z)\longmapsto\left(-q+\frac{3\ell z}{R^2-3z^2},-z\right),
  \qquad
  D\mathcal P(0,0)=\begin{pmatrix}-1&3\ell/R^2\\0&-1\end{pmatrix}.
\]
Both eigenvalues are \(-1\), so \(D\mathcal P-I\) is invertible. For two turns the deck signs cancel and the matrix has diagonal \(1,1\) and upper-right entry \(-6\ell/R^2\).

The model primitive \(\beta=-f\,dt-h\,d\phi\) is smooth and deck invariant, with \(\bar\omega=d\beta\) and \(\beta|_Z=0\). In the tube the chosen ambient primitive has \(\alpha=\beta+(P/\ell)dt+dF_0\) with \(P=\int_Z\alpha\). The uncapped and capped forms agree on the compact core, and that core has \(H^1=0\), so the period is the same for the uncapped primitive and the cap-complement one. At either fixed orbit \(\gamma\) the positive direction is negative \(t\) and the action is \(\int_\gamma\alpha=\ell R^2/2-P\). To check strictness using the actual current, push it to the cylinder \((t,N)\) on compact punctured annuli. The pushforward is closed and its coefficient is the degree \(+1\) on a regular meridian, so the coefficient stays one throughout the open cylinder. The evaluation of \(\bar\omega\) on its positive unit tangent is \(\sqrt{N^2+3z^2}\), and \(Ndt\wedge dN\) has flat comass \(N\). Integrating with cutoffs gives \(P\ge \ell(R')^2/2\) for every \(R<R'<R_{\rm exact}\). This proves strictly negative action at \(R\). [Master model and signed current](../../../master-2/notes/TWISTED_CIRCLE_DENSITY_20261127.md#the-current-and-its-sign)

Suppose a smooth sphere boundary has a sheet that is a sufficiently \(C^2\)-small graph over a neighborhood of the entire simple orbit with the same outward coorientation. Pull back its positive characteristic to the model neighborhood, using a smoothly chosen volume form. The return map on a small transverse disk is \(C^1\)-close. The fixed point continues, by invertibility of \(D\mathcal P-I\) and the local persistence of a nondegenerate zero under \(C^1\) perturbation. Its trajectory stays in the chosen neighborhood by continuous dependence over one circuit. The orbit with its positive orientation is close in \(C^1\) after rescaling the period, so its integral of the fixed ambient \(\alpha\) remains negative. The normalized orbit measure then has negative average since its period is positive. Changes elsewhere on the sphere boundary do not enter this local argument.

For a primitive defined near the entire perturbed \(S^3\), its difference from the ambient primitive is closed and restricts to an exact one-form on that sphere. Its period on the continued orbit is therefore fixed. A primitive defined only in a neighborhood of the orbit, or near a tube boundary with a nontrivial \(dt\) period, can change this value. Thus the obstruction invokes the topology of the whole boundary or a fixed ambient primitive. It excludes outward contact for these nearby shapes. The filling implication still allows a different enclosing sphere whose positive characteristic averages all pass the test.
