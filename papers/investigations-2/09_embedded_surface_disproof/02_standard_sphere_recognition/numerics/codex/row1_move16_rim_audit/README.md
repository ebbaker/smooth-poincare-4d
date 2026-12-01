# Signed rim and chord audit after the move-16 prefix

30 November 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex assistance on baseline `455500f61110`. Fixed task
SSR-E03bq requested gpt-6.2-sol/ultra. Exact serving telemetry was
unavailable. This audit reads the raw endpoint of the selected
12-operation prefix on the oriented smooth regular three-sphere of the
K13n3162 row-1 disk and signed #75 gluing. It traces the raw plane map
from the endpoint and checks its projection against the saved index-14
chart on all 48 pure darts and both component arrows.
[Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE16_RIM_20261130.md) ·
[Selected prefix and endpoint](../row1_move16_preparation/word.json) ·
[Saved pure chart](../row1_movie/stage_1.json)

## Signed visits and actual chords

The 79-crossing endpoint has rim lengths \((9,1,1)\). The eight visits
are on the first side, from `13.3` to `4.2` on \(I_1\). The table
follows that rim traversal. The two single-edge sides have no visits.
The projection disk has five faces, its whole-edge exterior collar has
ten, and there are no crossings strictly inside the projection disk.
[Face cycles, darts and arrows](receipt.json)

| Pure visit | Spectator | Crossing sign | Higher strand | Spectator dart into disk |
| --- | --- | ---: | --- | --- |
| `60.3` | \(m\) | + | \(I_1\) | `60.2` |
| `20.2` | \(m\) | + | \(m\) | `20.1` |
| `3.1` | \(m\) | + | \(I_1\) | `3.0` |
| `43.1` | \(\gamma_u\) | + | \(I_1\) | `43.0` |
| `72.2` | \(\gamma_u\) | + | \(\gamma_u\) | `72.1` |
| `73.1` | \(m\) | − | \(I_1\) | `73.0` |
| `76.2` | \(m\) | − | \(m\) | `76.1` |
| `78.2` | \(m\) | + | \(m\) | `78.1` |

The four internal paths, in the printed directions of their components,
are `78.1→60.2`, `20.1→76.1` and `73.0→3.0` on \(m\), and
`72.1→43.0` on \(\gamma_u\). In the cyclic boundary order the
four pairs are nested. The four edges exhaust the interior darts off
the boundary. No spectator path is closed or meets another inside
the disk. [Reconstructed chord paths](receipt.json)

For each spectator, sum the oriented crossing signs separately when
it is higher than \(I_1\) and when \(I_1\) is higher. All four
sums equal \(+1\). The interior bigon `43.3 72.1` and the collar bigon
`20.2 60.0` are free of marked material on every affected edge. Each
has two positive crossings with equal corner parities. The other
eleven bigons in the chart also have equal signs and equal parities.
No bigon in this chart supports a signed type-II deletion.
[Signed counts and bigon tests](receipt.json)

## Lower bound at the two ends

Clearing the open long side takes **at least four further mixed
type-III passages at 13 or 4** in an elementary mixed II/III
preparation that fixes every pure dart and both ordered arrows of the
index-14 projection. The bound applies to the specified prefix
endpoint. It counts moves prior to the saved pure III.

A type-II birth or deletion involving a pure branch and a spectator
contributes two opposite signs at the same height on a single open
pure edge. Its defining pure arc runs between two adjacent points
without a fixed pure crossing between them. A type II involving only
spectators contributes nothing to the four columns. A type III
preserves the signs and heights at its three crossing pairs. A type
III with one pure branch may exchange the order of two visits within
its open pure edge. A type III with two pure branches passes each
spectator visit across their mutual pure crossing. Hence a visit can
cross an end of the open long side only in the latter case, at 13
or 4.

At either end the single long-side germ belongs to \(I_1\); the
other local pure branch belongs to \(I_0\). A legal mixed III uses
those two branches and exactly one spectator strand. Exactly one
crossing of that spectator with the long-side germ is gained or
lost. Thus one column changes by a unit. The two ends are distinct
pure vertices, and any two vertices in a type-III triangle share a
local branch. Two pure vertices would require all three local
branches to be pure, so one mixed III cannot act at both ends.
This makes the four nonzero columns a lower bound of four distinct
moves.

At 13 the long-side branch is higher than the short-side branch.
At 4 the long-side branch is lower. If all three sides clear with
exactly four corner passages total, each spectator must use its two
passages at one end. It changes one long-side column in each
passage, and the two changes on the short sides have to cancel in
the same column, since those sides started with no visits. At 13
the only common short-side column has the spectator above, giving
one above-both and one between-heights passage. At 4 the only
common short-side column has the spectator below, giving one
between-heights and one below-both passage. Realizing either pair
requires a further signed word.

These are diagrammatic necessities in the fixed pure projection,
independent of the choice of allowed faces for further preparations.
The minimum for a literal lift and the subsequent handle cancellation
remain open checks.

## Reproduction

Python 3.10.0 on Darwin arm64, using the standard library.

```sh
python3 -B audit.py | cmp - receipt.json
```
