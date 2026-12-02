# The round unit entry on the turned cobordism

2 December 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. QAF-F-E06 / M2F-02-E13 is a bounded E step from the [outer coefficient](E13_OUTER_CONTACT_COEFFICIENT_20261202.md). Selected lead GPT-6.2 Astra/ultra, bounded helpers configured as GPT-6.2 Sol/ultra. Independent serving telemetry unavailable. Inputs are checkout `a01ba9d4`, the working outer coefficient module SHA-256 `7e957e3a9e34c7cad51d7c21348d1a60959fca89447717b6e0b338fb2c38792f`, and the [marked cut and integral homology calculation](E13_STRONG_COBORDISM_AND_MONOPOLE_MAP_20261202.md).

For the actual \(W=K^\dagger:-H\longrightarrow-S\), \(S=\partial D\), use the canonical symplectic Spinᶜ structure and coefficients \(k=\mathbb F_2\). Write \(a_0,b_0\) for the first stable eigenlines in the outer and inner round complexes, respectively. On their absolute degree-zero lines,
\[
  \bar m_*[\bar e_{a_0}]=[\bar e_{b_0}],
  \qquad \check m_*[\check e_{a_0}]=[\check e_{b_0}].
\]
Both coefficients are \(1\). Here \(b_0\) is specified by the round Dirac spectrum on the given ball chart.

## The two round markings

Let \(M\) be a smooth closed oriented integral homology four-sphere with the supplied marked pole ball \(B_p\), ordinary ball \(D\) and outward contact cut. Fix the positive ball chart \(\phi\) with \(D=\phi^{-1}(\overline B_r(0))\). Let \(J\) be a single orthogonal coordinate reflection in the model \(\mathbb R^4\). The inner parametrization is
\[
    F_D(n)=\phi^{-1}(rJn),\qquad |n|=1 .
\]
The radial normal of \(D\) points out along \(Jn\) in chart coordinates. On an outward-normal-first frame, applying \(J\) to the normal and the three tangent vectors changes the determinant by \(-1\). The positive chart and the factor \(r>0\) preserve its sign. Hence \(F_D\) takes the oriented round sphere positively to \(-S\). Its image is exactly the frontier of the given \(D\), regardless of the plane field there. On \(-H\) retain the positive compactifying marking already used for \(a_0\). The turned cobordism keeps the physical four-dimensional orientation. [Ball chart and its frontier](../../../SmoothPoincare/QAF/ContactCutHopfChart.lean) · [Outer marking](../../../SmoothPoincare/QAF/MonopoleNegativeRimMarking.lean)

