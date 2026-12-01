# Independent signed replay of the first mixed triangle in saved move 16

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance under bounded execution request SSR-E03bm at baseline `455500f61110`. The requested dispatch was gpt-6.2-sol/ultra. Exact serving telemetry was unavailable. The check uses the oriented regular three-sphere of the smooth K13n3162 row-1 ribbon disk and the signed #75 gluing, with ordered oriented components `I0, I1, m, gamma_u`. The signed receipt was generated from the archived move-15 endpoint and movie before reading either current peer. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE16_INTERIOR_20261130.md) · [Signed #75 case](../../../../examples/K13n3162/friend_75/README.md) · [Frozen old signed chart](../row1_move15_check/receipt.json)

## Forward and inverse mixed III

Spherogram recognizes the exact face `6.2 15.2 18.3` in both slot conventions. The corner signs are $(+,+,-)$. The six fixed exterior germs pair the first and last subedges in printed component direction. The central subedges pair in the same direction. The table uses raw slots. The raw exterior dart `49.1` is `49.3` in normalized slots. The corresponding directed affine parameter is $t$ in both charts and reads $1-t$ from the mate. [Nine subedge correspondences and six germs](receipt.json)

| Height and component | Incoming sequence | Outgoing sequence |
| --- | --- | --- |
| Bottom, $I_0$ | `11.2→6.0`, `6.2→18.0`, `18.2→5.3` | `11.2→18.0`, `18.2→6.0`, `6.2→5.3` |
| Middle, $I_0$ | `49.1→15.0`, `15.2→6.3`, `6.1→33.0` | `49.1→6.3`, `6.1→15.0`, `15.2→33.0` |
| Top, $m$ | `46.2→18.1`, `18.3→15.3`, `15.1→47.0` | `46.2→15.3`, `15.1→18.1`, `18.3→47.0` |

The legal inverse `6.0 15.0 18.1` restores all 292 joint darts, four ordered arrows and 75 oriented face cycles. The stage-1 projection agrees with index 14 before and after, including every one of the 48 pure darts and both ordered arrows. First-stage index 15 supplies the saved support `10.3 2.2 4.1`. [Stage 1](../row1_movie/stage_1.json)

## Saved move-16 neighborhood

The whole-edge collar consists of the exterior faces meeting at least one complete subedge of the rim. The lifted corners are `13.3 6.2 4.1` at both ends of the mixed III. Each rim edge has its before and after interior and exterior face recorded in both conventions. [Face and edge inventories](receipt.json)

| Level | Rim lengths | Interior faces | Whole-edge collar faces | Sole eligible mixed III |
| --- | --- | --- | --- | --- |
| Entrance | $(9,6,6)$ | 10 | 18 | `6.2 15.2 18.3` |
| Exit | $(9,5,5)$ | 9 | 16 | `5.2 6.2 49.1` |

The second III has normalized face `5.2 6.2 49.3` and corner signs $(+,+,-)$. The inverse of the first III lies outside the outgoing interior and whole-edge collar. Both levels have the same four bigons in this neighborhood. Each has two positive corners, and each side of each bigon connects an overpass with an underpass. These sign and height tests exclude a type-II deletion. [Short-face audit](receipt.json)

## Material and closure

The mixed III transfers three sites on two outer subedges. The coincident $R_-=2^-$ is at $1/2$ on `11.2→18.0`. The distinct sites $4^+$ and $L_+$ are at $1/3$ and $1/2$ on `15.2→33.0`, in that order. All four names leave the saved support's whole-edge collar. Its outgoing material is $H_+,L_-,T_-,6^+$ and foot 2. The saved rim and interior are empty of named sites and closed intervals at both levels. Foot 2 remains at $4/9$ in $[7/18,1/2]$ on `36.2→4.3`, with $L_-$ at the upper endpoint. Foot 1 stays outside the saved collar, at $1/2$ in $[5/12,7/12]$ on `27.1→19.0`. Both complete intervals avoid the nine directed subedges of the executed III. The orders and the unsurgered open arcs $(2^-,3^+)$ and $(4^+,1^-)$ round-trip. [Sites and intervals](receipt.json)

The archive retains both bands, 17 interstage moves, the signed endpoint map, cap order $U_1,U_2,U_0$, the right trefoil at $+3$, both zero-framed saddles and the closing 4-handle. The separately hashed A evidence keeps its own chart and markings. This packet establishes a single local isotopy. The actual framed strip sides and the lower attaching circle still need joint placement relative to the carried disk. [Stage 2](../row1_movie/stage_2.json) · [A chart](../row1_move9_corner_search/arm_a.json) · [A material](../row1_move9_corner_marks/arm_a.json)

## Reproduction

Python 3.10 with Spherogram 2.4.1 and SnapPy 3.1.1.

```sh
python -B replay.py | cmp - receipt.json
```
