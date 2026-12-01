# E118 · Compose the upper and trefoil detours

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex
on baseline `726be8d`. Actual serving model and effort unavailable.
The signed input is the full oriented regular three-sphere of #75,
with inherited printed arrows and $R=U_2$. The gluing carries its
inherited ordinary-precision qualification. [Frozen test](../research-progress/REGISTER.md) ·
[Upper detour](E114_RESTORED_TREFOIL.md) · [Trefoil detour](E116_FULL_DISK.md)

Both orders of the two detours admit a common endpoint, with exact
height witnesses for the geometric counts $(4,0,8,1,0)$ in order
$U_0,U_1,m,\gamma_u,\gamma_\ell$. Both lower components clear the
disk. The four old-dot hits occur as opposite-sign pairs on sheets
$0,4\pmod5$. The only upper hit is negative on sheet zero at disk-7.
Eight trefoil hits are forced for the left graph of the common
endpoint with both lower components below and exactly one upper hit.

## The two orders

First perform the E116 II on `91.1,93.0` and its trefoil overpass.
The moving upper interval acquires visit `145.0` between `84.0`
and `67.0`, so all five of its visits are still underpasses. The
shortest lifts of the reduced E110 route have seven ports. There
are three after examining 40 path states. Each gives the same exact
graph counts. Choose the ports
`108.1,107.1,112.1,70.3,58.2,58.1,37.0`.

For the other order, first do the E114 full upper detour and the
same II. The moving trefoil interval from just after `60.2` to
`82.2` now reads `20.3,76.1,94.3,57.3,148.1,63.3`.
All six visits are overpasses. After forgetting the upper saddle,
the E116 trefoil route has ports `59.2,35.0,81.0`. On the upper-first
chart, a simple path with these projected ports and optional
additional crossings only with the upper saddle gives exactly
one admissible route through length 13. It has ports
`59.2,62.0,35.0,81.0`. The E116 crossing with the old upper arc at
port `84.2` has disappeared. The surviving upper port `62.0`
retains the trefoil-over order.

The two selected movies end in isomorphic 128-crossing charts.
The signed rotation-system isomorphism fixes every surviving old
dart and only relabels the newly inserted crossings, preserving
all slots. Both II supports and both pairs of detours have explicit
inverses by local reinsertion and by equality of the erased
complements and terminal germs. Every component and its framing
are transported. [Exact supports, inverse records, and isomorphism](../numerics/e118_composed_detours/receipt.json)

## The surviving obstruction

For a left graph with both lower curves below, the upper interval
`42.3 → 41.0` already forces a negative intersection. With just
one upper hit, all other consecutive left upper visits therefore
have equal height signs. The over/under implications propagate
these equalities to the trefoil. For example the upper overpass
`71.1` forces the upper visits `106.3,142.0` high along their
uninterrupted left excursion. The trefoil overpass `142.1`
must then be high. Its earlier rim pin `74.2` and later underpass
`131.0` beneath the low $U_1$ are both low. Two disjoint trefoil
intervals therefore require a sign change. The same ledgers force
eight intervals in total, independent of the $U_0$ objective.

| First trefoil pin | Next trefoil pin |
| --- | --- |
| `74.2` low | `142.1` high |
| `142.1` high | `131.0` low |
| `65.0` low | `149.1` high |
| `149.1` high | `73.2` low |
| `2.1` high | `123.0` low |
| `144.1` high | `135.0` low |
| `135.0` low | `147.1` high |
| `133.2` low | `143.1` high |

The witness attains all eight. The four $U_0$ graph sites are
on the same marked edge fragments as in E114 in the upper-first
labels. Three lie on the old arc and one on the rail before
the second seam junction, with the same sheet allocations.
The trefoil sheet ledger has one negative hit at sheet 4, six
hits at sheet zero with three of each sign, and one positive at
sheet 1. The sole upper graph site is the midpoint of the
original `42.3 → 41.0` on $\gamma_u$. The full relative placement
at the old-dot sites and seam collars remains unresolved.
[Conditional pins, heights, and marked sheets](../numerics/e118_composed_detours/receipt.json)

The joint movie achieves the single upper hit with eight trefoil
hits. The E116 nine-hit comparison with three upper hits is
independent of this one-upper obstruction. The conditional pins
apply to the stated graph and chart. A different projection or
an arbitrary spanning disk can evade those particular pins.

Run `python3 -B replay.py | cmp - receipt.json` in
[`numerics/e118_composed_detours`](../numerics/e118_composed_detours/)
with Python 3.10 and NetworkX 3.1.
