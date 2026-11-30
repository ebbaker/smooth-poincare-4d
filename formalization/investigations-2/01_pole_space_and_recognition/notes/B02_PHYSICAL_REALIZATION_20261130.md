# From the marked Sobolev norm to the cylinder

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The selected lead retained the B02 decision and integration. The bounded E packets used requested Sol 6.2/ultra. Exact serving settings are unavailable. Baseline `75adc0e35ad12837690af843eb2c7ebb4167f78a`. This is a mathematical derivation. The verification receipt distinguishes the Lean statements from the remaining geometric identifications. [Original conventions](../brainstorm/notes/B02_WEIGHTED_GAUGE_OPERATOR_20261129.md) · [Scientific A1, §§1–2](../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md) · [Weighted operator review](../../reviews/WEIGHTED_OPERATOR_REVIEW_20261129.md)

## Original end and two Hilbert norms

Fix the smooth oriented closed Riemannian four-manifold, the same marked point, unit signed top form, positive orthonormal frame and exponential chart germ. Write $X=M\setminus\{p\}$, $r=|y|^{-1}$ on that germ, $h=r^4g$ everywhere, and $x=y/|y|^2$ there. A single deleted neighborhood goes onto an entire exterior. The complement of the filled neighborhood is compact. Choose $R_0$ inside this coordinate end and put $z=\log(r/R_0)$, $\theta=x/r$.

For every real $\delta$ complete all globally defined compactly supported smooth one-forms on $X$ for the norm
\[
 \|a\|^2=\int_X r^{-2\delta}\bigl(|a|_h^2+r^2|\nabla^h a|_h^2\bigr)r^{-4}dV_h.
\]
Metric compatibility identifies the derivative of the raised potential with the covariant derivative appearing here. Complete the global scalar and negative two-form tests at weight $\delta-1$ for their physical sum-of-squares norm. Compact support, positivity of the measure on open sets and continuity make the integrated form definite on smooth tests. Density in these completions is part of their construction. A test supported across $r=R_0$ contributes its full norm.

On smooth tests $Da=(-\operatorname{tr}_h\nabla a,\sqrt2 P_h^- da)$. In an orthonormal frame Cauchy–Schwarz bounds the square of the trace by $4|\nabla a|^2$. Torsion freeness gives $(da)_{ij}=\nabla_i a_j-\nabla_j a_i$. Summing over $i<j$ gives $|da|^2\le2|\nabla a|^2$. The Hodge projector is orthogonal. Consequently $|Da|^2\le8|\nabla a|^2$ and the defining test action admits a unique bounded extension. Identifying an abstract target completion with measurable bundle sections, or its annihilator with strong exterior solutions, uses further density or regularity arguments.

## The actual metric jet

Write $G(y)$ for the pullback of $g$ in the given compact chart. The pinned exponential Gram theorem and change of frame give $G(0)=I$ and $dG(0)=0$. For $R_x$ the reflection across $x^\perp$, $dI_x=r^{-2}R_x$ for unit inversion $I$. The physical matrix in $x$ is exactly
\[
 H(x)=R_x^\top G(Ix)R_x .
\]
The factor $r^4$ in $h$ cancels the two factors $r^{-2}$ in the pullback. Taylor's formula on a smaller ball gives $|G-I|\le C|y|^2$ and $|dG|\le C|y|$. The bounded angular multiplier $R_x^\top(\cdot)R_x$ has derivative bounded by $C/r$ by homogeneity and compactness of the unit sphere. The product rule gives $|H-I|\le C/r^2$, $|dH|\le C/r^3$. Both estimates are uniform in direction. The physical density is $\rho=\sqrt{\det H}$ in the Cartesian orthonormal coordinates. When using the library's independently chosen model Haar basis, its constant scalar factor multiplies the square root of the determinant in that basis. The determinant change of basis gives precisely $\rho\,d^4x$.

For the higher derivatives, let $t=R^{-1}$, $x=Rw$ with $1/2\le |w|\le2$. In components,
\[
 G(y)-I=\sum_{i,j} y_i y_j\int_0^1(1-s)\partial_i\partial_j G(sy)\,ds.
\]
Substitution of $y=tI(w)$ gives $H(Rw)=I+t^2L(t,w)$ with $L$ smooth up to $t=0$ on the annulus. Every specified finite collection of $w$ derivatives is bounded there uniformly in $t$. The same is true after a smooth operation on $H$ near $I$, including inversion and the positive determinant square root. Each Cartesian derivative costs $1/R$. This gives the all-order estimate in the written comparison. The Lean metric-jet theorem verifies the value and first Cartesian derivative used for the base Sobolev order.

## Physical negative frame and the coefficients of rD

