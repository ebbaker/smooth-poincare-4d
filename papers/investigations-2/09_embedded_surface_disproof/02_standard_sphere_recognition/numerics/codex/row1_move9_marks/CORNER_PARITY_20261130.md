# SSR-E03ao · Parity at the move-9 triangle corners

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance on input `2fe7e3148bd4`. Bounded dispatch
`gpt-6.2-sol/ultra`. Exact serving telemetry unavailable. This static check
uses the smooth oriented signed #75 row-1 diagram between the saddles,
with pure components $I_0,I_1$ and spectators $m,\gamma_u$.
[Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE9_PARITY_20261130.md)
· [Static replay](corner_parity.py)

| Prefix level | Crossings | Visits of $\gamma_u$ on sides $(1,2,3)$ |
| --- | --- | --- |
| 0 | 52 | $(0,2,0)$ |
| 1 | 52 | $(1,1,0)$ |
| 2 | 54 | $(1,1,0)$ |
| 3 | 54 | $(1,1,0)$ |
| 4 | 54 | $(0,2,0)$ |
| 5 | 56 | $(0,2,0)$ |
| 6 | 56 | $(0,2,0)$ |
| 7 | 56 | $(0,2,0)$ |

The count walks each directed open side in both slot conventions,
checking mates, component arrows, and the opposite branch of each visit.
The normalized charts agree with the independent signed replay.
[Production word](../row1_move9_faces/word.json)
· [Independent replay](../row1_move9_check/receipt.json)

In a spectator III, each local strand exchanges two consecutive visits.
A visit into or out of a tracked side must pass one of its two pure end
visits. With third strand $\gamma_u$, a III at a pure corner exchanges
one $\gamma_u$ visit across each of the two pure end visits. Thus the
toggles at 25, 35 and 0 are $(1,1,0)$, $(0,1,1)$ and $(1,0,1)$.
The two $I_1$ visits at self-crossing 0 are distinct. Side 1 ends at
$(0,2)$ on the even branch and side 3 starts at $(0,1)$ on the odd
branch. The count follows those local branches when other strands also
share a component. A spectator II places two consecutive crossings
on each of its participating strands, within each affected pure side.
Other preparation moves preserve the parities. A clean target
triangle has zero visits on every side. The 56-crossing endpoint
also has zero parity vector, so the three future corner event totals
must all have the same parity.

At the endpoint, side 2 has two positive crossings with $\gamma_u$.
The spectator is over at 40 and under at 39. A II cancels the paired
signs even when computed separately for each relative height, since
the same local branch lies over at both crossings. A III changes these
sums only by passing the pure boundary of the side, contributing one
unit in magnitude in a single relative-height class. Side 2 therefore
requires at least two $\gamma_u$ corner events at 25 or 35. If exactly
two corner events finish the preparation, parity forces both to occur
at the same one of those corners. [Signed side request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE9_SIDE_20261130.md)

In the two-event case side 2 needs a contribution of $-1$ in each
height class relative to $I_0$. At the other incident side, both signed
height sums relative to $I_1$ start and end at zero. Both events must
therefore use the same height class relative to $I_1$. At 25, where
$I_0$ is above $I_1$, both $\gamma_u$ strands must be above $I_1$.
At 35, where $I_0$ is below $I_1$, both must be below $I_1$.
The only eligible mixed exterior III at the endpoint is
`25.1 44.1 39.0`. It has $\gamma_u$ below both strands.
A continuation taking that III as its first corner event requires
at least three $\gamma_u$ corner events in total. These are necessary
conditions on preparation under the frozen rules. The calculation
executes zero diagram moves.

Run `python3 -B corner_parity.py` for the exact visits and signed
height sums at each level.
