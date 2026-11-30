# Review of 09 (embedded surface disproof, SP4-ESD)

| | |
| --- | --- |
| Date | 29 November 2026 (America/New_York) |
| Prepared for | Edward B. Baker III, at his request |
| Prepared by | Claude (Anthropic), model Claude Fable 5.2 (`claude-fable-5-2`), reasoning effort `max`, in one Claude Cowork session. No subagents. No human has checked this review. |
| Subject | `papers/investigations-2/09_embedded_surface_disproof` (manuscript, register, overview, numerics) |
| Version reviewed | commit `a6bbf5dcb8a5` of 29 November 2026, 17:06 −0500, clean working tree |
| Evidence | Reading of the files listed under Scope; 16 recomputations with SnapPy and its knot Floer package (scripts and log in [the checks folder](REVIEW_09_EMBEDDED_SURFACE_DISPROOF_20261129_checks/README.md)); published sources at the levels recorded in the [source receipt](../../../../../references/claude/SOURCE_NOTES_LAST_CIRCLE_AND_SURFACE_REVIEWS_20261129.md) |
| Independence | A different vendor's model from the pipeline that produced the branch. I knew the repository's earlier material and wrote the [review of 07](../../../07_counterexample_tests/reviews/claude/REVIEW_07_COUNTEREXAMPLE_TESTS_20261128.md), where the source of this knot was checked, so this is an informed outside reading, not a blind one. |
| Repository changes | This file, its checks folder, the companion [brainstorm note](../../brainstorm/notes/claude/DISK_SEARCH_AND_DEFINITE_RESULTS_20261129.md), the source receipt shared with the review of 08, and appended reference entries. Nothing else was changed and nothing was committed. |

## Scope and depth

Depth A means recomputed or re-derived independently, B means read once in full without finding a gap, C means statement and surroundings only.

| Material | What I did | Depth |
| --- | --- | --- |
| [Manuscript](../../manuscript/embedded_surfaces_and_exotic_spheres.tex), 1,358 lines | Read in full. The knot-level facts it uses were recomputed from the frozen diagram. | B, A for the facts in Section 2 below |
| [Register](../../research-progress/REGISTER.md), [overview](../../research-overview/OVERVIEW.md), README, [reference index](../../references/README.md), numerics README | Read in full | B |
| Numerics | Ran `e45_two_switch_link.py` and `e17_unknotting_witness.py` as shipped; read the heads of two more scripts | A for those two outputs |
| The 37 notes, 29 replays, handoffs, continuation and closing notes | Not read | none |
| Published sources | Dunfield–Gong: abstract and roughly the first third through a text reader; Section 5.13, Theorem 5.14 and Table 11 were beyond the reader's limit, so for them I rely on the repository's own recorded reading, on Manolescu's survey and on the statement of Theorem 1.12 in the introduction. Manolescu's survey: Section 7.3. Nakamura and Kegel–Spreer: the passages named in the receipt. Oliveira-Smith and Dunfield–Lipshitz–Schütz: listings and abstracts. | as stated |

## 1. Summary

The mathematics I read is correct at depth B, and every fact about the knot $16n68278$ that I recomputed agrees with the branch. Criterion 2.1, which turns a smooth disk for this knot in the ordinary four-ball into a homotopy sphere in whose puncture the companion bounds a disk, is the Manolescu–Piccirillo construction and its proof is complete.

The route is a bet that this knot is slice. Nothing short of an explicit disk gives a result about the conjecture, and the manuscript is clear that its propositions are obstructions to specified constructions that leave sliceness open. What the branch has built is a set of necessary conditions on a disk (a midpoint normal form, a crossing bound for a ribbon successor, twist indices, the exclusion of composite one-fusion successors) and a list of particular movies that fail. Those are sound. They cover a very small part of the space of possible disks, and the branch has no enumerator for that space, no measure of how much has been excluded, and no rule for stopping.

