# CERT-E16 · Height for products of conjugacy classes

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. Exact serving variant and reasoning effort are unavailable. Checkout `7088ed5`; the working-tree [E16 request](../research-progress/handoffs/REQUEST_CERT_E16_N2_HEIGHT_20261129.md) and the [E14 endpoint request](../research-progress/handoffs/REQUEST_CERT_E14_N2_20261129.md) fix the scope. [Engine](../numerics/e16_n2_height.cpp) · [Receipt](../numerics/e16_n2_height_receipt.json)

**Bounded computational result, pending independent replay.** The symmetric `n=2` presentation's component was exhausted at canonical total length bounds 18, 20 and 22. It contained neither the native `AK(3)` target nor any of its signed generator images. At 24 the component search stopped after discovering 100,000 states without a target. The component at 24 was only partially explored, and 26 and 28 were unstarted. The unmarked smooth recognition of the minus boundary remains unresolved by this route.

## Graph and endpoints

Work in the free group on the fixed ordered generators `x,y`, with capitals for inverses. A state is the pair of cyclically reduced relator conjugacy classes up to independent inversion and interchange. Its canonical representative replaces each relator by the ASCII-lexicographically least rotation among it and its inverse, then sorts the pair. Height is the sum of the cyclically reduced lengths. Canonical states at height at most `H` are admitted, including equality. Each edge is one relator multiplication on arbitrary independently chosen signed conjugates from the two classes, followed by canonicalization. The multiplier's class remains fixed. Choices of representative, including cyclic reduction, have no height charge. Stabilization and generator basis changes are excluded along paths.

