# M2C E20 · The old-dot intersection bound and the arbitrary band word

3 December 2026, prepared for Edward B. Baker III with OpenAI Codex, working checkout `40e0744a5bc6`. Bounded execution was configured at GPT-6.2 Sol / ultra per the coordination register. Effective effort and serving telemetry were unavailable. Work is in the smooth oriented regular three-sphere of the signed #75 diagram, with the original arrows and the inherited ordinary-precision identification. The raw 128-crossing chart has SHA-256 prefix `ae12a8c785b4`, the E142 archive `40ff07ea717f`, and the E17 chart pair `a0bb3bfdab33`. [Frozen R20–R21 and E20](../02_PROGRESS.md#r20--restore-the-other-old-dot-on-the-positive-pair--before-testing) · [Raw rotation](../../../investigations-2/09_embedded_surface_disproof/02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json) · [E142](../../../investigations-2/09_embedded_surface_disproof/numerics/e142_trefoil_gate.json) · [E17](../../numerics/m2c_rim/charts.json)

Every smooth embedded disk spanning the marked \(U_1\), disjoint from \(U_0\) and transverse to the slid \(K\), has at least **three positive and two negative** intersections with \(K\) on the positive E142 chart and on both E17 charts. This permits arbitrary contacts with \(R\) and the two framed companions. The arbitrary join of the original oriented trefoil and lower parallel passes the separate free-group test over \(U_0\) for a different band word, with no embedded band or disk supplied by that computation.

## Independent unlink words

In the exterior keeping \(U_1,U_0\) set \(u=x_{19}\) and \(v=x_{29}\) for the positive high meridians on \(U_1\) and \(U_0\). Track each meridian by its departing under-arc. The seven retained rows on all four rotations are

\[
\begin{array}{lll}
x_6=x_{29}^{-1}x_{19}x_{29},&x_7=x_{19}^{-1}x_{29}x_{19},&x_{19}=x_7^{-1}x_{137}x_7,\\
x_{27}=x_{29}^{-1}x_7x_{29},&x_{29}=x_6x_{27}x_6^{-1},&x_{36}=x_{27}x_6x_{27}^{-1},\\
x_{137}=x_{29}x_{36}x_{29}^{-1}.&&
\end{array}
\]

