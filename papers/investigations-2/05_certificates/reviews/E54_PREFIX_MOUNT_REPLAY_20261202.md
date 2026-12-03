# CERT E54 · Independent replay of five actual E31 mounts

2 December 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded E request designates Sol 6.2/ultra. Exact serving variant and effort are unavailable. Inputs are checkout `cf64966eb4d2a835fc98a1dacf6ff0387a61a717` and the pinned E40, E49, E51 and E52 working receipts. Algebraic witness replay and finite trace tests in unstabilized rank two. [Frozen request](../research-progress/handoffs/REQUEST_CERT_E54_PREFIX_MOUNT_REPLAY_20261202.md) · [Independent verifier](../numerics/e54_prefix_mount_replay.py) · [Locked receipt](../numerics/e54_prefix_mount_replay_receipt.json)

All five stored E31 surface witnesses produce two literal two-product arms with the same based held word \(H\). Their opposite words \(U,V\) are the actual outputs of those arms. The full signed free-basis stabilizer of \(H\), modulo inner automorphism, is the identity for each mount. A determinant-one matrix pair over \(\mathbb F_7\) separates \(U,V\) up to signed conjugacy for E40 local tag 34 and E49 global tags 876, 972 and 1567. E40 local tag 81 is the sole unresolved quotient comparison. [E40 surface witnesses](../numerics/e40_marked_letter_receipt.json) · [E49 surface witnesses](../numerics/e49_prefix_control_four_receipt.json)

## Exact arms and orientations

