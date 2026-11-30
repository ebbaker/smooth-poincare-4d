# SSR-E03at · saved move 10 on B

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex on `ec51610caf74`. The requested dispatch was
`gpt-6.2-sol`/ultra. Exact serving telemetry was unavailable. The replay
concerns the ordered oriented diagram $(I_0,I_1,m,\gamma_u)$ in the smooth
oriented regular three-sphere between the saddles of the signed #75 row-1
disk. The right trefoil has coefficient $+3$ and the upper saddle has
coefficient zero. The lower saddle keeps coefficient zero in its saved
band reference. [Frozen request and input hashes](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE10_20261130.md) ·
[Signed disk and gluing](../../../../examples/K13n3162/friend_75/README.md)

## Mandatory first move

The interior mixed III `0.1 43.3 62.2` clears the positive
$\gamma_u$ visit on side 1 and the negative $\gamma_u$ visit on side 3.
Both had $I_1$ above $\gamma_u$. The move preserves the middle edge and
$R_+$ at $2/3$ from `13.0` to `4.1`. There are no named points in the
interior, and $R_+$ is the sole boundary mark. All 21 mark rows agree
across this move. [First certificate](first.json)

| Side | Raw starts after the first move | Remaining signed contacts in order |
| --- | --- | --- |
| 1 | `4.0 3.3` | $I_1$ over $m$ at $3^+$ |
| 2 | `13.0` | $R_+$ only |
| 3 | `0.1 59.3 60.1 20.0` | $I_1$ over $m$ at $59^-$ and $60^+$, under $m$ at $20^+$ |

The interior bigon `20.1 60.1` has two positive crossings, which exclude
II deletion. The only further mixed move on the permitted faces at this
level is the interior III at `3.3 59.0 0.1`. That move clears $3^+$ and
$59^-$ from the sides. The resulting $(1,1,3)$ chart has no permitted
mixed III or II deletion and no literal pure III. Endpoint A remains the
static $(4,1,6)$ comparison with its own $1^-$ at $2/3$ from `39.1` to
`25.1`. B starts with $1^-$ at $2/3$ from `25.3` to `35.0`.
[Word, levels 0–2](word.json) · [Endpoint A word](../row1_move9_corner_search/arm_a.json) ·
[Endpoint A material](../row1_move9_corner_marks/arm_a.json)

## Selected word

| Step | Operation and raw support | Side lengths |
| --- | --- | --- |
| 0 | B restart | $(3,1,5)$ |
| 1 | Interior mixed III `43.3 62.2 0.1` | $(2,1,4)$ |
| 2 | Interior mixed III `3.3 59.0 0.1` | $(1,1,3)$ |
| 3 | Exterior II birth on `13.1 29.1 58.2 20.3` with `20.3` over `29.1` | $(1,1,3)$ |
| 4 | Exterior mixed III `13.1 63.0 20.3` | $(1,2,2)$ |
| 5 | Interior mixed III `63.1 13.0 60.1` | $(1,1,1)$ |
| 6 | Saved pure III `4.0 13.0 0.1` | |

The birth puts $m$ above $I_0$ and creates $63^+,64^-$. The exterior
III moves $20^+$ off side 3 and places the new $63^+$ on side 2 with
$m$ over $I_0$. The interior III clears those intervening visits at
$63^+$ and $60^+$. At every preparatory level the signed pure projection
agrees with saved stage 1 move index 8 on all 60 directed darts in both
slot conventions, including both component arrows. The last III agrees
with index 9 on the same data. The resulting full diagram has 60
crossings, 240 darts and 62 faces. Its ordered self-writhes are
$(2,-1,3,0)$, with the same linking matrix as B. [Full raw and normalized charts](word.json) ·
[Saved stage 1](../row1_movie/stage_1.json)

## Search coverage

