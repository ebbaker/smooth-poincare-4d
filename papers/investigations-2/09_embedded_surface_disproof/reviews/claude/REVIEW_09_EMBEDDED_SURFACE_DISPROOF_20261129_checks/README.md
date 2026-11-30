# Checks for the review of 09

29 November 2026. Written and run by Claude (Anthropic), model Claude Fable 5.2 (`claude-fable-5-2`), for the [review](../REVIEW_09_EMBEDDED_SURFACE_DISPROOF_20261129.md) prepared for Edward B. Baker III. No human has checked these scripts.

The scripts do not use the branch's numerics. They start from the planar diagram of 16n68278 frozen in the 07/01 note `E08_SIGNED_INPUT.md`, and from the 52-crossing diagram printed by the branch's `e45_two_switch_link.py`, both copied into the scripts. They were run in the session's cloud workspace with Python 3.13.18, snappy 3.3.2, spherogram 2.4.1, snappy_16_knots 1.21, knot_floer_homology 1.2.2 and sympy 1.14.0; the full output is in [run_log.txt](run_log.txt).

| File | What it tests | Result |
| --- | --- | --- |
| [check_01_knot.py](check_01_knot.py) | The frozen diagram is SnapPy's `K16n68278`; crossing signs; knot Floer homology (genus, rank, $\tau,\nu,\epsilon$, ranks by $\delta$-grading, Alexander polynomial); homology of the two one-variable complexes and the torsion orders; unknotting by one and by two crossing changes of this diagram; the state-sum coefficients; the Turaev genus of the diagram; the nine correction terms of $S^3_{9/2}(T_{2,3}\#T_{2,3})$ and the 81 sums for two copies. | 13 checks, 0 failures |
| [check_02_two_switch_link.py](check_02_two_switch_link.py) | The 52-crossing link has two components with linking number 0, each component alone is an unknot, and the first homology of the double branched cover is cyclic of order 112. | 3 checks, 0 failures |

To rerun: `pip install snappy snappy_16_knots`, then `python3 -B check_01_knot.py` and `python3 -B check_02_two_switch_link.py`.

Limits. The torsion orders are computed by cancelling arrows in the complex returned by `knot_floer_homology(complex=True)`, which is my own short routine, not a library function. The correction terms use the Ni–Wu surgery formula with $V_0=V_1=1$ for the sum of two trefoils, quoted from memory. Unknotting statements are about crossing changes in this one diagram, not about the unknotting number of the knot.
