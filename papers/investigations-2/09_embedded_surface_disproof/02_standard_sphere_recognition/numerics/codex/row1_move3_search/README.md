# SSR-E03h · bounded search for the marked interstage move 3

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance on checkout `2369602547e4`. The packet requested
GPT-6.2-Sol/ultra. Actual serving model and effort were unavailable. The exact
two input hashes are in the [receipt](receipt.json). [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE3_20261130.md)

The finite search reached its 12,000-state cap without a signed chart at
the end of the specified pure RIII. Its best preparatory state comes from
one mixed RIII on the oriented face
`[(14,0),(18,0),(15,1)]`. It reduces the three subdivided side lengths
from `3,4,2` to `2,3,2`. The surviving side darts are

- `[(14,0),(23,3)]`
- `[(11,0),(17,0),(5,3)]`
- `[(33,1),(34,1)]`

The first move has the following directed strands, named by their exterior
darts. Inside the disk, each strand reverses the order of its two crossing
labels. The two seed strands on live slot 0 are distinguished by their
exterior ends.

| Strand | Incoming exterior dart | Outgoing exterior dart | Crossing order before | After |
| --- | --- | --- | --- | --- |
| Top, core 2 | `(9,2)` | `(10,3)` | `15,18` | `18,15` |
| Middle, seed 0 | `(6,2)` | `(5,3)` | `14,18` | `18,14` |
| Bottom, seed 0 | `(23,1)` | `(6,3)` | `15,14` | `14,15` |

A separate replay of that prefix with Spherogram 2.4.1 and the existing
orientation transport gives the same full rotation system with identity
crossing labels and dart shifts, slot multipliers `(+1,+1,+1)`,
pairwise linking numbers `lk(0,1)=0, lk(0,2)=1, lk(1,2)=0`, and
core self-writhe `+3`. The moving crossings retain signs
`14:+1, 15:+1, 18:-1`. Forgetting the core after the prefix gives the
same signed pure chart and arrows as the saved stage-1 state after move 2.
[Source move implementation](https://github.com/3-manifolds/Spherogram/blob/master/spherogram_src/links/simplify.py)
· [Inherited orientation transport](../row1_movie/replay.py)

## Explored subset

The Python 3.10.0 search read the exact saved 37-crossing oriented joint
rotation system, and contracted only core subdivisions when comparing
against the stage-1 pure diagram. The signed search key fixes each pure
crossing and the three component slots. It quotients the names of the
other vertices, while keeping the full labels of each representative
path. The resource bounds were 16 total moves, 180 seconds, and two inverse
mixed RII pairs along any path. Inverse moves used a common face meeting
one of the three current sides or a core edge ending on a mixed crossing
of a side. Both height orders were generated.

The queue prioritized three times the number of residual side crossings,
plus path depth and three times the number of inverse moves already used.
It attempted 15,242 inverse mixed RII choices, 640 mixed RIII choices
and 156 mixed RII deletions, including repeats. The 12,000 admitted states
were each tested for the goal. The cap stopped successor generation, so this
run establishes a scoped search failure. The filled prefix and its remaining
darts are evidence for further local analysis.

The search uses the Python standard library. From this directory, reproduce
the recorded traversal with `python3 -B search.py | cmp - receipt.json`.