Each expansion rebuilds the three sides, the face region inside them and
the exterior faces sharing a full boundary subedge. The first operation
is mandatory. Its inverse is excluded from the immediate next step and
already lies outside that step's eligible face region. The queue sorts
by intervening visits, then preparatory depth, then insertion order. The
key preserves labeled pure crossings, crossing slots, signed arrows and
the complete connected chart up to spectator relabeling. A chart with
equal or better remaining depth and birth budget dominates a duplicate.
The first preparatory chart consumes one admission. Preparatory depth 15
leaves one available operation for the literal final III.

| Birth budget | Admission and time caps | Admitted | Tested | Pending | Outcome |
| --- | --- | --- | --- | --- | --- |
| 0 | 2,000 and 60 seconds | 2 | 2 | 0 | Local class exhausted |
| 3 | 18,000 and 180 seconds | 216 | 11 | 205 | Literal signed pure endpoint reached |

The birth pass ranks ordered pairs of distinct physical face subedges with
one $m$ and one pure strand, considering both height orders. Ranking
favors more legal triangles at the new crossings, interior support, more
endpoints at boundary vertices and more support darts on the boundary, in
that order, with raw darts breaking remaining ties. It offered the top 24
choices on each of ten expansions. Across these rankings it considered
510 eligible choices, set aside 270 beyond the cutoff and offered 240.
There were 32 dominated offers and seven offered mixed III moves after
the prescribed first move. Neither pass hit its admission, time or depth
cap. The ranked pass stopped at its first witness and makes no length
minimality claim. The witnessed birth count is one, and the fixed
zero-birth class was exhausted. [Pass limits and counters](search_receipt.json)

## Marks, feet and next support

The unmarked birth edge `20.3 → 58.3` uses insertion fractions
$1/2,3/4$. Puncture $3^+$ at $1/2$ on `29.1 → 13.2` gives insertion
fractions $3/4,7/8$ there. The local affine maps round-trip the 12 ports,
seven signed disk intersections and both feet in raw and normalized
charts at every level. The seven intersections count $(4,2,1)$ on
$(I_0,m,\gamma_u)$ with signed sums $(0,0,-1)$. The port $R_+$ moves
to $2/3$ on `63.0 → 4.1` at step 4 and returns to `13.0 → 4.1` at step 5.
The final III carries it from the central $I_0$ subedge to the new
central subedge `4.3 → 13.2` at $2/3$, outside the next curl region.

Both feet remain at $1/2$ on their pure edges with the saved inverse-III-13
choice. Their small closed attaching intervals remain on `27.1 → 19.0`
with local bounds $[5/12,7/12]$ and on `23.1 → 51.0` with local bounds
$[1/6,1/2]$, respectively. The two open unsurgered foot-to-foot arcs
carry $(2^-,3^+)$ and $(4^+,1^-)$ in the recorded order. The two sides
of the actual framed lower strip and its saddle circle remain in their
saved chart. The replay retains both bands, all 17 saved moves, the
signed endpoint map and cap order $U_1,U_2,U_0$. It certifies a local
interstage lift. A common placement of the strip and disk, or a
cancellation with both remaining dots, both remaining framed handles
and closure, needs a separate before/after replay.
[Material fields at every level](word.json) ·
[Saved foot coordinates](../row1_move5_feet/receipt.json) ·
[Lower strip and saddle reference](../row1_lower_common/README.md)

Saved move 11 is RI at pure label 7, full label 0. Its monogon has
three subedges in the full chart. The raw starts are `0.1 60.1 20.0`,
and normalized starts are `0.1 60.3 20.0`. Both visits have positive
sign, with $I_1$ over $m$ at 60 and under $m$ at 20. There are no named
points on its boundary or in its interior. Its only eligible mixed
III without births is the interior face `0.1 20.0 60.2` (normalized
`0.1 20.0 60.0`). The same-sign bigon at 20 and 60 still fails II
deletion. This support was inspected at the endpoint only.
[Terminal support and incident faces](word.json)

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

The regenerated search receipt records its own elapsed times. Its source
and input hashes, search counters, selected pass and selected word are
machine-readable. [Search and replay source](search.py) · [Recorded search](search_receipt.json)
