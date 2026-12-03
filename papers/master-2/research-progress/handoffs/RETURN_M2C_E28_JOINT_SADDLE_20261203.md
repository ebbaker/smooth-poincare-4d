# SP4-M2C E28 · No separating S4 image in the joint saddle quotient

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E28 exact group calculation. Requested routing GPT-6.2 Sol/ultra. Independently verified serving variant and effort are unavailable. Observed working HEAD ef772fc2f015. The input is the oriented smooth regular three-sphere of signed positive #75, with the original arrows, actual lower zero-parallel, and the two R26 spectator detours using the fixed R27 high paths. The signed gluing identification retains its inherited ordinary-precision qualification. [R28 and E28 request](../02_PROGRESS.md#r28--both-stationary-dots-in-the-same-saddle-complement--before-the-joint-test)

**Result.** The joint saddle quotient has no \(S_4\) representation separating the filled \(U_1\) loop from the positive slid-knot meridian. The search exhausted all 125 component cycle-type triples and checked 867 assignments with the \(m\)-foot image fixed to a representative of its class. This includes 745 assignments with both spectators nontrivial. The old positive E142 saddle reproduced the E146 separating control. The result is for the specified high-lift band and the saddle quotient. Conjugacy in the full retained-link exterior and an embedded one-hit disk remain open.

## The marked quotient

