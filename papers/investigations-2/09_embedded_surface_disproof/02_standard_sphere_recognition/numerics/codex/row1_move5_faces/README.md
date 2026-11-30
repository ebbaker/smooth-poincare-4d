# SSR-E03w · fifth upper interstage move

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex on `024650ca71a7`. Helper dispatched as `gpt-6.2-sol`/ultra.
Actual serving model and effort were unavailable. The receipt pins the three
input charts and two reused engines by SHA-256. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE5_20261130.md) · [Receipt](receipt.json)

Four mixed III moves and one mixed II birth uncover the literal pure III on
`[(13,1),(14,0),(4,3)]`. The starting side lengths `3,4,2` become `2,4,1`,
`1,3,1`, `1,3,1`, `1,2,2`, then `1,1,1`. The birth uses the exterior face
`[(14,3),(51,2),(54,0),(29,2)]`, which shares a side edge at that step.
Its ordered ports are `[(14,3),(54,0)]`, the first over the second.

The elementary word carries the four oriented components $(I_0,I_1,m,\gamma_u)$
to a 55-crossing chart with attaching coefficients $+3,0$. The fixed-order
self writhes and linking matrix agree before and after every move. The
preparations retain the exact signed two-component projection. The last
III realizes the saved stage-1 move-5 target on all sixteen pure crossing
labels with zero slot rotation and both arrows preserved.

The raw-to-normalized comparison checks every starting dart and detects a
double application of the slot rotation in the older reader's derived
`next_joint_sides` field. The normalized endpoint chart itself gives `(50,3)`
as the last subedge of side two, corresponding to raw `(50,1)`.

The search tested 192 of 4,172 admitted states. Births were ranked by newly
available local III supports, then by interior location and side incidence.
Eligible zero-new-III births remained in the ranking. The certificate uses six
moves and one birth. The production replay checks local faces, component
arrows, planarity, signed projection and the full endpoint. A separate packet
owns independent replay and inherited port transport. The certificate covers
this interstage move on the fixed diagram.

On Python 3.10.0, run `python3 -B search.py --replay word.json | cmp - word.json`
from this directory to replay the elementary certificate.
[Source](search.py) · [Standalone word](word.json)
