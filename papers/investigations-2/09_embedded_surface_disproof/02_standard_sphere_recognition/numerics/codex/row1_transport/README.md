# SSR-E03a marked transport to the literal row-1 seed

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Baseline `3d3099cedac4`. The helper was dispatched as gpt-6.2-sol with ultra effort. Exact serving telemetry was unavailable. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MARKED_COLLAR_20261130.md)

The signed #75 boundary link admits a 32-crossing diagram whose seed projection is the literal oriented 13-crossing row-1 diagram after relabeling. One mixed Reidemeister II insertion lets the seed's top strand pass the two core crossings and then the opposite seed vertex. Four Reidemeister III moves and a Reidemeister I deletion complete the placement. The second component is still the $+3$-framed positive trefoil, with linking number $+1$ with the seed. The two new mixed crossings are retained in this diagram, with opposite signs. [Exact input, moves, signs and endpoint PD](transport.json)

## Local sweep

Start after the eight saved whole-link III moves from the primary joint PD. In the pure seed triangle with vertices $3,26,0$, the top edge joins $(0,3)$ to $(26,1)$. The middle edge joins $(26,0)$ to $(3,3)$. The bottom edge from $(3,2)$ to $(0,0)$ meets the core twice, first at seed-over crossing 23 and then at seed-under crossing 2. One core edge joins $(23,0)$ to $(2,3)$, cutting off a bigon with the middle interval of the bottom seed edge. The complementary face is the pentagon shown in step 1. [Prior joint replay](../row1_75/replay.json)

| Step | Legal whole-link move | Geometry |
| --- | --- | --- |
| 1 | Inverse II on darts `(0,3),(23,0)` of face `[(26,0),(0,3),(2,2),(23,0),(3,2)]` | Move the top seed arc over the core edge. Add crossings 31 and 32 with signs $-1,+1$. |
| 2 | III on `[(2,0),(31,2),(0,1)]` | Pass the top seed arc over the first core–bottom crossing. |
| 3 | III on `[(23,3),(32,2),(0,3)]` | Pass the top seed arc over the other core–bottom crossing. |
| 4 | III on `[(3,0),(26,2),(0,1)]` | Sweep the top seed arc across the opposite seed vertex. |
| 5 | III on `[(0,2),(25,0),(3,3)]` | Perform the remaining seed triangle move. |
| 6 | I at crossing 3, supported in face `[(3,1)]` | Remove a seed monogon disjoint from the core in projection. |

For every III move, the replay verifies the triangular face and its top, middle and bottom sides by the endpoint parities. It also verifies each surviving crossing's sign and stable oriented darts on the seed and core. After step 4, forgetting the core produces the prescribed pure RIII exactly, with original seed labels and port positions. The comparison pins the isolated seed orientation at outgoing dart $(7,2)$ outside the triangle so that the reconstruction does not depend on the first entry point chosen by Spherogram.

At the final state the unique oriented rotation-system map sends the ordered source labels `[0,1,5,7,8,12,14,15,20,25,26,28,30]` to literal row-1 labels `[7,6,4,2,11,8,10,5,12,9,1,0,3]` with slot shifts all zero. In particular, the four literal slots of the first saddle pull back to `[(26,3),(26,0),(15,2),(12,3)]` in the joint drawing. The receipt records the ordered oriented component darts at every state, including the endpoint used for the saddle. [Literal two-stage disk](../row1_movie/README.md) · [Oriented endpoint and cusp check](transport.json)

## Framing and replay

The core self-crossings remain $11,17,22$, each positive. The blackboard framing on the core therefore has writhe $+3$ relative to the Seifert longitude throughout. The seed's framing zero remains a Seifert coefficient through its final I move. The ordered final exterior has a unique combinatorial comparison to the archived rebased two-cusp exterior with $+I$ on both cusps. Canonical triangulation uses ordinary-precision hyperbolic geometry. The local diagram moves and oriented port comparisons are discrete. [Prior surgery marking](../row1_75/README.md) · [Executable replay](transport.py)

Replaying the complete certificate, including exterior comparison, took 0.491 s and 113,623,040 bytes of peak resident memory on Darwin arm64. This uses the explicit local construction allowed by the packet and one mixed pair. No cancellation of that pair is needed for the oriented placement. The next geometric input is the first archived saddle lifted into this full diagram, retaining its four marked darts and the $+3$ component. Neither handle cancellation nor sphere recognition enters this check.

From this directory, use Python 3.10.0 with SnapPy 3.1.1, snappy_manifolds 1.4 and Spherogram 2.4.1.

```sh
python -B transport.py | cmp - transport.json
```

