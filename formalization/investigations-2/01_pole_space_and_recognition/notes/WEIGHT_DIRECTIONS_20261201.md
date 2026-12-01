# Weight changes for the marked operator and its two null spaces

1 December 2026, America/New_York. Prepared for Edward B. Baker III with Codex assistance on 7c644bae2097f30f5104440219840d1a2682b4d7. Selected lead GPT-6.2 Astra/ultra. Independent serving telemetry unavailable. The geometry, regularity and normalizations are those of the [single-weight source comparison](../../reviews/SINGLE_WEIGHT_SOURCE_MATCH_20261201.md). The comparisons below use smooth compact tests on the original puncture and the original compact manifold for de Rham exactness.

## Physical representatives

Write $X=M\setminus\{p\}$, $h=r^4g$, and use $a\le b$ for two project weights. Outside the compact atlas core $r=|x|>R$. On the core the positive continuous radius has a positive minimum. These facts give a common $m>0$ with $r\ge m$ everywhere, including for a core extension taking values below one. Changing $a$ to $b$ multiplies both source energy densities by $r^{2(a-b)}\le m^{2(a-b)}$. The same comparison holds for the target, including when both target indices have first been shifted by $+1$ for the operator $rD$. The identity on compact smooth tests thus extends to a bounded map in each case. Its norm depends on the weights and on the extension of the radius. The diagram for the original $D$ commutes by continuity from compact tests. [Physical comparisons](../../../SmoothPoincare/MasterTwo/MarkedWeightInclusions.lean)

Let $z$ be a completed potential at weight $a$ with physical value $V$ and weak covariant derivative $J$. In the orthonormal frame used to measure its pointwise jet, both blocks of the coordinate array change by the same positive pointwise factor $r^{a-b}$. A test sequence converging to $(V,J)$ almost everywhere at weight $a$ therefore has the same physical limit at weight $b$. Its images converge in the new completion. A subsequence with summable errors at weight $b$ identifies its limit almost everywhere with the representative there. Replacing that representative by the original $V,J$ preserves every integrated distance. This proves inclusion of the **same** physical null values,
\[
  \mathcal K_a\subseteq\mathcal K_b.
\]
It accounts for all choices of representative on sets of physical volume zero. [Weak jet transport](../../../SmoothPoincare/MasterTwo/WeightedWeakCovariantJet.lean)

For the complex formal adjoint take a bounded functional at weight $b$ annihilating the range of $rD$ and precompose it with the complexified target inclusion from weight $a$. On a fixed compact pair of target tests its value is unchanged. On compact source pairs the shifted output at either weight is exactly $rD$ applied in both slots. Density extends annihilation to the entire lower-weight source completion. Hence
\[
  \mathcal A_b\subseteq\mathcal A_a,
\]
where $\mathcal A$ consists of restrictions to the common compact tests. This uses no identification of Riesz vectors at distinct weights. [Formal-adjoint inclusion](../../../SmoothPoincare/MasterTwo/MarkedWeightInclusions.lean)

| Project weight | Inclusion from weights alone | Remaining improvement to $-3/2$ |
| --- | --- | --- |
| $-3<\delta<-3/2$ | $\mathcal K_\delta\subseteq\mathcal K_{-3/2}$ | $\mathcal A_\delta\subseteq\mathcal A_{-3/2}$ |
| $\delta=-3/2$ | Both are reflexive | None |
| $-3/2<\delta<0$ | $\mathcal A_\delta\subseteq\mathcal A_{-3/2}$ | $\mathcal K_\delta\subseteq\mathcal K_{-3/2}$ |

The normal-end inverse uses both previously checked midpoint vanishings, relative smoothing and compact primitive detection on the original carrier. At the midpoint the two local parametrices and their partition identities suffice. On the open half-intervals its type retains the indicated improvement and the clearance of the entire closed segment in paper weights. [Inverse applications](../../../SmoothPoincare/MasterTwo/MarkedWeightInverse.lean)

## An index argument for the remaining directions

Ordinary analysis supplies both inclusions by Lockhart–McOwen, Lemma 7.1. A route to its specialization inside Lean uses the preceding monotone maps. Fix a base weight $a$. Multiplication by $r^{t-a}$ takes the source and shifted target at $a$ to those at $t$, with bounded inverse for each $t$. For the source this also uses the differentiated multiplier. The extra term in the scaled first jet is controlled by $|t-a|\,|dr|_h$, uniformly bounded on the end by its Cartesian metric comparison and bounded on the compact core by smoothness. On the fixed completions the conjugated operator on smooth tests is
\[
 M_{r^{a-t}}(rD)M_{r^{t-a}}=rD+(t-a)\,\sigma_D(dr).
\]
Here $\sigma_D$ is the real Leibniz symbol, with the sign convention of the marked operator. The last multiplier is bounded from the fixed first-order domain to the shifted order-zero target. Thus the conjugated family is affine in $t$ and operator-norm continuous. Single-weight Fredholmness throughout the closed segment gives constant Fredholm index there by local constancy on Fredholm operators and connectedness of the segment. These multiplier equivalences on the completed marked source and the fixed-domain family still require Lean proofs. [Physical Leibniz symbol](../../../SmoothPoincare/MasterTwo/WeightedPhysicalEllipticity.lean) · [Lockhart–McOwen, Lemma 7.1](https://www.numdam.org/article/ASNSP_1985_4_12_3_409_0.pdf#page=27)

For $a\le b$ the injective map of primal kernels goes from $a$ to $b$. The map of annihilating functionals goes from $b$ to $a$ and is injective by density of the fixed tests. The primal injection can be detected by almost-everywhere vanishing of its represented value. Write $k_t$ for the complex kernel dimension and $c_t$ for the dimension of the complex annihilator. Equality of indices gives $(k_b-k_a)+(c_a-c_b)=0$. Each summand is nonnegative, so the two maps are separately onto. The primal conclusion on pointwise representatives uses uniqueness almost everywhere together with admissibility of all null-set modifications. Counting the raw set of pointwise representatives would count null-set modifications of zero. This gives a specific comparison task once the Fredholm family and its conjugation have been constructed.
