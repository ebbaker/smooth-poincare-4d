# CERT E62 · Independent connected-action replay of native 182

2 December 2026, America/New_York, continued on 3 December UTC. Prepared for Edward B. Baker III with OpenAI Codex assistance. The packet designates gpt-6.2-astra/ultra leadership and gpt-6.2-sol/ultra execution. The runtime identifies Codex/GPT-6, with actual serving variant, effort and tier unavailable. Input checkout `cf64966eb4d2a835fc98a1dacf6ff0387a61a717` plus the signed-bridge returns. [Frozen request](REQUEST_CERT_E62_CONNECTED_COVER_REPLAY_20261202.md)

**No degree two through seven separates the actual native-tag 182 mounted partners.** Every retained assignment gives the same individual cycle type. The full and connected action histograms agree in every tested degree, including the even-image and non-even-image connected strata. These are bounded negative tests. The question of an arbitrary automorphism carrying one signed partner class to the other remains open. [Independent receipt](../../numerics/e62_connected_cover_replay_receipt.json) · [Canonical E61 receipt](../../numerics/e61_connected_covers_receipt.json)

## Actual mount and weighting

Native E47 tag 182 has held slot 0, common basis `(YxYYY,yyyX)`, inverse `(YYXYXYX,YX)`, and the following exact $H,U,V$ in that order. The replay checked the words against both mounted ledger ends and against E48's independent construction. The maximum raw word had 64 letters. [Verified E47 mount](../../numerics/e47_realized_partners_receipt.json) · [E48 replay](../../reviews/E48_REALIZED_PARTNER_REPLAY_20261202.md)

```text
yyyXyyyxYYYYXyxyXyyyyXyxYXYxYYYYxyyyyXYYYxYYY
xYYYYxYXyyyyXyyyyXyyyyXyyyxYYYYXyyyyXyxyXYxYYYYxYXYxyyyyXYYYxYYY
XyyyyXyxyXYxYYYYXyxyXyyyyXyxYXYxYYYYxyyyyXYYYx
```

Take one representative of each $x$ cycle partition and every $y\in S_d$. Weight the retained counts by the number of permutations in the $x$ class. The replay verified that size directly against the distribution of cycle types in the full permutation list. The total weight before the relation is $(d!)^2$. At each assignment evaluate the actual literal $H$, and, after $H=1$, evaluate the original $U,V$ by pointwise letter action. Independently of cycle evaluation, close the singleton point zero under the two permutations by bit-set passes. This gives its group orbit, because each generator's inverse is a positive power in the finite permutation group. The action is transitive exactly when that orbit covers all sheets. Its image is contained in $A_d$ exactly when both generators have even cycle parity. A direct degree-three control over $H=\mathtt{xx}$ distinguishes a commutator from the identity in the connected stratum, with counts 24 full, 14 connected, two even-image connected and 12 non-even-image connected.

| Degree | Normalized pairs | Normalized $H=1$ | Weighted $H=1$ | Weighted connected | Connected even image | Connected non-even image |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 2 | 4 | 2 | 2 | 1 | 0 | 1 |
| 3 | 18 | 3 | 6 | 2 | 2 | 0 |
| 4 | 120 | 5 | 24 | 6 | 0 | 6 |
| 5 | 840 | 13 | 240 | 144 | 144 | 0 |
| 6 | 7,920 | 47 | 2,160 | 840 | 720 | 120 |
| 7 | 75,600 | 75 | 15,120 | 720 | 720 | 0 |

At degree seven there is one normalized transitive assignment, weighted by the 720 elements of the $x$ class. Both partners are seven-cycles in this assignment. The full census used 84,502 normalized pairs and 145 relation-satisfying orbit traversals in about 0.33 seconds. It attained no cap. After locking the independent result, E62 matched E61 in all six degrees and 43 partitions, including the four overlapping full and transitive strata and both of E61's direct checks. The compared E61 receipt SHA-256 is `2bea71b2a8dc1f23713433d8cc637f5f423e6b2065fef990bf34a481db540de6`. [Independent implementation](../../numerics/e62_connected_cover_replay.py)

## Geometric scope

The transitive actions are the labeled monodromies of connected covers of the partial piece or its outgoing boundary. The cycle partition of the marked partner describes how that loop lifts through the sheets. These weights count labeled actions. Precomposition by an automorphism of $Q_H$ permutes the actions with the same image subgroup and therefore preserves the connected condition and parity stratum. Inverting the distinguished partner preserves its cycle partition. A histogram difference would consequently obstruct any partial-piece map taking the actual remaining attaching core to the other one up to orientation, even with the mounted belt allowed to move. The equality here provides no such obstruction. It leaves the earlier fixed-marking exclusions at their existing scope. [Partial-handle comparison and fixed marking](../../../08_last_circle_proof/03_smooth_handle_cancellation/02_signed_presentation_bridge/reviews/E16_PARTIAL_HANDLE_REPLAY_20261202.md)

From the CERT `numerics` directory, run

```sh
PYTHONDONTWRITEBYTECODE=1 python3 e62_connected_cover_replay.py --compare e61_connected_covers_receipt.json
```