The branch also does not place the bet in its public context. Dunfield and Gong's census decided smooth sliceness for all but about 11,400 of the 352.2 million prime knots with at most 19 crossings, and every one of the roughly 1.6 million slice knots they found is ribbon; $16n68278$ is among those their search left undecided, so the disks a machine band search finds easily have very likely been looked for already. Kegel and Spreer ran a second systematic search this year with this knot in its seed set and report no ribbon certificate. In the two earlier instances of this strategy that have been resolved, the sphere turned out standard: Nakamura showed that the five Manolescu–Piccirillo knots are not slice, and Oliveira-Smith showed that a homotopy sphere built by Dunfield and Gong is standard. Nakamura's and Kegel–Spreer's papers are cited nowhere in the repository; Oliveira-Smith's paper and Manolescu's survey are cited in 07 but not in this branch; none of the four had a record in the canonical bibliography. Nakamura's mechanism bears directly on this knot (Section 4).

My recommendation is to turn the route into a bounded machine search with a stated stop rule, using the published code, and otherwise to close it; and to treat a proof that the knot is not slice as an equally valuable outcome, since it retires the route. The second, native route (a genus saving in the puncture of the presentation sphere) depends on that sphere's status, which the review of 08 argues should be recorded as open, and on an unrefereed preprint.

## 2. The knot: what I recomputed

All of the following were computed from the planar diagram frozen in 07/01 note E08, without using the branch's scripts.

