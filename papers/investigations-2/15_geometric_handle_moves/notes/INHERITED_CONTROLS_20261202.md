# Inherited controls for marked geometric moves

2 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. The serving model and reasoning effort for this
setup note are unavailable. Repository input `25a39d80f080d30d889651fe044e2356d4992442`.
The evidence is the cited project proofs and dated source readings, with
their original scope. This note records controls for setup.

## Mazur double and the penultimate cut

Use the smooth oriented Mazur double `DW⁻(0,n+2)` in Isoshima's Figure 37
at \(n=1\), with the added split cancelling \(2/3\) pair placed last. Put
\(Y_j=\#_j(S^1\times S^2)\). The actual penultimate sublevel \(W\) is
simply connected and its boundary is the original \(Y_1\), which has
positive scalar curvature. The last surgery has the specified outlet
\(Y_2\). The inherited penultimate-cut theorem identifies the last
attaching knot as a disk-framed local unknot. Its surgery core meets the
new factor sphere once. The upper marking sending that factor sphere to a
belt sphere extends over the upper body. The reverse product cancellation
then carries the actual gluing \(\delta\) to \((\partial\Xi)\circ\delta\)
with inverse \(\delta^{-1}\circ(\partial\Xi)^{-1}\), where \(\Xi\) is
the cancellation map on the upper piece and its last dual handle.
[Penultimate-cut proof and Mazur application](../../../investigations-1/05_collar_deformation_and_surgery/02_handle_isolation_and_marked_surgery/manuscript/recognition_from_marked_handle_cuts.tex#L756)
· [Marked cut audit](../../../investigations-1/08_cut_geometry_and_chirality/04_slide_filters/notes/TERMINAL_DIAGRAM_AUDIT_20261127.md#L39)
· [Primary source records](../../../../references/SOURCE_NOTES_COLLAR_SURGERY_20261126.md).

The forward counts \((h_1,h_2,h_3)\) go from \((1,3,2)\) to \((1,2,1)\).
Reading from the other end gives \((2,3,1)\) to \((1,2,1)\). There are
3-handles on both sides of the move in either reading. With one 0-handle
and one 4-handle, \(h_2-h_1=h_3\) is the surplus relator count in the
direct 1/2 presentation. The forward move reduces that surplus from two
to one. A stable Andrews–Curtis move preserves it by adding or deleting
one generator and one relator together. In the reverse reading the same
cancellation is a \(1/2\) move in a presentation that still has one
surplus relator. The added pair was split by construction, so this is a
control of the move and its endpoint. [Presentation scope](../../14_andrews_curtis_and_handle_presentations/research-overview/OVERVIEW.md).

For the same input the long-component-first cut bounds the contractible
Mazur piece and is \(\Sigma(2,5,7)\) up to orientation. Its nontrivial
fundamental group rules out the \(S^3\) boundary required by the
positive-scalar-curvature domination test for that piece. After the
penultimate cancellation, the alternate small-meridian-first cut is
\(Y_2\) and recognizes the remaining mixed diagram. The failed premise
belongs to the long-first cut. [Published order test](../../../investigations-1/05_collar_deformation_and_surgery/02_handle_isolation_and_marked_surgery/manuscript/recognition_from_marked_handle_cuts.tex#L479)
· [Independent cut reading](../../../investigations-1/08_cut_geometry_and_chirality/04_slide_filters/reviews/INDEPENDENT_TABLE_READING_20261127.md#slide-transfer-and-terminal-controls).

## Alternating ribbon and transport across a recut

On the specified alternating ribbon in \(Y_1\), the three individual long
returns are obstructed even after the stationary zero filling. An unfilled
face compression retains two of the four displayed intersection points.
The joined ribbon and cap give an embedded bridge, and subsequent disk
pushes carry the moving framing while fixing the stationary \(Q\)-tube.
They recover the marked local Gompf–Scharlemann–Thompson Figure 5 pair.
Commuting its disjoint attachments and one framed slide yield the split
zero unlink. At each later level the extended map \(d_j\) carries its tube
\(o_j\) to \(d_jo_j\). The map \(d\) at the final outlet carries the
closing \(\gamma\) to \(\gamma d^{-1}\). With the immediate
rank-three upper body there are three successive forward \(2/3\)
cancellations to the standard sphere, with no added handles. This one-sided
control shows how a failed family of returns can coexist with a successful
recut of the same trace. Its reverse presentation turns the cancellations
into \(1/2\) moves. [Dated marked construction and inverse maps](../../../investigations-1/05_collar_deformation_and_surgery/02_handle_isolation_and_marked_surgery/notes/ALTERNATING_RIBBON_TRACE.md).

## Limits on transfer

On the separate contact Mazur model of Breen–Christian Figure 26, the first
realized bypass gives a changed diagram whose smooth belt count reduces
from three to one. The subsequent Legendrian clearing of the two-gon with
its recorded cusps remains missing. This distinguishes the smooth
reduction from a terminal contact certificate on that model.
[CVX-E06 replay](../../11_contact_convexity_and_open_books/reviews/E06_MAZUR_REPLAY_20261202.md#first-crossing-and-the-smooth-belt-reduction).

The Mazur and alternating-ribbon controls act on their specified closed
four-dimensional traces. Applying either to the native signed
five-dimensional presentation filling would require a marked identification
specifying the attaching neighborhoods, belts, and outgoing collar and
its inverse. The rank counts and the recognition of an unmarked ball
leave that identification open. [Gate 3 replay](../../../master-2/reviews/E21_GATE3_REPLAY_20261129.md#signed-words-and-the-smooth-implication)
· [ACP geometric scope](../../14_andrews_curtis_and_handle_presentations/research-overview/OVERVIEW.md#general-objectives-and-a-test-of-relevance).
