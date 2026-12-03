# SP4-M2C E44 · Affine counts on the physical lower-parallel trials

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance on `ff9fd00f48dc` and the released working-tree rotations. Lead selection GPT-6.2 Astra/ultra. The packet calls for GPT-6.2 Sol/ultra for the bounded E work. Independent serving and realized effort telemetry were unavailable. The setting is the oriented smooth regular three-sphere of positive signed #75. The six input slots are \((U_0,U_1,R,K,\mathrm{upper},\mathrm{lower})\) with their printed orientations. [Packet and bounds](REQUEST_M2C_E42_E44_PHYSICAL_PARALLEL_20261203.md)

## R-only projection

Each table entry gives the number of assignments on the actual projection over the number on its own \(U_1\) deletion with the centralizing \(U_1\) meridian adjoined. The two signs are those of the released chart. Each sign and the unwound control separate at a named character. All actual systems have 1,955 generators and all centralizing systems have 1,850. [Released R rotations](../../numerics/m2c_rim/physical_R_freeze.json)

| Field | Named positive meridians \((U_1,R,K)\) | Positive | Negative | Unwound |
| --- | --- | ---: | ---: | ---: |
| \(\mathbb F_5\) | \((2,2,3)\) | 5/5 | **5/25** | 5/5 |
| \(\mathbb F_5\) | \((2,2,4)\) | **5/25** | 25/25 | 5/5 |
| \(\mathbb F_5\) | \((2,3,3)\) | **5/25** | **25/5** | 5/5 |
| \(\mathbb F_5\) | \((2,4,3)\) | 25/25 | **5/25** | 5/5 |
| \(\mathbb F_7\) | \((2,4,2)\) | 7/7 | **7/49** | **49/7** |
| \(\mathbb F_3\) | \((2,1,2)\), restricted joint character | 9/9 | 9/9 | 9/9 |

## U0-only projection

The positive sign and the unwound control separate at the restricted joint character. The negative sign agrees at both named characters. All actual systems have 1,712 generators and all centralizing systems have 1,617. [Released U0 rotations](../../numerics/m2c_rim/physical_U0_freeze.json)

| Field | Named positive meridians \((U_0,U_1,K)\) | Positive | Negative | Unwound |
| --- | --- | ---: | ---: | ---: |
| \(\mathbb F_5\) | \((2,2,4)\) | 5/5 | 5/5 | 5/5 |
| \(\mathbb F_3\) | \((2,2,2)\), restricted joint character | **27/3** | 9/9 | **9/3** |

Each discrepancy excludes a smooth embedded \(U_1\) spanning disk that is disjoint from the retained spectator and meets \(K\) transversely once positively. Such a disk would give the local centralizing extension with the same meridional character, forcing equality of the counts. These are necessary tests on the released projections. Agreement of the two counts for the negative U0 winding leaves its disk question open at these characters. [Geometric implication](../../notes/M2C_OUTGOING_ANNULUS_20261203.md#what-the-annulus-would-imply)

## Extraction and checks

Rebuild the planar diagram and writhe from the six oriented cycles, with even slots under and odd slots over. For incoming slots \(s_i,s_o\) of the under- and over-strands, the writhe sign is positive if \(s_o-s_i=3\pmod 4\) and negative if \(s_o-s_i=1\pmod 4\). Project by erasing crossings whose other visit belongs to a deleted component. Segment each retained cycle at its retained undercrossings to get the arc generators and use the outgoing \(K\) arc after `10.0` as the marked positive meridian. In the convention of the signed source, the undercrossing relation is \(x_c=x_o^{-s}x_i x_o^s\), where \(c\) is the outgoing under-arc, \(i\) is the incoming under-arc and \(o\) is the over-arc. [Signed Wirtinger convention](../../../investigations-2/09_embedded_surface_disproof/reviews/E143_PERIPHERAL_REPLAY.md#filled-relations-and-the-actual-loop)

Write an affine assignment as \(x_j(z)=t_j z+b_j\). With all terms taken to the left, the crossing row is \(t_o b_c-b_i+(1-t_i)b_o\) for sign \(+1\) and \(b_c-t_o b_i+(t_i-1)b_o\) for sign \(-1\). On the deletion the single model row of \([\mu_K,y]\) is \((1-t_y)b_K+(t_K-1)b_y\), where \(y\) is the adjoined positive \(U_1\) meridian and the multiplier character on retained meridians is the same. Composing the signed affine words on unit translations checks every coefficient up to the explicit row unit for each sign. Exact sparse elimination gives ranks and back substitution gives an independent kernel basis. Every basis vector satisfies every original row and acts as the identity under each original signed relator. Nullity \(n\) gives \(p^n\) assignments over \(\mathbb F_p\). [Local-extension derivation](../../notes/M2C_OUTGOING_ANNULUS_20261203.md#what-the-annulus-would-imply) · [Standalone verifier](../../numerics/m2c_rim/physical_characters.py)

## Archived controls

On the positive E142 pair with neither spectator, all 56 archived scalar characters in the three fields agree with the centralizing extension. Independent extraction reproduces all eleven E40 R-only rank comparisons at \((U_1,R,K)=(2,4,2)\) in \(\mathbb F_7\), and all eight E41 R-only first witnesses in \(\mathbb F_5\), where each gives 25/5. The selected E40 old overlay gives 5/25 at \((U_0,U_1,K)=(2,2,4)\) in \(\mathbb F_5\), and 9/27 at \((U_0,U_1,R,K)=(2,2,1,2)\) in \(\mathbb F_3\). The restrictions of this last tuple on the new three-component projections are separate named trials. [E40 archive](RETURN_M2C_E40_CHARACTER_REPLAY_20261203.md) · [E41 archive](RETURN_M2C_E41_REMAINING_R_PROJECTIONS_20261203.md)

## Replay

The receipt records ranks, nullities, counts, arc orders, signed-word hashes, and validated kernel hashes for all 24 named trials on the new charts. Each canonical rotation hash is checked against its release and recorded. The receipt byte SHA-256 is `41d92dc583a2386c66cb35e7d4b8c0d77e950c4ef013605124af54371df266ec`. [Exact receipt](../../numerics/m2c_rim/physical_characters.json)

```sh
set -o pipefail
python3 -B papers/master-2/numerics/m2c_rim/physical_characters.py \
  --r 541f32ad3784c65f53a1b332c4d1c04b8c9e2b1bddab355f4cc4f0b1e5c6e486 \
  --u0 8995a9ba1d6b34d629480e7da98fd63c522402c811deeea2dfa60838c93a31bc \
  | cmp - papers/master-2/numerics/m2c_rim/physical_characters.json
```