Read the full raw chart with \(U_1\) and the upper framed companion filled meridionally, retaining \(U_0,R,m\) and the lower attachment in its physical parallel position. After the stationary lower core is omitted, the selected zero-parallel can be identified with its raw lower core by translation in its framed normal product. The E139 copy marks check this identification at every affected crossing. Label each positive meridian by the outgoing retained undercrossing. With outgoing label \(c\), before-arc \(p\), over-arc \(o\) and sign \(s\), the equation is \(x_c=x_o^{-s}x_p x_o^s\). Direct reading gives 62 retained old rows, with 40 generators on \(m\), 11 on \(U_0\), 10 on \(R\), and one on the lower component. All rows are used, including the lower self-conjugation row involving the other dot. [Raw signed rotation](../../../investigations-2/09_embedded_surface_disproof/02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json) · [E139 physical copy and signs](../../../investigations-2/09_embedded_surface_disproof/reviews/E139_SURVIVOR_REPLAY.md#signed-splice-on-the-original-chart)

| Level datum | Arc in the joint raw presentation |
| --- | --- |
| \(m\) at \(51.1\to70.0\) | \(x_{87}\) |
| Lower foot at \(140.2\to141.1\), transferred to its zero-parallel | \(x_{138}\) |
| Trefoil gate \(112.1\to135.0\) | \(x_{120}\) |
| \(a\) at \(29.2\) | \(x_{57}\) |
| \(q\) at \(4.2\) | \(x_4\) |
| Positive \(K\)-meridian on the unchanged \(m\)-arc after \(10.0\) | \(x_{10}\) |

For the two R26 detours, lift the stipulated high meridians at \(19,29,4\) and then fill \(U_1\), making the first one the identity. Write \(a=x_{57}\) and \(q=x_4\) in this raw quotient. The positive \(a\)-detour has whisker \(q a q^{-1}a q^{-1}\). The negative \(q\)-detour has whisker \(q a q^{-1}a\). Their ordered conjugate product reduces to \(q a q^{-2}\). The subsequent unchanged positive E142 gate reads \(x_{120}\) on the forward rail, since visit \(146.2\) is a positive underpass. On the oppositely traversed rail the gate word is \(x_{120}^{-1}\) and precedes the inverse detour word. Thus the two-headed equation is
\[
 W=x_4 x_{57} x_4^{-2} x_{120},\qquad
 x_{138}=W^{-1}x_{87}W .
\]
The orientation is the \(m\)-to-lower comparison with positive meridians at both feet. In the complement of the saddle the small meridians are identified by transport under the band. Equivalently, the complement has a relative \(2\)-handle enforcing this equation on the input exterior. The reverse saddle also gives a relative \(2\)-handle on the outgoing side, so the retained outgoing link group surjects onto this complement group. A representation of the quotient can therefore contradict the required conjugacy. Equal cycle types in the quotient are weaker than the desired conjugacy in the full link exterior. [Frozen shortest band factors](../../numerics/m2c_rim/exact_band.json) · [E142 signed gate visits](../../../investigations-2/09_embedded_surface_disproof/notes/E142_TREFOIL_GATE.md#rotation-and-inverse)

The \(U_1\) loop starts just after \(17.0\) in the printed direction. Its filled word, as signed meridian labels, is
\[
 (-22,126,-74,134,-120,-114,89,-110,113,119,51,136,-60,37,-3,
 60,-136,-28,-139,138,26,-47,10).
\]
It is obtained from 25 retained over-arc visits by free cancellation. The two individually filled projections agree with the E26/E27 foot conventions. For \(U_0\) alone the forward word is \(x_{57}x_{16}\), with feet \(x_{87},x_{138}\). For \(R\) alone it is \(x_{86}^{-1}x_{120}\), with \(m\)-foot \(x_{114}\) and the sole raw lower meridian as its target. The \(R\)-only mark \(q\) becomes \(x_{86}\) as its joint undercrossing with \(U_0\) disappears. [All rows, marks and projected words](../../numerics/m2c_rim/saddle_joint.json)

## Positive parent calibration

For the old positive chart set the detour word to the identity. After omitting the stationary lower core, replace the copied lower labels by their raw counterparts, including \(142\mapsto138\) and \(145\mapsto139\). On the old gate use
\[
 x_{146}\mapsto x_{138},\qquad x_{147}\mapsto x_{87},\qquad
 x_{148}\mapsto x_{138}x_{120}x_{138}^{-1},\qquad x_{149}\mapsto x_{120}.
\]
All 62 nongate rows become the corresponding raw rows exactly. The four gate rows become the parent saddle equation \(x_{138}=x_{120}^{-1}x_{87}x_{120}\), its conjugated inverse, and two identities. The marked \(U_1\) word also agrees after substitution. The E146 archived positive coloring with \(U_0\) filled lifts by assigning \(U_0\)-meridians the identity. It checks against all 62 raw rows and the old saddle equation, and gives \(\rho(U_1)=1\) and \(\rho(x_{10})=(1\,2)(3\,4)\). Thus the same marked loop and positive meridian are used in the parent and the trial. [E146 printed separating control](../../../investigations-2/09_embedded_surface_disproof/notes/E146_POSITIVE_SPECTATORS.md#the-restored-rim-detects-the-positive-turn) · [E146 exact colors and rows](../../../investigations-2/09_embedded_surface_disproof/numerics/e146_positive_spectators.json)

## Exhaustive finite result

The search partitions assignments by the cycle types on \(m,U_0,R\). Along any retained component all positive Wirtinger meridians are conjugate. The saddle equation requires the lower meridian to have the type on \(m\). Simultaneous conjugation permits one representative for \(x_{87}\) in each \(m\)-type and imposes no other normalization. For each of the \(5^3=125\) cases the script enumerates exact compatible values for all rows. The saddle table uses \(W^{-1}x_{87}W\) to compute the unique lower value for each assignment to the forward-transport variables. Constraint propagation removes a value only if it has no supporting tuple. The search branches over all remaining values and evaluates all 62 original rows and the saddle equation again on every complete assignment. No separation was found, so all cases ran to completion.

| Cycle type on \(K\) | Checked assignments | Exactly equal marked images | Both spectator images nontrivial |
| --- | ---: | ---: | ---: |
| Double transposition | 192 | 128 | 161 |
| Four-cycle | 36 | 36 | 21 |
| Three-cycle | 27 | 24 | 13 |
| Transposition | 36 | 36 | 21 |
| Identity | 576 | 576 | 529 |
| **Total** | **867** | **800** | **745** |

The other 67 assignments give distinct images of the same cycle type, which are conjugate in \(S_4\). The numbers are assignments with the single \(x_{87}\)-normalization, not counts modulo its residual centralizer. This finite result uses the R27 high paths in the complement before the saddle. Specifying only the dotted unlink word of a band leaves the lifts past the trefoil and lower companion undetermined. Even for the fixed high paths, the calculation leaves untested representations of the full outgoing exterior that do not factor through the saddle quotient. [Replay code](../../numerics/m2c_rim/saddle_joint.py) · [Exact exhaustive receipt](../../numerics/m2c_rim/saddle_joint.json)

## Receipts

SHA-256 prefixes are the R28 register snapshot 0fce7db1f7a6, raw rotation ae12a8c785b4, E139 copy a0abb3425b4f, positive E142 receipt 40ff07ea717f, E146 control 7dd5068b0aef, and exact-band factors 8a1701c59370. The E28 script and JSON prefixes are c9f31aff42ff and 3bcda2a51ab4.
