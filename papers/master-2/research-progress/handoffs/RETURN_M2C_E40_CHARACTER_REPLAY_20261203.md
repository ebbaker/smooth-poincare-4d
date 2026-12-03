# SP4-M2C E40 · Independent affine replay on the projected determinant survivors

3 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Working input `b3804ec3882f` and the three pinned
E31/R35/R36 JSON files below. Requested bounded routing GPT-6.2 Sol/ultra.
Independent serving and effort telemetry were unavailable. The charts are in
the smooth oriented regular three-sphere of signed positive row 1.
[E40 request](REQUEST_M2C_E40_CHARACTER_REPLAY_20261203.md) ·
[Eleven E39 overlays](REQUEST_M2C_E39_JOINT_SURVIVORS_20261203.md)

**R retained.** At the fixed $mathbb F_7$ character $(U_1,R,K)=(2,4,2)$,
the selected box 1518 and the two alternatives 1674 and 1710 give 49 affine
assignments versus 7 for their own local-meridian models. The remaining eight
assemblies give 7 versus 7 at this character. Each first label denotes the
box of four labels in the R35 freeze, assembled with the same two $U_0$ boxes
154 and 358. [Freeze](../../numerics/m2c_rim/projected_lift_freeze.json) ·
[Ranks and verified kernel bases](../../numerics/m2c_rim/projected_affine_audit.json)

| R box first labels | Actual rank / variables | Model rank / variables | Actual / model assignments |
| --- | ---: | ---: | ---: |
| 1518, 1674, 1710 | 1857 / 1859 | 1769 / 1770 | 49 / 7 |
| 1522, 1534, 1614, 1650, 1734, 1742, 1786, 1794 | 1858 / 1859 | 1769 / 1770 | 7 / 7 |

**Selected assembly.** Holding $U_0$ alone gives 5 versus 25 at
$(U_0,U_1,K)=(2,2,4)$ in $mathbb F_5$. The joint control also separates,
giving 9 versus 27 at $(U_0,U_1,R,K)=(2,2,1,2)$ in $mathbb F_3$.
[Selected chart freeze](../../numerics/m2c_rim/projected_joint_freeze.json)

| Retained spectators | Actual rank / variables | Model rank / variables | Actual / model assignments |
| --- | ---: | ---: | ---: |
| $U_0$ | 1887 / 1888 | 1791 / 1793 | 5 / 25 |
| $U_0,R$ | 2072 / 2074 | 1976 / 1979 | 9 / 27 |

## Independent reconstruction

Add one modulo four to each visit at a switched label. Rebuild all oriented
edge pairs, re-read the signs from over and under slots and recompute planar
diagram tuples. The selected redraw has canonical SHA-256
`7732241dfb7bb203feae16a4011eb4c71f71e6a4eea4198882efba22333890e5`,
equal to the digest of the full chart in the joint freeze.

Assign one temporary edge to every step of each retained component cycle.
Identify the adjacent edges at every overpass or crossing removed in the
projection. The resulting arc classes supply the generators and the literal
signed Wirtinger words. The outgoing arc of $K$ at `10.0` supplies the
marked base meridian after each deletion. After deleting $U_1$, adjoin its
local model generator $y$ and the commutator $[\mu_K,y]$. As a check, the row
of that commutator has coefficients $1-t_{U_1}$ on $\mu_K$ and $t_K-1$ on
$y$ for the prescribed multipliers $t$.

Compose affine maps along each signed word to build linear rows over the
prescribed field, then use sparse exact row elimination. Back substitution
gives one vector for each free column. The vectors restrict to the identity
matrix on those columns, so they are independent. Each vector was tested
against every original matrix row and again by direct evaluation of every
original signed affine word on zero. All these words have multiplier one,
so evaluating to zero checks that the corresponding relation acts as the
identity, including the local model commutator. The receipt stores the basis
coefficient strings in arc order, hashes for that order and the signed word
lists, and the full ranks and counts. [Standalone verifier](../../numerics/m2c_rim/projected_affine_audit.py)

An actual spanning disk clearing the specified spectators and meeting $K$
once positively would identify the retained link with the local-meridian
model and preserve these meridional characters. Each mismatch excludes that
disk and the associated longitude-to-meridian annulus on the tested
projection. Equality for the eight remaining R cases leaves this question
open at the specified character. [Local extension and character comparison](../../notes/M2C_OUTGOING_ANNULUS_20261203.md#a-drilled-exterior-test-with-exact-arithmetic)

## Replay

The verifier pins the byte SHA-256 for the outgoing chart
`8b6776b02aaa265fbe8d9c7842fabd04985274545f9c0d3d1383540418b25a57`,
the single-whisker freeze
`4969fd191e35f480ef788ab5bad341bf3b26173b91862f7629e316bc83ab8d18`,
and the selected joint freeze
`fa53c73d1113ee9cb575241d10b4b0cb52f430b8c108d3700e82974297d5eefd`.
The E40 receipt has byte SHA-256
`55844e4a0ab437c72baee11b4eca11263c5771febf41079609558e1d5e9a6a27`.

```sh
set -o pipefail
python3 -B papers/master-2/numerics/m2c_rim/projected_affine_audit.py \
  | cmp - papers/master-2/numerics/m2c_rim/projected_affine_audit.json
```
