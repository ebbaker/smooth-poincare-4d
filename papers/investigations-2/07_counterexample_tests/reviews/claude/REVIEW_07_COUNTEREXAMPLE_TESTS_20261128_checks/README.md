# Checks for the review of sub-investigation 07

28 November 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic, model `claude-fable-5-2`, Cowork session). These scripts accompany the [review](../REVIEW_07_COUNTEREXAMPLE_TESTS_20261128.md) and are cited there by script and letter. Repository at `b21ca392b38c`.

| Script | What it checks | Checks |
| --- | --- | --- |
| [`check_01_words.py`](check_01_words.py) | (a) exponent matrix of the minus presentation and its letter-count matrix mod 2; (b) the two relators after killing one generator; (c) reduction of $[r,x][s,y]$ to the thirty-letter word, the seven-window certificate, the four-cut and six-cut enumerations, and an independent Wicks-form test that the word is not a commutator; (d) the trivial control $(1,s,1,r)$; (e) the Heisenberg central coordinate; (f) Britton lengths of $x$, $r_2$ and of $y$, $r_1$ in the two Baumslag–Solitar descriptions; (g) the Wirtinger form of the first relation | 25 |
| [`check_02_surgery_and_fibre.py`](check_02_surgery_and_fibre.py) | (a) correction terms of $S^3_{9/2}(T\#T)$ from the lens-space recursion and the surgery formula, and the three cosets; (b) the angular fibre integral and its linear control; (c) the two pointwise inequalities of the balanced spectral bound on random matrices; (d) the period of the completed last-circle model | 14 |
| [`check_03_flat_cylinder.py`](check_03_flat_cylinder.py) | The twistor operator on the flat cylinder in a quaternionic model: vanishing Clifford trace, the radial solution and its action $9b^4/8$, the second derivative of the exact action against the E14 Hessian on five variations, and the first crossing $51\pi/16$ | 12 |

The [run log](run_log.txt) records 51 checks and no failure.

**To run.** `python3 check_01_words.py`, and the same for the other two. The first script uses the standard library only; the second needs `numpy` and `sympy`, the third `sympy`. The logged run used Python 3.13.18, sympy 1.14.0 and numpy 2.5.3. Each script finishes in a few seconds and exits after printing its count of passed and failed checks.

**What the scripts are.** They were written for the review and import nothing from the repository. They recompute finite certificates, constants and identities that the notes under review state, by a route chosen to differ from the notes' own where that was possible: the commutator test uses Wicks forms where the note uses a window certificate, and the Hessian is compared with a symbolic second derivative of the action. They are not proofs of the theorems they accompany. A line that begins with `NOTE` is a remark and is not counted.

**Not covered.** No script of the repository was run, and nothing here tests the geometric statements of the notes, such as the belt transfer or the realization of a near-symplectic form as a pole form. Those were read, and the review says at which depth.
