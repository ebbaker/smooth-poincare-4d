# M2C-E80 · Literal audit of the first filled witness

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance on checkout `28f3f69e6ee68926cefe82ae69163446b3879817` and the B46 working freeze. The freeze selected Astra/ultra for the lead. The E80 dispatch specified `gpt-6.2-sol` at effort `ultra` with `fork_turns="none"`. Independent serving and realized-effort metadata are unavailable. The calculation uses the smooth oriented outward minus \(n=2\) Miller–Schupp placement, with right-to-left permutation composition and the zero-based lexicographic \(A_5\) palette. [Original frozen request](REQUEST_M2C_E78_E80_ONE_TRIVIAL_HOLE_20261203.md) · [Revision-2 witness audit request](REQUEST_M2C_E80_LITERAL_WITNESS_20261203.md) · [Marked exterior](../../notes/M2C_MARKED_OUTGOING_EXTERIOR_20261203.md) · [Replay receipt](../../numerics/m2c_e80_replay.json)

The supplied trace at \((h,x,y)=(1,0,2)\) extends to a homomorphism of the doubly filled knot exterior onto \(A_5\). All 16,283 physical relations pass on one lift. The marked positive meridian \(+g_{32}\) maps to `01342`, the cycle \((2\ 3\ 4)\) of order 3. The image already comes from \(g_{32}\) and \(g_4\), with \(g_4\) mapping to `12034`, the cycle \((0\ 1\ 2)\). Right multiplication by these two permutations from the identity reaches all 60 even permutations. The physical meridian therefore has no nullhomotopy in this exterior. The once-intersecting sphere test would give such a nullhomotopy by removing a small disk around the intersection. This obstructs the original-belt singleton for this attaching knot on the frozen cut. [Physical implication](RETURN_M2C_E60_MERIDIAN_20261203.md#what-would-settle-the-actual-meridian)

## Search boundary

Before reading the new witness, E80 verified the frozen orbit list digest `f614228a44298cf94c4de9c0e45cc3ec2a694b46b71a9cd0f0ca87249dc70664`, read the B45 and E77 dependencies, and prepared a Y-side launcher for the shared reverse core. No fresh Y representative had started. The lead supplied the first X-side candidate from its direct census and invoked the stopping rule in the B46 freeze. E80 replaced the remaining search with a separate literal witness audit. The 36 fresh Y representatives remain untested in E80. The replay of the older Y control uses the already examined B45 orbit \((1,16,0)\), outside those 36. [B45 coverage and prior controls](../../notes/M2C_JOINT_LATE_CONJUGATORS_20261203.md)

## Independent literal read

The verifier regenerates the B44 marked source, SHA-256 `dddc5892c991181ae9f10e3dddde92c40ee00d38dab7c81d1999f7c9cc803a82`. It uses tuple permutations without a compressed station calculation or compiled transfer table. One lift reads the original indexed relators, using the 31 initial colors and assigning every crossing output from its defining word. The other follows every chronological cup, signed crossing, cap, rename and cut closure. It reconstructs all signed indexed relation words and both inverse product longitude words, with lengths 1,494 and 193 in \(x,y\) order. The two lifts agree on every one of the 16,281 generators. At the first cup the chronological signed labels are \((-g_{32},+g_{32})\) on \((L,R)\). At each later cup \(\mathrm{cup}(R,B)\) the positive \(R\) is the inverse of the raw cup generator. The marked holes are \((+g_1,+g_2)\) in the same physical order. The verifier then evaluates every original word on the shared lift. [Indexed and chronological checks](../../numerics/m2c_e80_replay.py) · [Signed peripheral identification](RETURN_M2C_E64_PERIPHERAL_20261203.md#inner-slopes-and-actual-meridional-refilling) · [Artin, Eqs. (11) and (13)](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/artinbraids.pdf#page=13)

| Trace | Failed movie relators | Inverse product longitude values in \(x,y\) order | Failed physical relators |
| --- | ---: | --- | ---: |
| Lead's X witness \((1,0,2)\) | 0 | \((0,0)\) | 0 |
| E77 Y unfilled control \((1,16,0)\) | 0 | \((48,53)\) | 2 |
| B45 X unfilled control \((1,0,1)\) | 0 | \((0,2)\) | 1 |
| X witness with \(q_1\) inverted | 35 | \((25,24)\) | 37 |
| All-identity trace | 0 | \((0,0)\) | 0 |

The E77 Y control has identity \(y\)-meridian and nonidentity \(y\)-longitude. The B45 X control has precisely one nonidentity longitude. The root mutation changes the color of the second positive \(R\) and preserves the initial three marked colors. Both presentations catch the changed lift. [E77 control trace](RETURN_M2C_E77_OTHER_E70_SEEDS_20261203.md#exact-coverage) · [B45 control trace](../../numerics/m2c_b45_replay.json)

## Reproduction

The receipt stores the supplied 30 positive root colors followed by the 31 initial track colors. Regenerate the receipt with Python 3 from the repository root using the saved 61 colors.

```sh
replay_output=$(mktemp)
python3 -B papers/master-2/numerics/m2c_e80_replay.py > "$replay_output"
cmp "$replay_output" papers/master-2/numerics/m2c_e80_replay.json
```

The ordered list of the lift's 16,281 palette indices, serialized as compact JSON without a trailing newline, has SHA-256 `1992da64250e8747974a830f4f1ce2b23b08a72985a39fbe5caaa841807727a8`. The claim concerns this filled exterior with its specified marking and one actual representation. It leaves smooth recognition of the closed specimen open.