Use these diffeomorphisms to transport the round Riemannian metric and small admissible perturbations with simple nonzero perturbed Dirac spectrum and a unique downstairs reducible. Identify the boundary Spinᶜ structures with the restrictions of \(\mathfrak s_\omega\), possible on both spheres since \(H^2(S^3;\mathbb Z)=0\). Make the metric and perturbation stationary on each cylinder and use a regular extension through \(W\). On each round end the adjacent eigenvalues satisfy \(\lambda_{-1}<0<\lambda_0\). The stable line at \(\lambda_0\) has ordinary and bar degree zero. The unstable line at \(\lambda_{-1}\) has ordinary degree \(-1\) and bar degree \(-2\). In particular the bar degree-zero fiber contains only the stable line. Both round differentials vanish. These facts use the round spectral and Fredholm results and the absolute origin fixed at the first stable line. [KM §22.7](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/kronmrowka.pdf#page=461) · [KM Definition 28.3.1](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/kronmrowka.pdf#page=601) · [Marked levels](../../../SmoothPoincare/QAF/MonopoleRimLevels.lean)

## The degree-zero reducible entry

The two boundary inclusions of \(K=M\setminus(\operatorname{int}B_p\cup\operatorname{int}D)\) are integral homology isomorphisms. Thus \(H_1(K;\mathbb Z)=H_2(K;\mathbb Z)=H^2(K;\mathbb Z)=0\), \(\chi(K)=\sigma(K)=0\), and the intersection lattice is negative definite in rank zero. The symplectic Spinᶜ structure is the unique isomorphism class on \(K\). In KM (28.3) the \(c_1^2\), signature and Euler terms and the difference of the boundary Betti numbers all vanish. The unit-insertion cobordism map in that summand consequently preserves absolute degree. This calculation applies on the given integral homology carrier. [Homology and Spinᶜ torsor](../../../SmoothPoincare/QAF/ContactCobordismHomology.lean) · [KM (28.3)](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/kronmrowka.pdf#page=602)

KMOS Proposition 2.7 says that for a connected negative-definite cobordism with \(b_1=0\) between rational homology three-spheres, the fixed-Spinᶜ bar map is an isomorphism on compatible graded pieces. The coefficient field in that paper is \(k\). Here degree zero is paired with degree zero. Both pieces are \(k\), with the bases just identified on the marked rims. The only possible nonzero entry is \(1\). [KMOS, coefficient conventions and Proposition 2.7](https://annals.math.princeton.edu/wp-content/uploads/annals-v165-n2-p03.pdf#page=10)

In the actual bar matrix at these ends the entry is the parity of the isolated reducible stable-to-stable solutions on the cylindrical completion \(W^*\), summed over relative components with limits \((a_0,b_0)\) and insertion \(1\). The zero round bar differentials identify the chain entry with the homology entry. For the perturbations in KM's computation, there is one abelian connection up to gauge and the matching zero-dimensional projectivized space is \(\mathbb{CP}^0\). The contribution of this structure has exponent \(-(c_1^2+b_2)/8=0\). Proposition 39.1.2 sums the contributions over real coefficients. The mod-two argument above uses the individual structure and KMOS directly. For regular interior data with the same boundary choices, invariance gives the same parity. A singleton description belongs to the computing perturbation. [KM (25.5), Definition 25.3.5 and Proposition 25.3.8](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/kronmrowka.pdf#page=531) · [KM §39.1, computation before Proposition 39.1.2](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/kronmrowka.pdf#page=738)

Lean isolates the finite space `redSS.moduli 0` with the two actual marked labels and expresses the bar image as its mod-two cardinality times the target basis class. The theorem `roundFirstStableModuli_count_eq_one_of_image_ne_zero` needs only nonvanishing of this one image. KMOS supplies it once the supplied finite spaces and operators are identified with the regular Seiberg–Witten data on \(W^*\). A second version takes injectivity on the completion. The geometric map is homogeneous, so the graded isomorphism in each degree in Proposition 2.7 gives injectivity coefficient by coefficient on the completed bar groups. [Reflected chart and gauge transport](../../../SmoothPoincare/QAF/MonopoleNegativeInnerMarking.lean) · [Lean entry and projection](../../../SmoothPoincare/QAF/MonopoleRoundCobordismEntry.lean) · [Application on the given cut](../../reviews/02_QAF_ROUND_UNIT_ENTRY_REPLAY_20261202.lean)

## Projection and the independent contact class

Let \(i_H,i_S\) denote the bar-to-check projections. They take the degree-zero stable units to the corresponding check units. In Laurent coordinates the kernel consists of \(U k[[U]]\), so the exponent-zero term survives. The projection square for the two maps gives
\[
  \check m_*[\check e_{a_0}]
   =\check m_* i_H[\bar e_{a_0}]
   =i_S\bar m_*[\bar e_{a_0}]
   =[\check e_{b_0}].
\]
At chain level the stable column of the bar matrix has no unstable output here, since an unstable bar degree-zero generator would need ordinary degree \(1\). With zero round differentials the homology equality gives equality of the cycle representatives as well. The previous outer-cone calculation therefore identifies \(\check m_*c(\xi_H)\) with the inner round unit. If the cylindrical perturbations on the cobordism also change, compare the induced maps through the canonical degree-zero product continuations at the changed ends. The entry refers to the two fixed round coordinates. [KM Proposition 25.5.1](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/kronmrowka.pdf#page=542) · [Checked projection homotopy](../../../SmoothPoincare/QAF/MonopoleTrajectoryOperators.lean)

The inner contact class is defined on its own cone \(Z^+_{S,\xi_S}\), using the contact form of the given cut, the canonical conical Spinᶜ limit, and the stationary data on \(-S\). If these data differ from the round choices, let \(P_S\) be the degree-zero, contact-compatible continuation **from the inner contact-adapted complex to the inner round complex**. The geometric comparison required in common coordinates is
\[
       P_S c_{\rm ad}(\xi_S)=\check m_*^{\rm rd}\,c_{\rm rd}(\xi_H).
\]

Echeverria's Theorem 1 gives this identity on homology for the supplied strong \(K:(S,\xi_S)\to(H,\xi_H)\) in \(\mathfrak s_\omega\), using continuation at either changed endpoint. Its proof first stretches the outer neck to compare the mapped outer cycle to a mixed cycle modulo a boundary. Cone dilation, gluing at each inner generator, and the continuation boundary then compare the mixed cycle with the independently counted inner cycle. The next Lean input is the geometric realization of those comparisons on this \(K\). [Echeverria, Theorem 1](https://arxiv.org/pdf/1808.06564v2#page=2) · [Proposition 32](https://arxiv.org/pdf/1808.06564v2#page=28) · [Theorem 46 and (52)–(54)](https://arxiv.org/pdf/1808.06564v2#page=49) · [Cone comparison fields](../../../SmoothPoincare/QAF/MonopoleCriticalCone.lean)
