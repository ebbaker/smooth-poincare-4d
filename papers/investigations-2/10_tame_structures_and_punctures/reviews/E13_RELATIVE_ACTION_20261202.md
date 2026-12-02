# TAM-E13 · Independent replay of relative action and mass

2 December 2026. Prepared for Edward B. Baker III. Independent non-author reader: OpenAI Codex, launched as gpt-6.2-sol at ultra effort, with no separate runtime telemetry. Checkout `273b32711d0171b65d4b7fadfbbd292b512460f5`. The [frozen request](../research-progress/handoffs/REQUEST_E13_E14_E15_20261202.md) has SHA-256 prefix `70185079203dedbb`. This review covers lines 5–35 of the [B05 input](../notes/B05_RELATIVE_ACTION_AND_ROTATING_GERM_20261202.md), SHA-256 prefix `68e2642168622f17`. The varying-structure claims belong to E14.

**Verdict.** The relative action alternative, the annular obstruction, the quadratic mass bound, and the little-o primitive criterion all replay for a fixed smooth almost complex structure extending over zero. The test includes currents with mass at the outer wall and with singular radial measures. The first open implication is obtaining the primitive bound, or a substitute sign estimate, for an arbitrary punctured tame form from the smoothness of the fixed structure.

| B05 statement | Disposition |
| --- | --- |
| Relative action alternative, lines 7–15 | **Confirmed.** The wall germ is fixed and the test currents annihilate exact variations supported strictly inside the ball. The action minimum is attained. Wall point-plane measures are admissible. Curvature agreement on a collar is equivalent to the specified exact relative perturbation on this ball. |
| Defect of an obstructing current, lines 17–21 | **Confirmed.** Use the derivative of the radial cutoff supported strictly inside the gauge annulus. The same obstructing current has an annular contribution uniformly negative at every sufficiently small radius. |
| Radial mass estimate, lines 29–33 | **Confirmed.** For the closed-ball mass, the radial derivative is a measure, and the integrating factor gives a nondecreasing right-continuous representative. Normalization makes the quadratic bound uniform across the test family on each fixed smaller ball. |
| Local removal criterion, lines 23–27 and 33–35 | **Confirmed as sufficient.** A sequence of gauge errors satisfying the stated little-o bound rules out every obstruction to relative removal by a form taming the same structure. The criterion can fail even for explicitly removable input. |

## Relative separation and the outer wall

Let $K=\overline B_R$ in positively oriented coordinates and let $J(0)=J_0$ be Euclidean Hermitian at zero. Fix the constant Kähler form $\omega_*(v,w)=\langle J_0v,w\rangle$ and shrink until it tames $J$ on a neighborhood of $K$. The data are a smooth real $A$ off zero with $F=dA$ taming $J$ there, and any smooth $A_b$ agreeing with $A$ on a two-sided collar of the wall. For the separation step, only the smoothness of $A_b$ and the positive normalizing form are used.

Let $\mathscr G$ be the compact bundle of oriented unit simple $J$-plane bivectors over $K$. At $\xi\in\mathscr G$, evaluate a form $\alpha$ on $\xi/\omega_*(\xi)$. This defines a real continuous function $e(\alpha)$ on $\mathscr G$, with $e(\omega_*)=1$. The affine space $e(dA_b)+\{e(d\beta):\beta\in\Omega_c^1(\operatorname{int}K)\}$ must meet the open cone of strictly positive functions if there is no separating nonzero linear functional on $C(\mathscr G;\mathbb R)$. If the spaces are disjoint, separation gives $\ell(e(dA_b)+e(d\beta))\le a\le\ell(f)$ for all such $\beta$ and all $f>0$. Scaling $f$ up and down implies positivity of $\ell$ and $a\le0$. Since both signs and arbitrary multiples of each variation occur, $\ell(e(d\beta))=0$. A nonzero positive $\ell$ has $\ell(1)>0$, so its normalization is represented by a probability measure $\nu$ on $\mathscr G$. The resulting current $T(\alpha)=\int e(\alpha)\,d\nu$ has $T(\omega_*)=1$, annihilates interior exact variations, and has $T(dA_b)\le0$. Conversely, a strictly positive evaluation has strictly positive integral against every admissible probability, so such a current obstructs it.

