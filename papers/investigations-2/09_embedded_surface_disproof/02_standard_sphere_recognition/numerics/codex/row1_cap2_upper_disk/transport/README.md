# SSR-E03ac · punctures of the upper spanning disk

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex from the frozen `024650ca71a7` inputs and the move-5 and move-6
receipts, using Python 3.10 and Spherogram 2.4.1. The request names
`gpt-6.2-sol`/ultra as the helper configuration. Exact serving telemetry
was unavailable. [Frozen request](../../../../../research-progress/handoffs/REQUEST_SSR_E03_DISK_MARKS_20261130.md) · [Spanning disk](../receipt.json)

The disk for $I_1$ has seven punctures at both upper levels. The counts
against $(I_0,m,\gamma_u)$ are $(4,2,1)$ and the oriented intersection sums
are $(0,0,-1)$. The replay checks eight charts against the raw word and the
signed normalized charts, and matches all twelve inherited ports at each
level. The same ambient isotopy carries the disk. Its puncture identities,
signs and cyclic orders on the three strands are carried with it.
[Move 5 replay](../../row1_move5_check/receipt.json) · [Move 6 replay](../../row1_curl6/receipt.json)

The table uses normalized darts. Each fraction is measured from the outgoing
dart to its mate on the named edge. The receipt also gives the raw darts.

| Puncture | Component and sign | Move 5 dart and mate | Move 6 dart and mate | Fraction |
| --- | --- | --- | --- | --- |
| 1 | $I_0$, $-1$ | `(40,2)`, `(39,3)` | `(40,2)`, `(39,3)` | $2/3$ |
| 2 | $I_0$, $-1$ | `(6,2)`, `(11,0)` | `(6,2)`, `(11,0)` | $1/2$ |
| 3 | $I_0$, $+1$ | `(8,3)`, `(50,3)` | `(8,3)`, `(50,3)` | $1/2$ |
| 4 | $I_0$, $+1$ | `(33,2)`, `(6,3)` | `(33,2)`, `(6,3)` | $1/3$ |
| 5 | $m$, $-1$ | `(9,2)`, `(46,0)` | `(9,2)`, `(46,0)` | $1/2$ |
| 6 | $m$, $+1$ | `(8,2)`, `(50,0)` | `(50,2)`, `(8,0)` | $1/2$ |
| 7 | $\gamma_u$, $-1$ | `(42,3)`, `(41,0)` | `(42,3)`, `(41,0)` | $1/2$ |

The two inherited coincidences are puncture 2 with $R_-$ and puncture 5
with $P_-$. Puncture 4 and $L_+$ are distinct on the same edge, at $1/3$
and $1/2$ measured from `(33,2)`. All cyclic orders include both coincident
pairs as groups. The II birth uses crossing positions $3/4,7/8$ from
`(14,3)` toward `(29,3)` and $1/2,3/4$ from `(54,2)` toward `(51,3)` in
the then-current normalized chart. Only the old port $R_+$ lies on the two
selected edges. The first split retains its prescribed parameter $2/3$.

The preparatory III for move 6 carries puncture 3 to the midpoint of
the literal curl at 14. The RI contracts the three oriented subedges
into equal thirds of the new edge, placing that point at its midpoint
again. Puncture 6 follows the middle interval of the trefoil through the
preparatory III. Run `python -B replay.py | cmp - receipt.json` from this
directory to verify the positions and all chart comparisons. [Replay](replay.py) · [Receipt](receipt.json)
