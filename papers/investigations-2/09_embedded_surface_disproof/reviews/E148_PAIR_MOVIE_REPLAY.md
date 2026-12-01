# E148 · Independent replay of the positive pair disk

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex
on baseline `131bcb3f06e1`. Requested bounded `gpt-6.2-sol`/ultra.
Actual serving model and effort are unavailable. Work in the oriented
smooth regular three-sphere of positive row-1 #75 with its printed
arrows and inherited ordinary-precision signed gluing. The positive
full chart has canonical SHA-256 `68239ff0eb4ebe3c03617f94540b6afc3249693cbe8f3a0bc05679fb439565ea`. The E145 return has
SHA-256 `cda9656ee20a2c2e4e4508e3e7359357bfe54e1ee3ec767a423b201b206d1bbf`. [Frozen request](../research-progress/handoffs/REQUEST_E148_PAIR_MOVIE_REPLAY_20261201.md) ·
[Full signed charts](../numerics/e142_trefoil_gate.json) ·
[Author's pair movie](../numerics/e145_positive_pair.json)

The actual \(U_1\) on the positive two-component deletion bounds
a smooth embedded disk meeting the slid knot \(K_+\) once,
transversely and positively. The replay checks the forward and
inverse sequence of all 19 local moves and reconstructs the disk
region. The original rim obstructs the second move of this literal
sequence when it is retained.

## Signed forward and inverse moves

Keep the printed cycles of \(U_1,K_+\). Remove all crossing labels
that occur once across those two cycles, and retain the sign at
every label that occurs twice. This yields the 41-crossing initial
pair exactly, with linking number \(+1\). The independent reader
reconstructs edge mates from the two directed words and walks the
faces using the signed rotation. It consumes E145's selected path,
with no search or height optimization from E145.

The replay checks every listed bigon against the faces of its actual
source chart. Both crossing signs are opposite, and one short side
has two over visits while the other has two under visits. The
resulting local cancellation takes place in a ball supported on
that face. The inverse records the removed signed visits along
the surviving directed intervals and reconstructs the two original
words by reinserting those visits. At each of the triangles in
steps 14, 15 and 17, the three directed sides provide bottom,
middle and top strands. The two local visits on each side exchange
order with the old signs retained. Reading the listed inverse face
in the new chart exchanges the local visits back and recovers the
prior chart. All remaining moves are type II. All 19 source and
target rotations have the required planar face count and linking
\(+1\). Reversing the complete sequence gives the actual initial
directed cycles, their signed edge mates and both components.
[Independent support and reinsertion records](../numerics/e148_pair_movie_replay.json)

## Disk and marked hit

After 16 type-II and three type-III moves the endpoint has nine
crossings. The projected \(U_1\) has six distinct visits and is a
Jordan curve on the oriented projection sphere. Cut the face
adjacency graph along its edges. The component on the right of
the printed arrow has four faces. It contains exactly these
three directed open knot edges, with endpoint heights fixed by
the signed over and under positions against \(U_1\) at height zero.

| Directed edge of \(K_+\) | Initial height | Final height |
| --- | ---: | ---: |
| \(135.2\to5.0\) | \(-1\) | \(-1\) |
| \(17.1\to56.2\) | \(+1\) | \(-1\) |
| \(144.3\to18.1\) | \(+1\) | \(+1\) |

All self-crossings of \(K_+\) lie outside this disk region. Realize
the right region as a smooth planar disk with \(U_1\) at height
zero. Extend the height assignments on the three interior arcs.
The first and third can stay strictly on their assigned sides.
A strictly decreasing height near the midpoint of the second
arc gives one transverse zero. At exterior self-crossings choose
the two heights in their given order and then extend along exterior
arcs. Smoothing away from the transverse zero preserves the
intersection count. The right-region disk oriented by \(U_1\)
meets the decreasing arc positively, which also follows from the
preserved linking \(+1\).

The directed edge \(17.1\to56.2\) is present in the initial chart
and survives every forward and inverse move. Both of its endpoint
labels are outside every supporting face. The local moves can be
realized with a marked regular point on that arc held fixed.
The inverse ambient isotopy of the pair carries the disk back
with one positive transverse intersection. This disk statement
uses precisely the deletion of \(U_0,R,\gamma_u,\gamma_\ell\).
[Side-height method](../notes/E135_LOWER_SLIDE_DISK.md)

## The same path with the original rim retained

Keep \(U_1,R,K_+\) and omit the other components. The first bigon
\((91.1,93.0)\) is still a supported type-II move, and deleting \(R\)
at its endpoint gives the first pair endpoint. At step 2 the pair
bigon \((92.3,94.2)\) belongs instead to a quadrilateral whose
successive darts are \((76.3,94.2,92.3,78.2)\). The literal second
move therefore lacks its empty support with \(R\) retained. The
separate retained-rim calculation addresses arbitrary spanning
disks for this positive chart. [Retained-rim obstruction](../notes/E146_POSITIVE_SPECTATORS.md)

The replay receipt has SHA-256 `af276ed0d8e217d7f57f3fc74a7e22a28995e5ec232c6d0cd1790292dff7c81a`.
[Replay script](../numerics/e148_pair_movie_replay.py) ·
[Replay receipt](../numerics/e148_pair_movie_replay.json)

