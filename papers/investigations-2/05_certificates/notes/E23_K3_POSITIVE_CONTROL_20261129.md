# CERT-E23 · The $n=3$ seed and a separate native comparison

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. The serving model variant and reasoning effort are unavailable. The bounded E packet used checkout `7088ed5` and the working E16–E20 inputs. [Receipt and elementary ledger](../numerics/e23_k3_control_receipt.json) · [Driver](../numerics/e23_k3_control.cpp) · [Ledger expansion](../numerics/e23_k3_control.py)

**Positive certificate, pending non-author replay.** The exact ordered pair $K_3=$ `(XyyyxYYYY,XYxxY)` reaches the exact ordered AK(3) pair `(xyxYXY,xxxYYYY)` by 47 elementary moves with fixed generators. The bounded comparison of the native $n=2$ pair against the $K_3$ seed found no common free-basis orbit.

## The exact $K_3$ endpoint

With capitals for inverses, `XyyyxYYYY` encodes $x^{-1}y^3x=y^4$, and `XYxxY` encodes $x=y^{-1}x^2y^{-1}$. This is $P_4=\mathrm{MS}(3,y^{-1}x^2y^{-1})$ in Carreras’s benchmark table. His Theorem 4 gives the equivalence via a separate certificate reported as 13 packaged and 22 classical moves. The ledger here was generated from the project's [E16 graph](E16_N2_CONJUGACY_HEIGHT.md). [Carreras, arXiv:2607.23611, Theorem 4 and the certificate table, PDF pp. 4–5](https://arxiv.org/pdf/2607.23611#page=4)

The [E20 traversal](E20_AK_HELD_RELATOR_JOIN_20261129.md) already discovered the exact canonical $K_3$ pair from AK(3) at height limit 22. The driver reproduced this hit from the native target, using the E19 traversal and stopping at zero-based index 2,978. It found the endpoint after 2,979 discoveries, 1,941 complete expansions and 85,333 emissions. The search used the 80,000-state cap and did not need the larger bound. There are five canonical product steps, all with empty connectors.

| Step from AK(3) | Canonical pair | Total cyclic length |
| ---: | --- | ---: |
| 0 | `(XXXyyyy,XYXyxy)` | 13 |
| 1 | `(XXXyyyy,XXyyyXYxy)` | 16 |
| 2 | `(XXyyyXYxy,XYxYYYxyyy)` | 19 |
| 3 | `(XYYxyXyyy,XYxYYYxyyy)` | 19 |
| 4 | `(XYYYxyyyy,XYxYYYxyyy)` | 19 |
| 5 | `(XXyxy,XYYYxyyyy)` | 14 |

To reverse each edge, put the relator to be changed into the based form $RgSg^{-1}$ and orient the other as $gS^{-1}g^{-1}$. Right multiplication returns $R$ by free reduction. The receipt shows each inversion, each conjugation by one of `xXyY` and each right multiplication on the live ordered pair. Conjugation by a letter $a$ means $w\mapsto awa^{-1}$, and every recorded output is freely reduced. Each source or target normalization is expanded into the same operations. The 47 moves comprise 5 right multiplications, 5 inversions and 37 conjugations. The peak based total length is 23, with maximum single-relator length 14. The endpoint order is the stated native order. The basis is fixed by the identity map $x\mapsto x,\ y\mapsto y$ throughout, so this is a pure rank-two Andrews–Curtis chain.

## Bounded comparison with the native $n=2$ pair

The native start is $P_1=$ `(XyyxYYY,YxxyXXX)`. From $K_3$ exhaust the E16 graph at total cyclic height at most 18, with a cap of 15,000 states, and form the [E19 exact orbit keys](E19_TWO_ENDED_BASIS_20261129.md). Such a key normalizes exponents with an explicit rank-two free basis and minimizes the resulting pair over the signed relator orders. Recompute the E19 native $P_1$ component at height 24 and compare each vertex key against the $K_3$ key set.

| Root | Height | Discovered and expanded | Emissions | Sorted state FNV-1a 64 |
| --- | ---: | ---: | ---: | --- |
| $K_3$ | 18 | 292 | 8,218 | `7f0d09dc526fbd77` |
| $P_1$ | 24 | 141,740 | 5,294,768 | `680675a618ecc017` |

Both frontiers emptied. The seed gives 136 distinct orbit keys and none occurs among the 141,740 native vertices. This is a bounded result for a $P_1$ path at height 24, one change of free basis, and a reversed $K_3$ path at height 18. The positive $K_3$ chain concerns a separate $n=3$ source. The $P_1$ equivalence and smooth recognition of the native minus boundary remain open.

The traversal and comparison took 24.25 seconds under a shared 180-second cap, using Apple Clang 15.0.0 and Python 3.10.0 on arm64 macOS. The C++ driver reuses the frozen E19 traversal and exact-key implementation. This command regenerates the receipt, including the based move ledger.

```sh
python3 -B papers/investigations-2/05_certificates/numerics/e23_k3_control.py
```