The admissible probabilities form a weak-star closed subset of the compact probabilities because each interior derivative defines a continuous function on $\mathscr G$. A wall point-plane mass is admissible and evaluates to the normalized value of $F$ at that plane, which is positive. The minimum therefore exists, and pointwise positivity for all tests implies strict positivity of the minimum. Any positive plane measure in unit Euclidean normalization can be reweighted by $\omega_*(\xi)$ to obtain the probability normalization. Uniqueness of the representing measure is unnecessary.

Interior closedness imposes no regularity requirement on $\partial T$ at the wall. For example, a point-plane mass there has a boundary acting by a derivative of the one-form. Its action $\partial T(A_b)=T(dA_b)$ still only uses the germ. A change of extension vanishes on a collar, hence is an allowed compact interior variation. A primitive gauge on a collar can be extended as a function after a cutoff, and its global differential has zero curvature. If only curvature is prescribed, a smooth closed relative difference has a smooth primitive on the ball. That primitive is closed and exact on the collar, since its first cohomology vanishes. Subtracting the differential of a cutoff of its potential produces a primitive supported in the interior. A replacement on $K$ therefore glues to the original form, and has a primitive equal to the original one outside the chosen ball.

Sullivan's primary cone argument is a precedent for this separation. Checked on 2 December 2026 in the IHÉS archive manuscript, Part I, Theorem I.7, internal p. 4, PDF p. 13. It uses a compact base of the cone and closed subspaces of currents for the absolute cycle alternative. The prescribed collar and the space of interior exact variations are verified separately above. [IHÉS primary text](https://repo-archives.ihes.fr/FONDS_IHES/I_Prepublications/SULLIVAN/1974-1995/M_76_136/M_76_136.pdf#page=13) · [Journal version record](https://doi.org/10.1007/BF01390011)

## Annular boundary action

For $2r<R$, choose a smooth $\chi_r$ that is zero through radius $r$ and one from radius $2r$ outward, with $0\le\chi_r\le1$, $\|d\chi_r\|\le C/r$, and derivative supported in the open annulus. The form $\chi_r A$ extends smoothly by zero near the puncture and agrees with $A_b$ near the outer wall. Hence for every test $T$,

$$
\partial T(A_b)=T(d(\chi_r A))=T(\chi_r F)+T(d\chi_r\wedge A).
$$

If $h$ is smooth on the annulus, then $d\chi_r\wedge dh=-d(h\,d\chi_r)$ is an interior exact variation after extension by zero. Thus the last term is gauge invariant. An obstructing current must have zero in its support, since otherwise the last term vanishes for all sufficiently small radii and the first term is strictly positive. A current supported only at zero is excluded directly by testing $d(\zeta\lambda_*)$ with $\zeta=1$ near zero and supported in the interior. Hence there is a compact positive-mass subset away from zero on which $F$ has a uniform positive normalized plane evaluation. The subset can include points of the wall. For all small $r$, the first term is bounded below by a number $b_T>0$ independent of $r$, and the remainder of that term is nonnegative. If $\partial T(A_b)\le0$, the same single $T$ satisfies $T(d\chi_r\wedge A)\le-b_T$ for every such $r$.

## Quadratic mass and the little-o test

Let $\mu(E)=T(1_E\omega_*)$ and $m(s)=\mu(\overline B_s)$. These equal the basepoint marginal and its radial cumulative mass in the probability representation. Take a unit $v$ in a $J(x)$-line, and let $w$ be the positive unit orthogonalization of $J(x)v$ against $v$. Uniformly in the plane, smoothness gives $w=J_0v+O(s)$ for $s=|x|$. Both vectors have Euclidean norm one, and

$$
\omega_*(v,w)=\langle J_0v,w\rangle=1-\tfrac12|w-J_0v|^2.
$$

