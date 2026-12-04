# 05 · A moving knotted arc for the original \(P_{11}\) belt

4 December 2026, America/New_York. For Edward B. Baker III, OpenAI Codex, lead configuration gpt-6.2-astra/ultra, checkout 0903a26a6b0e. Smooth oriented, ring-free native order eleven, \(s=0\). This construction keeps the original belt after passing to the product host of [note 03](03_B03_P11_TWO_BELTS.md). It uses the native orbifold diagram with its signed longitude, both product cap charts, and the independently reconstructed [signed peripheral degrees](04_B03_JOINT_PERIPHERAL_GROUP.md). All time and circle variables below are measured in positive turns. [CERT-E07 signed diagram and rectangular product](../../../investigations-2/05_certificates/reviews/E07_MARKED_FAMILY.md) · [M3-E04 original even control and lens fibre](../../../master-3/notes/E04_PRISM_FRAMING_RING_AND_LENS.md) · [E76 fibration on a cyclic host](../../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/reviews/E76_RECOGNITION_TRANSFER.md)

## A particular knot in a particular \(S^3\)

Consider the orbit three-space after the \(a\) filling. Its order-two orbifold cover is the \(S^3\) fibre of \(W_0\). In this cover lift the regular dual core of the filling solid torus, keeping its normal disk coordinate. Denote the lift by \(J_*\). There is a direct construction from the *drilled* E07 figure. Use the two sheets with
\[
 (b,c,F,L)\longmapsto(1,1,0,1)\pmod 2 .
\]
These values are forced by the native even calculation \(b=c=L,\ F=1\) in the filled orbit group. The character is injective on the remaining order-two local isotropy, so the orbifold cover of the drilled exterior is an ordinary smooth 3-manifold. Its boundary is connected, since \(\mu=L\) changes sheet. On the boundary its projection lattice is \(\langle \bar a,2\bar\mu\rangle\). Glue a solid torus over the regular filling with meridian lifting \(\bar a=\lambda_L L^{-1}\), using the native product longitude around the core. The lifted core is one knot. E04's identified fibre makes the filled cover \(S^3\). Thus the unfilled double cover is \(S^3\setminus\operatorname{int}\nu J_*\), with a specified involution. This description fixes the pair by lifting the signed tangle, including its corner; it does not require an identification by a classical knot name. The covering involution acts on the filled core by a half-translation.

For an explicit cut-and-paste specification, take two copies of the drilled E07 front-path Wirtinger diagram. A meridional crossing of \(b,c,L\) exchanges the sheets, and one of \(F\) preserves them. Use the double cover branched along the old order-two strands at their axes. Keep the \(L\) boundary torus throughout the following construction.

| Piece of the lifted diagram | Boundary computation | Attachment in the cover |
| --- | --- | --- |
| \(F\) torus | \(\chi'(m_F)=0,\ \chi'(\lambda_F)=1\) from \(c^{-1}b^{-1}L^{-1}\). The connected boundary projects to \(\langle m_F,2\lambda_F\rangle\). | Attach the solid torus along the primitive lift \(3m_F-(2\lambda_F)\), in that lattice. |
| Pillowcase corner | Each endpoint half-turn exchanges sheets. Their products \(d_2=bb_t,\ f_\partial=c_tb_t\) preserve sheets and are the two translation generators. | Glue the solid-torus cover of the rational tangle along \(2d_2-f_\partial\). |
| \(L\) torus | Both \(m_L\) and \(\lambda_L=b_1^{-1}F^{-1}\) exchange sheets. | The preceding two attachments leave the knot exterior. Use the primitive lift \(a=\lambda_L-m_L\) to fill this torus and mark its core, retaining \(2m_L\) as a complementary lift. |

Each displayed filling slope has a single-turn lift in the stated lattice. On the \(L\) boundary the other lift of the same meridional circle is parallel. The sheet interchange of \(m_L\) is the reason that simply lifting the order-eleven tangle with \(L\) omitted would produce the wrong knot exterior. This recipe specifies the signed three-dimensional input to the arc movie, including the marked core and involution, before choosing any bridge splitting.

## A return map that fixes the actual puncture and its framing

