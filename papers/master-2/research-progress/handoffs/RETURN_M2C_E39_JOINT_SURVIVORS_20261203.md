# SP4-M2C E39 · Joint determinant test of the eleven surviving overlays

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance on `b3804ec3882f` and its working tree. Lead selection GPT-6.2 Astra/ultra. Bounded E39 routing requested GPT-6.2 Sol/ultra. Independent serving variant and realized effort telemetry were unavailable. The setting is the smooth oriented three-sphere of signed positive row 1. The experiment uses the frozen E31 rotation, the exact R35 portal boxes, and the eleven overlays fixed in the E39 request before measuring the joint links. [Request and eleven frozen overlays](REQUEST_M2C_E39_JOINT_SURVIVORS_20261203.md) · [Source geometry](RETURN_M2C_E31_OUTGOING_CHART_20261203.md) · [Complete frozen 1518 chart](../../numerics/m2c_rim/projected_joint_freeze.json)

## Joint measurements

All eleven assemblies fail the necessary condition \(d=2e\) with both spectators retained. Here \(d=\det(U_1,U_0,R,K)\) and \(e=\det(U_0,R,K)\) on each assembly's own \(U_1\) deletion. The fixed \(U_0\) portals are 154–157 and 358–361. The first column names the first label of each selected four-track \(R\) portal. Both checkerboard colors give each value shown. [Exact receipt](../../numerics/m2c_rim/joint_survivors.json)

| \(R\) portal | \(d\) | \(e\) | \(d-2e\) |
| ---: | ---: | ---: | ---: |
| 1518 | 1,664 | 2,240 | −2,816 |
| 1522 | 640 | 2,752 | −4,864 |
| 1534 | 28,288 | 4,288 | 19,712 |
| 1614 | 141,440 | 4,032 | 133,376 |
| 1650 | 57,472 | 960 | 55,552 |
| 1674 | 43,392 | 4,416 | 34,560 |
| 1710 | 128,896 | 5,184 | 118,528 |
| 1734 | 237,952 | 320 | 237,312 |
| 1742 | 234,880 | 1,856 | 231,168 |
| 1786 | 356,224 | 22,464 | 311,296 |
| 1794 | 349,056 | 18,880 | 311,296 |

For each of the eleven assembled charts we independently reconstruct the restricted diagrams. With only \(R\) the drilled and deleted pair is \((16,8)\), with only \(U_0\) it is \((8976,4488)\), and with neither it is \((6,3)\). Thus both separate spectator conditions still hold on the tested assemblies. The lexicographically first assembly reproduces the complete frozen chart with canonical SHA-256 `7732241dfb7bb203feae16a4011eb4c71f71e6a4eea4198882efba22333890e5`. [E36 rim projection](RETURN_M2C_E36_PROJECTED_RIM_20261203.md) · [E37 old-dot projection](RETURN_M2C_E37_PROJECTED_OLD_DOT_20261203.md)

## Replay and scope

The script builds every complete rotation by the frozen simultaneous increments of one modulo four at each of its twelve switched labels. For each rotated chart, each of the four spectator choices and its \(U_1\) deletion, it reconstructs the faces from the component cycles, obtains both signed region Laplacians, and computes both reduced determinants by exact rational elimination. The receipt records the canonical chart hashes for all eleven assemblies and the ranks and signed incidence hashes for all reduced matrices. [E34 planar construction and local Hopf condition](RETURN_M2C_E34_GOERITZ_20261203.md) · [Traldi, Theorem 15](https://arxiv.org/pdf/1701.04308v4#page=14)

With both spectators held, a disk for \(U_1\) with one positive transverse \(K\)-hit would display a local Hopf summand along \(K\) and multiply the determinant of the deletion by two. The discrepancy excludes that disk and its corresponding marked meridional annulus on each of the eleven drawings. A conclusion for all \(325\times190\) overlay combinations uses the additional geometric implication that deleting either spectator retracts its modified whisker by a framed isotopy in the presence of the remaining spectator and carries the marked pair to the corresponding single-projection chart. [Derivation of the local condition](../../notes/M2C_OUTGOING_ANNULUS_20261203.md#what-the-annulus-would-imply) · [Projected lift hypotheses](REQUEST_M2C_E36_E38_PROJECTED_LIFTS_20261203.md)

```sh
set -o pipefail
python3 -B papers/master-2/numerics/m2c_rim/joint_survivors.py |
  cmp - papers/master-2/numerics/m2c_rim/joint_survivors.json
```

The receipt pins all five JSON inputs, including the byte SHA-256 `fa53c73d1113ee9cb575241d10b4b0cb52f430b8c108d3700e82974297d5eefd` of the complete 1518 freeze. The receipt byte SHA-256 is `d0930b1804dbd48b6541d6b17e7f2d405a2cd2bd627adb8bdf1e18bfe40b1378`. [Program](../../numerics/m2c_rim/joint_survivors.py) · [Receipt](../../numerics/m2c_rim/joint_survivors.json)
