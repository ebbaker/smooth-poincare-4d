# Research overview — Fibred two-knot spheres

4 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session. Setup baseline `03d016df`. The [register](../research-progress/REGISTER.md) alone owns live status. *Repo* marks a statement of a linked repository file at its owner's level. *Working* marks an argument of the review session that nobody has replayed. *Abstract* and *from memory* are as in the atlas. Nothing from the literature is an import until the reading tasks return.

## Objects and conventions

Everything is smooth and oriented. Let \(M\) be a closed three-manifold, \(\varphi\) an orientation-preserving diffeomorphism, \(V\) its mapping torus and \(C\subset V\) a section, a circle meeting every fibre once. A circle in a four-manifold has two normal framings. \(\Sigma^\varepsilon(M,\varphi,C)\) is the surgery on \(C\) with framing \(\varepsilon\). When it is a homotopy sphere, the belt sphere is a two-knot whose exterior fibres over the circle with fibre \(M\) minus a ball, and the two framings give a sphere and its Gluck twin.

An *intermediate* for a homotopy sphere \(\Sigma\) is a closed four-manifold \(W\) with a circle \(\delta\) such that \(\Sigma\) is a framed surgery on \(\delta\). Homotopic circles in a four-manifold are isotopic (Repo: the transversality argument of [E76](../../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/reviews/E76_RECOGNITION_TRANSFER.md)), so the result depends only on the conjugacy class of \(\delta\) up to inversion and on the framing. Recognition then has two parts: a computation in the group of the intermediate, and a move that replaces one intermediate by another for the same sphere.

## Mechanisms

| | Mechanism | Level at setup |
| --- | --- | --- |
| M1 | Equivariant recognition. If \(W\) has a fixed-point-free effective circle action whose orbit-orbifold group is cyclic, or dihedral of order \(2p\) with \(p\) odd and an orbit of isotropy two, then a homotopy sphere obtained by surgery on a circle of degree one is standard, for both framings. | Repo, replayed, for the two groups E76 treats; working for general odd \(p\); Jabłonowski's Propositions 8.7 and 8.8 read as statements |
| M2 | Torus twist. A multiplicity-one torus surgery on the boundary of a solid torus that meets the section once returns the same four-manifold and section with the framings exchanged. Equivariantly, twisting the projected loop \(b\) times around a strand of isotropy \(b\) changes the orbit orbifold. | Working: Lemma A.1 of the review |
| M3 | Logarithmic transformations in fishtail neighbourhoods, which relate Cappell–Shaneson spheres of different matrices. | Abstract: `Gompf2010MoreCappellShaneson` |
| M4 | Theorems for a monodromy with a fixed point, where the knot is a branched twist spin. | From memory; not used at setup |

## Classes at setup

| Class | Cases | Status and mechanism |
| --- | --- | --- |
| Prism fibre of order \(d=3k+8\), \(k\) odd | The \(a\)-framed closings at 11 and 17 | Standard, replayed, by M1 |
| | The opposite framings at 11 and 17 | Unresolved; candidate by M2 then M1, working |
| | Other orders | No marked diagram in the repository |
| Prism fibre of order 7 | Both closings | Standard, imported, by M1 |
| Other spherical fibres with periodic monodromy | The list of Plotnick and Suciu | Not opened |
| Three-torus fibre | Cappell–Shaneson spheres | Reported standard in a range of traces and in further families by M3; open in general |
| Sum of copies of \(S^1\times S^2\) | Calegari's spheres | Reported standard; a control for the class |

## Setup statements

- **F1 · Two-stage model.** In the chart \(S^1_a\times D^2_\mu\times S^1_f\) around a regular torus, surgery on the section with slope \(a+s\mu\) is surgery on the compressed sphere followed by reverse surgery on a circle \(\delta\) in a manifold \(W_s\) over the filled orbifold \(O(a+s\mu)\), and the framing is \(s\) modulo two. *Repo, replayed, for the order-17 prism (E76). The argument is local, so it applies to any fixed-point-free effective circle action with a regular loop: working.*
- **F2 · Framing exchange.** Lemma A.1 of the review and its equivariant form. *Working.*
- **F3 · The twisted groups.** For the ring of Appendix A.2, ring slope two and filling slope \(a+2\mu\), the orbit group is \(D_{22}\) at order 17 and \(D_{18}\) at order 11. *Machine proof of a finite statement, two implementations. The words are those of the certificate note [E03](../../../investigations-2/05_certificates/notes/E03_MARKED_SWEEP.md) with the review's ring.*
- **F4 · Odd dihedral recognition.** M1 for every odd \(p\). *Working: E76's argument with 3 replaced by \(p\).*
- **F5 · The candidate.** The opposite framings at orders 17 and 11 are standard. *Working, conditional on F1 to F4 and on E70's diagram being the orbifold of the marked section.*
- **F6 · Even isotropy.** A twist around a strand of odd isotropy reaches no new framing. M2 needs a locus of even isotropy. *Working.*
- **F7 · The family.** With corner exponent \(-k\) the twisted group maps onto \(D_{2(k+8)}\) for every \(k\), and equals it for \(k=1,3,5,7\). *The epimorphism is a hand computation, working; the equality is a machine proof about words whose geometry is checked in the repository only at \(k=1,3\).*

## Where simple connectivity enters

In M1 it enters twice: a homotopy of circles becomes an isotopy, and the classification of circle actions is applied to a simply connected four-manifold. On the two controls of entry 2 of the [list of traps](../../../../AVOID.md) the last step is not available, so the mechanisms do not run there. This is a statement about a class and gives nothing on an arbitrary homotopy sphere.

## Unresolved decisions

1. Which family runs the replay of the candidate: SP4-M2CUT, as its task E03, or this branch, as FTK-E01. The author decides.
2. Whether to derive the marked diagram for a general order first, or to read the list of spherical fibres first and look for the classes M2 can reach.
3. Whether the three-torus class is entered beyond one calibration.

## Reasons the frame may fail

- The candidate may fail its replay. The most likely place is the diagram or its marking.
- The words of the family are extrapolated beyond orders 11 and 17.
- M2 needs even isotropy, and other classes may have none.
- For the three-torus fibre there is no circle action with a finite orbit group, the known moves are M3, and their enumeration by trace is published. Opening a search there without a new move is the pattern of entry 35 of the list of traps.
