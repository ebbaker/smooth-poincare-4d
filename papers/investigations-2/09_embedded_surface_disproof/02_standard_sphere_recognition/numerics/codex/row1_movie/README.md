# SSR-E02 replay of the row-1 ribbon disk

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Bounded E check, revision 1, baseline
`4ff25d1426b5e47859ffed4a75c835107af7b7fd`. This packet ran in the
helper dispatched as gpt-6.2-sol/ultra. Serving telemetry beyond the
dispatch settings is unavailable. [Frozen
request](../../../research-progress/handoffs/REQUEST_ROW1_COLLAR_75.md)

The literal 13-crossing seed in RibbonLinks row 1 bounds the smooth
oriented ribbon disk given by its two saved bands and three split
unknot caps. The replay supplies the interstage isotopy carrying the
second band's feet. Matched signed rotation systems here refer to the
oriented projection sphere, the over/under crossing decoration and the
explicit orientation multipliers of the components.

The installed row in SnapPy 3.1.1 matches the archived certificate
entry by entry. The full archive SHA-256 is
`00436307b52786e66c94f74afca83efc46df1912e056bcc2b874c5ff68223d82`
and the compact certificate JSON SHA-256 is
`b7b41885c9cbe3341e26a8dac617e1fdf98027213c91ad7e75d0ea1f654f65a4`.
The replay uses Spherogram 2.4.1 with Python 3.10.0 on Darwin arm64.
[Archived row-1 certificate](../../../../numerics/codex/census/seed_1.json)
· [Replay script](replay.py)

## First band and interstage isotopy

The band `23160407_2_1` has ordered slots $(1,3),(1,0),(5,2),(8,3)$,
goes below and then above the two intervening strands, and has one
positive half-twist. Its arc follows the simple dual-face path
$10,7,0,5,11$ in the receipt's face enumeration. The feet lie on
distinct arcs of the same knot component and have the same direction
relative to the source arrows, as required by the odd twist parity.
Surgery produces a two-component 18-crossing diagram.

Twelve RIII moves, three RII deletions and two RI deletions carry that
diagram to the stored two-component 10-crossing intermediate. The
receipt records the supporting faces, the crossing PD and all component
slots after each move. The unique endpoint rotation-system map sends
component slots $0,1$ to the same ordered slots, with arrow multipliers
$+1,-1$ relative to the independently reconstructed stored arrows.
The incoming seed orientation induces multipliers $-1,+1$ on the
stored diagram itself. On those actual oriented components the
interstage isotopy preserves both meridian and preferred longitude.
Against the stored arrows the peripheral actions are $+I,-I$.
[First-stage moves and exact endpoint map](stage_1.json)

The second band `0a05_0_1` has one positive half-twist and two feet
on component slot 0. The literal stored slots $(1,1),(2,2)$ pull back
to $(0,1),(16,2)$ on the interstage endpoint, with zero slot rotations
at both feet. Its simple dual-face path is $10,9,6$ on the stored
diagram. After renumbering the endpoint crossings by list position,
the transported band has code `2201_0_1`. Applying it directly
and applying the original band to the stored diagram give the same
signed rotation system under the recorded 11-crossing relabeling.
The arrow multipliers in this last relabeling compose with the
saddle's inherited orientation data. The three literal output arrows
all agree with the orientation induced from the original seed.
[Carried band and post-surgery comparison](stage_1.json)

## Unlink and disk

The second band produces three components and 11 crossings. Three
RIII moves, five RII deletions and a final RI deletion give three
crossing-free circles. The original component slots $1,2,0$ become
crossing-free in that order. Each circle stays recorded as it becomes
disjoint in projection, and can be moved into a separate ball before
continuing the isotopy on the remaining diagram. The last remaining
diagram component is the one-crossing unknot in slot 0. Its RI move
carries the oriented meridian and preferred longitude to the
corresponding bases on its crossing-free representative. The terminal
unlink admits three disjoint standard cap disks. With radial time
outward, the caps are three minima and the reversed bands are two
saddles merging to the one outward boundary. The surface is connected
and oriented, with Euler characteristic $3-2=1$, hence a properly
smoothly embedded disk. [Second-stage moves and retained cap
components](stage_2.json)

The first search expanded 115 states out of 225 distinct states in
0.755153 seconds, with process peak RSS 119,996,416 bytes. The second
expanded 10 of 27 states in 0.016524 seconds, with peak RSS 115,326,976
bytes. Both searches used RI/II deletions and level III moves. Each
had limits of 4,000 states, 60 seconds and 1 GiB. To check the stored
paths without search, run `python replay.py --stage 1 --receipt
stage_1.json` and `python replay.py --stage 2 --receipt stage_2.json`
with the stated packages.

This establishes the disk movie for the literal row-1 seed. Placement
of the signed joint seed and framed core on this disk exterior
requires the compatible oriented identification with the drilling.
The candidate sphere still needs a geometric Kirby comparison on that
placed attachment. [Joint projection input](../row1_75/joint_pd.json)
