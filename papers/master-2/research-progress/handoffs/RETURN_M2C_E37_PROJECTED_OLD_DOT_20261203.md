# SP4-M2C E37 · Projected lifts with the old dot retained

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance on `b3804ec3882f` and its working tree. Lead selection GPT-6.2 Astra/ultra. Bounded E37 routing requested GPT-6.2 Sol/ultra. Independent serving variant and realized effort telemetry were unavailable. The input is the oriented smooth three-sphere of signed positive row 1 and the frozen E31 crossing rotation. E37 started on the lead's release after the R-only trial began. [Request](REQUEST_M2C_E36_E38_PROJECTED_LIFTS_20261203.md) · [Frozen portals](../../numerics/m2c_rim/projected_lift_freeze.json) · [E31 rotation and material](RETURN_M2C_E31_OUTGOING_CHART_20261203.md)

## Exact survey

The 19 single boxes and all 171 two-box choices were measured after deleting \(R\) and both stationary framed companions. All 190 choices have distinct crossing labels within each selected box union. Put \(d=\det(U_1,U_0,K)\) and \(e=\det(U_0,K)\). Exactly **one** choice satisfies \(d=2e\). It switches the two complete portals at labels **154–157 and 358–361**, on the raw \(m\) portion of \(K\). The freeze identifies the respective E142 parent intervals as `133.0→107.1` and `99.2→12.0`. Both shadings independently agree on every pair of absolute determinants. The script and receipt retain all 189 failures. [Exact survey](../../numerics/m2c_rim/projected_old_dot.json)

| Choice by first label of each portal | \(d\) | \(e\) | \(d-2e\) |
| --- | ---: | ---: | ---: |
| E31 unswitched control | 1,776 | 72 | 1,632 |
| **154, 358** | **8,976** | **4,488** | **0** |
| 158, closest of the 19 single boxes | 2,608 | 1,368 | −128 |
| 198, 206, lexicographically first among closest failures | 240 | 72 | 96 |
| 318, 330, tied closest failure | 240 | 72 | 96 |

## Calculation and replay

For each projection and each checkerboard shading, start with the E34 reduced Goeritz matrix \(A\). Adding one modulo four at all incident slots of a crossing exchanges over and under while preserving the cyclic embedding. The selected crossing's incidence \(s\) changes to \(-s\), giving the reduced matrix update \(-2s vv^{\mathsf T}\) for the difference \(v\) of the two shaded-region coordinate vectors, with the deleted coordinate omitted. A repeated region has \(v=0\). For a group of crossings, collect these columns in \(V\) and use \(D=\operatorname{diag}(-2s)\). Then

\[
\det(A+VDV^{\mathsf T})=\det(A)\,\det(I+V^{\mathsf T}A^{-1}VD).
\]

The program solves for \(A^{-1}v\) exactly and checks each solution against the original integer matrix. Multiplying the small matrix by \(|\det A|\) gives integer entries and the size is at most eight. The old determinants reproduce E34. For the unique matching case the program separately rotates the crossing slots, flips the corresponding crossing signs, and rebuilds the faces and both exact Goeritz determinants for each projection. The direct rotations have 1,888 and 1,792 crossings, with 1,890 and 1,794 faces. [E34 incidence and Hopf controls](RETURN_M2C_E34_GOERITZ_20261203.md) · [Traldi, Theorem 15, Fox colorings and the Goeritz matrix](https://arxiv.org/pdf/1701.04308v4#page=14)

```sh
python3 -B papers/master-2/numerics/m2c_rim/projected_old_dot.py |
  cmp - papers/master-2/numerics/m2c_rim/projected_old_dot.json
```

Input byte hashes are `8b6776b02aaa265fbe8d9c7842fabd04985274545f9c0d3d1383540418b25a57` for E31 and `4969fd191e35f480ef788ab5bad341bf3b26173b91862f7629e316bc83ab8d18` for the freeze. Receipt SHA-256 is `8bc67ae017c715cbc6c6fa1da21f88e21c9f3397dde97080cb589ade0ff642ba`. [Program](../../numerics/m2c_rim/projected_old_dot.py) · [Receipt](../../numerics/m2c_rim/projected_old_dot.json)

The equality is the E34 necessary determinant condition for a local positive \(K\)-meridian with \(U_0\) held. This test leaves the embedded annulus, E38's geometric and marked inverse checks, and the joint link to their separate evidence.