Each stored surface is an ordered product of conjugates of oriented boundary words. The elementary Hurwitz move \(F G=G(G^{-1}F G)\) moves the right factor left and replaces the left whisker by \(G^{-1}\) times its prior whisker. The implementation records every such operation and checks free triviality of the entire product after each swap. For E40 the order of the stored factors is \((B,A^b,B^{ab},D^{-1},C^d)\). Local tag 34 has \(b=-1\), so its first three factors must be ordered \(B,B^{-a},A^{-1}\) to match the literal nested product. Local tag 81 has \(b=+1\) and keeps the stated forward order. The final two stored factors trade places in both rows to be the inverse of the reverse arm's actual two-factor order. For the E49 rows, the raw literal words are obtained using the shortening inverse. E54 checks both compositions of the coordinate change, independently transports every shortened whisker back, and matches the producer's stored literal product before using the factors. [Oriented mount construction](E48_REALIZED_PARTNER_REPLAY_20261202.md#mount-recovery)

Each two-product arm first rebases its named slot. When that slot updates first, the other leaf supplies the first multiplier's whisker, and the final unused whisker is the identity. When the named slot updates second, the trailing leaves have whiskers \(g_A,g_B\) on the opposite and repeated named factors. With initial named whisker \(g_0\), the first multiplier whisker is \(g_A^{-1}g_Bg_0^{-1}\) and the second is \(g_A\). This realizes the recovered leaves in their exact nested order, including the reversed factor order and inverted signs for a negative update. The opposite word is the one produced by this exact arm. The left arm begins with the literal E31 and the verified common basis lift. The right arm begins with literal P4, followed by its exact target swap and mask before the two inverse-schedule products. Each temporary inversion or conjugation of the multiplier is restored. Every inverse ledger is implemented through actual elementary moves; undoing a product uses inversion, right multiplication and inversion of its multiplier.

| Surface | Named slot | \([H]\) | \([U]=[V]\) | \(\det([H],[U])\) | Cyclic lengths of \(U,V\) |
| --- | ---: | --- | --- | ---: | --- |
| E40 local 34 | 1 | \((-1,3)\) | \((1,-4)\) | \(+1\) | 63, 47 |
| E40 local 81 | 1 | \((1,-3)\) | \((1,-2)\) | \(+1\) | 111, 117 |
| E49 global 876 | 0 | \((1,-3)\) | \((1,-4)\) | \(-1\) | 89, 89 |
| E49 global 972 | 0 | \((1,-3)\) | \((-1,2)\) | \(-1\) | 89, 87 |
| E49 global 1567 | 1 | \((-1,3)\) | \((0,-1)\) | \(+1\) | 39, 23 |

For arbitrary endpoint orientations, a held block would require \((\delta-\eta)[U]+n[H]=0\), where \(n\) is the net exponent of signed copies of \(H\). Unimodularity implies \(\delta=\eta\) and \(n=0\), excluding a single extra product and any nonzero-net block. The original mounted free words are also in distinct signed cyclic classes, including the equal-length pair in global tag 876. For all zero-net lengths the appropriate necessary comparison is signed conjugacy of \(U,V\) in \(Q_H=F(x,y)/\langle\!\langle H\rangle\!\rangle\).

## Complete relative basis checks

Normalize \(([H],[U])\) to the two generator directions of a common free basis \((a,t)\). A lift preserving the signed cyclic class of \(H\) abelianizes to one of the maps \(a\mapsto a^\epsilon,\ t\mapsto a^k t^\delta\), with \(\epsilon,\delta\) each a sign and \(k\in\mathbb Z\). Rank-two uniqueness of lifts up to inner automorphism makes these triangular word representatives sufficient. Read the cyclic \(t\)-letters of \(H\) and the intervening integer \(a\)-powers. At an opposite-direction turn the \(k\) contributions cancel or vanish. At a same-direction turn with stable sign \(s\), the new turn is \(\epsilon q+s k\), where \(q\) was the old turn exponent. Each compatible phase of either target orientation therefore determines \(k\) from one same-direction turn. Any actual cyclic equality has such a phase at a stable letter. A raw cyclic comparison after substitution checks the full word for each candidate. All five normalized words have a same-direction turn, with 40, 102, 56, 56 and 16 stable-letter phases per orientation, in table order. Each stabilizer has just the identity outer class. In the original group its other representatives are inner, which preserve signed conjugacy of the quotient partners. [E52 phase framework](../research-progress/handoffs/REQUEST_CERT_E52_HELD_MOUNT_REPLAY_20261202.md) · [E19 rank-two basis rule](../notes/E19_TWO_ENDED_BASIS_20261129.md)

## Quotient witnesses and the unresolved join

The six earlier E51/E52 matrices were each checked on every exact mount. None kills any of the five new held words. New assignments with unequal partner traces were cross-tested on all other mounts before further enumeration. For each prime, one companion matrix of each trace covers the nonscalar first-generator matrices up to simultaneous \(\mathrm{GL}_2\)-conjugacy, and all scalar possibilities are included separately. The other generator ranges over all of \(\mathrm{SL}_2\). Each positive witness was reevaluated on the literal \(H,U,V\) and satisfies \(H=I\). Trace is invariant under conjugation and inversion in determinant one, so the unequal trace pairs exclude a held splice of any length at the named mount, including all allowed relative bases.

| Surface | Prime | \(X\) | \(Y\) | \(\operatorname{tr}U,\operatorname{tr}V\) |
| --- | ---: | --- | --- | --- |
| E40 local 34 | 7 | \((0,6,1,0)\) | \((0,2,3,3)\) | \(0,3\) |
| E49 globals 876, 972, 1567 | 7 | \((3,6,1,0)\) | \((0,3,2,3)\) | \(0,3\) |

Here each matrix quadruple is row-major and the literal words use \(x\mapsto X,\ y\mapsto Y\). The unresolved comparison is the exact E40 local 81 mount in its trivial outer stabilizer class. The receipt retains the three based words of lengths \(108,141,117\) and their arm coordinates. The covered normalized assignments are as follows.

| Prime | Pairs for local 81 | \(H=I\) hits |
| ---: | ---: | ---: |
| 2 | 18 | 4 |
| 3 | 120 | 19 |
| 5 | 840 | 55 |
| 7 | 3,024 | 119 |
| 11 | 17,160 | 271 |
| 13 | 32,760 | 403 |
| 17 | 93,024 | 625 |
| Total | 146,946 | 1,496 |

All 1,496 hits give equal partner trace. A decision for this exact join requires signed conjugacy in its one-relator quotient or another sound obstruction. These results apply to the five stored and mounted surfaces. They leave other mounts, other itineraries and smooth recognition open.

## Execution and peer replay

E54 used 3,068 elementary applications in its forward and inverse ledgers and 153,277 charged matrix pair evaluations, with 38 seed and cross-check evaluations included. The maximum observed raw word in arm and literal-basis verification was 678 symbols. The run took 4.237 seconds on Python 3.10.0 with no cutoff. The differing E53/E54 pair counts reflect their different companion and matrix traversal orders. Both exhaust identical normalized field domains for local 81 and agree on each prime's held-word hit count.

The E54 receipt was locked at SHA-256 `d6596706ee2beb6c4e591c044d9a869da010e8a05e483b0301a61036c312a1a0`. The subsequent comparison reconstructed all 3,068 E53 elementary states from its compact operation lists, matched the hashes of the producer's forward and inverse state streams, and verified identical literal mounts, restored whiskers, stabilizer scope and exponent vectors. The two distinct E53 separating assignments were re-evaluated on all five mounts. They verify the same four separations. [E53 receipt read after lock](../numerics/e53_prefix_mounts_receipt.json)

~~~sh
python3 -B papers/investigations-2/05_certificates/numerics/e54_prefix_mount_replay.py
~~~
