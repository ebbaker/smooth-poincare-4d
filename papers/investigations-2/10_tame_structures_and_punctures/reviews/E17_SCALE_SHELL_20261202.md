# TAM-E17 · Independent replay of the scale-covariant shell

2 December 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance by a helper who did not write E06. The [assignment](../research-progress/handoffs/REQUEST_E16_E17_E18_20261202.md) requested `gpt-6.2-sol`/ultra. The available runtime identification is GPT-6, with exact variant and effort unavailable. Baseline `273b32711d0171b65d4b7fadfbbd292b512460f5`. The activated working versions inspected were the [final E06 note](../notes/E06_SCALE_SHELL_20261202.md) (SHA-256 prefix `3eb099dc6691`), [code](../numerics/e06_scale_shell.py) (`e3c2f0420e61`), and [run record](../numerics/e06_run.txt).

**Disposition.** Replayed at the stated scope. For a smooth primitive on the Euclidean annulus and a fixed orthogonal positive $J_0$, the proof gives the claimed cap for a pointwise positive $c(r)$ when $\log(b/a)>(\Lambda/2)\log(2+4\pi\Lambda^2)+6\Lambda^2$. The signs, both cutoff bounds and equality of the full primitive on the outer collar check. No doubling assumption is used. The local argument is a replayed project theorem. Recognition on a marked exterior uses the imported relative splitting theorem.

## Radial comparison

Write $F=dr\wedge p(r)+B(r)$ in unit-sphere angular coordinates, with $p(r)(u)=rF_{rn}(n,u)$ for $u\perp n$. The equation $dF=0$ gives $\partial_rB=d_{S^3}p$. In QAF Lemma 3.1 the homotopy integral $K_gB=\int_0^1 g_t^*(\iota_{L_gx}B)\,dt$ uses $g_t=\exp(tL_g)$. The principal skew logarithm $L_g$ has norm at most $\pi$ off the Haar-null locus of rotations with eigenvalue $-1$. The rotation average of a tangent two-form is zero by $SO(3)$ isotropy. Averaging $dK_gB=g^*B-B$ therefore gives the primitive with the negative average sign and norm at most $\pi a\Lambda c(a)$. Smoothness follows from uniform bounds on sphere derivatives of the integrands. Pull the primitive back from $S_a$, add $\int_a^r p(s)\,ds$ and use zero radial component. Evaluating this primitive $A_b$ on a physical unit tangent divides the angular value by $r$, giving the factors $a/r$ and $s/r$ in E06 equation (1). The radial integral has the outward plus sign. [QAF Lemma 3.1](../../08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex) · [Original QAF Proposition 8.5](../../08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/rigidity_and_tameness.tex)

On the unit oriented sphere, the outward frame $(J_0n,e,J_0e)$ has $d\alpha(e,J_0e)=1$ and $\alpha(J_0n)=1/2$. For the normalized angular action $P=\operatorname{avg} A_b(J_0n)$, Stokes on the sphere yields
$$
 P=\frac{1}{\operatorname{vol}S^3}\int_{S^3}A_b\wedge d\alpha
  =\frac{1}{\operatorname{vol}S^3}\int_{S^3} j_r^*F\wedge\alpha
  =\tfrac12 r^2\operatorname{avg}F(e,J_0e).
$$
Differentiation gives $P'=r\operatorname{avg}F(n,J_0n)$, with the angular measure fixed on the unit sphere. Thus $r^2c/2\le P\le\Lambda r^2c/2$ and $rc\le P'\le\Lambda rc$. Combining the lower bound on $P'$ with the upper bound on $P$ proves $P'\ge2P/(\Lambda r)$. For a physical unit tangent $u$ the pointwise comparisons are
$$
 sF_{sn}(n,J_0n)\ge P'(s)/\Lambda,\qquad
 s|F_{sn}(n,u)|\le\Lambda P'(s).
$$
These comparisons supply the radial integral estimates directly. The profile $c=r^{-2}$ has a logarithmically divergent radial budget on its own. For an actual tame closed form it would give $1/2\le P\le\Lambda/2$ and contradict the proven growth on a sufficiently long shell.

## Constants, cap and literal matching

Put $N=2+4\pi\Lambda^2$ and $r_4=aN^{\Lambda/2}$. The growth gives $P(r)\ge NP(a)$ for $r\ge r_4$. The inner trace cost is at most $2\pi\Lambda P(a)/r$. The signed Hopf component is therefore at least $[P(r)-(1+2\pi\Lambda^2)P(a)]/(\Lambda r)\ge P(r)/(2\Lambda r)$. The physical norm is at most $\Lambda[P(r)+(2\pi-1)P(a)]/r\le2\Lambda P(r)/r$. For $v=xn+yJ_0n+w$ and $\rho^2=x^2+y^2$, the cross term from $dr\wedge A_b$ has argument $xJ_0w+yw$, of length $\rho|w|$. The lower bound after completing the square is $-2\Lambda^3P(r)|w|^2/r$, since
$$
 \frac{\rho^2}{2\Lambda}-2\Lambda\rho|w|
 =\frac{(\rho-2\Lambda^2|w|)^2}{2\Lambda}-2\Lambda^3|w|^2.
