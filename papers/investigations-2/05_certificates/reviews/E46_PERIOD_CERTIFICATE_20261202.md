# CERT E46 · Oriented period certificate for E36

2 December 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded E request designates Sol 6.2/ultra. Exact serving variant and effort are unavailable. Inputs are checkout `cf64966eb4d2a835fc98a1dacf6ff0387a61a717`, the signed-bridge freeze and the pinned ordered E31 ledger. Rank-two algebraic replay with exact cyclic-factor arithmetic. [Frozen request](../research-progress/handoffs/REQUEST_CERT_E46_PERIOD_CERTIFICATE_20261202.md)

All 2,048 frozen E36 tags from ordered E31 to AK(3) were independently replayed, and all fail. All 3,072 eligible individual slot conditions fail, with 1,024 three-factor slots outside the kernel. The period filter and exact oriented phase matching complete the E37 replay's unfinished coverage. This establishes the frozen exclusion for exactly four signed right products, with unrestricted individual conjugating words and common basis changes in rank two without stabilization. [E37 axis proof and scope](E37_FACTOR_REPLAY_20261202.md) · [Executable](../numerics/e46_period_certificate.py) · [Locked receipt](../numerics/e46_period_certificate_receipt.json)

## Shared edge midpoint phases

Work in \(G=C_3*C_2\) or \(C_3*C_4\), using the specified projection that kills the held terminal relator. Let \(p,q\) be the oriented cyclically reduced factors from the projected changed terminal word, and \(w\) the oriented cyclic representative of the projected source word being tested. For two factors in the frozen inputs, \(p\) and \(q\) are hyperbolic. Use the Bass–Serre tree whose edges are indexed by \(G\) with free edge action and whose endpoints have stabilizers conjugate to the cyclic factors. If \(e\) is the base edge, the ordered edges on the positive axis of \(p\) are \(p^k P_j e\), with \(P_j\) the prefixes of a period of \(p\), indexed by \(0\le j<|p|\). From one edge midpoint to the next, the corresponding syllable is the change in edge representative obtained by right multiplication. The analogous notation for \(w\) is \(w^m W_i e\). These sequences are geodesic since the cyclic words are alternating syllables of the distinct factors.

Suppose \(w=p'q'\) for prescribed conjugacy classes of \(p'\) and \(q'\). If their axes meet, evaluating the displacement of \(w\) at a shared point bounds \(|w|\) above by \(|p|+|q|\). If their axes are disjoint, let \(a\) be the bridge vertex on the axis of \(p'\). The standard disjoint-axis geodesic runs along the bridge, from \(a\) to \(p'a\), along the translated bridge and then along the translated second axis. Its \(w\)-translates form the positive axis of \(w\). In particular, \(A(w)\) contains \([a,p'a]\) in the positive direction of \(p'\). This case has \(|w|=|p|+|q|+2d\) with bridge length \(d>0\). [E37 shared segment and length proof](E37_FACTOR_REPLAY_20261202.md)

The shared translation segment contains \(|p|\) full edges and their midpoints. Between the first and last of those midpoints lie exactly \(|p|-1\) entire syllable transitions. The turns into and out of the segment, at the two bridge vertices, can involve different neighboring edges on the two axes. A conservative necessary condition is therefore a contiguous oriented window of \(|p|-1\) syllables of the \(p\)-period in the cyclic \(w\)-period. Scanning one doubled period of each word includes windows across both cyclic seams. The test retains all starting phase pairs \((i,j)\) that have that common window, allowing repeated words and both terminal orientations as prescribed.

For a genuine solution write \(p'=gpg^{-1}\). At the first shared edge, for some \(m,k\), one has
\[
 w^m W_i e=g p^k P_j e .
\]
Edge freeness identifies the representatives. Simultaneously conjugating the product by \(w^{-m}\) leaves \(w\) fixed and replaces the whisker by \(W_iP_j^{-1}p^{-k}\). Absorbing the terminal power of \(p\) leaves the candidate \(h=W_iP_j^{-1}\). Thus every solution reaches a retained phase. At each retained phase, test the exact remainder \((hph^{-1})^{-1}w\) for oriented conjugacy to \(q\). A successful remainder supplies the second whisker, and multiplying checks the based projected witness. The substring comparison itself certifies only that a phase remains possible.

## Short targets, signs and finite evidence

For a hyperbolic word the cyclic syllable count equals its translation length. An elliptic target has translation length zero and at most one cyclic syllable, so it falls in the short-target case. When \(|w|\le |p|+|q|\), disjoint axes are impossible. For a shared edge or vertex, enumerate \(g=P_i s Q_j^{-1}\) using the two period prefixes and \(s\) either the identity or a nonzero syllable in either finite factor. A shift accounts for the relative position of two incident edges in the appropriate vertex stabilizer. Tabulating the cyclic class of \(p(gqg^{-1})\) for every such choice gives a complete oriented lookup, including elliptic and identity targets. Zero-factor slots are tested for identity. One-factor slots are tested by exact oriented cyclic conjugacy before any two-factor test for the tag. Every basis substitution comes with its verified inverse. The E31 ledger replays both forwards and backwards, and the reverse-update rule preserves the oriented factor lists used by E36.

| Method on eligible slots | Rejected |
| --- | ---: |
| Zero factors | 256 |
| One factor | 1,792 |
| No common interior period window | 556 |
| Retained window phases, all exact remainders fail | 292 |
| Complete oriented shared-axis phase table | 176 |

For example, tag 81, source slot 0, compares two factors of cyclic length 14 with a source of cyclic length 596. No length-13 window survives. Tag 80 on the same slot has lengths \(14,14,140\) and four window phase matches, but all exact oriented remainders fail. Tag 285, source slot 1, has lengths \(6,6,10\) and fails the shared-axis table. The receipt retains mode, lengths, window size and phase-match count for every eligible comparison. It also records the exact first failed join. The two-factor positive controls reconstruct disjoint and overlapping witnesses, and their inverted products also pass. Negative controls exercise both absence of a necessary window and surviving windows whose exact phase tests fail.

The run used 653 exact phase placements and 72,704 finite window checks, including 50 placements and 28 checks for controls. The maximum expanded source word had 1,241 letters. Python 3.10.0 completed the run in 1.797 seconds. There was no cutoff or surviving tag.

~~~sh
python3 -B papers/investigations-2/05_certificates/numerics/e46_period_certificate.py
~~~

## Peer comparison after lock

The locked E46 SHA-256 is `a2c50f0bbc3c624a42e90f43d38fe9bf4102bcee02064a4f1aa48387a710516f`. Comparing it to the completed E36 receipt verifies all 2,048 held quotients, signed factor lists, basis matrices, both oriented projected source classes and slot dispositions. E46's E37-derived basis lifts are literally identical to E36's in 448 tags, and both based projected source words agree literally on those tags. The other lifts carry the same abelianization and give the same oriented cyclic classes. This effect is licensed by rank-two uniqueness of lifts up to inner conjugacy. The independent replay changes the finite placement method in the long-target case and leaves the E36 inputs fixed. The result is for the E31 starting pair and the exact AK endpoint. Paths with further products and smooth recognition remain separate. [E36 producer receipt read after lock](../numerics/e36_two_factors_receipt.json) · [E19 basis rule](../notes/E19_TWO_ENDED_BASIS_20261129.md)
