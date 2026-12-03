# SP4-M2C E41 · Archived scalar stencil on the eight remaining R projections

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance on `b3804ec3882f` and its working tree. Lead selection GPT-6.2 Astra/ultra. Bounded E41 routing requested GPT-6.2 Sol/ultra. Independent serving variant and realized effort telemetry were unavailable. The setting is the smooth oriented three-sphere of signed positive row 1. The test keeps \((U_1,R,K)\) in that order, fills \(U_0\) and both stationary framed companion components, and reads the same marked positive \(K\) meridian after `10.0`. [E41 request](REQUEST_M2C_E41_REMAINING_R_PROJECTIONS_20261203.md) · [R32 scalar test](../../notes/M2C_OUTGOING_ANNULUS_20261203.md#a-drilled-exterior-test-with-exact-arithmetic) · [E39 chart hashes](../../numerics/m2c_rim/joint_survivors.json)

## First separators

All eight remaining R projections separate over \(\mathbb F_5\). Each first witness gives affine translation dimension **2** for the outgoing link and **1** for the proposed local-meridian group. The actual and model ranks are respectively 1,857 and 1,769 on 1,859 and 1,770 generators. Characters below list their multipliers on \((U_1,R,K)\). The trial count includes the eight cases over \(\mathbb F_3\), and stops at the first discrepancy on each chart. [Exact receipt](../../numerics/m2c_rim/remaining_r_characters.json)

| R portal first label | First character over \(\mathbb F_5\) | Trial |
| ---: | --- | ---: |
| 1522 | \((2,4,3)\) | 39 |
| 1534 | \((2,3,3)\) | 35 |
| 1614 | \((2,2,3)\) | 31 |
| 1650 | \((2,4,3)\) | 39 |
| 1734 | \((2,2,4)\) | 32 |
| 1742 | \((2,4,3)\) | 39 |
| 1786 | \((2,2,4)\) | 32 |
| 1794 | \((2,4,3)\) | 39 |

The replay calls `drilled_ranks.compare` as archived. The stencil visits \(\mathbb F_3,\mathbb F_5,\mathbb F_7\) in order and the nonzero multiplier triples in lexicographic order in each field. It compares the affine Wirtinger system with the system on the \(U_1\) deletion extended by one positive meridian commuting with the marked \(K\) meridian. A marked local-meridian annulus preserves the meridional character and would give equal dimensions. All eight scans stopped in \(\mathbb F_5\). The complete signed chart of each case reproduced its E39 canonical hash before calculating. [Archived comparison](../../numerics/m2c_rim/drilled_ranks.py) · [Geometric implication and affine rows](../../notes/M2C_OUTGOING_ANNULUS_20261203.md#what-the-annulus-would-imply)

The preceding \(\mathbb F_7\) witness in the E41 request already separates R portals 1518, 1674 and 1710. Together these results exclude the marked R-only annulus on all eleven frozen R determinant passes. E36 excludes the other 314 tested R choices by determinants. The conclusion concerns the frozen one- or two-box second-whisker placements and their R-only projections. [Earlier three witnesses](REQUEST_M2C_E41_REMAINING_R_PROJECTIONS_20261203.md) · [E36 survey](RETURN_M2C_E36_PROJECTED_RIM_20261203.md)

## Replay

```sh
set -o pipefail
python3 -B papers/master-2/numerics/m2c_rim/remaining_r_characters.py |
  cmp - papers/master-2/numerics/m2c_rim/remaining_r_characters.json
```

The pinned E39 receipt SHA-256 is `d0930b1804dbd48b6541d6b17e7f2d405a2cd2bd627adb8bdf1e18bfe40b1378`, and the stencil source SHA-256 is `0f540e26a2c688455ff71fd9e2879476e8a942be8d4addfe76e08b3ddabfb88f`. The E41 receipt SHA-256 is `1029d51dd6157bb6d3739fc6141f6bce52442a11d9fcefb11c7841b34bdf8160`. [Program](../../numerics/m2c_rim/remaining_r_characters.py) · [Receipt](../../numerics/m2c_rim/remaining_r_characters.json)
