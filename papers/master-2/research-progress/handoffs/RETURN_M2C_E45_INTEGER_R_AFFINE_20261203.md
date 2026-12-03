# SP4-M2C E45 · Affine counts for every integer winding at the R gate

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance on checkout `e10e5fe0e49b`. The selected lead was GPT-6.2 Astra/ultra and the request specified GPT-6.2 Sol/ultra for bounded E45. Independent serving and effort telemetry were unavailable. The input is the oriented smooth regular three-sphere of positive signed #75 with the printed component orientations. The scope is the R-only projection and its own \(U_1\) deletion, with the other material and the negative R cap held as in the released R carrier. [Bounded request](REQUEST_M2C_E45_E47_INTEGER_R_20261203.md) · [Frozen R charts](../../numerics/m2c_rim/physical_R_freeze.json)

The six affine tests separate 381 of 420 winding residues. All six agree at the remaining 39 residues. Agreement requires \(n\bmod 20\in\{0,4,16\}\) and \(n\bmod21\in\{1,3,4,6,7,9,10,12,13,15,17,18,19\}\). This returns the uncovered residues to B40 for comparison with the independent determinant result. Agreement leaves the one-hit disk question open at these characters. A discrepancy excludes a smooth embedded \(U_1\) spanning disk clear of \(R\) with one transverse positive intersection with \(K\), since such a disk would give the marked local centralizing extension. The integer-family inference uses the five-strand stacking and fixed framed exterior specified in the request. [Disk implication](../../notes/M2C_OUTGOING_ANNULUS_20261203.md#what-the-annulus-would-imply) · [Full residue receipt](../../numerics/m2c_rim/integer_r_affine.json)

## The two exterior gluings

In each frozen cycle the sixteen visits of labels 1814–1821 form five consecutive runs entirely on \(K\). The ordered visits on the copy are 1814, 1815, 1816, 1817, 1821, 1820, 1819, 1818. The other runs match the four first-mouth crossings and their partners at the second mouth. The following darts are the exterior predecessor and successor visits of the run in the printed component orientation. An exterior predecessor dart represents the outgoing edge at that visit. [Signed crossing convention](../../../investigations-2/09_embedded_surface_disproof/reviews/E143_PERIPHERAL_REPLAY.md#filled-relations-and-the-actual-loop)

| Strand | Predecessor | Successor | Geometric inlet | Geometric outlet |
| --- | --- | --- | --- | --- |
| \(A\) | `145.1` | `142.0` | `145.1` | `142.0` |
| \(X_0\) | `1822.3` | `1810.1` | `1810.1` | `1822.3` |
| \(X_1\) | `1811.3` | `1823.1` | `1811.3` | `1823.1` |
| \(X_2\) | `1824.3` | `1812.1` | `1812.1` | `1824.3` |
| \(X_3\) | `1813.3` | `1825.1` | `1813.3` | `1825.1` |

The three cut six-component cycles and all exterior signs agree. For the actual system retain \(U_1,R,K\). For the centralizing system delete \(U_1\) from the same cut chart, erase crossings losing a visit, recompute the arc generators, and adjoin \(y\) with \(U_1\)'s multiplier. The extra commutation row is \((1-t_y)b_K+(t_K-1)b_y=0\), with \(b_K\) the arc after `10.0`. Both presentations retain ten distinct end arcs and use the same inlet and outlet order \((A,X_0,X_1,X_2,X_3)\). Gluing appends the five equations (z_{mathrm{out}}=T^n z_{mathrm{in}}) to each exterior. Every assignment of those end values that satisfies the equations extends uniquely to the affine translations of the stacked gate. Each crossing propagates the translation on its under-strand in geometric stack order, using the reverse crossing relation on \(X_0\) and \(X_2\). [Verifier](../../numerics/m2c_rim/integer_r_affine.py)

The actual exterior has 1,952 generators and 1,947 rows. The centralizing exterior has 1,847 generators and 1,842 rows, including \(y\) and its one commutation relation. In the first five characters the exterior ranks are 1,947 and 1,842, with 1,942 and 1,837 pivots on interior columns respectively. In the restricted \(\mathbb F_3\) character they are 1,946 and 1,841, with 1,942 and 1,836 interior pivots. The elimination orders the boundary columns first and pivots at the greatest occupied column. The rows with greatest column on the boundary then span precisely the exterior equations supported on the ten ends. Appending the five gluing equations only changes the rank on these columns. The receipt records both reduced boundary relations for every character, their ordered columns and the exterior equation and echelon hashes. [Exact exterior relations](../../numerics/m2c_rim/integer_r_affine.json)

## Calibration at \(0,+1,-1\)

Before evaluating any other exponent the verifier checks all 18 original trials from the three frozen diagrams against the pinned E44 ranks, nullities, generator counts and relation counts. It reads the eight local crossings directly from the slots of each chart and obtains \(I,T,T^{-1}\) over each field. In the positive chart the copy is under the first mouth with exponents \((-1,1,-1,1)\) and is over the second mouth. The underpasses of the four lanes at that second mouth have geometric sign \(+1\) after reversing the crossing relations of \(X_0\) and \(X_2\). The unwound chart conjugates the copy and then undoes that conjugation. The negative chart gives the inverse, checked by multiplication on both sides. The glued exteriors recover both nullities and reduce both generator counts and ranks by three from the original eight-crossing charts, reflecting replacement of eight crossing rows by five transport rows. [Original E44 controls](RETURN_M2C_E44_PHYSICAL_CHARACTERS_20261203.md) · [E45 calibration receipt](../../numerics/m2c_rim/integer_r_affine.json)

| Field and \((U_1,R,K)\) multipliers | Original ranks at \(0\) | Original ranks at \(+1\) | Original ranks at \(-1\) |
| --- | ---: | ---: | ---: |
| \(\mathbb F_5\), \((2,2,3)\) | 1954 / 1849 | 1954 / 1849 | 1954 / 1848 |
| \(\mathbb F_5\), \((2,2,4)\) | 1954 / 1849 | 1954 / 1848 | 1953 / 1848 |
| \(\mathbb F_5\), \((2,3,3)\) | 1954 / 1849 | 1954 / 1848 | 1953 / 1849 |
| \(\mathbb F_5\), \((2,4,3)\) | 1954 / 1849 | 1953 / 1848 | 1954 / 1848 |
| \(\mathbb F_7\), \((2,4,2)\) | 1953 / 1849 | 1954 / 1849 | 1954 / 1848 |
| \(\mathbb F_3\), \((2,1,2)\) | 1953 / 1848 | 1953 / 1848 | 1953 / 1848 |

Ranks in each pair are actual / centralizing. Original dimensions are 1,955 and 1,850 minus the respective rank.

## Matrix period and residue coverage

Write \(a,b_j\) for the five offsets of the common \(K\) multiplier \(t\), set \(q=t^{-1}\), and set \(h=-b_0+b_1-b_2+b_3\). In the positive chart \(L=X_0^{-1}X_1X_2^{-1}X_3\) has multiplier one and offset \(qh\). Conjugating \(A\) by \(L\) gives \(a'=a+(1-q)h\). Conjugating each \(X_j\) by this new \(A'\) gives \(b'_j=qb_j+(1-q)a'\), so \(h'=qh\) and \(a+h\) is invariant. Iteration yields

\[
a_n=a+(1-q^n)h,
\qquad b_{j,n}=q^n b_j+(1-q^n)\(a+h\)-n(1-q)q^n h.
\]

For all six characters \(t\ne1\). The identity requires \(q^n=1\) by the \(h\) coordinate, and then \(n=0\pmod p\) by the last term for any vector with \(h\ne0\). Hence the least period is \(p\operatorname{ord}(q)\). Successive matrix products independently reach the actual identity matrix at the stated period and agree with the displayed iterate at every power. The full table records both glued ranks and nullities on each of the 97 individual residue trials. The affine count of a system of nullity \(k\) over \(\mathbb F_p\) is \(p^k\). [Ranks and identity products](../../numerics/m2c_rim/integer_r_affine.json)

| Field and \(\(U_1,R,K\)\) multipliers | Matrix period | Residues with equal counts |
| --- | ---: | --- |
| \(\mathbb F_5\), \((2,2,3)\) | 20 | 0, 1, 3, 4, 5, 9, 12, 16, 17, 18 |
| \(\mathbb F_5\), \((2,2,4)\) | 10 | 0, 4, 6, 8, 9 |
| \(\mathbb F_5\), \((2,3,3)\) | 20 | 0, 3, 4, 7, 11, 12, 13, 14, 15, 16 |
| \(\mathbb F_5\), \((2,4,3)\) | 20 | 0, 1, 4, 5, 8, 9, 12, 13, 16, 17 |
| \(\mathbb F_7\), \((2,4,2)\) | 21 | 1, 3, 4, 6, 7, 9, 10, 12, 13, 15, 17, 18, 19 |
| \(\mathbb F_3\), \((2,1,2)\) | 6 | 0, 1, 2, 3, 4, 5 |

The four \(\mathbb F_5\) rows intersect at \(0,4,16\pmod {20}\). The \(\mathbb F_3\) row has equal counts everywhere. Since 20 and 21 are coprime, the remaining thirteen \(\mathbb F_7\) residues leave \(3\cdot13=39\) residues modulo 420 agreeing in every test. The receipt lists each of these and gives all separating characters for the other 381. [Common coverage](../../numerics/m2c_rim/integer_r_affine.json)

## Replay

The receipt byte SHA-256 is `61046f5f0c5ee5b37ea5bd91ded8eff869ed443eb6e5ff56968ae508489b52a1`. Run from the repository root.

```sh
set -o pipefail
python3 -B papers/master-2/numerics/m2c_rim/integer_r_affine.py |
  cmp - papers/master-2/numerics/m2c_rim/integer_r_affine.json
```