In words, the input is `(XyyxYYY,YxxyXXX)`. Shehper et al. §3.3 report the equivalence for the presentation with second relation `x=x^-2 y^-1 x^2 y`. Its word `XXXYxxy` rotates to `YxxyXXX`. The native target for `xyx=yxy, x^3=y^4` is `(xyxYXY,xxxYYYY)`. Checking the eight signed permutations as alternative endpoints gives the following four canonical states. The identity map is the strict native test. [Shehper et al., arXiv:2408.15332v2, §3.3](https://arxiv.org/html/2408.15332v2#S3.SS3)

| Images of `(x,y)` | Canonical endpoint |
| --- | --- |
| `(x,y)`, `(X,Y)` | `(XXXyyyy,XYXyxy)` |
| `(x,Y)`, `(X,y)` | `(XXXYYYY,XYxYXy)` |
| `(y,x)`, `(Y,X)` | `(XXXXyyy,XYXyxy)` |
| `(y,X)`, `(Y,x)` | `(XXXXYYY,XYxYXy)` |

## Finite enumeration of the exact outgoing edges

**Working project lemma.** For a fixed state and fixed height, enumerating the following two kinds of products, in both choices of which relator is left unchanged, gives every outgoing edge of this graph. Here `R` and `S` range over rotations of the two cyclic relators with either sign, and `S` is the multiplier.

1. Multiply `R S` and cyclically reduce. Retain the result when its length plus the unchanged relator's length is at most `H`.
2. Use a nonempty reduced connector `g` and retain the product `R g S g^-1` if all four cyclic junctions are reduced. Iterate through `|g| <= floor((H - |R| - 2|S|)/2)`. This bound includes the unchanged `S` and the two copies of the connector.

For the proof, first observe that the input's exponent-sum matrix has rows `(0,-1),(-1,0)`. Row addition, negation and interchange preserve unimodularity, and conjugation preserves each row. In particular, neither relator can be the identity. The two nontrivial factors `A,B` of any candidate product therefore have axes in the free Cayley tree, for the left action on vertices and edges labeled by right multiplication. At a vertex `v` on the axis of `A`, the word `v^-1 A v` is cyclically reduced and a rotation of its oriented cyclic word. Indeed, after a conjugation that makes `A` cyclically reduced, the vertices on its axis are powers of `A` times prefixes of this word, and conjugation by a prefix rotates it.

If the axes share a vertex `v`, simultaneously conjugating the product by `v` gives the product of two signed rotations as in case 1. If the axes are disjoint, let `v,w` be the endpoints of their unique shortest bridge and put `g=v^-1 w`, `R=v^-1 A v`, `S=w^-1 B w`. Then `v^-1 A B v=R g S g^-1`. At each endpoint the edge of the bridge is off that axis. Writing `inv` for inverse of a single letter, this says

```text
g.front differs from R.front and inv(R.back)
g.back  differs from inv(S.front) and S.back
```

so all four cyclic junctions are reduced. Its exact length is `|R|+|S|+2|g|`, which gives case 2. Conversely, either enumerated product is the multiplication of two representatives of the prescribed classes, by choosing the unchanged representative to be `S` in case 1 or `g S g^-1` in case 2.

An edge is reversible by choosing the new representative `A B` and the inverse multiplier `B^-1`, then multiplying. Every disjoint-axes edge also appears in reverse in a signed-rotation-only enumerator. Rotate `R g S g^-1` to `g^-1 R g S`, multiply by `S^-1` and cyclically reduce to `R`. Hence the E16 graph is the undirected closure of the complete outgoing signed-rotation graph of E14 at the same height. The outgoing relation itself need not be symmetric. Carreras's separate `bn.cpp` comparator restricts its outgoing generator to a cancelling junction of two cyclic representatives and uses a strict total-length cutoff; its engine-relative bound does not identify the E16 component. [Carreras, author artifact, `neighbors` in `bn.cpp`](https://github.com/joe-carr-data/ac-certificates/blob/main/bn.cpp)

**Reverse-edge regression.** From `(xyxYXY,y)`, the product `xyxYXYy` cyclically reduces to `x`, so the rotation-only generator reaches `(x,y)`. In the reverse direction signed-rotation products have length at most two and cannot produce the length-six relator. The connector `g=yx` gives `x (yx) Y (XY)=xyxYXY`, with unchanged class `[y]). The engine checks the reverse edge's presence at height 7, its exclusion at height 6, and its absence with rotation-only emission at height 7.

## Sweep and replay

Each level starts a fresh breadth-first search at the canonical source `(XXXYxxy,XYYxyyy)`, checking all signed targets as vertices are discovered. Expansion visits the two unchanged indices in order, then the distinct signed rotations in ASCII order. For each rotation pair it tries the empty connector before the nonempty connectors, which are generated in depth-first order with alphabet `xXyY`. An expansion counts only when it has finished emitting successors. Frontier includes the interruption vertex when expansion stops midway. Emissions include repetitions and loops.

| Height bound | Result | Discovered | Expanded | Frontier | Emissions | State digest |
| ---: | --- | ---: | ---: | ---: | ---: | --- |
| 18 | Exhausted | 99 | 99 | 0 | 2,052 | `5fd0f298a2b3f814` |
| 20 | Exhausted | 945 | 945 | 0 | 26,824 | `3c9f2e179417c2db` |
| 22 | Exhausted | 21,900 | 21,900 | 0 | 717,792 | `22434a51deeccec9` |
| 24 | Discovery cap | 100,000 | 97,320 | 2,680 | 3,754,144 | `cf9d5114cdff6ae0` |

The cap ended the full sweep after 14.24 seconds, including restarts at 20, 22 and 24. The allotted full-sweep time was 200 seconds. The digest is FNV-1a 64 over the ASCII-sorted discovered canonical pairs, serialized as `first,second` and a line feed for each pair. It is an aid to replay of the state sets. The partial level's digest is specific to this engine's traversal order.

From the repository root, build and run with the commands below. The recorded execution used Apple Clang 15.0.0 on arm64 macOS 27.0.1. The regression and the elementary proof have a separate check in this session; an independent engine replay of the component counts is a distinct task.

```sh
c++ -std=c++17 -O3 -Wall -Wextra -Wpedantic \
  papers/investigations-2/05_certificates/numerics/e16_n2_height.cpp \
  -o /tmp/sp4-cert-e16-search
/tmp/sp4-cert-e16-search --self-test
/tmp/sp4-cert-e16-search
```

After independent replay, the completed levels would exclude any such path of canonical height at most 22 in rank two with the specified generators. The interrupted level does not supply a stronger height obstruction. A replayed native path would support unmarked recognition via the standard smooth five-dimensional AK thickening. Gabai’s Remark 13.5(ii) records Gompf’s ball identification, and the [master handoff](../../../master-2/research-progress/handoffs/TO_CERT_N2_EQUIVALENCE_20261129.md) fixes the identification of the original minus presentation with the symmetric source. This sweep supplies no such path or geometric transport. [Gabai, arXiv:2212.02004v2, p. 62](https://arxiv.org/pdf/2212.02004v2#page=62)