| Statement | Result |
| --- | --- |
| The frozen diagram is SnapPy's diagram of `K16n68278` with labels shifted by one, and its exterior is isometric to the census manifold | confirmed |
| Seven positive and nine negative crossings | confirmed |
| Knot Floer homology: Seifert genus 3, total rank 97, $\tau=\nu=\epsilon=0$, Alexander polynomial 1 | confirmed |
| Ranks by $\delta$-grading: $(2,7,10,11,10,7,2)$ and $(2,7,10,10,10,7,2)$ | confirmed |
| Both one-variable complexes have homology $\mathbb F[v]\oplus(\mathbb F[v]/v)^{48}$, so both torsion orders are 1 | confirmed, by cancelling arrows in the complex SnapPy returns |
| No single crossing change of this diagram unknots; changing two crossings of opposite sign does, so $g_4\le1$ | confirmed; the unknotting pairs are (1,7), (1,8), (2,14), (3,14), (7,9), (7,10), (8,9), (8,10) |
| The state-sum coefficients at $q^{-13},\dots,q^{13}$ | confirmed |
| Turaev genus 3 for this diagram | confirmed |
| The 52-crossing two-switch link has two unknotted components with linking number 0, and its double branched cover has cyclic first homology of order 112 | confirmed |
| Correction terms of $S^3_{9/2}(T_{2,3}\#T_{2,3})$: $\tfrac19(-10,-10,-18,-16,-4,0,-4,-16,-18)$, and exactly one of the 81 sums for two copies vanishes | confirmed, using the Ni–Wu formula with $V_0=V_1=1$ from memory |

Two consequences are worth stating in the manuscript. Since $\epsilon=0$ and both torsion orders are 1, the knot Floer complex is that of the unknot plus acyclic summands, so no concordance invariant extracted from that complex can obstruct a disk, and the torsion-order bounds of Juhász–Miller–Zemke give only their trivial value. The companion inherits this: knots with the same zero surgery have the same $V_0$ for the knot and its mirror, so the companion also has $\epsilon=0$ (this uses Hom's characterisation, from memory). The obstruction to the companion is necessarily of Khovanov type, which is what Dunfield and Gong use. The note `E50_SURGERY_TERMS` appears to record part of this; I did not read it.

## 3. The manuscript section by section

| Part | Content | Reading |
| --- | --- | --- |
| Section 1 | Coordinate-puncture comparison $g_W(K)\le g_4(K)$, with equality when the sphere is standard | B. Correct: a surface in the ball misses the point where the sum is formed. |
| Section 2 | Criterion 2.1 | B. Correct and complete, including simple connectivity. The remark that the resulting sphere is not identified with the Miller–Schupp sphere is right and important. |
| Sections 3–4 | Movie requirements; midpoint with prescribed counts; crossing bound for the intermediate knot; twist indices; composite exclusion; prime satellite; separated feet | B. The inputs I could test (Floer ranks, torsion orders, unknotting data, the determinant 112) are right. The imports from Zemke, Levine–Zemke, Juhász–Miller–Zemke, Eudave-Muñoz and others were not re-read. Agol's theorem that ribbon concordance is a partial order, which the branch does not cite, is the natural reference for the successor relation. |
| Section 5 | Two-belt inequality on the native puncture | C |
| Section 6 | Lower bounds that distinguish fillings; the double sum $D\#D$ with $D=D_+(T_{2,3},2)$ | B for the structure, A for the nine correction terms. The genus-one step rests on Lemma 3.1 and Proposition 3.8 of Lee's preprint. |
| Section 7 | Outstanding constructions | B. States correctly that a nonsliceness theorem for this knot would retire the implication. |

One correction. The manuscript's bibliography (line 1348) links Lee's preprint through a third-party host, `borowiecki.dev/pdf/2610.40183`, although it labels the link as arXiv. The canonical record `references.bib` has the arXiv address. The link should point there, and since the preprint is a month old, unrefereed, and asserts that a lemma of Gilmer is false as stated, the dependence deserves a sentence in the text: the branch uses the part that survives, and that part has not been replayed in the repository.

## 4. What the public record says about the bet

**Status of the knot.** Manolescu's survey (version 2, 29 March 2026, Section 7.3) lists $16n68278$ as a knot of unknown sliceness that has a zero-surgery friend which is not slice. That is the published status and the branch's own reference index agrees with it. One caution for anyone citing the newer literature: Kegel and Spreer refer in one place (their Section 6.3) to the Dunfield–Gong knots as not smoothly slice and in the next section say that they admit a friend that is not smoothly slice. The second wording is the correct one; the first is loose and is not a theorem.

**The census.** According to their abstract, Dunfield and Gong settle smooth sliceness for all but about 11,400 of 352.2 million knots, and the slice ones are all ribbon. A hand search for a ribbon disk therefore starts from the position that a large automated band search has already failed on this knot. I could not read their Section 5 and cannot say how far that search went on this particular knot; the branch should record its parameters, because they define what is left to try.

**A second machine search.** Kegel and Spreer's concordance search (their Algorithm 3: band moves to knots concordant to a seed, followed by a search for friends and ribbon tests on the friends) is the systematic version of what Section 4 of the manuscript calls a ribbon successor. Their seed set contains the Conway knot and three Dunfield–Gong knots including this one; they report, as I read the passage, 184 diagrams tested with 30,000 bands each and no ribbon certificate. Their ribbon tests are on the friends, not on the seeds, so this is not a direct test of the knot. It does mean that the code and data for a far larger search than the branch's exist and are public.

**Base rate.** The strategy has two resolved instances. Nakamura proved that the five knots of Manolescu and Piccirillo are not slice. Oliveira-Smith proved that a homotopy sphere constructed by Dunfield and Gong is standard, with the corollary that the knot $18nh_{00000601}$ is slice. Both ended with a standard sphere. Two cases are not a statistic, but they are the only evidence there is, and the manuscript cites neither.

**Nakamura's mechanism applies to this row.** For a zero-surgery homeomorphism coming from an RBG link whose component $R$ is an unknot with framing $\pm1$, Nakamura shows (his Lemma 3.1 and Corollary 3.2, as I read them through a text reader) that if one knot is slice then the other bounds a null-homologous disk in a punctured $\mathbb{CP}^2$ of the appropriate orientation. The published comparison for $16n68278$ is the row $r=+1$. So if the knot were slice, its companion would be H-slice in a punctured projective plane. Rasmussen's invariant presumably vanishes on the companion (otherwise Nakamura's argument would settle the matter and no refined invariant would be needed), so this does not decide anything by itself. It does turn the question "is the knot slice" into the question "does the invariant that detects the companion also obstruct H-sliceness in $\mathbb{CP}^2$". I do not know the answer; the companion note says what would be needed. It is a route to the other definite outcome.

## 5. The native route

Sections 5 and 6 propose to exhibit, in the puncture of the presentation sphere, a surface of genus below the four-ball genus of its boundary knot. Three things should be said about it. Its value depends on the sphere not being standard, and after the public record discussed in Section 4 of the review of 08 the honest status of that sphere is open, neither recognised nor suspected. Its upper-bound side requires an explicit embedded surface in a manifold given by a handle diagram, and the manuscript has the bounds $1\le g_W\le2$ with no construction of genus one. Its lower-bound side rests on the preprint discussed above. The route is legitimate, and nothing in it is wrong; it is two open constructions and one unrefereed import away from a statement.

## 6. Evidence and process

The branch has 133 files, all dated 29 November 2026: a manuscript of 1,358 lines, 37 notes, 29 replays and 19 scripts. The replays come from the same pipeline. There is no Lean, and for this branch that matters less than usual, because the only result that would count is a disk, and a ribbon disk is certified by a band presentation that any knot-theory package can check in seconds. The computations I reran are reproducible and correct.

The register records exclusions round by round and chooses the next movie to try. It does not record what fraction of any defined search space has been covered, and it could continue indefinitely in this mode.

## 7. Recommendations

State the bet and its context in the manuscript: the published status of the knot, the census numbers, the two resolved instances, and the Kegel–Spreer search. Add the missing sources to the canonical bibliography (done with this review, with reading levels in the receipt).

Replace the hand search by a bounded machine search. Define the space (number of bands, crossing budget for the intermediate diagram, number of random diagrams), use the necessary conditions of Section 4 of the manuscript as filters, run it with SnapPy and the published Dunfield–Gong and Kegel–Spreer code, and fix in advance the budget after which the route is closed. Record the parameters of the published searches first, so that the new search is not a repetition.

Open the opposite question as a task of equal standing: can the knot be shown not to be slice through H-sliceness of the companion. A positive answer closes the route cleanly.

Correct the link to Lee's preprint and mark the dependence. Record the presentation sphere as open in the passages that motivate the native route, and decide whether that route is pursued or parked; at present it advances by neither construction.

## 8. Checks

Scripts and the run log are in [the checks folder](REVIEW_09_EMBEDDED_SURFACE_DISPROOF_20261129_checks/README.md). They were run in this session's cloud workspace with Python 3.13.18, snappy 3.3.2, spherogram 2.4.1, snappy_16_knots 1.21 and knot_floer_homology 1.2.2.

| Script | Checks | Failures | Covers |
| --- | --- | --- | --- |
| `check_01_knot.py` | 13 | 0 | Identity of the diagram, signs, knot Floer data, torsion orders, unknotting data, state sum, Turaev genus, correction terms |
| `check_02_two_switch_link.py` | 3 | 0 | Components, linking number and determinant of the 52-crossing link |

## 9. Sources

Bibliography keys refer to [`references/references.bib`](../../../../../references/references.bib); reading levels and locators are in the [source receipt](../../../../../references/claude/SOURCE_NOTES_LAST_CIRCLE_AND_SURFACE_REVIEWS_20261129.md).

New records used here: `DunfieldGong2025Ribbon`, `Manolescu2026KnotsFourManifolds`, `OliveiraSmith2026DunfieldGongSphere`, `DunfieldLipshitzSchuetz2023Local`, `Nakamura2023TraceEmbeddings`, `KegelSpreer2026ExoticTraces`, `Agol2022RibbonOrder`. Existing records: `ManolescuPiccirillo2021ZeroSurgeries`, `Gordon1981RibbonConcordance`, `RenWillis2024Khovanov`, and the entry for Lee's preprint. Hom's survey is a pointer from memory.

## 10. Not covered

I did not read the notes, the replays or the handoffs, and I did not re-read the imported theorems on ribbon concordance, tangle sums or torsion. I could not read Section 5 of Dunfield–Gong. I did not run the Dunfield–Gong or Kegel–Spreer code, and I made no search for a disk myself. The statements about the companion's Floer invariants and about Nakamura's lemma are from one reading each and should be replayed before they are relied on.
