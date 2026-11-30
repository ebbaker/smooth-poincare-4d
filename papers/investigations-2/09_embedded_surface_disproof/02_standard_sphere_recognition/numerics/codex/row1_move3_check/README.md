# Independent signed check of row-1 move 3

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance on checkout `2369602547e459b0f671792466ac364995da1868`. Bounded E03i replay. The helper was dispatched as gpt-6.2-sol/ultra. Exact serving telemetry is unavailable. The calculation concerns one oriented disk chart in a regular three-dimensional level of the specified ribbon movie. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE3_20261130.md) · [Independent replay](replay.py) · [Exact receipt and input hashes](receipt.json)

## Source and specified pure move

The two saved first-saddle receipts describe the same 37-crossing oriented projection. Matching edge mates, rotations, over/under parity and signs gives a unique chart which fixes every crossing label and slot. The three ordered component words agree cyclically, with no arrow reversals and with lengths 34, 16 and 24. Deleting core slot 2 gives the archived 16-crossing pure input with a unique signed chart. [Primary input](../row1_joint_band/receipt.json) · [Independent first-saddle input](../row1_joint_band_check/receipt.json) · [Archived pure move](../row1_movie/stage_1.json)

In the order of archived support darts, the three sides have lengths 3, 4 and 2 and heights bottom, middle and top. A dual-face flood blocked at the nine side subedges gives five faces. Crossing 21 of the core is the sole interior vertex. The five oriented internal edges are

| Departure | Arrival |
| --- | --- |
| $(15,1)$ | $(18,1)$ |
| $(17,1)$ | $(21,0)$ |
| $(21,2)$ | $(23,0)$ |
| $(34,2)$ | $(21,3)$ |
| $(21,1)$ | $(5,0)$ |

The third side runs from 33 through 34 to 11 and is over at all three crossings. Independently swapping each pair of adjacent oriented visits along the three pure sides gives the archived move-3 endpoint with both arrows preserved. In the literal pure charts the comparison fixes every crossing label and slot.

## Explicit ambient lift

I intersected the proposed source and target chart segments with exact rational arithmetic, sorted the rays by oriented angle, and checked their over/under heights. The source gives every labeled crossing, crossing sign, local edge and directed boundary dart of the archived joint diagram. The exterior face walk of each chart contains all twelve legs in the rectangle's cyclic order. This gives six fixed pure ends and six fixed core ends. The receipt identifies the outside mate of each end. [Proposed chart and sweep](../row1_move3_isotopy/README.md)

The moving strand $H$ lies at height 3. The other local strands have height at most 1. Set $g(x)=8\max(0,1-|x|/9)$. The displacement of $H$ is $tg(x)$ in the $y$ direction. A smooth version is the flow of $g(x)\beta(y)\gamma(z)\partial_y$. Smooth $g$ within $(-10,10)$, take $\beta=1$ on $[-6,2]$ with support in $(-8,8)$, and take $\gamma(3)=1$ with support in $(2,4)$. Smoothing the corners preserves the strict height order and transverse endpoint crossings. The two stationary seed arcs have slopes $+1,-1$. The moving graph can be smoothed with absolute slope strictly below 1, so it meets each stationary arc once throughout. The pure diagram changes by the specified RIII as $H$ passes the origin in projection. A sufficiently thin ribbon on the core stays below the support, preserving the carried Seifert coefficient $+3$.

After the sweep the oriented $H$ visits $39,40,11,33,41,34,42$. The independently rebuilt projection has 41 crossings and 43 faces. It agrees with the proposed full endpoint by the unique chart fixing all crossing labels, slots, signs, ordered components and arrows. Its pure projection agrees with the archived target on all 16 crossing correspondences with zero slot rotations and arrow multipliers $(+1,+1)$. The crossing labels (10,16,21) remain the three positive core self-crossings. [Proposed endpoint](../row1_move3_isotopy/receipt.json) · [Independent endpoint](receipt.json)

The checked endpoint contains the three components represented at this stage. A cancellation test requires both saddle attaching circles and all three dots in a common chart.

From this directory run `python3 -B replay.py | cmp - receipt.json`. The implementation depends on the Python 3.10 standard library and the pinned input receipts.
