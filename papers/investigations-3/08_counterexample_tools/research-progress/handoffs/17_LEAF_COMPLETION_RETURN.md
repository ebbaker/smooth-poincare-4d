# CET E01d · All single-crossing tests on the marked leaf are complete

5 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. Bounded E execution configured `gpt-6.2-sol` / `ultra` at `fcf83d50164b`. Independent serving telemetry is unavailable. This packet used the frozen marked 26-crossing leaf from E01c and evaluated its fourteen remaining local crossings. [Frozen issue](16_LEAF_COMPLETION_FREEZE.md) · [Prior descent](13_SKEIN_DESCENT_RETURN.md)

**Disposition.** The fourteen additional comparisons yielded no certificate that the reduced square vanishes and no strictly improving child. Across E01c and E01d all 26 leaf crossings have now been tested with the declared arrows and rank criteria. The leaf remains a \(1\to6\) reduced square at \(q=-22\), from \(h=-10\) to \(h=-8\). Its value remains open, as does \(r_-^{\mathrm{Sq}^2}(J)\in\{0,-2\}\). No claim about ordinary sliceness or the closed sphere follows from this comparison. [Replay](../../numerics/07_leaf_completion/replay.py) · [Receipt](../../numerics/07_leaf_completion/receipt.json)

## Controls and marked input

The E01a archived controls and filtered hit/miss fixture passed. Fresh mod-two positive-curl and expanded \(9_{42}\) ordinary tables replayed all grading and Euler checks. The rank test preserved the possibility of the latter's known nonzero square at \(q=-1\), with 1-resolution inclusion ranks \(0,1\) in the two operation degrees. An offline replay of the fixed crossing-4 predecessor reproduced the shift \((8,23)\) and reduced inclusion ranks \(1,7\). The comparison at original row 9 then reproduced relative shift \((0,-1)\) and reduced inclusion ranks \(1,6\), using a fresh leaf table and the archived complementary 0-child. These two maps inject the targets and identify the nonzero source generators, so a leaf zero would imply a mirror zero. [E01a controls](02_BASEPOINT_RETURN.md) · [E01b arrows](11_SKEIN_RETURN.md) · [Stable skein and based construction, Lipshitz–Sarkar §7–8](https://arxiv.org/pdf/1112.3932v6#page=56)

The fresh leaf job matched the archived table in every bigrading. The orientation start \((0,0)\), six positive and twenty negative crossings, marked edge 3, and compact PD SHA-256 `5d74e7829cd1cb7156777a148a8070e8fa603a3851f226c539d3ba55aa086c9e` were checked explicitly. All 28 new resolution diagrams retain the physical marked point, with no detached circles. At original row 15, bit 1, the marked arc travels into the rejoined edge denoted 1. It is still edge 3 in the other new resolutions. The receipt identifies each child PD, orientation, mark and shifts.

## Exact comparisons

The older comparison covered leaf local rows 0–11. This run covered local rows 12–25, which are original literal rows 14–27. In each triangle below the source inclusion from the 1-child has rank zero and the source projection to the 0-child has rank one. The target projection ranks are measured on the six-dimensional parent target.

| Original row | Reduced 0-child | Reduced 1-child | Target projection rank |
| ---: | ---: | ---: | ---: |
| 14 | \(1\to8\) | \(0\to0\) | 6 |
| 15 | \(1\to4\) | \(0\to3\) | 3 |
| 16 | \(1\to6\) | \(0\to5\) | 4 |
| 17 | \(1\to6\) | \(0\to3\) | 5 |
| 18 | \(1\to6\) | \(0\to1\) | 5 |
| 19 | \(1\to5\) | \(0\to2\) | 4 |
| 20 | \(1\to5\) | \(0\to2\) | 4 |
| 21 | \(1\to3\) | \(0\to7\) | 2 |
| 22 | \(1\to4\) | \(0\to7\) | 2 |
| 23 | \(1\to5\) | \(0\to2\) | 4 |
| 24 | \(1\to6\) | \(0\to5\) | 4 |
| 25 | \(2\to8\) | \(0\to7\) | 4 |
| 26 | \(2\to5\) | \(0\to6\) | 3 |
| 27 | \(2\to7\) | \(0\to7\) | 4 |

Each of the 26 leaf 1-children has zero source. Only original rows 13 and 14 have target-injective projections to their 0-children. At both rows these projections are also source isomorphisms, so either child's square is equivalent to the leaf square for vanishing. The row-13 0-child has dimensions \(1\to7\) at \(q=-2\), \(h=-3\to-1\), with child-to-leaf shift \((-7,-20)\). The row-14 0-child has dimensions \(1\to8\) at \(q=-14\), \(h=-7\to-5\), with shift \((-3,-8)\). Both have supported sources and larger targets. Neither meets the frozen zero or strict-decrease criterion. There were no viable edges to tie-break and no successor level was tested. A nonzero square on this leaf would still leave the signed recipient's affine Bar–Natan witness condition to be checked. [Previous twelve crossings](../../numerics/05_skein_descent/receipt.json) · [New fourteen crossings](../../numerics/07_leaf_completion/receipt.json) · [Filtered witness criterion](02_BASEPOINT_RETURN.md)

Four fresh ordinary control jobs preceded the leaf calibration. The fresh leaf and its 28 child jobs ran in 16.703 seconds of subprocess time, with a 0.830-second maximum. One JVM ran at a time with the pinned chartreuse JAR `b63daf5f689660a276ed37bbca3393cb26fe62e097427cdd599647b874304718`, Temurin 25.0.5.1+2, 1,536 MiB heap and two active processors. All invocations completed within the declared bounds. The exactness recurrence, full Euler equalities and feasibility of ranks passed for every tested reduced triangle. No stable operation value was generated. [Terminal receipt](../../numerics/07_leaf_completion/receipt.json)