Use the product \(S^1_\mu\times D_a^2\times S^1_f\) inserted by the second cut. For positive degree on \(\mu\), the suspension orbit has degree \(+2\). The circle-valued time on this neighbourhood may be taken to be
\[
          p'(\mu,z_a,f)=\mu+2f\pmod1.
\]
For justification, average a closed integral one-form representing degree one over the action. The average has the same periods since the action is connected, and its contraction with the period-one generator \(X\) is the constant 2. Its difference from \(d\mu+2\,df\) on the product tube is exact, with a primitive constant along the orbits. Extend over a short invariant boundary collar and subtract the differential of this primitive times an invariant cutoff. This gives the asserted formula on the inserted tube after fixing an additive constant. The one-form still has contraction 2 and integral periods, hence integrates to a submersion. Its fibres are connected by primitive degree. Each sees the order-two branched orbit cover above. In one fibre the positive \(f\) parametrization on \(J_*\) satisfies \(\mu=p'-2f\), and \(z_a\) gives the normal disk. Thus increasing \(f\) by one on the lift projects to *negative* two turns of \(\mu\) in the orbit space; the peripheral lattice itself is unoriented here.

The vector field \(X/2\) advances time at unit rate, with one-period return the covering involution. It moves the centre of the reverse-surgery ball by half of \(J_*\). For a return fixing that ball use, on the tube and a product collar,
\[
           Y=X/2+\rho\big(\partial_\mu-\tfrac12\partial_f\big).
\]
Here \(X=\partial_f\), \(\rho=1\) on the tube containing the marked pieces and tapers to zero on its collar; arrange the time formula on a slightly larger collar. Extend \(Y=X/2\) beyond it. The correction is fibre-tangent and \(dp'(Y)=1\). In a fixed fibre the induced return reads
\[
       (z_a,f)\longmapsto
       \big(z_a,f+\tfrac12(1-\rho)\big)
\]
on the radial transition. It is the identity on the inner tube and is the half-period involution outside. There is no extra rotation of \(z_a\). Different radial cutoffs interpolate through these same marked constructions. This gives the point and normal-frame transport that would be lost by just applying the deck involution to a pointed diagram.

Cut \(S^1_f\) into the intervals \(I,I'\) of E07. In each fibre the ball \(D_a^2\times I'\) cuts a single standard subarc out of \(J_*\). The complementary arc \(\eta\subset B^3=S^3\setminus\operatorname{int}(D_a^2\times I')\) runs along \(\{0_a\}\times I\). Endpoints are the two poles at the ends of \(I\), with disk charts inherited from \(D_a^2\). Under the \(Y\)-trivialization the ball, this arc and both chart germs return pointwise. Their mapping torus is the compressed exterior \(E_T\) decorated by the annulus \(\mathcal A\). In these coordinates the reverse circle tracks the centre of the ball, and the normal sphere and both polar chart framings have product transport. Attach \(S^2\times D^2_\mu\) by \(j_T\) to \(E_T\); capping the two ends of \(\mathcal A\) by the indicated normal disks reconstructs the *original* belt \(K\). This is a relative mapping-torus description of the original marked pair with a specified monodromy on a knotted arc in a ball. A trivialization of the unmarked \(B^3\) bundle need not trivialize the motion of the arc.

For the literal cap map in these movie coordinates, write \(v=(z_a,f(v))\in\partial(D_a^2\times I')\). On the physical sphere cap the normal boundary angle is \(\mu\). The conversion to the boundary of the fibrewise ball is
\[
              (v,\mu)\longmapsto (v,t'=\mu+2f(v)).
\]
Its inverse subtracts \(2f(v)\). At each marked pole the offset is constant. Over the whole cap the corresponding rotation of the normal disk depends smoothly only on \(v\) and extends across that disk. Thus the retained polar disks carry a specified parametrization even when the time coordinate and the old normal angle differ. For the alternate Gluck cap precompose this boundary map by the rotation in \(j_T\tau\) from note 03.

In fact the arc is knotted. If it were boundary parallel, its exterior in the ball would be a solid torus. The return on that solid torus fixes the meridian of the arc with sign \(+1\) by the oriented normal-disk chart. This meridian generates its infinite cyclic fundamental group. The mapping torus would have group \(\mathbb Z^2\), whereas its meridian filling in note 03 surjects onto a group containing \(Q_8\). This strengthens the straight-product test to this particular moving-arc description. It also proves that the lifted \(J_*\) is nontrivial since the removed arc is standard in its ball.

The construction supplies the geometric input for making a diagram. One can lift an actual bridge or cell decomposition of the signed E07 tangle to the two sheets, mark the filled core and its two poles, and put the indicated puncture-fixing return on that splitting. To date no list of the resulting three punctured-surface homomorphisms or slide sequence has been extracted. The native comparison here is at the level of a smooth pair reconstructed by the arc movie. [Independent source replay](../research-progress/handoffs/13_E04E_RELATIVE_MOVIE_REPLAY.md)
