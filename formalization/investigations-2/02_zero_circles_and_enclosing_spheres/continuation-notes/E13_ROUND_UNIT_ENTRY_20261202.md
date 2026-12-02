# Handoff · The degree-zero entry on the two round rims

2 December 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. QAF-F-E06 / M2F-02-E13, bounded E continuation on `a01ba9d4`. Selected lead GPT-6.2 Astra/ultra. Independent serving telemetry unavailable. [Owning register](../research-progress/REGISTER.md) · [Packet return and verification](../research-progress/handoffs/E13_ROUND_UNIT_ENTRY_20261202.md)

## Starting point for the next session

Let \(S=\partial D\) and \(W=K^\dagger:-H\to-S\) for the given outward contact cut. Use the canonical symplectic Spinᶜ structure, unit insertion and \(\mathbb F_2\). Keep the previous marking of \(-H\). If \(\phi\) is the positive chart of \(D\) with radius \(r\), the map \(n\mapsto\phi^{-1}(rJn)\) for one coordinate reflection \(J\) marks the literal \(-S\). Pull the stationary round endpoint data through these markings. Write \(a_0,b_0\) for their first stable eigenlines. [Chart orientation and spectrum](../../../SmoothPoincare/QAF/MonopoleNegativeInnerMarking.lean)

The canonical degree-zero stable-to-stable count on \(W\) is odd. The earlier outer cone calculation and the bar-to-check projection now give
\[
  \bar m_*[\bar e_{a_0}]=[\bar e_{b_0}],
  \qquad
  \check m_*c_{\rm rd}(\xi_H)=[\check e_{b_0}].
\]
The given two-ball complement has \(b_1=0\) and negative-definite intersection lattice of rank zero. The absolute shift is zero. KMOS Proposition 2.7 therefore gives an isomorphism on the two degree-zero bar lines. Lean uses its nonvanishing to prove odd parity for the finite count and to project the stable unit. The round check differential is zero, so its cycle representative is unique. [KMOS, Proposition 2.7](https://annals.math.princeton.edu/wp-content/uploads/annals-v165-n2-p03.pdf#page=10) · [Derivation](../notes/E13_ROUND_UNIT_ENTRY_20261202.md)

## First remaining implication

Use the given inner contact form \(\alpha_S\), \(\xi_S=\ker\alpha_S\), its canonical conical asymptotic on \(Z^+_{S,\xi_S}\), and a fixed stationary cylinder on \(-S\). Echeverria's Theorem 1 identifies its independently defined contact class with \(\check m_*c(\xi_H)\) in the canonical summand. For different cylindrical data, the equation in the marked round complex is \(P_S c_{\rm ad}(\xi_S)=[\check e_{b_0}]\), where \(P_S\) is contact-compatible degree-zero continuation from the adapted inner complex to the round one. [Echeverria, Theorem 1](https://arxiv.org/pdf/1808.06564v2#page=2)

The next formalization step is to realize the stretching part of `CriticalContactConeData` on this \(W\). Keep the cylinder data on \(-H\) stationary and vary its length \(L\) from zero to the broken limit. For every inner check generator identify the mixed end at \(L=0\), the mapped ends at \(L=\infty\), and the trajectory breakings in the compactified one-dimensional family. Their total parity gives \(\check m(c_H^{\rm ch})-z_{\rm mix}=\check d\psi\). Large-dilation gluing against the independently fixed inner cone and continuation from the mixed to the large cycle then give the desired comparison on homology. E05's given one-form agrees on \(X\setminus D\) and near the whole frontier in the relative filling. Owner 01 takes recognition from the supplied filling. [Stretching, Proposition 32 and (28)–(33)](https://arxiv.org/pdf/1808.06564v2#page=28) · [Cone gluing and (52)–(54)](https://arxiv.org/pdf/1808.06564v2#page=49) · [Required Lean fields](../../../SmoothPoincare/QAF/MonopoleCriticalCone.lean)

## Continuation prompt

> Continue QAF-F-E06 in formalization project 02 with GPT-6.2 Astra/ultra as lead. Start from the verified round bar entry and its check image on the actual \(K^\dagger:-H\to-\partial D\). Realize the neck-stretching identity with fixed cylindrical data on this cobordism, matching mapped, mixed and broken ends generator by generator with Echeverria's Proposition 32. State which geometric compactness and gluing inputs Lean accepts. Keep the independently defined inner contact cone and its canonical limit fixed, and specify any degree-zero endpoint continuation into the round complex. Record the next comparison in owner 02's register. Preserve E05's exterior primitive and leave supplied-filling recognition with owner 01.
