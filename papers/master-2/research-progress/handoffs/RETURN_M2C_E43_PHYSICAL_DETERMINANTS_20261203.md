# SP4-M2C E43 · Physical lower parallel determinants

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance on `ff9fd00f48dc` and the released working-tree freezes. Lead selection `gpt-6.2-astra` at ultra. The bounded E43 request specified `gpt-6.2-sol` at ultra. Serving variant and realized effort telemetry were unavailable. The charts represent links in the smooth oriented regular three-sphere of signed positive row 1 of #75. The slot order is \(U_0,U_1,R,K,\mathrm{upper},\mathrm{lower}\). [Frozen request](REQUEST_M2C_E42_E44_PHYSICAL_PARALLEL_20261203.md) · [R39 predictions](../02_PROGRESS.md#r39--route-a-meridian-around-the-physical-lower-parallel)

## Released R carrier

Retain slots \((1,2,3)\), then delete slot 1 from each chart to obtain its own deletion. Both shadings give the absolute determinants below. Each drilled diagram has 1,955 crossings and each deletion has 1,849. The control recovers the archived selected \(R\) projection's \((16,8)\). Both signed routes give \(d=16\) and increase \(e\) to 72. [R freeze](../../numerics/m2c_rim/physical_R_freeze.json) · [Archived selected projection](RETURN_M2C_E39_JOINT_SURVIVORS_20261203.md)

| Case | Drilled \(d\) | Own deletion \(e\) | \(2e\) | \(d-2e\) |
| --- | ---: | ---: | ---: | ---: |
| Plus | 16 | 72 | 144 | −128 |
| Minus | 16 | 72 | 144 | −128 |
| Unwound control | 16 | 8 | 16 | 0 |

## Released U0 carrier

Retain slots \((0,1,3)\) and apply the same deletion. Both shadings again agree. Each drilled diagram has 1,712 crossings and each deletion has 1,616. The matched-route unwound control itself gives \((9168,4328)\), with a nonzero discrepancy. The archived selected \(U_0\) projection gives \((8976,4488)\). [U0 freeze](../../numerics/m2c_rim/physical_U0_freeze.json) · [Archived selected projection](RETURN_M2C_E39_JOINT_SURVIVORS_20261203.md)

| Case | Drilled \(d\) | Own deletion \(e\) | \(2e\) | \(d-2e\) |
| --- | ---: | ---: | ---: | ---: |
| Plus | 9,648 | 7,448 | 14,896 | −5,248 |
| Minus | 10,032 | 7,128 | 14,256 | −4,224 |
| Unwound control | 9,168 | 4,328 | 8,656 | 512 |

## Comparison and scope

If \(U_1\) bounds a smooth embedded disk disjoint from the retained spectator and with a single positive transverse \(K\)-hit, a small regular neighborhood of the disk displays a Hopf summand along \(K\). The two-fold branched cover of its splitting sphere is a sphere, so the branched cover splits as a connected sum with the Hopf cover. The latter has first homology of order two, giving the necessary condition \(d=2e\). For the links encoded by these rotations, the four signed charts and the \(U_0\) control violate the condition. The passing \(R\) control satisfies this necessary condition. The measurements concern the six supplied charts with the stated deletions. The material realization and other named link invariants have separate checks. [Derivation of the disk and annulus comparison](../../notes/M2C_OUTGOING_ANNULUS_20261203.md#what-the-annulus-would-imply) · [E34 branched-cover comparison](RETURN_M2C_E34_GOERITZ_20261203.md)

## Exact replay

The program checks the frozen file hashes, each canonical chart hash, the signed incoming slots and the exact agreement of the planar diagram edge list with the oriented component cycles. It splices along the retained cycles after removing a crossing whenever one of its strands is deleted, traces planar faces by the edge-pairing and turning permutations, and colors the resulting dual adjacency graph. Each crossing adds a signed Laplacian entry for each shading using its two opposite sectors. The weight is positive when those sectors begin at even under-slots and negative when they begin at odd over-slots. Each reduced matrix deletes the first face of its shading. Exact symmetric Schur complements give the signed determinants, and the two absolute values are compared. The receipt records both reduced sizes, signed determinants and incidence and matrix hashes for every diagram in the tables. [Gordon and Litherland, §§0–1, Theorem 3 and §5](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/gordlith.pdf#page=2) · [Traldi, Theorem 15 and discussion on shading reversal](https://arxiv.org/pdf/1701.04308v4#page=14) · [Exact receipt](../../numerics/m2c_rim/physical_determinants.json)

The old controls ran before the new releases. The outgoing E31 chart gave \((d,e)=(6,3),(144,8),(1776,72),(52736,3328)\) with neither, \(R\), \(U_0\), and both retained, respectively. The selected prior projected joint chart gave \((6,3),(16,8),(8976,4488),(1664,2240)\) in the same order. The E145 initial and endpoint charts each gave \((6,3)\) and the standalone Hopf chart gave \((2,1)\). A separate direct permutation check agreed on 211 synthetic determinants. [E31 archive](../../numerics/m2c_rim/outgoing_chart.json) · [Prior projected archive](../../numerics/m2c_rim/projected_joint_freeze.json) · [E145 archive](../../../investigations-2/09_embedded_surface_disproof/numerics/e145_positive_pair.json)

```sh
set -o pipefail
python3 -B papers/master-2/numerics/m2c_rim/physical_determinants.py \
  --r-sha256 541f32ad3784c65f53a1b332c4d1c04b8c9e2b1bddab355f4cc4f0b1e5c6e486 \
  --u0-sha256 8995a9ba1d6b34d629480e7da98fd63c522402c811deeea2dfa60838c93a31bc \
  | cmp - papers/master-2/numerics/m2c_rim/physical_determinants.json
```

The program and receipt have SHA-256 prefixes `ea12a3344efe` and `520f37fae157`. [Program](../../numerics/m2c_rim/physical_determinants.py) · [Receipt](../../numerics/m2c_rim/physical_determinants.json)