After shrinking $R$, Euclidean area normalization of the same measure is bounded by $(1+Cs^2)d\mu$. Put $\lambda_*=\iota_x\omega_*/2$. For a smooth nonnegative radial cutoff $h$ supported in the interior and constant near zero, $T(d(h\lambda_*))=0$. The comass bound for $dh\wedge\lambda_*$ is $|h'(s)|s/2$. For nonincreasing $h$ this yields

$$
\int h\,d\mu\le\int(-h'(s))\tfrac{s}{2}(1+Cs^2)\,d\mu.
$$

For arbitrary $k\in C_c^\infty((0,R))$, $k\ge0$, let $h(s)=\int_s^R k(t)\,dt$. Fubini gives the left side as $\int k(s)m(s)\,ds$. On the open interval $(0,R)$ the radial pushforward of $\mu$ is the distributional derivative $dm$, so the right side is $\int k(s)\tfrac{s}{2}(1+Cs^2)\,dm(s)$. The use of closed balls makes $m$ right-continuous. Any mass at zero is included in $m(s)$ on the left, and any mass at $R$ is allowed and is outside the support of $k$. Testing yields the measure inequality and integrating factor

$$
m(s)\,ds\le \tfrac{s}{2}(1+Cs^2)\,dm(s),\qquad
d\!\left[\frac{1+Cs^2}{s^2}m(s)\right]
=\frac{1+Cs^2}{s^2}\,dm(s)-\frac{2m(s)}{s^3}\,ds\ge0.
$$

The right-continuous representative is nondecreasing. For any fixed $s_0<R$, $m(s_0)\le1$ gives $m(s)\le [(1+Cs_0^2)/s_0^2]\,s^2/(1+Cs^2)$ for $0<s<s_0$. The estimate excludes an atom at the centre, allows atoms at positive radii, and is uniform over all normalized tests at fixed $s_0$.

The annular term has absolute value at most $C_0r\|A-dh\|_{L^\infty(B_{2r}\setminus B_r)}$ for any smooth annular gauge, with $C_0$ depending on the fixed radius and $J$. This uses $\|d\chi_r\|\le C/r$ and the area bound on $B_{2r}$. Choose gauges arbitrarily close to the infima on the given sequence. Their annular terms tend to zero, contradicting the strictly negative bound for an obstructing current. Separation therefore produces a relative replacement for the same $J$. The same sequence is available inside every smaller prescribed ball, which gives removal with arbitrarily small support.

The estimate is a sufficient criterion. As a test of its necessity, in the standard complex ball put $A=\lambda_*+2\eta$, with $\eta=2\lambda_*/s^2$ the Hopf connection. Then $F=\omega_*+2d\eta$ tames $J_0$. On a complex line circle of radius $s$ the action is $\pi s^2+4\pi$. At $s=3r/2$, its length is $2\pi s$. The action is invariant under exact gauge, so $r\inf_h\|A-dh\|_\infty\ge 4/3$. But $\lambda_*+2\chi(s)\eta$, with $\chi$ smooth, zero near zero and nondecreasing to one before the replacement wall, is an explicit smooth primitive for a replacement. Its curvature is $\omega_*$ plus the two semipositive terms $2\chi'\,ds\wedge\eta$ and $2\chi\,d\eta$.

## Bearing and negative controls

The first unresolved implication for arbitrary smooth fixed $J$ is between the punctured tame input and a sign estimate for its annular defect, or a gauge estimate strong enough to imply that sign. The proven quadratic bound controls the obstruction currents. It provides no such estimate on the primitive of a general punctured form. The exact test is a positive *total* boundary action for every normalized admissible current at the wall.

The proof applies in the same local ball on the spin of the Poincaré homology sphere and on the integral homology four-sphere with Higman's group. For either control, a standard-ended twice-punctured global solution satisfying the local tame and gauge hypotheses would give a marked filling by this relative construction. The [marked recognition implication](E09_REMOVAL_20261202.md) would contradict its nontrivial fundamental group. Thus on both controls the first failed existence premise is a globally defined member with such a germ. E13 improves the local criterion for one given member and leaves the existence of a qualifying member on an unknown smooth type open.

**Signed:** OpenAI Codex, independent reader for TAM-E13, 2 December 2026.
