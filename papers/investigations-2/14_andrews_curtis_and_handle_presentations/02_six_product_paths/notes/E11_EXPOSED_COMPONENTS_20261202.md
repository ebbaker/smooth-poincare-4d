# CERT-E11a · Components with all native endpoint cuffs exposed

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance at checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0`. The request specifies an Astra/ultra lead and a Sol/ultra bounded executor. This helper inherited the active GPT-6 Codex route. The served variant, effort and tier are unavailable. Input SHA-256 prefixes are `cf08b032b894` for the request, `f6cdc58ead74` for the E06 generator, `5554e4132ebd` for the E07 result, and `0cf2f77672e8` for the E08 result. [Frozen request](../research-progress/handoffs/REQUEST_CERT_E11_EXPOSED_ENDPOINTS_20261202.md) · [Weights](E06_PANTS_WEIGHTS_20261202.md) · [E07](E07_ENDPOINT_SURFACES_20261202.md) · [E08](E08_CONNECTED_CUTS_20261202.md)

**Result.** The 100 admissible pairings give 100 connected components and four distinct boundary tests up to whole-surface orientation reversal. Two planar tests are new. The first is required for all ten signed `AABAAB` schedules. The second is required for all ten signed `BAABAA` schedules. The other two keys have the connected realizations already checked in E08.

| Genus | Oriented boundary multiset | \(++\) schedules | \(--\) schedules |
| ---: | --- | ---: | ---: |
| 0 | \(H,U,U,H^{-1},U^{-1},V^{-1}\) | 8 | 2 |
| 0 | \(H,U,V,H^{-1},V^{-1},V^{-1}\) | 8 | 2 |
| 1 | \(H,U,H^{-1},V^{-1}\) | 32 | 8 |
| 2 | \(U,V^{-1}\) | 4 | 2 |

The genus-one key occurs in every surviving schedule except the two `ABAABA` schedules with mask `--`. The genus-two key occurs on all six surviving `ABAABA` schedules. A schedule can require more than one key. The script emits the exact signed rows for each key using \((\text{chronological order},\text{chronological multiplier signs},\text{terminal mask})\).

## Boundary bookkeeping

The frozen input is the tag-168 fit with logical slots \(A,B\), corresponding to native slots \(1,0\). Start from \((H,U)\) and require a separate final signed conjugacy to \((H^\alpha,V^\beta)\). Both initial and both final slot symbols are distinct formal names. The other four names identify interior live slot values, with the unchanged slot name carried forward literally. [Native intake](E02_NATIVE_INTAKE_20261202.md)

At step \(j\) a normalized product \(r'=r\,a s^{e_j}a^{-1}\) provides a mapped pair of pants with oriented cuffs \(r',r^{-1},s^{-e_j}\). For the E06 integer weight \(w_j(t)\), use \(|w_j(t)|\) separate copies with orientation given by its sign. Each surviving input has rational weight minimum at least three. E09 bounds all integer choices of cost at most four by \(t=-1,0,1\), and the exact parity forces every eligible choice to use four pants. For each interior symbol the total coefficient is zero, so there are equally many positive and negative copies. Enumerate each bijection between them, independently across the four symbols. The formal endpoint cuffs remain exposed even when their signs cancel in total. The map for each terminal cuff substitutes \(H^\alpha\) or \(V^\beta\) before recording its orientation. [E09 integer coverage](E09_NATIVE_CUFF_INCIDENCE_20261202.md)

Each interior pairing joins opposite orientations of the same live word. An annulus connecting these oriented cuffs exists by a free homotopy of the corresponding boundary loops. The annuli and pants are glued in the source surface, so different pairs do not require disjoint images in the rose. Every pairing would therefore be realizable as a mapped surface from a single given word lift. Each component with \(k\) pants and \(b\) exposed cuffs has \(\chi=-k\) and genus \((2+k-b)/2\). The computation checks this is a nonnegative integer and checks zero total exponent vector on each component. Reversal negates every boundary orientation while preserving genus and existence. The key takes the lesser sorted signed list of the two simultaneous orientations. Boundary multiplicities and the identities of \(H,U,V\) are preserved.

## Reproduction and counts

The [generator](../numerics/e11_exposed.py) uses the E06 row and weight functions to recover the 42 prescribed input rows. It tests 126 row/weight pairs, of which 74 qualify. Distinct cuff occurrences are identified by the zero-based pants index and the cuff index in new, old, multiplier order. The positive occurrences are read in that order and matched against every permutation of their negative counterparts. The four interior symbols are processed in order of creation. There are 448 partial or complete pairing recursion nodes, including 100 completed pairings. All resulting components include an exposed cuff, so no closed component enters the inventory.

The JSON includes the sorted component keys, every tagged row, and one generating example per key with its row, \(t\), six weights, pairing and pants membership. The functions `make_pants`, `collect_cuffs`, `match_cuffs` and `components` reproduce every choice in a selected row and \(t\). The measured replay on Python 3.10.0 took 0.0477 seconds, with 14,925,824 resident bytes and 2,489 output bytes. The JSON output SHA-256 is `b67358544096d497e0080534d7abca813dadc60471dd6bd1359de7b067580ba6`.

```sh
python3 -B papers/investigations-2/14_andrews_curtis_and_handle_presentations/02_six_product_paths/numerics/e11_exposed.py
```

This completes the formal inventory for E11b. Any completed negative connected-surface test excludes every tagged row of its key. A positive surface leaves the simultaneous word equations to be checked.
