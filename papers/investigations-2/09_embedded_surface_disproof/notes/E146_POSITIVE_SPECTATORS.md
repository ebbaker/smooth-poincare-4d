# E146 · Restoring the original rim after the positive trefoil turn

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex, selected research lead retained, exact serving model and effort unavailable. Input `131bcb3f06e1`, positive #75, original row-1 disk, printed orientations, smooth oriented regular three-sphere. The signed hyperbolic identification is inherited at ordinary precision. Write \(R=U_2\) for the *original* rim and \(K_+\) for the positively wound slide. Positive means that the rail from \(m\) toward the lower parallel crosses positively underneath the printed trefoil axis. [Frozen spectator test](../research-progress/handoffs/REQUEST_E145_RESTORE_DOTS_20261201.md)

**Claim.** Every smooth transverse spanning disk for the actual \(U_1\) disjoint from \(R\) meets \(K_+\) at least three times. Any spanning disk meeting \(K_+\) exactly once must meet \(R\) in at least one opposite-sign pair. Both statements permit arbitrary intersections with \(U_0\) and both stationary framed curves.

## Putting the lower parallel in the correct group

Keep both old framed curves on the 132-crossing slide. The new trefoil gate and the old dot gate meet the same side of the approach face. Its signed cyclic list after the slide is \((51.1,144.0,135.0,112.0,116.1,87.1)\). Along the boundary the trefoil axis runs against its printed direction. Transferring the two-rail stencil thus reverses the *axis* word. Number the new crossings 146 through 149 along the printed trefoil, keeping the directions on the outgoing and returning rails. The lead generated both signed 136-crossing rotations this way and compared every signed visit with the builder. The two independent signed constructions use the physical zero parallel and have framing \(+3\) by Kirby's Operation 2. [Full diagrams](../numerics/e142_trefoil_gate.json) · [Kirby, §1, pp. 36–37](https://math.berkeley.edu/~kirby/papers/Kirby%20-%20A%20calculus%20for%20framed%20links%20in%20S%5E3%20-%20MR0467753.pdf#page=2)

First fill all the dotted tubes and omit the stationary framed cores. In the positive chart the uncancelled longitude letters along \(U_1\), based immediately after 17.0, are \(x_{146}x_{21}^{-1}x_{10}\). The crossing equations give \(x_{146}=x_{16}^{-1}x_{10}x_{16}=x_{21}\). Hence this marked loop equals \(x_{10}\) in the actual knot group. For the negative chart the first letter is instead \(x_{149}=x_{16}x_{10}x_{16}^{-1}\), and the same trefoil representation sends the whole longitude to \((1\,3)\) and a positive meridian to \((1\,2\,3\,4)\). The two lower transports genuinely differ. [Raw crossing relations and elimination](../numerics/e143_peripheral_replay.json)

There is a separate pair control. Restrict to \((U_1,K_\pm)\), apply empty signed face moves and evaluate the writhe-normalized bracket on each resulting 15-crossing diagram. The control is a positive Hopf meridian along the same isolated three-crossing knot. With \(t=A^{-4}\), the Jones breadths are five for positive, nine for negative, and five for the control. The *whole* positive polynomial agrees with the control. All coefficients and the diagram reductions are in the [receipt](../numerics/e146_positive_spectators.json). The calculation uses the [E138 signed convention](../numerics/e138_jones_pair.py) and [Kauffman, Theorem 2.6](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/kauffmanjones.pdf#page=5).

## The restored rim detects the positive turn

Delete \(U_0\) and the stationary \(\gamma_u,\gamma_\ell\); restore the solid tube of \(U_1\), retaining its core as a marked loop. Work in \(S^3\setminus\operatorname{int}\nu(R\cup K_+)\). The longitude of that restored tube pushes onto the printed \(U_1\). Name each positive meridian by the outgoing under-arc. At sign \(s\) with previous arc \(p\) and over-arc \(o\) the equation is \(x_c=x_o^{-s}x_p x_o^s\). The following images in \(S_4\), in one-line notation with the rightmost factor acting first, satisfy all 33 relations.

| Images of 1, 2, 3, 4 | Outgoing under-arcs |
| --- | --- |
| 2, 4, 3, 1 | 2, 76 |
| 2, 1, 4, 3 | 3, 10, 34, 45, 74, 110, 113 |
| 4, 3, 2, 1 | 12, 46, 120, 148, 149 |
| 3, 4, 1, 2 | 16, 21, 22, 47, 48, 59, 60, 73, 109, 114, 119, 146, 147 |
| 1, 3, 4, 2 | 20, 75, 78 |
| 3, 1, 2, 4 | 77, 86 |
| 4, 2, 1, 3 | 85 |

Reading from above the projection immediately after 17.0, the signed labels for the underpasses of \(U_1\) are
\[
 -22,45,-74,60,-120,-114,147,-110,113,119,149,
 -60,74,-3,60,-60,60,-149,146,-47,10 .
\]
Their product is the identity. The meridian \(x_{10}\) of \(K_+\) maps to \((1\,2)(3\,4)\). Both conjugacy types persist under a change of access. The witness was found by eliminating unit-occurrence generators and testing the remaining permutations. The [verifier](../numerics/e146_positive_spectators.py) takes its generators and checks directly on the unreduced crossing rows of the retained two-component link.

A spanning disk for \(U_1\) disjoint from \(R\) and meeting \(K_+\) once would give an annulus in this exterior, by removing a small disk about the hit and using the normal collars. Its boundary would identify the two conjugacy classes. This contradicts the explicit images. The printed linking numbers with \((R,K_+)\) are \((0,+1)\). They force at least three \(K_+\) hits when \(R\) is clear, and at least two oppositely signed \(R\) hits at one \(K_+\) hit. No clearance or projection-graph hypothesis on the other components enters this argument.

On the positive pair the E145 movie realizes one hit on \(17.1\to56.2\) and transports the disk back. Restoring \(R\) allows the first \(91/93\) bigon deletion. At step two the pair's bigon \((92.3,94.2)\) belongs to the four-sided face \((76.3,94.2,92.3,78.2)\). Thus the prescribed empty support already fails at that step. The representation above also excludes every alternative one-hit disk clearing \(R\). [Reduced-pair disk and inverse](E145_POSITIVE_PAIR.md)

The first failed implication for the positive turn is lifting the one-hit disk from the two-component pair across restoration of \(R\). Reopening this specific disk criterion requires different relative transport or a defect in the signed marking or witness. An alternative band that becomes the positive one when \(R\) is forgotten has to pass the test *with* \(R\) retained. The negative turn already fails with every spectator omitted. These conclusions concern the specified first disk on the two wound presentations.
