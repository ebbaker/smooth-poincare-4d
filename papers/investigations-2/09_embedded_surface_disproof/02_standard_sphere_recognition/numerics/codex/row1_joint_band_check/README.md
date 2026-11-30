# SSR-E03g independent signed first-saddle check

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Bounded E packet, repository baseline
`3d3099cedac41a04c7dbf37a92a7baf257703224`. Execution was dispatched as
gpt-6.2-sol/ultra. Serving telemetry beyond dispatch is unavailable.
[Frozen packet](../../../../research-progress/handoffs/REQUEST_SSR_E03_BAND_REPLAY_20261130.md)

The frozen first band reproduces the 39-crossing three-component joint
diagram. The upper-saddle slot 1 is the branch ending at cap $U_2$.
Its sublink with the marked $+3$ trefoil has 12 crossings and linking
number zero. Both of the optional saved interstage moves lift as legal
whole-link moves. After them, the same pair has ten crossings.
[Exact receipt](receipt.json) · [Independent replay](replay.py)

## Band and marked component comparison

The ordered input has the literal seed in slot 0 and the core in
slot 1. The script numbers crossings by position in the 32-crossing
endpoint, starting at zero. To forget a component it walks through
each omitted crossing to the opposite dart of the retained strand.
It keeps the original slot charts at retained crossings. A rotation
map propagates a root dart around every retained edge, checking the
cyclic order, over/under parity and component arrows at each step.

The frozen band has ordered darts
$(25,3),(25,0),(23,1),(21,1),(11,3)$ and follows the simple directed
dual-face path $17,16,2,20,11,10$. Its heights are below, above, above,
and its half-twist is $+1$. The fourth dart is on the core.
After forgetting that strand the third dart follows the walk
$(23,1),(15,2),(14,2)$. The four retained darts map to the literal
$(1,3),(1,0),(5,2),(8,3)$, with heights below and above and the same
positive half-twist. These are the literal first band
`23160407_2_1`. [Released joint endpoint](../row1_transport/transport.json)
· [Literal first stage](../row1_movie/stage_1.json)

Direct band surgery produces slots 0 and 1 descended from the seed and
slot 2 descended from the core. Every uncut old edge was checked using
both endpoint slots. Relative to the original orientation on each
source component, all three printed output arrows have multiplier
$-1$. Deleting the core gives the recorded 18-crossing two-component
first-saddle output under the exact rotation map, with orientation
multipliers $(+1,+1)$ against its printed arrows. The core has the same
three original positive self-crossings at position-normalized labels
$10,16,21$. The frozen Seifert coefficient is $+3$. Reversing both
peripheral generators together for the printed core preserves that
surgery slope. [Lead's first-saddle receipt](../row1_joint_band/receipt.json)

## Cap genealogy and two legal interstage moves

The upper interstage slot 1 maps to the stored slot 1 with printed
arrow multiplier $-1$. The lower band has both feet on stored slot 0
and no intervening crossings. It leaves stored slot 1 on the branch
that becomes terminal cap $U_2$ at step 8. The induced $U_2$ and core
arrows therefore both reverse their respective printed arrows in the
retained pair. Reversing both leaves the six mixed signs unchanged
at three positive and three negative. Both components have three
self-crossings in this projection. The signed rotation maps to the
lead's immediate postband and retained pair agree on the ordered
components and arrows. [First interstage map](../row1_movie/stage_1.json)
· [Terminal cap stages](../row1_movie/stage_2.json)

The first move uses the actual full-link RIII triangle
$[(24,2),(25,0),(38,3)]$. The second is the actual full-link RII bigon
$[(32,3),(24,2)]$. Forgetting the core after each move gives the
respective signed pure diagram, with both component arrows preserved.
The second move removes two self-crossings of the $U_2$ branch.
The joint count becomes 37 and the retained pair count becomes ten.
Its six mixed signs and three core self-crossings persist. The receipt
includes the full signed PD and the shorter pair PD. Replaying these
moves carries the core. The test of a separately inserted saddle
attaching circle has its own marked face condition. [Saddle-circle
check](../row1_belts/README.md)

This checks the two-component sublink and cap identity. The rest of the
joint movie and a spanning disk for $U_2$ relative to all of the other
dotted components and attaching circles remain open. The pairwise
linking number alone gives no geometric belt intersection.

The execution uses Python 3.10.0, SnapPy 3.1.1 and Spherogram 2.4.1.
From this directory, `python -B replay.py | cmp - receipt.json`
reproduces the receipt. The replay took 0.421 seconds with
112,590,848 bytes peak RSS. It runs the one specified band and the
first two saved moves.
