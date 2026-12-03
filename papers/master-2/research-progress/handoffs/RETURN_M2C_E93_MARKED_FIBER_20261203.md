# SP4-M2C E93 · The new seed on the two earlier marked exteriors

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance on checkout `2bf2fe8f26d5a1c6f4f59510c01b0749fbb32194`. This fixed E packet uses the requested Sol 6.2/ultra allocation. Independent serving and realized-effort telemetry were unavailable. The inputs are the smooth oriented B43 restoration and B48 station-one unit twist of the outward minus index-two Miller–Schupp specimen. The request digest begins `ded5e806d4ba`. [E93 request](REQUEST_M2C_E93_MARKED_FIBER_20261203.md) · [Launcher](../../numerics/m2c_e93_replay.py) · [Execution receipt](../../numerics/m2c_e93_replay.json)

The exact based seed \((h,x,y)=(1,0,4)\) has a literal \(A_5\) witness on B43. Its fiber on B48 is empty. On B49's physical station-four unit twist the supplied witness passes all 16,285 physical relations, with both filled hole words identity and positive knot meridian \((2\,3\,4)\). The inputs use lexicographic ranks of the even permutations of \(0,\ldots,4\), starting at zero, with right-to-left composition. The based generators in the seed are \((+g_{32},g_1,g_2)\). [B49 witness](../../numerics/m2c_b49_fourth.json) · [E89 physical readback](RETURN_M2C_E89_FOURTH_TWIST_20261203.md#controls-and-supplied-witness)

## Exact old-input searches

I regenerated both marked groups and physical inverse hole longitudes from B43. The marked hashes begin `dddc5892c991` on restoration and `f02d76acdf5b` on B48. The projected tapes used in the searches have hashes beginning `6a5ab0b5651e` and `c2318ee52628`, respectively. The B48 tape uses the original suffix and an extra exact opening tape for its actual changed first station. Both presentations have physical positive meridian \(+g_{32}\) and hole word lengths \((1494,193)\). [B43 and B48 literal regeneration](RETURN_M2C_E85_SIGNED_TWIST_20261203.md#independently-rebuilt-presentation)

I used the cut-17 reverse joins with assertions enabled. The old presentation uses E78's opening and suffix. The B48 presentation uses E86's exact changed opening and rechecked original suffix. Both enumerate all possible intermediate roots in the \(A_5\) conjugacy class of \(h\), and use the cap condition on the terminal root. For each eligible opening and endpoint, the matched keys retain the current root, both hole colors, both accumulated inverse-longitude factors and both ordered donor products. The two marked hole slopes are imposed by the inverse late braid. Neither search adds the fourth disk-word equation. The caps were one million states per layer per endpoint and 90 seconds on restoration or 180 seconds on B48. [E78 cut-17 search](RETURN_M2C_E78_X_WITNESS_20261203.md) · [E86 exact changed opening and suffix](RETURN_M2C_E86_SIGNED_TWIST_20261203.md)

| Presentation | Openings | Visited endpoint rows / total | Eligible rows visited | Peak forward / reverse keys | Outcome |
| --- | ---: | ---: | ---: | ---: | --- |
| B43 restoration | 62 | 955 / 3,720 | 18 | 182 / 22 | First literal witness, search stopped |
| B48 station-one twist | 72 | 4,320 / 4,320 | 83 | 315 / 37 | Complete, zero joins |

The B48 run checked 232,000 station transfers on the baseline and 8,000 inputs to the changed first-station transfer. For this seed the latter audit reported zero differences in the later-donor multiplier and zero failures of the old rail identity. The opening used the actual changed tape. Both runs finished in under a second of search time. The B48 run completed within both resource limits. [Counts and tape provenance](../../numerics/m2c_e93_replay.json)

The restored compact assignment in the receipt passes all 16,283 physical relations, including both independent hole words with ranks \((0,0)\). Its full indexed SHA-256 digest is `268c4d4888196108d73dc449cd0361d6a004effb0a53b27e7026294a0bcc7f40`. The positive meridian \(+g_{32}\) of one-line value `01342` and \(g_{25}\) of value `20134` generate all 60 elements. The restored fourth disk word \(g_{1349}g_{1348}\) has rank 3 and order two on this witness. It establishes existence in the unrestricted restored fiber. [Literal restored assignment and endpoint](../../numerics/m2c_e93_replay.json)

## Based scope

The B49 witness and the empty B48 fiber rule out any homomorphism from the B48 group to the B49 group carrying the three marked generators to their namesakes up to a common conjugation. Such a map could be composed with the B49 witness and then conjugated to obtain the absent B48 seed. The existing B48 witness at \((1,2,0)\) and E90's exclusion of that seed on B49 rule out the opposite marked map by the same reasoning. The fresh seed occurs on both B43 and B49, so it gives no reverse marked exclusion from B43 to B49. These comparisons concern the three specified based elements. [E90 exclusions](RETURN_M2C_E90_FOURTH_TWIST_20261203.md#complete-reverse-searches) · [B48 verified \((1,2,0)\) witness](RETURN_M2C_E85_SIGNED_TWIST_20261203.md#assignment-checks)

Reproduce from the repository root with `python3 -B papers/master-2/numerics/m2c_e93_replay.py`. Runtime counters can vary.
