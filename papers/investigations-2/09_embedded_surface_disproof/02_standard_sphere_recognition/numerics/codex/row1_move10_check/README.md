# Independent signed replay of saved move 10

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance for SSR-E03au on `ec51610caf74`. Dispatch specified gpt-6.2-sol/ultra. Exact serving telemetry was unavailable. The [frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE10_20261130.md) fixes the oriented regular three-sphere, signed #75 row-1 disk and gluing, with ordered components `I0,I1,m,gamma_u`. The replay starts with the normalized B chart from the [move-9 checker](../row1_move9_corner_check/receipt.json) and uses the [B material](../row1_move9_corner_marks/arm_b.json). It uses Spherogram for the diagram modifications and the earlier checker for the normalized signed stage projection and material rules.

## Mandatory first move

The independently saved [first receipt](first.json) precedes inspection of the producing charts. In the legal interior triangle `0.1 43.3 62.2`, the upper circle lies below both incident branches of `I1`. Its $43^+$ and $62^-$ visits both leave the open sides, reducing their subedge counts from $(3,1,5)$ to $(2,1,4)$. The middle pure edge carries $R_+$ at $2/3$ from `13.0` to `4.1` at both levels. Crossing signs $(0^-,43^+,62^-)$, the two pure arrows and the full four ordered component arrows agree in the before and after charts. The global inverse `0.3 43.1 62.0` is outside the prescribed interior and side-adjacent exterior. A separate inverse control restores all 232 normalized signed darts.

## Local zero-birth check and length

After the mandatory first III, the two reachable zero-birth charts have subedge counts $(2,1,4)$ and $(1,1,3)$. The only continuation from the former is the interior III `0.1 3.3 59.0`. The latter has no legal continuing local mixed III or deletion. The bigon at 20 and 60 has two positive crossings and mixed endpoint heights on both edges.

In the order (pure over $m$, pure under $m$), the signed columns after the first move are $((+1,0),(0,0),(0,+1))$. The boundary traverses all three sides against the component arrows. The lower and higher pairs of side indices are (1,3) at corner 0, (1,2) at 4 and (2,3) at 13. Side 1 can lose its first-column $+1$ only at a corner where $m$ lies below both pure branches, and side 3 can lose its second-column $+1$ only at a corner where $m$ lies above both. A birth or deletion contributes opposite signs in one column. A mixed III away from the pure corners permutes the existing side visits without changing their signed columns. A corner with $m$ above both branches preserves the sum of the above columns, by signed intersection of the local $m$ arc with the oriented boundary. A below-both corner contributes zero to that sum. A between-height corner changes it by one signed unit. Thus the initial boundary sum $-1$ and the exposed sum zero also require a between-height corner. Together with the mandatory first move, at least one birth from the local zero-birth exhaustion, and the literal final pure move, these three $m$ corner events give a six-operation minimum in the frozen family.

## Six-operation word and marked endpoint

| Operation | Raw face | Region and heights | Side subedges after |
| --- | --- | --- | --- |
| Mixed III | `0.1 43.3 62.2` | Interior, $\gamma_u$ below both | $(2,1,4)$ |
| Mixed III | `0.1 3.3 59.0` | Interior, $m$ below both at 0 | $(1,1,3)$ |
| II birth | `13.1 29.1 58.2 20.3` | Exterior, `20.3` over `29.1` | $(1,1,3)$ |
| Mixed III | `13.1 63.0 20.3` | Exterior, $m$ above both at 13 | $(1,2,2)$ |
| Mixed III | `13.0 60.1 63.1` | Interior, $m$ above the lower branch and below the higher branch at 13 | $(1,1,1)$ |
| Pure III | `4.0 13.0 0.1` | Interior, saved move index 9 | Completed |

The birth creates $63^+,64^-$ with ordered cut fractions $(1/2,3/4)$ from `20.3` and $(3/4,7/8)$ from `29.1`. The second pair comes from the initial halfway mark $3^+$. The endpoint has $3^+$ at $1/3$ from `64.2` to `29.1`, and $R_+$ at $2/3$ from `4.3` to `13.2`. Both feet give pure fraction $1/2$ throughout. The saved inverse III 13 choice for foot 2 is the midpoint on `4.1 → 16.0` at reference level 12 and on `16.2 → 4.3` at reference level 13.

The [full receipt](receipt.json) compares raw and normalized adjacencies, signs, all ordered component arrows, local strand paths and the signed pure projection at all seven levels with the [produced certificate](../row1_move10_faces/word.json). The terminal 60-crossing, 62-face chart agrees with the saved pure endpoint on all 60 pure darts and both arrows. The thirteen unshared physical edges in each static move-9 comparison chart and the differently placed $1^-$ are recorded separately. A has side lengths $(4,1,6)$ and keeps $1^-$ at $2/3$ from `39.1` to `25.1`; B starts with it at $2/3$ from `25.3` to `35.0`. The independent point transport agrees with the [material reader](../row1_move10_marks/receipt.json) for all 21 directed marks at each level, including all seven puncture signs, the cyclic orders and the two unsurgered open intervals. The same signed reference data carry both bands, all 17 interstage moves with signed endpoint map, attaching coefficients $(+3,0)$, and cap order $U_1,U_2,U_0$. The attaching-interval maps and the distinct lower saddle geometry are recorded in the material receipt.

## Next saved curl

Saved move 11 uses pure monogon dart `7.1`. Its joint loop has raw starts `0.1 60.1 20.0` and normalized starts `0.1 60.3 20.0`, ending at `0.2` in both conventions. The trefoil lies below the loop at $60^+$ and above it at $20^+$. No mark lies on the loop or its interior edges. Puncture $3^+$ lies on one side-adjacent exterior face. The sole legal mixed III or II deletion on the interior or side-adjacent exterior faces is the interior III `0.1 20.0 60.2` raw, `0.1 20.0 60.0` normalized. The same-sign bigon `20.1 60.1` raw also fails height compatibility. The replay stops at the inspected 60-crossing chart, before any move in the next curl support.

## Reproduction

Run in this directory with Python 3.10, Spherogram 2.4.1 and SnapPy 3.1.1.

```sh
python -B replay.py --first-only | cmp - first.json
python -B replay.py | cmp - receipt.json
```

The first command uses the frozen move-9 input alone. The second verifies the original first receipt, compares both production certificates, independently enumerates the local zero-birth graph, and compares the completed material receipt. The [replay source](replay.py) gives the input checks and exact move tests.