Use the six increasing pairs $01,02,03,12,13,23$. Let $J$ be the usual Euclidean coordinate star and $C(H)$ the matrix of two-by-two minors of $H^{-1}$. The inverted chart has negative signed volume. In these conventions the physical star is $-\rho J C(H)$, and the physical negative projection is $P(H)=(1+\rho J C(H))/2$. Indeed the two-form inner product has matrix $C(H)$, the signed wedge pairing has matrix $-J/\rho$, and $C(H)JC(H)=(\det H)^{-1}J$ by the top exterior power of $H^{-1}$. These identities fix both the sign and the density factor.

Put $E=(e^{01}+e^{23}, e^{02}-e^{13}, e^{03}+e^{12})$ in three columns and use $P(H)E/\sqrt2$ as frame. The top three rows of $P(H)E$ form a matrix $N(H)$ with $N(I)=I_3$. Its inverse stays smooth far out. For wedge input $u$, the coordinates of $\sqrt2P(H)u$ are $2N(H)^{-1}(P(H)u)_{012}$, where the subscript selects the first three *pair* components. At $H=I$ these are $u_{01}+u_{23},u_{02}-u_{13},u_{03}+u_{12}$. The projected three-frame Gram matrix tends to the identity. Its physical squared norm is between one half and twice the squared coordinate norm, including on the chiral output of any smooth potential on $X$. No derivative of this output frame occurs in $D$. Quantitatively the restricted projection differs from the identity on the frozen fibre by at most $\varepsilon=\|*_h-*_0\|/2$. Equal dimensions and $\varepsilon<1$ give an isomorphism with inverse norm at most $(1-\varepsilon)^{-1}$.

In Cartesian covector components the scalar row is
\[
 -H^{ij}\partial_i a_j-\rho^{-1}\partial_i(\rho H^{ij})a_j .
\]
The cofactor and density estimates give $O(r^{-2})$ for the principal error and $O(r^{-3})$ for the zeroth-order coefficient. The chiral principal coefficients in the displayed frame are smooth functions of $H$ and hence differ from their frozen values by $O(r^{-2})$. The exterior derivative is the alternating Cartesian derivative and has zero zeroth-order coefficient. Multiplication by $r$ puts the principal errors in front of
\[
 V_i=r\partial_{x_i}=\theta_i\partial_z+(e_i-\theta_i\theta)\cdot\nabla_{S^3}.
\]
The lower coefficient becomes $O(r^{-2})$ as well. There is no leftover $r^{-1}$ principal error in product coordinates. Any fixed number of cylindrical derivatives obeys the same $O(e^{-2z})$ estimate because the previous rescaled-annulus bounds are uniform. The cylindrical principal fields are smooth bounded sections on the sphere.

## End norm and application boundary

In these Cartesian source and moving target frames the fibre metrics are uniformly comparable to their Euclidean limits. The Christoffel symbols have order $r^{-3}$ by the inverse-metric formula. Thus $r\nabla^h a$ differs from $r\partial a$ by an operator of norm at most $Cr^{-2}|a|$ on the tail. The value term in $W^{1,2}$ controls this in both directions. The radial and tangential pieces of a direction are orthogonal and their squared lengths sum to its squared length. The change of variables $r^{-4}d^4x=dS\,dz$ holds for arbitrary angular energy profiles. For any nonnegative measurable integrand on the puncture and every real $\gamma$, the physical change of variables carries $r^{\gamma-4}dV_h$ exactly to $e^{\gamma z}\rho(e^z\theta)\,dS\,dz$ when $z=\log r$. Multiplying by $\rho$ preserves two-sided bounds. Since $r^{-\delta}=R_0^{-\delta}e^{-\delta z}$, the end domain norm is equivalent to the first-order cylinder norm with exponential weight $-\delta$. Multiplying the output by $r$ changes the target weight from $\delta-1$ to $\delta$ exactly. Patch the two-sided estimates with a smooth cutoff on the overlap and ordinary compact-core norms. Their equivalence on compact tests extends through the identity to equivalent completed spaces. No trace condition enters the overlap.

The direct flat strip proof uses a first-order radial derivative inequality. For a complex homogeneous null field and $F=|a|^2$ at its maximum on the unit sphere, harmonicity gives $\Delta F=2|\nabla a|^2$. The symbol bound gives $4|q|^2F\le3|\nabla a|^2$. The touching radial barrier gives $\Delta F\le 4\operatorname{Re}q(\operatorname{Re}q+1)F$. If $F>0$ these imply $0\le \operatorname{Re}q(\operatorname{Re}q+3)$, contradicting the open strip. The general scalar spherical eigenfunction resolution has a separate statement. [Direct Lean proof](../../../SmoothPoincare/MasterTwo/WeightedScalarResolutionDirect.lean)

To apply Theorem 6.2 one must identify the completed global elliptic operator with this end system, realize its translation-invariant comparison on the same bundles and identify its exceptional set with the pencil test. Lemma 7.1 compares nullspaces across a closed interval that avoids the exceptional set. The two midpoint vanishing proofs need global analysis of the primal and weak adjoint systems. Neither result is invoked by this milestone. [Lockhart–McOwen, §§6–7](https://www.numdam.org/item/ASNSP_1985_4_12_3_409_0.pdf#page=25)