Eliminate \(x_7,x_{27},x_6,x_{36},x_{137}\) in that order. The two remaining row words (19, 29) freely reduce to the identity. In particular \(x_6=v^{-1}uv\), \(x_{27}=v^{-1}u^{-1}vuv\) and \(x_{137}=u^{-1}vuv^{-1}u\). This establishes the declared basis directly from the rotations. The dotted curves are the physical unlink of the input. Every read below starts just after the named incoming dart and follows the printed arrow. An underpass contributes the signed over-meridian. [Crossing and high-basing convention](../../../investigations-2/09_embedded_surface_disproof/reviews/E139_SURVIVOR_REPLAY.md#meridian-filling-and-the-based-comparison)

| Rotation and curve | Start | Dot underpasses | Freely reduced signed arc labels before eliminating dot generators |
| --- | --- | ---: | --- |
| Raw trefoil \(m\) | `70.0` | 31 | `−29 −19 29 29 −137 29 6 −27 −6 −29 19 −29 19 29 29` |
| Raw lower parallel \(L\) | `141.1` | 2 | `−29 137` |
| Positive E142 slide \(K\) | `70.0` | 33 | `−29 −19 29 29 −137 29 6 −27 −6 −29 19 −29 19 137 29` |
| Either E17 slide \(K\) | `70.0` | 37 | `−29 −19 29 29 −137 29 6 −27 −6 −29 19 −29 19 137 29` |

The lower zero parallel copies the two dot visits of the stationary lower attachment. Its copied signed visits on the slide are `142:−29` and `143:137`. The E17 portal visits are `153:−19, 150:19` before that copied passage and `151:−19, 152:19` after it. Each portal pair cancels in this quotient. In the displayed basis the based words are

\[
\begin{aligned}
M_c&=u^{-1}v^2u^{-1}vu^{-1}v^{-1}uv^{-1}uv^{-1}uv, \qquad M=v^{-1}M_cv,\\
L&=v^{-1}u^{-1}vuv^{-1}u,\\
K&=v^{-1}u^{-1}v^2u^{-1}vu^{-1}v^{-1}uv^{-1}u^2v^{-1}uv
  =M v^{-1}Lv.
\end{aligned}
\]

The actual charts therefore have the band word \(b_0=v^{-1}\) in \(K=M b_0 L b_0^{-1}\) for these basings. The lead replay includes crossing 70 as the first visit, where it contributes \(+v\). Moving the start from immediately after that crossing to immediately before it conjugates both \(M\) and \(K\) by \(v\). The lower word is unchanged because `141.1` is an overpass. Accordingly the band word in the lead basing is \(v b_0=1\), and the lead has the literal product \(K_{\mathrm{before}}=M_{\mathrm{before}}L\). The identical old-dot word for both signs agrees with the geometric disappearance of the detour upon omitting \(R\). [Lead replay](../../numerics/m2c_rim/dotted_words.py) · [Chart and framed inverse](RETURN_M2C_E17_RIM_CHARTS_20261203.md)

## Why the bound survives arbitrary spanning disks

The cyclically reduced word for \(K\) is

\[
 v u^{-1} v u^{-1}v^{-1}u v^{-1}u^2.
\]

Its count of \(u\)-letters is three positive and two negative. Cutting the dotted-link exterior along any truncated smooth \(U_0\)-clear spanning disk \(D\) for \(U_1\) leaves a connected cut manifold with infinite cyclic fundamental group. To see this, fill the \(U_1\)-tube and take a rounded product neighborhood of the whole disk. The tube and the thickened truncated disk together form that ball, chosen disjoint from \(U_0\). The cut manifold is the complement of the ball in the solid-torus exterior of \(U_0\), up to collars. Gluing the ball across its boundary sphere gives the same fundamental group by van Kampen. A positive \(U_0\)-meridian based in the cut manifold generates it. Regluing the two cut faces contributes the other generator, a positive \(U_1\)-meridian crossing \(D\) once. In this meridional basis, following \(K\) through the cut gives cyclic segments in the \(U_0\)-generator and one signed \(U_1\)-letter per hit. Its sign is the intersection sign for \(D\) oriented by the printed \(U_1\).

Any such positive meridional basis is simultaneously conjugate to \((u,v)\). Conjugate the first generator to \(u\) and write the second as \(wvw^{-1}\). Multiplying \(w\) on the left by powers of \(u\) is another simultaneous conjugation fixing \(u\), and multiplying on the right by powers of \(v\) preserves the second generator. A shortest nonempty word in \(\langle u\rangle w\langle v\rangle\) starts with a \(v\)-syllable and ends with a \(u\)-syllable. Every alternating product of nonzero powers of \(u\) and \(wvw^{-1}\) then stays reduced at the \(w\), \(v^j\), \(w^{-1}\) and \(u^k\) joins. A product using \(wvw^{-1}\) contains a \(u\)-syllable, and a product in \(u\) alone cannot equal \(v\). This contradicts generation of the full free group. Thus the representative is empty. Changing the disk or its meridional accesses preserves the signed \(u\)-letter counts of the cyclically reduced class. Free reduction and cyclic free reduction erase pairs of opposite signs. This proves the asserted signed lower bounds for every allowed disk.

In the infinite cyclic cover for \(v\mapsto1, u\mapsto0\), use height zero at the specified access after `70.0`. A letter \(u^\epsilon\) at height \(j\) contributes \(\epsilon t^j\) to the abelianized kernel, with basis \(v^j u v^{-j}\). The based word for \(K\) gives \(2-t^2\), or \(2t-t^3\) with the start before `70.0`. A changed access translates the coefficients. Its norm is three, giving only two positive and one negative hit from the cover. The stronger signed bound uses cyclic reduction in the full free group.

## R21 · The three cyclic cuts

For an arbitrary join word \(b\), the equation \(M b L b^{-1}=a u a^{-1}\) is equivalent to factoring \(M\) as a positive conjugate of \(u\) times a conjugate of \(L^{-1}\). The cyclic lengths are \(13\) for \(M\), \(1\) for \(u\), and \(6\) for \(L^{-1}\). If the factor axes in the Cayley tree meet, base at a common vertex. The concatenation there has length at most seven. If they are disjoint, base at the endpoint of their geodesic bridge on the first axis. The cyclic word traverses the positive \(u\), the bridge, the cyclic word on the second axis and the inverse bridge. There is no backtracking at the bridge endpoints since it meets each axis only at its endpoint. Thus the bridge length is three, and a candidate cut begins at one of the three positive \(u\)-letters of \(M_c\), at positions 8, 10 and 12.

| Position in \(M_c\) | Bridge | Middle six letters | Tail of three letters | Result |
| ---: | --- | --- | --- | --- |
| 8 | \(v^{-1}uv^{-1}\) | \(uvu^{-1}v^2u^{-1}\) | \(vu^{-1}v^{-1}\) | Tail differs from inverse bridge |
| 10 | \(v^{-1}uv\) | \(u^{-1}v^2u^{-1}vu^{-1}\) | \(v^{-1}uv^{-1}\) | Tail differs from inverse bridge |
| 12 | \(vu^{-1}v\) | \(vu^{-1}vu^{-1}v^{-1}u\) | \(v^{-1}uv^{-1}\) | Inverse tail and a cyclic rotation of \(L^{-1}\) |

For an explicit based witness, let \(A\) be the first eleven letters of \(M_c\) and set \(P=v^{-1}A\), \(q=vu^{-1}v\) and \(g=u^{-1}vu^{-1}v^{-1}u\). The successful cut has middle \(g^{-1}L^{-1}g\). This gives

\[
P^{-1} M P = u q g^{-1}L^{-1}g q^{-1},\qquad
b=Pqg^{-1}=v^{-1}u^{-1}v^2,\qquad M b L b^{-1}=P u P^{-1}.
\]

Both equalities replay by free reduction. With the start before `70.0`, the same solution has \(b_{\mathrm{before}}=vb=u^{-1}v^2\) and conjugator \(vP\). This is a candidate joining path class with the old oriented attachments and fixed feet. Existence of a framed embedded joining band realizing the desired geometry, a one-hit disk clearing the two surviving dots, and any resulting marked handle cancellation remain separate questions.
