# ACP-C1 · Oriented surface gluing return

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III by the bounded CERT execution helper, with OpenAI Codex assistance, for integration by SP4-ACP. Selected lead gpt-6.2-astra/ultra. Requested helper gpt-6.2-sol/ultra. Actual runtime GPT-6 Codex family. Served variant, effort and tier unavailable. Checkout `25a39d80f080d30d889651fe044e2356d4992442`, with the working-tree [B02 freeze](B02_CONTEST_AND_CERT_REQUEST_20261202.md) at SHA-256 `b557f9f178161cbb05806d3760ea18f9a27266b63813e8958a81fde693abe758`. The marked input is the $k=3$ word of R01 and [D05](../../reviews/D05_HELD_RELATOR_AND_FAMILY_20261202.md). The distinction between a necessary surface test and a common based midpoint follows [D06](../../reviews/D06_MANUSCRIPT_COMPARISON_20261202.md).

**Status.** The bounded run excludes Euler genus zero. The partial-node cap stopped the Euler-genus-two test, leaving orientable genus one undecided by ACP-C1. The return supplies neither a genus-one obstruction nor an Andrews–Curtis ledger.

## Fixed input and pruning argument

The oriented boundary words in the rose for $F(x,y)$ are the cyclic reduction of $V=x(HyH^{-1}Y)^3$ and the monogon $X$. Here $H$ is `xyxYXY`, and uppercase letters denote inverses. The program obtained `xxyxYXyxyXYXYxyxYXyxyXYXYxyxYXyxyXYXY` and `X`, of lengths 37 and 1. Edge 0 is the monogon, followed by the edges of $V$ in their written order. At a partial pairing the first unused edge is paired in increasing order with each available inverse edge. In a complete pairing the monogon edge must meet the $V$ polygon, so the quotient is connected. Gluing this pair first merges the two polygonal faces into one and removes one edge. The cyclic order for the remaining pairings is the order on $V$ with the monogon partner deleted.

Thicken the one-face dual graph as a disk with an untwisted orientable band for each paired chord. The chord cores closed through the disk form a basis for first homology over $\mathbb F_2$. Two such classes intersect modulo two precisely when their chord endpoints alternate. If the resulting thickening has genus $g$ and $b$ boundary components, its mod-two intersection form has rank $2g$, with radical spanned by the boundary classes and of dimension $b-1$. Capping those boundaries gives the polygon quotient of the same genus. Adding chords enlarges the crossing matrix by rows and columns while preserving the earlier matrix as a principal submatrix. The search thus prunes exactly when a partial rank already exceeds the current Euler-genus threshold. A completed threshold exclusion covers the full frozen graph at that threshold. The implementation also computes vertex cycles of any complete witness in the original two-face gluing. The capped run produced no witness.

## Two-boundary comparison

Culler’s Theorem 2.1 identifies the commutator length of an element of $[F_r,F_r]$ with the minimum genus over orientable pairings of the letters of its single reduced cyclic boundary word. The proof uses the tight-map pairing correspondence of §§1.1–1.2. The author-hosted scan of the 1981 publication was checked at Theorem 2.1, p. 136. The following argument supplies the two-boundary comparison for the specified monogon. [Culler, *Using Surfaces to Solve Equations in Free Groups*](https://marc-culler.info/static/home/papers/QuadraticWords.pdf#page=4)

Given a connected compact oriented surface mapped to the rose with the two fixed cyclic boundary words, choose an interior regular value on each generator edge. The arc components of its preimage match all boundary crossings in inverse-letter pairs, since their induced endpoint signs are opposite. The monogon crossing forces one arc joining the two boundary collars. A regular neighborhood of the collars and arcs is therefore connected. Its genus is at most that of the original surface, since its nonsingular intersection pairs remain nonsingular in the ambient surface. This neighborhood, capped along its inner boundary circles, is the oriented matching surface. Conversely an oriented matching surface maps to the rose by its bands, with the remaining cap boundaries filled at the rose vertex. This compares the minimum surface genus with the graph minimum for arbitrary whiskers.

If the signed middle updates give the based partner

$$
x(bKb^{-1})(cK^{-1}c^{-1})=x[bKb^{-1},cb^{-1}],
$$

then conjugacy of that partner to $V$ gives an oriented genus-one surface with boundaries $V$ and $X$. A surface certificate concerns this necessary condition, while the restoration of the other slot requires its own equation.

## Single execution

The [Python implementation](../../numerics/CERT_C1_surface.py) at SHA-256 `836bee3885e3d15a8b376d315b3ae3c4c10ae20ee0dcb210285a9b3bf762633d` ran once with CPython 3.10.0 on macOS 27.0.1 arm64. The frozen bounds were 40 total letters, 10,000,000 partial nodes across all thresholds, 60 seconds wall time and 256 MiB working storage. Nodes include the root and children visited and then pruned. The search keeps only the current recursion stack and its matrices, with a depth bounded by the letter cap. The measured peak below is process RSS.

| Euler-genus threshold | Nodes in stage | Disposition |
| --- | ---: | --- |
| 0 | 113,960 | Complete exclusion |
| 2 | 9,886,040 | Incomplete at aggregate partial-node limit |
| 4 | 0 | Unreached |

Exit status 1. The program reported elapsed wall time `20.081232` seconds and peak RSS `13,598,720` bytes. It reached the partial-node cap before either the wall or storage cap. The no-genus-zero result also follows from the cyclic lengths 37 and 1, which preclude an oriented annulus map with these boundary words in the rose. The one execution provides no decision for genus one. A separate analytical obstruction to the four-product schedules can proceed without a genus-one certificate.
