# CERT-E24 · Independent replay of the $n=3$ seed

29 November 2026, prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen E request specifies Sol 6.2 at ultra, and serving settings are unavailable. Working base `7088ed5` plus the E15, E21 and E23 files. The E23 input receipt has SHA-256 `a483dc206afe28f09fdf89d6070b255b611e3e964022f6bd782db1e0acf44e41`. [Frozen request](../../../master-2/research-progress/handoffs/REQUEST_M2_COUPLED_REPLAYS_20261129.md) · [E23 derivation](../notes/E23_K3_POSITIVE_CONTROL_20261129.md) · [E23 receipt](../numerics/e23_k3_control_receipt.json)

**Certificate, independently replayed.** The exact ordered pair $K_3=$ `(XyyyxYYYY,XYxxY)` reaches the ordered AK(3) pair `(xyxYXY,xxxYYYY)` in 47 elementary Andrews–Curtis moves on fixed generators `x,y`. The complete height-18 conjugate-product component from $K_3$ and the complete native height-24 component from $P_1=$ `(XyyxYYY,YxxyXXX)` have disjoint free-basis orbit keys. The $n=2$ equivalence and the smooth recognition of the native minus boundary remain open.

## Signed ledger and discovery

An independent Python interpreter repeatedly deletes the leftmost adjacent inverse pair. It compares the ordered, freely reduced words after each elementary move, matching the signed alphabet, single-letter conjugation $w\mapsto awa^{-1}$ and right multiplication by the other live relator. Every operation leaves the other relator in its original slot. All 47 recorded pairs replay literally. The move counts are five inversions, 37 conjugations and five right multiplications. The maximum total based length is 23 and the maximum based length of a single relator is 14, both attained after move 30 at `(XYxyXXyyy,XXXyyyXyxYYYxx)`. Changing the second step’s conjugating letter from `Y` to `y` is rejected at the second based state. [Independent interpreter](../numerics/e24_seed_ledger_replay.py) · [Certificate conventions](../brainstorm/notes/B02_CERTIFICATE_FORMATS.md)

A separate cyclic comparison in the interpreter checks the five signed products from AK(3) to $K_3$. It checks that each $R,S$ represents the corresponding relator class, reduces $RgSg^{-1}$, and recovers the exact canonical destinations. The peak canonical total length is 19. The interpreter also compares each reverse block’s two actual pre-multiplication words against the edge's signed representatives and verifies that its single product returns the exact $R$. The last nine moves are inversions and letter conjugations realizing the literal AK(3) order and words.

The independent E21 ordered height-22 prefix from AK(3) finds `(XXyxy,XYYYxyyyy)` at zero-based discovery index 2,978. The sorted digest through and including that state is `377105c52befcbe0`. The recorded prefix has 80,000 discoveries, 68,748 full expansions, 2,911,164 emissions and sorted digest `c507a9972c5fe14d`. The five-edge witness lies in the full graph at height 19 by its canonical length bound. Following it from AK(3) and then following any height-18 path from $K_3$ shows that every tested seed vertex lies in that mathematical height-19 component. [Independent E21 replay](E21_JOIN_REPLAY_20261129.md) · [E20 prefix convention](../notes/E20_AK_HELD_RELATOR_JOIN_20261129.md)

## Independent orbit comparison

The C++ driver uses E21’s independent E15-based edge generator and Euclidean column lift. It builds both components anew under their own caps. For each discovered pair the executable normalizes all eight signed relator orders using checked unimodular basis lifts and keeps the least normalized pair of oriented cyclic words. The E19 proof of this rank-two key uses that the kernel of the induced action of $\operatorname{Aut}(F_2)$ on $F_2^{\mathrm{ab}}$ consists of inner automorphisms. [E19 orbit-key proof](../notes/E19_TWO_ENDED_BASIS_20261129.md#exact-orbit-key) · [Independent driver](../numerics/e24_seed_orbit_replay.cpp)

| Root | Inclusive height | Discovery cap | Discovered and expanded | Emissions | Distinct keys | Sorted state FNV-1a 64 |
| --- | ---: | ---: | ---: | ---: | ---: | --- |
| $K_3$ | 18 | 15,000 | 292 | 8,218 | 136 | `7f0d09dc526fbd77` |
| $P_1$ | 24 | 300,000 | 141,740 | 5,294,768 | 11,475 | `680675a618ecc017` |

Both frontiers emptied. All 141,740 native vertices were compared and zero produced a shared key. The result excludes a native height-24 path, one simultaneous free-basis change, and the reverse of a seed height-18 path. The computation gives the stated finite comparison on the two actual endpoint components. The 47-step positive certificate concerns the distinct $n=3$ source.

For the overlap diagnostic, the same driver exhausts the native AK(3) height-18 component under its 10,000-state cap. It reproduces 2,128 vertices, 69,240 emissions, sorted digest `d4bd4ad5b270117c` and 299 distinct keys. The two height-18 key sets share 28 keys. Thus the seed comparison tests 108 further keys beyond the direct AK(3) height-18 comparison, and the union contains 407 keys. [Direct AK(3) comparison and replay](E21_JOIN_REPLAY_20261129.md)

Replayed with Python 3.10.0 and Apple Clang 15.0.0 on arm64 macOS. The E21 driver and E15 edge generator have input SHA-256 prefixes `b190cd897423` and `4773cd470832` respectively.

```sh
python3 -B papers/investigations-2/05_certificates/numerics/e24_seed_ledger_replay.py
c++ -std=c++17 -O3 -Wall -Wextra -Wpedantic -Wno-unused-function \
  papers/investigations-2/05_certificates/numerics/e24_seed_orbit_replay.cpp \
  -o /tmp/sp4-cert-e24-orbit
/tmp/sp4-cert-e24-orbit --discovery
/tmp/sp4-cert-e24-orbit --ak-overlap
/tmp/sp4-cert-e24-orbit
```
