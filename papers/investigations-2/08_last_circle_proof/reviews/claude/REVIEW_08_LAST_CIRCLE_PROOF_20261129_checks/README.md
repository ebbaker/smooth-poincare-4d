# Checks for the review of 08 and its child

29 November 2026. Written and run by Claude (Anthropic), model Claude Fable 5.2 (`claude-fable-5-2`), for the [review](../REVIEW_08_LAST_CIRCLE_PROOF_20261129.md) prepared for Edward B. Baker III. No human has checked these scripts.

The scripts are independent of the repository: they import nothing from it and restate each formula from the manuscript or the notes before testing it. They were run in the session's cloud workspace with Python 3.13.18, sympy 1.14.0 and mpmath 1.3.0; the full output is in [run_log.txt](run_log.txt).

| File | What it tests | Result |
| --- | --- | --- |
| [check_01_models.py](check_01_models.py) | Thirty statements of the manuscript `last_circle_and_smooth_recognition.tex`: the birth model and its Pfaffian, the matching annulus, the tube model and its primitive, half-plane energies, the characteristic direction on the tube, the shifted ball, the translated rim, the constants of Section 8, the toric annulus, both graph determinants, the tori with equal periods, the phase tangents and the width threshold. Then five statements used in the companion brainstorm note: the area balance at the critical rim, genus and index in the complement of the circle, the circle symmetry of the birth model with its moment map, the Hessians at the origin and along the zero circle, and the second zero circle of the polynomial form. | 35 checks, 0 failures |
| [check_02_named_words.py](check_02_named_words.py) | Child notes B06, E08 and E22: the words $r,h,v,z$, the free identities, the 91-letter partner and its specialisations, the matrix witnesses over $\mathbb F_{11}$ and the nine witnesses of E22, and the count of 640 surviving residue classes modulo 18,810. Standard library only. | 10 checks, 0 failures |

To rerun: `python3 -B check_01_models.py` and `python3 -B check_02_named_words.py` (the first needs sympy and takes about a minute). The `-B` flag keeps Python from writing a cache folder.

Two checks are numerical and are marked so in their names: the lower bound for the radial primitive, tested at 20,000 random points, and the width threshold, computed on a grid of 20,001 points with a local refinement. A pass of a numerical check is evidence, not proof. All other checks are exact.

A pass means the stated formula is reproduced. It does not test the hypotheses under which the manuscript uses the formula.
