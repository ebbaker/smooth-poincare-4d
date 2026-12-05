# E26 · Independent replay of the nonincreasing marked graph

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. Bounded execution was assigned to `gpt-6.2-sol` at ultra effort. The actual serving model and effort are unavailable independently of that assignment. Checkout `1c7c4dc8b301ef3534dd407e5b9b2fd9cb9997cb`, Python 3.10.0 and Regina Python distribution 7.4.1. This is a finite computation on a marked oriented generalized PL triangulation. [R12 freeze](../../../master-3/research-progress/03_PROGRESS.md#r12--closing-the-nonincreasing-marked-graph--4-december-2026) · [Independent enumerator](../numerics/e26_independent_graph.py)

## Fixed input and relative moves

The R07 constructor starts at `eAMPcaabcddd+aoa+aAa8aQara` and performs the three stellar subdivisions in the frozen order. Retain `0.0.1.2` as \(D\) with the five ordered slots \([b_0,b_1,b_2,3,4]\). The constructor's SHA-256 is `06a3a472645883c62e62f6fac42a014bc7e5b2486750a39a44c07931c1ce1e53`. The starting count is 16 and its unmarked signature is

```text
qLAAvAMLPwPQQQcccbbcffhhjlmkolmnopnmpoppAajbsb5a+a2a2aPbfaaaZbaaqbobgafakbobrbkbvarbgavafa
```

Regina's canonical table gives the starting marked simplex index 15 and slot permutation code 47 (`Perm5.permCode2()`). Lock the simplex and forbid any move whose face embeddings include it. Enumerate each face of dimension 0, 1 or 2, using Regina's checked `withPachner()` to apply the legal \(5\to1\), \(4\to2\) and \(3\to3\) moves. The surviving locked simplex keeps the same slot order, and the move is relative to the boundary of its support. Check validity, closedness, connectedness, orientability, rank change and the embedding of \(D\) in each output. Its five distinct vertices and absence of self-paired facets also verify that the retained exterior is still the labelled simplex. Use a FIFO queue with 20,000 complete expansions as the resource bound and stop earlier on a two-cell witness or exhaustion. [R07 input constructor](../../../master-3/numerics/refined_q.py) · [Regina 7.4.1 move and canonical signature documentation](https://regina-normal.github.io/engine-docs/classregina_1_1Triangulation_3_014_01_4.html)

## Independent state key

Use the lock-free Regina signature \(s\) and accompanying map \(f\) from `isoSigDetail_LockFree()`, so \(f\) sends the current table to the canonical table decoded from \(s\). The mark is the pair \((i,p)\), where \(i\) is the simplex index and \(p\) sends the five labelled slots of \(D\) to local vertex positions. Transport the mark by \(f\), then take its least pair in the orbit under all automorphisms of the canonical unmarked table. An automorphism \(a\) takes \((i,p)\) to \((a(i),a_i p)\), with \(a_i\) its local vertex permutation. Cache the list of automorphisms once per signature. Keys contain the whole unmarked signature and the winning index and permutation code.

For two tables of the same signature a marked isomorphism transports to an automorphism of their common canonical table, so both transported marks belong to the same orbit. Conversely, an automorphism realizing equality of the two transported mark orbits composes with the inverse canonical maps to give an exact isomorphism respecting all five labelled slots of \(D\). The fixed ordered simplex specifies the orientation of the connected carrier. This proves the key is complete for the marked oriented states, and the action respects the test for legal relative moves. It also shows why the unmarked signature alone could lose states. The search reconstructs the canonical representative from the key and restores its mark and sole lock before testing moves.

The script tests decoding and re-encoding the initial mark, rejection of a swap of two labelled slots at the initial mark, and acceptance of a change of both simplex and slots on a symmetric two-simplex double. The graph comparison shares the input constructor and Regina geometry, and uses a different state identity and canonical face order from E25. [E25 rooted enumeration](04_E25_MARKED_PATHS.md)

## Exhaustion and comparison

The queue exhausted after 11,638 complete expansions and zero pending states, within the 20,000-state bound. There are 9,997 unmarked signatures among those expansions. The difference in counts records presentations for which more than one ordered marking is reachable. The minimum closed count is 10.

| Closed count | Marked states | Legal \(5\to1\) | Legal \(4\to2\) | Legal \(3\to3\) | Distinct marked targets of \(3\to3\), summed over sources |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 16 | 8,678 | 0 | 1,957 | 29,702 | 29,682 |
| 14 | 2,583 | 0 | 493 | 6,696 | 6,680 |
| 12 | 356 | 0 | 45 | 586 | 586 |
| 10 | 21 | 0 | 0 | 8 | 8 |
| **Total** | **11,638** | **0** | **2,495** | **36,992** | **36,956** |

The move totals count every legal supporting face, including a move whose endpoint is already in the queue or expanded. The same source and move type can have several supporting faces with one marked target. The last column counts each such target once per source. For \(4\to2\) the two counts coincide. This gives 39,487 legal face transitions and 39,451 distinct transitions indexed by source, target and move type.

The lead's completed E26 run with rooted gluing-table keys exhausted the queue and agreed on all four rank counts and the three legal move totals. Different canonical face orders can change discovery order. Both runs exhausted here, so the cutoff did not affect the comparison. [Master replay record](../../../master-3/research-progress/03_PROGRESS.md#r12--closing-the-nonincreasing-marked-graph--4-december-2026)

The first path to rank 10 in this enumeration consisted of three \(4\to2\) moves. To reproduce it, decode each canonical table from its state signature and put the lock at its marked index. Apply the indicated edge move and transport the order of \(D\) to the resulting canonical table by the rule above. The script checked each successive marked key after replaying the path.

| Step | Pre-move ambient edge index | Its occurrence in the pre-move canonical table | Rank after move | Resulting mark (index, code) |
| ---: | ---: | --- | ---: | --- |
| 1 | 3 | Cell 3, slots 1 and 3 | 14 | \((12,62)\) |
| 2 | 3 | Cell 3, slots 1 and 2 | 12 | \((10,32)\) |
| 3 | 8 | Cell 6, slots 1 and 3 | 10 | \((0,46)\) |

The start signature is printed above. The three following signatures in path order are

```text
oLALwLAMQLQQkacbffgijfijlkmjnlmnmnnwahavaHaDaablapafbqbPbaawaaabaaaablapaqbPbba
mLALAAwLQQQacbffeeefikljjklkllwahavaHaDawawawafbPaeamaqa2aqbPbcafaba
kLAAMAAMPcbbbdddfffgghijjjaaaaaaaaaaaaaaaaaaFboa2bzaHa3bka
```

An empty queue, the complete marked equivalence test and exhaustive legal-face enumeration establish that any path from this exact \(D\)-marked input using the three admitted types stays at rank at least 10. Thus the method attains a nine-pentachoron complement of \(D\) and excludes the one-pentachoron complement in this graph. The minimum is six cells above the native count of four. The obstruction is specific to the directed nonincreasing relative graph. A route with a temporary increase, different allowed local moves or a different cap would require a new calculation.

Replay from the repository root with Regina installed for Python.

```sh
python3 -B papers/investigations-3/03_census_spheres/numerics/e26_independent_graph.py
```
