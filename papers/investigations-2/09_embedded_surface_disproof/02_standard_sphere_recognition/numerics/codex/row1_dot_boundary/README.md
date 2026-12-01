# The two $U_1$ arcs and the postband $U_2$ graph test

30 November 2026, America/New_York. For Edward B. Baker III with OpenAI
Codex on `31ec30b9b93e`. SSR-E03ci was dispatched as gpt-6.2-sol/ultra.
Exact serving telemetry is unavailable. The input is the oriented smooth
regular three-sphere of signed #75, with the raw slots and inherited printed
arrows of the 128-crossing endpoint. The disk is oriented by $U_2$.
[Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_DOT_BIGON_20261130.md) ·
[Signed endpoint](../row1_lower_strip/receipt.json) ·
[Carried disk](../../../notes/codex/SSR_B03_LOWER_STRIP_DISK_20261130.md)

## Boundary and arcs

The signed rotation has 512 darts and 130 faces. The 40 visits to
$U_2$ have distinct crossing labels, so its projection is Jordan.
Joining full faces across every edge except those of $U_2$ gives
102 faces on the left of the printed boundary and 28 on the right.
The raw rotation data do not designate a face at infinity. The
calculation covers both choices of side for the bounded region.

In the printed direction $2^-$ lies at $1/2$ on $18.2\to5.3$,
coincident with $R_-$, and $3^+$ lies at $1/3$ on $64.2\to36.0$.
The old interval from $2^-$ to $3^+$ has 36 visits, from $5.3$
through $64.0$. The complementary interval in the printed direction
from $3^+$ to $2^-$ has 14 visits, from $36.0$ through $18.0$.
It follows the new $U_1$ rail from foot 2 to foot 1. All 50 labels
are distinct. Neither interval meets the projected boundary. Both lie
on the left, where their projections are embedded arcs with mixed
crossings against other strands. The receipt lists every raw entry,
crossing sign and height order for the two arcs and the $U_2$ boundary.
It also retains both foot records and the $m(+3),\gamma_u(0),\gamma_\ell(0)$
framing ledger, cap slots, handle counts $(1,3,3,0,1)$ and closing
4-handle. [Signed words and exact coordinates](receipt.json)

## Graph and curtain obstructions

The actual marked disk has intersections on both sides of its projected
boundary. The $U_0$ puncture $4^+$, at $1/3$ along $15.2\to33.0$,
projects to the right. The other six project to the left. A graph over
the left side misses that fixed $U_0$ point. A graph over the right
side misses both endpoints of either proposed bigon. This prevents a
comparison to a graph that preserves all seven inherited punctures with
the marked link fixed. The actual disk is supplied by the original
two-lobe construction and its ambient transport.

Two conditional obstructions also apply inside the left side. An oriented
graph over this side has positive vertical normal. With just $2^-,3^+$
on $U_1$, its old arc travels below the graph and the rail complement
above it. These conclusions follow from the signs of the crossings of
the zero of strand height minus graph height.

- At the old arc's first visit $5.3$, $U_1$ is over $m$, so $m$
  lies below the vertical curtain. At its second visit $17.0$, $U_1$
  is under $m$. The $m$ visit $17.3$ lies on the left excursion
  $34.0,5.0,10.0,16.3,17.3,48.0$. The two ends at $34.0,48.0$ pass
  under $U_2$, and the excursion contains no inherited $m$ puncture.
  Keeping this local
  incidence on a graph forces $m$ below the graph and therefore between
  the $U_1$ arc and the graph at 17.
- In the printed direction on the complementary arc, $36.0,137.2$
  pass under $U_0$, which is then above the curtain. At $140.3$
  $U_1$ passes over $\gamma_\ell$, then at $141.2$ it passes under
  $\gamma_\ell$. The whole lower belt projects left. Keeping its
  zero graph intersections forces the belt above the graph everywhere,
  since it lies above $U_1$ at 141. It therefore lies between the
  $U_1$ arc and the graph at 140.

The piercings concern vertical curtains in the fixed signed projection
with the indicated local incidences. The first failed comparison to the
actual disk already occurs at the planar side test for the inherited
punctures. A nonvertical bigon or a new relative isotopy is outside this
packet.

## Reproduction

From this directory run `python3 -B replay.py | cmp - receipt.json`.
The standard-library replay pins its inputs, checks each signed dart and
reconstructs the face sides, arcs and two height witnesses.
