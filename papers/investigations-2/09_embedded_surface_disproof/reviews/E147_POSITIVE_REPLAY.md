# E147 · Full-row replay of the retained-rim obstruction

1 December 2026, prepared for Edward B. Baker III with OpenAI Codex on
baseline `131bcb3f06e1`. Requested bounded execution was GPT-6.2 Sol at
ultra. Actual serving metadata were unavailable. The input is the
positive E142 turn in the oriented smooth regular three-sphere of
positive #75, with its original disk, signed gluing and printed arrows.
The exterior identification keeps its inherited ordinary-precision
qualification. This replay imports the E146 permutation assignment
and reconstructs its relators and based peripheral comparison directly
from the six-component E142 rotation.
[Frozen request](../research-progress/handoffs/REQUEST_E145_RESTORE_DOTS_20261201.md) ·
[Signed rotation](../numerics/e142_trefoil_gate.json) ·
[Proposed assignment](../notes/E146_POSITIVE_SPECTATORS.md)

Every smooth spanning disk of the marked \(U_1\) disjoint from the
original rim \(R=U_2\) and transverse to the positive slid knot \(K\)
meets \(K\) at least three times.

## Full Wirtinger check

Recover all 544 darts, their twins, the printed arrows and the 136
crossing signs. The projection has 138 faces. Name each positive full
meridian \(x_c\) by the outgoing arc of the undercrossing with label
\(c\). At each crossing \(c\) with sign \(s\), incoming under-arc
\(a\) and over-arc \(o\), read the row
\[
                 x_o^{-s}x_a x_o^s x_c^{-1}=1.
\]
Keep \(K,R\). Kill the positive meridians of \(U_0,U_1,\gamma_u,
\gamma_\ell\). These meridional fillings remove their tubes from the
exterior calculation. On the two kept curves, propagate the last
kept undercrossing over every absorbed undercrossing, so its outgoing
arc inherits the same image. The kept rows number 33 and agree
literally with E146. All 136 full rows evaluate to the identity in
\(S_4\) with rightmost permutations acting first. In particular,
retained meridians on \(K\) have the three possible double-transposition
images, and \(x_{10}\mapsto (1\ 2)(3\ 4)\).
[Full arc projection, permutation factors and rows](../numerics/e147_positive_replay.json)

Starting immediately after `17.0` and following the printed \(U_1\)
arrow, I read thirty underpasses in the full chart. Nine letters
disappear under filling. The remaining 21 agree with E146 in their
crossing labels, meridian arcs and signs. They multiply to the identity
in \(S_4\). The full word has the same product. In the filled exterior
the marked longitude is homotopic to \(U_1\) itself through its old
tube. The sign and basing conventions agree with the high lift used
in E139. [High-basing convention](E139_SURVIVOR_REPLAY.md#meridian-filling-and-the-based-comparison)

## Disk consequence

The marked \(U_1\) links \(R\) trivially and links \(K\) with sign
\(+1\). A transverse single passage of a spanning disk through \(K\)
would therefore be positive. If the disk were also clear of \(R\),
puncturing it at that passage would give a free homotopy in
\(S^3\setminus(K\cup R)\) from \(U_1\) to a positive meridian of \(K\).
Their images have different cycle types regardless of basing. The
signed linking forces an odd number of hits, giving the lower bound
three. In particular, any one-passage disk on the two-component
deletion must meet the restored \(R\) when carried to the original
embedding. The conclusion allows intersections with \(U_0\) and the
two stationary framed companions. It applies to this turn and the
actual rim placement used in the rotation.

Run `python3 -B numerics/e147_positive_replay.py | cmp - numerics/e147_positive_replay.json`
in the investigation directory. [Replay script](../numerics/e147_positive_replay.py)
