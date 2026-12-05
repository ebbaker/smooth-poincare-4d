# E22 · Exact inverse selector on stacked four-spheres

4 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex. Bounded E packet
[SP4-M3-E22, R08](../../../master-3/research-progress/03_PROGRESS.md#r08--b14-tests-what-a-based-contraction-buys--4-december-2026)
at checkout `1c7c4dc8b301ef3534dd407e5b9b2fd9cb9997cb`. Selected helper
`gpt-6.2-sol` / `ultra`, with serving effort unavailable for independent
verification. The issued E22 paragraph, excluding trailing whitespace, has
SHA-256 `76e8d42d77998b68414c0c676097f580cbf5ce10bea051bd907a8ee8c43b72d3`.
Inputs are the signed root, the selector and rank in R08, and
the F1 orientation and seam conventions in R04. The comparison uses the
native Q input and E19 replay, plus the two standing groups. Evidence is
an independent PL proof of closure, a finite exact replay and two
fundamental-group tests. [R04 contract](../../../master-3/research-progress/03_PROGRESS.md#r04--b11-boundary-contract-and-e16-issue--4-december-2026) ·
[E19 replay](../../../master-3/research-progress/handoffs/04_E19_NATIVE_AND_REFINED_REPLAY.md)

## Selector and relative move

Work with genuine finite labelled simplicial complexes triangulating
connected closed oriented PL four-manifolds. Labels are totally ordered.
The root is the boundary of the five-simplex with its oriented boundary
chain, recognized up to an orientation-preserving simplicial isomorphism.
Either sign of the boundary chain on a particular six-element label set is
an oriented copy of the root, since one can use an odd relabelling to
reverse that sign. The promised class is the root and all its forward
top-facet stellar subdivisions, up to oriented relabelling. In particular,
the six labels at a terminal root need not be the six labels at the start of
a forward history.

Test for the root first. Otherwise let \(x\) be the least label whose link
is exactly \(\partial G\), where \(G\) is the simplex on five distinct
neighbours and \(G\) is absent from the input. The link test compares its
maximal faces with the five four-vertex subsets of the neighbour set.
The closed star \(x*\partial G\) has five pentachora. Replace it by \(G\)
using the identity on the labelled seam. The inverse stellar map sends
\(x\) to the barycentre of \(G\), is affine on each of the five cones and
fixes the seam. The resulting PL identification is the identity on the
retained exterior. The sign of \(G\) is chosen so that its oriented
boundary chain equals the old star's boundary chain. This gives a PL
homeomorphism of the closed oriented carriers and preserves their
compatible closed smooth type in dimension four. The only relative data
here are the boundary identification and the compatible gluing across it.
The count drops by four with no exterior subdivisions. [Burke–Burton–Spreer, v2, Introduction and §2.1](https://arxiv.org/pdf/2412.04768v2#page=2)

## Every inverse choice preserves the stacked class

Induct on the number \(n\) of forward insertions in a history of the input.
The root has six pentachora and is terminal. For \(n>0\), pick a history
for the proof and write the last insertion as stellating a facet \(F\) of
\(L\) at a new vertex \(w\). Denote the resulting complex by \(T\).
The history is unnecessary for running the selector. In \(T\) the vertex
\(w\) is eligible, with link \(\partial F\) and missing simplex \(F\).
Reversing at \(w\) returns \(L\).

Suppose an older \(x\) is eligible in \(T\). Every vertex of a genuine
closed simplicial four-manifold has at least five neighbours, because its
three-dimensional link is a closed PL three-sphere. Four vertices could
support at most one tetrahedron, whose faces would be boundary faces.
Each vertex of \(F\) gains \(w\) as a neighbour and keeps its old edges
under the insertion. Therefore \(x\) lies outside \(F\). Its closed star
in \(L\) already was \(x*\partial G\), with the same five neighbour labels.

If \(G\) is absent in \(L\), collapse at \(x\) in \(L\) first. Its removed
pentachora contain \(x\), so \(F\) survives. Inserting \(w\) in \(F\)
afterward gives precisely the result of collapsing at \(x\) in \(T\).
The signed tables agree because these operations leave the other's
affected facets and replacement untouched. By induction the inverse result
on \(L\) is stacked, and so is its forward stellar subdivision at \(F\).

If \(G\) is present in \(L\), it equals \(F\), since the last insertion
removed only \(F\). The five pentachora of \(x*\partial F\) together with
\(F\) form the boundary of the five-simplex on \(x\) and the vertices of
\(F\). Every tetrahedron of this subcomplex already has its two incident
pentachora in the subcomplex. The dual facet adjacency graph of \(L\)
is connected, as a generic path avoids the codimension-two skeleton and
crosses facets. Hence this subcomplex exhausts \(L\) and \(L\) is the root.
In \(T\), precisely \(x\) and \(w\) are eligible. Their links are
\(\partial F\), whereas the vertices of \(F\) each have six neighbours.
Deleting \(w\) leaves the root on the old six labels. Deleting \(x\) gives
the root with \(w\) in place of \(x\), with the orientation from the
relative gluing. This is the one-insertion ambiguity, resolved by either
choice. For a root itself, all vertex links are simplex boundaries, but
the opposite pentachoron is already present.

Each legal choice on the promised class therefore stays in the class and
lowers the pentachoron count from \(6+4n\) to \(6+4(n-1)\). Iteration takes
exactly \(n\) steps to an oriented root. Moreover, any run on a genuine
simplicial input that reaches a root certifies that its input was stacked,
by reversing that run. Thus the selector can decide membership in this
combinatorial class even without a supplied history. F1 permits
generalized face identifications. Checking an F1 input or certifying simple
connectivity does not construct a vertex link of the required form.

## Bounded replay

The [standard-library replay](../numerics/e22_stacked_selector.py) ran with
Python 3.10.0. It fixes root labels 0–5 and gives each inserted vertex the
next label in order of insertion. At each depth it enumerates every facet
choice for each history. For every resulting table it runs the
least-label rule and also checks every legal inverse branch, comparing
the oriented boundary on each replacement and verifying that re-insertion
recovers the original signed table. These checks use the genuine oriented
simplicial complexes constructed by the insertions.

Normalization does not restrict the possible outcomes of a label-priority
rule. Every order on the labels gives one legal inverse branch. Conversely,
any branch is realized by giving its deleted vertices the smallest labels
in their order of deletion and the survivors larger labels. A prescribed
least-label execution on that relabelling follows the branch. The counts
below distinguish forward histories from distinct normalized signed
tables and from the inverse branches, summed over those histories.

| Insertions | Pentachora | Forward histories | Distinct tables | Inverse branches through the root | First inverse choices, by forward history |
| ---: | ---: | ---: | ---: | ---: | --- |
| 0 | 6 | 1 | 1 | 1 | 0 on the root |
| 1 | 10 | 6 | 6 | 12 | 2 on all 6 |
| 2 | 14 | 60 | 60 | 240 | 2 on all 60 |
| 3 | 18 | 840 | 840 | 7,680 | 2 on 600, 3 on 240 |

The count at depth zero is the empty branch. All branches terminated at an
oriented root at the stated depth. In every normalized one-insertion
history the least label chooses the omitted old vertex, so the alternative
terminal labelling is exercised even by the prescribed rule.

## Q, the two controls and the missing hypothesis

The native \(Q\) has four pentachora and two quotient vertices. Even E19's
16-cell refinement has only five global vertices. Neither is a genuine
simplicial closed four-manifold table of the stated form. Independent
recognition of Q and a nullhomotopy of a native generator do not put either
table in the selector's domain. Even an ordinary simplicial model of a
standard sphere may have no legal inverse. The boundary of the
five-dimensional cross-polytope is a standard PL four-sphere with 32
pentachora. Its ten vertices form five opposite pairs, and each vertex is
adjacent to eight others. The code checks the oriented closed table and
finds no legal inverse at this nonroot. This is a failure of coverage even
before asking about an unknown smooth type. [Faber–Murphy, §1 and Theorem 1.1](https://arxiv.org/html/2610.27283v1#S1) ·
[E19 counts and coverage](../../../master-3/research-progress/handoffs/04_E19_NATIVE_AND_REFINED_REPLAY.md#three-steps-and-the-labelled-collar)

Take any ordinary simplicial triangulation of each homology four-sphere
control. Stellation of any facet creates an eligible vertex, and the
selector's actual choice, whichever least label is eligible, preserves the
oriented PL type. Every legal step preserves the full fundamental group.
Rank still strictly decreases, so on either control every run eventually
stops at a nonroot with no legal move. This is a uniform argument for the
two controls on genuine simplicial triangulations, with no census of their
triangulations required.

| Control | Group preserved under all legal inverse choices | Exposed-simplex cap and terminal test |
| --- | --- | --- |
| Spin of the Poincaré homology three-sphere | Binary icosahedral group of order 120 | Removing and cloning one embedded simplex leaves this group in the capped complement. An oriented root or a ball complement would force it to vanish. |
| Homology four-sphere with Higman's group | Nontrivial infinite Higman group with no nontrivial finite quotient | The same cap preserves the full group. Trivial homology in intermediate degrees and absence of nontrivial finite quotients still leave the group obstruction. |

Indeed, for an exposed embedded simplex \(D\) the old complement
\(B=M\setminus\operatorname{int}D\) and its cap by a clone of \(D\)
fit van Kampen along the collared simply connected boundary. The cap
reconstructs \(M\), and \(\pi_1(B)\cong\pi_1(M)\). The old complement is
therefore a homology ball on both controls but fails the relative ball
condition. For an admitted homotopy four-sphere, simple connectivity
gives \(\pi_1(B)=1\) and the capped carrier is a homotopy sphere. At that
point the proposed shortcut still owes relative recognition of \(B\) as
the replacement ball, or an independent recognition of the capped carrier
with a cap-straightening argument. For the inverse stellar selector the
old side already is the displayed cone over the labelled seam, which is
the witness that the exposed-simplex shortcut lacks. The result gives
descent on the exact stacked class, with no new named recognition or
universal selection lemma. [Control group inputs, PHI-E01](../../../investigations-2/12_hypercomplex_forms_and_quaternionic_lines/01_punctured_hypercomplex_integrability/research-progress/handoffs/RETURN_PHI_E01_20261202.md#integral-homology-sphere-controls)
