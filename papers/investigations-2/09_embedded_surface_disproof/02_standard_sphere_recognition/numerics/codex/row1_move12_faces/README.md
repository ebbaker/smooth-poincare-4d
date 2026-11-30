# SSR-E03az · saved move 12 on signed #75

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex on `55f7b9737ede`. Requested dispatch `gpt-6.2-sol`/ultra.
Exact serving telemetry unavailable. This is the oriented four-component
diagram $(I_0,I_1,m,\gamma_u)$ in the smooth oriented interstage three-sphere
of the signed row-1 disk. It starts at the 59-crossing move-11 descendant
of B. Move-9 A remains the static 58-crossing comparison with puncture
$1^-$ at $2/3$ from `39.1` toward `25.1`.
[Frozen request and input hashes](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE12_20261130.md) ·
[Signed disk and gluing](../../../../examples/K13n3162/friend_75/README.md) ·
[Dunfield–Gong §2.2 and Figure 7](https://arxiv.org/pdf/2512.21825v1#page=16)

## Mandatory interior III

The interior III `29.1 58.2 64.1` (normalized `29.1 58.0 64.1`)
takes $58^+$ and $64^-$ off the first and third sides. Both visits had
the pure strand below the trefoil. The resulting sides have lengths
$(4,3,2)$ and raw starts `25.1 40.0 37.1 57.2`, `4.0 3.3 43.3`,
and `29.1 63.0`. The central material map sends puncture $3^+$ at $1/3$
from `64.2` toward `29.1` to $1/3$ from `29.3` toward `64.0`,
in the immediate exterior collar. Puncture $6^+$ stays at $1/2$ from
`37.2` toward `3.0` inside. The port $R_+$ stays at $2/3$ from
`4.3` toward `13.2` in the exterior collar. The inverse III
`29.3 58.0 64.3` recovers the 236 raw darts and their arrows. Its
support is outside the immediate post-move collar.
[First-step chart, faces and marks](first.json)

## Selected word and signed chart checks

The second interior III clears $57^-$ and $63^+$, leaving the third side
empty. Its $(3,3,1)$ endpoint has no permitted nonbirth preparation.
The first birth puts $I_0$ above the trefoil and creates $65^+,66^-$.
An exterior corner III transfers the side-2 contact at $3^+$ to an
intervening contact at $65^+$ on side 3. An interior III clears that
contact and $37^-$. The second birth puts $I_0$ above the upper saddle
and creates $67^+,68^-$. The next exterior and interior corner moves
clear the remaining upper-saddle contacts. The three literal sides then
bound the saved pure III. [Full word and inverses](word.json)

| Step | Operation and raw support | Crossings | Remaining side lengths |
| --- | --- | ---: | --- |
| 0 | B descendant after move 11 | 59 | $(5,3,3)$ |
| 1 | Interior mixed III `29.1 58.2 64.1` | 59 | $(4,3,2)$ |
| 2 | Interior mixed III `29.1 57.2 63.1` | 59 | $(3,3,1)$ |
| 3 | Exterior II birth on `3.1 59.2 13.1 4.3` with `4.3` over `59.2` | 61 | $(3,3,1)$ |
| 4 | Exterior mixed III `3.1 65.0 4.3` | 61 | $(3,2,2)$ |
| 5 | Interior mixed III `37.1 65.0 29.1` | 61 | $(2,2,1)$ |
| 6 | Exterior II birth on `4.3 43.1 62.0 59.1 66.2` with `4.3` over `62.0` | 63 | $(2,2,1)$ |
| 7 | Exterior mixed III `43.1 67.0 4.3` | 63 | $(2,1,2)$ |
| 8 | Interior mixed III `40.0 67.0 29.1` | 63 | $(1,1,1)$ |
| 9 | Saved pure III `25.1 4.0 29.1` | 63 | Performed |

Every level includes the complete raw and normalized oriented diagram and
face partition. Every inverse III or birth bigon recovers the exact
preceding raw chart and all arrows. Erasing the two spectators compares
all 56 surviving darts and both oriented pure cycles with stage 1 index
10 at levels 0–8 and index 11 at level 9, in both slot conventions.
The terminal graph has 252 darts and 65 faces. The ordered self-writhes
are $(2,0,3,0)$. The only nonzero pairwise linking entries are
$\operatorname{lk}(I_0,m)=+1$, $\operatorname{lk}(I_0,\gamma_u)=+1$ and
$\operatorname{lk}(I_1,\gamma_u)=-1$ at every level. The handle coefficients
are $+3,0,0$ for the right trefoil and the upper and lower saddle circles.
[Full chart and signed records](word.json) · [Saved stage 1](../row1_movie/stage_1.json)

The indicated Reidemeister isotopies extend ambiently and carry the actual
disk. The separate material replay gives the affine insertion cuts on both
sides of each II birth, the 21 directed points, both closed attaching
intervals and their inverses. The movie data retain the two bands, all 17
saved moves, the inverse-III-13 foot choice, the signed endpoint map and
the three caps. A common placement of the actual framed lower strip and
saddle circle with the transported disk remains open.
[Material replay](../row1_move12_marks/README.md) ·
[Independent signed replay](../row1_move12_check/README.md) ·
[Saved stage 2](../row1_movie/stage_2.json)

## Bounded search coverage

The post-first chart consumes one admission in each pass. Each expansion
rebuilds the target sides, the faces inside them and the exterior faces
sharing a full rim subedge. The queue sorts by excess rim visits,
preparatory depth and insertion order. A preparatory depth of 15 reserves
the sixteenth operation for the final pure III. The mandatory first move
has no immediate inverse among the eligible subsequent faces.

| Birth budget | Admission and time caps | Admitted | Tested | Pending | Outcome |
| --- | --- | ---: | ---: | ---: | --- |
| 0 | 2,000 and 60 seconds | 3 | 3 | 0 | Local queue exhausted |
| 3 | 4,000 and 90 seconds | 527 | 33 | 494 | Literal pure target reached |

The zero-birth pass offered three mixed III moves and discarded one
dominated diagram. Its best tested preparation is the two-move prefix,
with four excess rim visits and two nontrivial sides. The ranked pass
offered 27 mixed III moves and 576 births from 2,174 eligible ordered birth
choices at 24 expansions, with 1,598 choices beyond the rank cutoff and
77 dominated offers. Neither pass offered a II deletion or reached the
time, depth or admission cap. The selected word uses two births.

Birth choices involve one pure subedge and one subedge on either
spectator, in either height order. The inherited move-10 ranking first
favors more new legal triangles, then interior support, then more
incident endpoints at rim vertices, then more supporting darts on the
rim. Raw darts break remaining ties. The cap keeps the first 24 ranked
choices at each expansion. The queue key preserves signs, component
arrows, the full planar chart and pure labels up to spectator-crossing
relabeling. It discards a matching chart when a previously admitted
representative has at least as much available depth and birth budget.
The key ignores material coordinates, and the ranked pass retains the
raw tie order of its admitted representatives. Material acceptance applies
to the selected word. Search coverage concerns only the recorded local
charts, and the first witness under this ranking gives no length or
birth-count minimum for the ranked class.
[Search counters](search_receipt.json)

## Static next support

Saved move 13 is stage 1 index 12. Its saved corners `4.1 1.0 16.3`
map to `4.1 25.0 36.3` in both full slot conventions. Its side lengths
are $(7,1,7)$ and 12 mixed visits remain. The immediate region offers
an interior mixed III `51.2 54.0 36.3` (normalized
`51.2 54.2 36.3`) and an exterior mixed III `44.2 4.0 67.3` in both
conventions. The exterior bigons at 23 and 51 and at 63 and 65 each
have two positive crossings. The saved pure triangle remains obstructed
by intervening visits and was only inspected.
[Terminal side and face inspection](word.json)

## Reproduction

Run from this directory with Python 3.10.

```sh
python3 -B search.py --replay first.json | cmp - first.json
python3 -B search.py --replay word.json | cmp - word.json
result_dir=$(mktemp -d)
python3 -B search.py --search "$result_dir"
cmp "$result_dir/first.json" first.json
cmp "$result_dir/word.json" word.json
```

The regenerated search receipt reports its elapsed times.
[Search and replay source](search.py)
