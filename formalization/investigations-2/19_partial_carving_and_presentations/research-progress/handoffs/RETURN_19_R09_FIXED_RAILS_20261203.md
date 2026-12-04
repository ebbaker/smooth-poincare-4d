# 19 / M2F-C-E02 · No commuting fourth rail pair in the detecting seed

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed formal 03 R16 and owner 19 R09 search on the physical positive unit twist at station four, checkout `2bf2fe8f26d5` plus the frozen B48/E85–E88 and R16 working inputs. The request specifies a bounded Sol 6.2/ultra reader. Independent serving variant and realized effort are unavailable. [Frozen request and competing predictions](REQUEST_19_R09_FIXED_RAILS_20261203.md) · [Marked placement and earlier physical search](RETURN_19_R09_SEARCH_20261203.md)

The physical seed `(1,4,0)` has no filled (A_5) coloring with commuting incoming page meridians on the two fourth-station rails. The search covered all 4,440 endpoint rows, with 127 eligible rows and 529,897 root trials including 3,440 opening trials. It finished inside both bounds, without an unvisited frontier. The supplied detecting witness in the same seed remains valid on the physical filling. Its incoming page ranks are `(52,6)), which fail the commuting test, and its disk word has order five. [Execution receipt](../../../numerics/M2FC_R16_FIXED_RAILS_20261203.json) · [Ungated witness assignment](../../../numerics/M2FC_R16_OTHER_COLORS_20261203.json)

## Commutation before merging

Write (p=q_3), (q=q_4), and (h=ho(+g_{32})). Reading the three original edge-two crossings gives
[
 a=ho(g_{1348})=hph^{-1},qquad b=ho(g_{1349})=h q^{-1}h^{-1}.
]
The two inserted positive crossing rows carry the incoming pair to ((operatorname{Ad}_{ba}a,operatorname{Ad}_{ba}b)). Both colors stay fixed precisely when (a) and (b) commute. The search tests (p q^{-1}=q^{-1}p) at the fourth transition before creating or merging its outgoing state. In (A_5) a three-cycle has cyclic centralizer of order three: a commuting permutation must preserve its three-letter support and act by a power of that cycle there, and the swap on the two remaining letters is odd. Hence the surviving possibilities are equal page colors, (p=q^{-1}), and inverse page colors, (p=q). Their disk-word orders are three and one respectively. The seed and physical hole-slope tape retain their original markings.

The gate saw 2,540 attempted edges across the eligible endpoints, admitting 127 in each of the equal and inverse cases before the donor-seam test. The local compiler was compared independently with all 646 literal fourth-station crossings on 8,000 admissible local inputs. All six outputs and both telescoping factors agreed. The unchanged endpoint pruning and layer-state argument from the two-seed physical search apply since the gate has already acted before any later paths merge. [Gate, local readback and search](../../../numerics/M2FC_R16_FIXED_RAILS_20261203.py)

## Literal terminal readback

All 384 terminal representatives passed the 16,222 crossing words and 30 cap words. Independent reconstruction of the two incoming labels from the raw indexed equations gave 2 equal pairs and 382 inverse pairs. None passed all 31 closures. Separately, none killed the first hole slope and 10 killed the second. The marked digest is `d3066e93b3f49e0f9c2c9d411e9823bde1bc82a13a4f66a7b0e406c07fb22a34` and the full filled word-list digest is `aa8f4ba7f72f4ce400cf704d5e97ce26ec1607b393f4c43ce4011318c90fdc08`. The executable includes a one-generator mutation of `g1350` for a verified hit. The completed search yielded no gated witness to perturb. [Literal counts](../../../numerics/M2FC_R16_FIXED_RAILS_20261203.json)

From the repository root with Python 3, NumPy and a C++17 compiler:

```sh
python3 -B formalization/investigations-2/numerics/M2FC_R16_FIXED_RAILS_20261203.py \
  --verify formalization/investigations-2/numerics/M2FC_R16_FIXED_RAILS_20261203.json
```

The exhaustion concerns the specified seed and the comparison that fixes both fourth rail labels. Other seeds and representations whose outside identifications change with the twist remain open in this packet.