$$

The profile $P_*(r)=\int_0^r s f(s)\,ds$ below $a$ is smooth across $a$ by choosing its derivative to agree with $P'$ near $a$ and matching its value there. The preliminary integral is at most $c(a)a^2/4+2\Lambda c(a)a^2/(32\Lambda)=5c(a)a^2/16$. Since $P(a)\ge c(a)a^2/2$, the missing amount is strictly positive and can be supplied by a nonnegative interior bump. Throughout the cap $f\ge c(a)/2$, so $P_*/r^2\ge c(a)/4$ and $P_*'/(2r)\ge c(a)/4$. Near zero $4\Lambda P_*\alpha=\Lambda c(a)\lambda_0$, which is smooth in Cartesian coordinates. The smooth continuation of $P'$ left of $a$ is supplied by the neighborhood smoothness of the exterior primitive and satisfies the needed one-sided bounds by continuity from $P'(a)/a\in[c(a),\Lambda c(a)]$.

The normalized smooth step on logarithmic radius has $S'(t)\le2$. With $x=2t-1$, substituting $\cosh^2(2x/(1-x^2))\ge1+4x^2/(1-x^2)^2$ bounds the derivative by $2/(1+x^2)$. The log widths $2\Lambda^2$ and $4\Lambda^2$ give $r\eta'\le1/\Lambda^2$ and $r|\psi'|\le1/(2\Lambda^2)$. In $d(k\alpha)$ the radial complex plane has coefficient $k'/(2r)$, since $\alpha(J_0n)=1/(2r)$ on a physical unit vector. The horizontal plane has coefficient $k/r^2$. There are no mixed terms.

| Region | Lower bound for the taming quadratic form divided by $\lvert v\rvert^2$ |
| --- | --- |
| $0\le r<a$ | $\Lambda c(a)$ |
| $a\le r\le r_4$ | $2\Lambda c(r)$ from the cap |
| $r_4\le r\le r_5$ | $\Lambda c(r)$, since the horizontal loss is at most $2\Lambda P/r^2$ and the cap contributes $4\Lambda P/r^2$ horizontally and $2\Lambda P'/r$ radially |
| $r_5\le r\le r_6$ | $c(r)/2$, since the decreasing-cutoff loss is at most $P/(\Lambda r^2)\le c(r)/2$ |
| $r_6\le r\le b$ | $c(r)$ from the original curvature |

The closed one-form $A_e-A_b$ on the shell is $df$ because $H^1(S^3;\mathbb R)=0$. The exact correction $d[(1-\psi)f]$ extends by zero at $r_5$ since the cutoff is flat. For $r\ge r_6$ the preliminary primitive is $A_b$, and the correction gives exactly $A_e$. The strict shell-width inequality leaves an open collar since $r_6<b$. The taming bounds imply nondegeneracy, and interpolation to $\omega_0$ preserves the symplectic orientation. Neither the original exterior primitive nor the gauge function needs a norm bound.

## Numerical replay and controls

For $k=r^6$, the two coefficients are $3r^4$ and $r^4$, and the square is $6r^8d^4x$. Directly, $Q(x)=r^2x$ has $Q^*\lambda_0=r^4\lambda_0=r^6\alpha$, which independently checks the normalization. For $k=r^{1/2}$, the coefficients are $r^{-3/2}/4$ and $r^{-3/2}$. The E06 script was rerun with Python 3.10.0 and NumPy 1.25.1, and stdout matched the saved run byte for byte. The sampled shell minima in the two cases were $1.000000000$ and $0.985968242$, respectively, in units of $c(r)$. The adverse inner gauge has negative Hopf component at the chosen point. The samples check the full outer primitive and the positive cap on these two radial examples. The inequalities for a general shell follow from the analytic argument. [Existing replay output](../numerics/e06_run.txt)

The published Gromov text was opened at p. 337, §§2.4.A$_1$–A$_2$. The criterion requires two embedded symplectic spheres with trivial normal bundles, one positive transverse intersection and all sphere periods integral in their common area. A pre-existing split product germ gives the relative conclusion. QAF §1 inserts the compact punctured side with $H_2(K;\mathbb Z)=0$ into a product of equal-area spheres off its factor spheres. The symplectic and product germs there are retained, and Mayer–Vietoris at $S^3$ leaves the factor sphere classes as generators of $H_2$, supplying the period hypothesis. The relative symplectomorphism, applied to their complement and the fixed end chart, gives the smooth recognition used by E06. [Gromov, published primary text](https://www.ihes.fr/~gromov/wp-content/uploads/2018/08/945.pdf#page=31) · [QAF §1](../../08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/quaternionic_annular_fillings.tex)

The cap is local and would apply on both the spin of the Poincaré sphere and the integral homology sphere with Higman's group. A marked twice-punctured primitive on either with a qualifying shell would glue to a marked filling. The smooth puncture would then be $\mathbb R^4$, contrary to the nontrivial fundamental group, which survives deletion of a point. The failing step on each control is the existence of a qualifying shell for a marked primitive. The scale lemma strengthens the conditional criterion while leaving that existence implication open on an input of unknown smooth standardness.
