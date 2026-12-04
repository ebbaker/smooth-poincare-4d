# Checks for the program review of 3 December 2026

3 December 2026 (America/New_York). Prepared for Edward B. Baker III by Claude (Anthropic, model `claude-fable-5-2`, Claude Cowork session, reasoning effort max as configured). These scripts support Appendix A of the [program review](../../../reviews/claude/PROGRAM_REVIEW_20261203.md). They ran in the session's cloud workspace, not on the author's computer: GAP 4.12.1, Python 3.13.18, sympy 1.14.0. `run_all.sh` reruns everything from this directory in about two minutes and rewrites `runs/`. Run Python with `-B`.

Scope. Each script computes with finitely presented groups. A completed coset enumeration proves the order of the presented group. A line `infinite-or-large` means only that the enumeration did not close within 60,000 cosets (40,000 in `family.g`), which is a bounded test and no proof that a group is infinite. Nothing here proves a statement about a four-manifold. The geometric reading of the presentations is in the review and in the repository notes it cites, and it has not been replayed.

## Inputs taken from the repository

The four-generator presentation of the orbit-orbifold groups of the order-17 prism is that of [E70](../../../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/notes/E70_EQUIVARIANT_SURGERY.md), Sections 3 and 4, in the form of the certificate note [E03](../../../../investigations-2/05_certificates/notes/E03_MARKED_SWEEP.md), which also supplies the corner exponent \(-k\), \(k=(d-8)/3\), used in `family.g`. The coordinates in `wirt.py` are a drawing of E70's eight-crossing projection made for this session.

## Files

| File | What it does | Output in `runs/` |
| --- | --- | --- |
| `lib.g` | Bounded coset enumeration and a description of small finite groups. | |
| `e70_replay.g` | E70's words: the order with the tube restored (\(L=1\)), the group at \(s=0\), abelianizations for \(-4\le s\le4\). | `e70_replay.txt` |
| `e70_tietze_s1.g` | Tietze reduction of the group at \(s=1\). | `e70_tietze_s1.txt` |
| `check816.g` | Compares the group with \(L=1\) with an abstract extension of \(C_6\) by \(Q_8\times C_{17}\). | `check816.txt` |
| `marking_check.g` | Order and action of the longitude of \(L\) in that group. | `marking_check.txt` |
| `ring816.g` | The ring of the review with the tube restored, ring slopes \(-3\) to \(3\). | `ring816.txt` |
| `a4_hand.g` | The ring words written by hand, ring slopes \(\pm2\), fillings \(s=-4,\dots,4\) even; order, element orders and Tietze form at ring slope \(2\), \(s=2\). | `a4_hand.txt` |
| `a4_images.g` | Searches for images of the five generators in \(D_{22}\) of the form stated in the review. | `a4_images.txt` |
| `a4_sympy_check.py` | The same presentation, and three others of the family, enumerated by sympy with the Felsch and the HLT strategy. | `a4_sympy_check.txt` |
| `family.g` | The ring words with corner exponent \(-k\) for \(k=1,3,5,7,-1\). | `family.txt` |
| `wirt.py` | Wirtinger presentations from three-dimensional polylines: crossings, signs, arcs, blackboard longitudes. | |
| `engine_base_check.py` | Prints what `wirt.py` finds on the bare diagram, for comparison with E70. | `engine_base_check.txt` |
| `scan.py`, `scan2.py` | Place a thin ring around one arc of \(L\) and one singular arc, reject rings that cross anything else, and write GAP inputs to `generated/`. | `scan_ring_checks.txt`, `scan2_ring_checks.txt`, `cand_*.txt`, `var_*.txt` |
| `run_all.sh` | Reruns all of the above. | `RUNLOG.txt` |

## Results

| Statement | Where | Kind |
| --- | --- | --- |
| With \(L=1\) the E70 group has order 816 and is `SmallGroup(816,104)`, the same as the abstract extension. | `check816.txt` | Proof of a finite statement |
| In it the longitude of \(L\) has order 12, its sixth power is the central involution of \(Q_8\), it inverts \(C_{17}\) and acts on \(Q_8\) with order three. The singular meridians have order two and lie outside \(Q_8\times C_{17}\). | `marking_check.txt` | Proof of a finite statement |
| The group at \(s=0\) is \(S_3\). At \(s=1\) the Tietze relators are \(c^2\), \((L^{-1}c)^4\), \((L^{-1}cL^{-1})^7\). The abelianization at slope \(s\) has order \(2\lvert 3s-1\rvert\) for \(\lvert s\rvert\le4\). | `e70_replay.txt`, `e70_tietze_s1.txt` | Agreement with E70 and E03 |
| On the bare diagram the engine finds eight crossings of sign \(-1\) and the two longitudes of E70. | `engine_base_check.txt` | Test of the engine on one diagram |
| With the ring and \(L=1\) the group is again `SmallGroup(816,104)` for every ring slope from \(-3\) to \(3\). | `ring816.txt` | Proof of finite statements |
| With ring slope \(2\) and filling \(s=2\) the group has order 22 and is dihedral, with Tietze form \(b^2,c^2,(bc)^{11}\). sympy gives 22 with both strategies. | `a4_hand.txt`, `a4_sympy_check.txt` | Proof of a finite statement, two implementations |
| \(F\mapsto1\), \(L\mapsto B(BC)^2\), \(b\mapsto B\), \(c\mapsto C\), \(z\mapsto(BC)^2\) satisfies the nine relators in \(D_{22}\). | `a4_images.txt` | Proof of a finite statement; also checked by hand in the review |
| The engine's presentation for the same ring, and for seven shifted, thinned or mirrored placements of it, gives \(D_{22}\) at ring slope \(2\), \(s=2\). | `cand_A4_outL_left_minus.txt`, `var_A4_*.txt`, `var_B*.txt` | Second derivation of the presentation |
| Nine rings around the plus strand give no finite group at ring slopes \(\pm2\) and even \(s\) with \(\lvert s\rvert\le10\) (\(\lvert s\rvert\le8\) for the two `var_A*b` runs). | `cand_A1` to `cand_A8` except `A4`, `var_A9b`, `var_A10b` | Bounded test |
| With corner exponent \(-k\) the ring gives dihedral groups of order 18, 22, 26, 30 at \(k=1,3,5,7\) and 14 at \(k=-1\). | `family.txt`, `a4_sympy_check.txt` | Proof of finite statements about the words. The geometry behind the words is checked in the repository only for \(k=1\) and \(k=3\). |

In every ring run the rows marked `sanity z=1` kill the ring meridian and recover the E70 groups: \(S_3\) at \(s=0\) and abelianizations of order 4 and 8 at \(s=1,-1\).

## Not kept

Exploratory scripts of the session were not kept: a first model of the orbifold that was wrong and was replaced by the direct replay of E70's words, and a ring around the plus strand derived by hand, which the scans cover. `MANIFEST.sha256` lists the hashes of the files as they left the cloud workspace.
