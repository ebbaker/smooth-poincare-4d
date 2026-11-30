# Corner heights forced by the fourteenth bigon

30 November 2026, America/New_York. Working derivation for Edward B. Baker III with OpenAI Codex, selected lead and effort retained, exact serving telemetry unavailable. SSR-B03, input revision `4fd38228698d`. The calculation concerns the smooth oriented interstage three-sphere of the signed #75 row-1 disk on the move-9 B descendant. It uses the move class in the [frozen request](../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE14_20261130.md) before the literal pure II. The input signs and arrows come from the [71-crossing endpoint](../../numerics/codex/row1_move13_check/receipt.json).

At both corners the rim branch on \(I_0\) is over the branch on \(I_1\). Raw corner darts `1.1` and `25.0` start the two sides, on \(I_0\) and \(I_1\) respectively. The odd slot of each pure crossing belongs to \(I_0\). After the mixed deletion at 53,54 the signed visits on the open sides are as follows. Above and below are from the spectator's point of view. The column notation \(A_i,B_i\) abbreviates the visits above and below side \(I_i\).

| Spectator | \(A_0\) | \(A_1\) | \(B_0\) | \(B_1\) |
| --- | --- | --- | --- | --- |
| Right trefoil \(m\) | \(28^-\) | \(77^-,75^+,2^-\) | empty | \(74^+,22^-\) |
| Upper circle \(\gamma_u\) | empty | \(71^-\) | empty | \(44^-\) |

Count visits modulo two in each column for each spectator separately. A mixed II in an open side creates or deletes two visits in the same column. A mixed III away from the two pure corners preserves the side and height of each visit. At a corner the spectator toggles one visit on each side. A legal III has three totally ordered heights, with \(I_0\) above \(I_1\). Its two toggled columns are therefore one of

\[
 A_0\! -\! A_1\quad (\text{above both}),\qquad
 A_1\! -\! B_0\quad (\text{between}),\qquad
 B_0\! -\! B_1\quad (\text{below both}).
\]

The three edges form a path in the displayed column order. To clear every column, the parity of uses of each edge must equal the sum of the starting entries on either side of the cut at that edge. Indeed, an event internal to one side toggles two entries there, and an event crossing the cut toggles one. The initial parity vectors are \((1,1,0,0)\) for \(m\) and \((0,1,0,1)\) for \(\gamma_u\). Hence the required edge parities in order are \((1,0,0)\) and \((0,1,1)\). Every completion from the first splice requires an odd number of trefoil moves above both branches and odd numbers of upper-circle moves between and below the branches. Each other count is even. In particular at least three spectator corner events are needed, counted over the two corners together. This argument allows arbitrary intervening legal births in the prescribed class. It gives neither supports for the moves nor an optimal elementary word.

The triangle exposed at raw `25.0 28.2 77.1` after the first splice removes the visits \(28^-,77^-\), realizing one above-both trefoil event. Their equal crossing signs are compatible with the opposite printed orientations of the rim traversals. This is the unique second move without a birth. Its new side lengths are \((1,7)\). The four interior faces are an octagon and three bigons, at \(2^-,22^-\), \(44^-,71^-\) and \(74^+,75^+\). Every bigon has equal signs. Enumerating also the exterior faces sharing a whole rim subedge gives no legal mixed III or II deletion. This two-chart comparison proves a birth is necessary from the first splice under the frozen support rule. The two remaining odd upper-circle height counts survive this second move. [First reconstructed chart](../../numerics/codex/row1_move14_check/first.json) · [Bounded passes](../../numerics/codex/row1_move14_faces/search_receipt.json)

The selected word realizes the three height counts (above both, between, below both) as \((1,2,2)\) for the trefoil and \((0,1,1)\) for the upper circle. The two upper-circle moves are steps 10 and 11. The independent normalized-chart reader checked the four initial parities, the local height and both toggled columns at each event, and the eight zero columns before the saved pure II. [Full signed replay](../../numerics/codex/row1_move14_check/receipt.json)
