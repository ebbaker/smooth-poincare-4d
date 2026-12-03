# E52 · Direct affine replay on the intact second R charts

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance on checkout `54ac9cca2b03`. The bounded packet specified gpt-6.2-sol/ultra under the selected Astra/ultra lead. The actual serving variant and realized effort are unavailable. The setting is the smooth oriented regular three-sphere of signed positive row 1 of #75, at the second R access with the R40 framed gate. [Issued request](REQUEST_M2C_E52_SECOND_R_DIRECT_20261203.md) · [Two-character revision](REQUEST_M2C_E52_R2_TWO_CHARACTERS_20261203.md) · [R41 frozen carrier](../../numerics/m2c_rim/second_r_freeze.json)

The direct replay agrees with all 42 first-witness assignments over $\mathbb F_7$, all 84 pair comparisons for the two-character cover, and all ten even residue comparisons over $\mathbb F_5$. Each integer winding has a separating marked character on the second R access.

## Intact diagram comparisons

Extract the oriented pieces at crossings 1814–1821 from the three pinned charts. The outside cycles and their ends agree across the three cases. Concatenate the signed pieces in gluing order, reversing the whole inserted word with the opposite incoming slot on each of the two returned lanes. Rebuild six component cycles, signed crossings and PD incidences independently of the rank data. The resulting hashes at $0,+1,-1$ match all three full hashes in the freeze. Each representative from $-20$ through $21$ has the connected planar face count and an exact signed rotation. [R40 stack construction](RETURN_M2C_E47_INTEGER_R_GEOMETRY_20261203.md) · [Direct chart receipts](../../numerics/m2c_rim/second_r_direct.json)

For each resulting chart the E44 reader constructs the signed Wirtinger words for slots $(1,2,3)=(U_1,R,K)$ and its own deletion $(2,3)=(R,K)$. The positive $K$ meridian is on the arc after `10.0` in both. The deletion model adds the $U_1$ meridian of its named multiplier and the one commutator with that marked $K$ meridian. The solver verifies each row on the coordinate translations of its signed word and verifies the computed kernel basis in the original word equations. The direct ranks and generator and relation counts at all three controls agree with the archived ranks for the nine first-witness characters and the single $\mathbb F_5$ character. This uses the R40 stack construction and the E44 signed word and basis implementation for the intact ranks. [E44 word and basis reader](../../numerics/m2c_rim/physical_characters.py) · [E49 comparison table](../../numerics/m2c_rim/second_r_affine.json) · [Five-column F5 receipt](../../numerics/m2c_rim/second_r_even.json)

Among the 42 first-witness assignments, 22 give actual/model nullities $(2,1)$ and 20 give $(1,2)$. The two-character replay also checks the equal pairs. For $(2,2,3)$ the 42 pairs comprise 21 instances of $(1,1)$, 14 of $(2,1)$ and seven of $(1,2)$. For $(2,2,5)$ each of those three pairs occurs 14 times. The following selector agrees on every representative.

| Winding modulo 3 | Multipliers $(U_1,R,K)$ over $\mathbb F_7$ | Actual / model nullities |
| ---: | --- | --- |
| 0 | $(2,2,5)$ | $(2,1)$ |
| 1 | $(2,2,5)$ | $(1,2)$ |
| 2 | $(2,2,3)$ | $(2,1)$ |

At the ten even representatives $-10,-8,\ldots,8$, the $\mathbb F_5$ character $(2,4,3)$ reproduces the full-diagram hashes and the following nullities. The direct word reader and the five-column gluing calculation agree.

| Even residues modulo 20 | Actual / model nullities |
| --- | --- |
| $0,4,8,12,16$ | $(2,1)$ |
| $2,6,10,18$ | $(1,2)$ |
| $14$ | $(1,3)$ |

## Exact periods

Read the local action as reduced signed Wirtinger words on the five meridians of the copy and four lanes. Read the zero, positive and negative cells from their own directed slots. Evaluate each word on the five coordinate translation vectors for the specified common $K$ multiplier. This gives all five rows of each transfer matrix. In both fields the zero cell acts by the identity and the positive and negative actions are mutual inverses in both multiplication orders. Multiplying the positive matrices to power 42 over $\mathbb F_7$ and power 20 over $\mathbb F_5$ gives the identity in every tested case. The least positive orders over $\mathbb F_7$ at multipliers $1,2,3,4,5,6$ are $1,21,42,21,42,14$. At the $\mathbb F_5$ multiplier $3$ the least order is 20. [Signed words, matrices and powers](../../numerics/m2c_rim/second_r_direct.json)

Eliminating a signed cell from the coloring equations determines its outputs uniquely from its inputs. For arbitrary integer winding the retained R40 stack composes these transfers rel the exterior, including the fixed mark. Thus equality of boundary transfers preserves both solution spaces, and the representatives certify the two stated periods of the count tests. Since 3 divides 42, the two-character selector applies to all integers. The independent $\mathbb F_5$ test covers every even integer, while E50's determinant excludes every odd integer. Each of these two certificates obstructs a local $U_1$ meridian of $K$ clear of $R$ on this fixed access. [One-hit disk implication](../../notes/M2C_OUTGOING_ANNULUS_20261203.md#what-the-annulus-would-imply) · [E50 determinant](RETURN_M2C_E50_SECOND_R_FOX_20261203.md)

## Replay

```sh
set -o pipefail
python3 -B papers/master-2/numerics/m2c_rim/second_r_direct.py \
  | cmp - papers/master-2/numerics/m2c_rim/second_r_direct.json
```

[Program](../../numerics/m2c_rim/second_r_direct.py) · [Exact receipt](../../numerics/m2c_rim/second_r_direct.json)
