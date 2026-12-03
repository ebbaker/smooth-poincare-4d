# SP4-M2C E34 · Checkerboard determinants of the frozen outgoing links

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance on checkout `88b375105977` and its working tree. Bounded helper routing requested GPT-6.2 Sol/ultra. Independently verified serving variant and realized effort were unavailable. The test uses the signed row-1 three-sphere and the exact E31 outgoing diagram at byte SHA-256 `8b6776b02aaa265fbe8d9c7842fabd04985274545f9c0d3d1383540418b25a57`. The positive E142 deletion is checked on the original and terminal E145 diagrams. [Request](REQUEST_M2C_E34_GOERITZ_20261203.md) · [Frozen diagram](../../numerics/m2c_rim/outgoing_chart.json) · [E145 pair movie](../../../investigations-2/09_embedded_surface_disproof/numerics/e145_positive_pair.json)

**Result.** Both checkerboard colors independently give the same absolute determinants and modular nullities. Retaining either spectator alone or both gives a determinant different from the local positive meridian model. The two-component deletion agrees with the positive Hopf model. These calculations reproduce the frozen determinant predictions through planar region incidences. [Exact matrices and receipt](../../numerics/m2c_rim/checkerboard.json) · [R33 predictions](../02_PROGRESS.md#r33--independent-checkerboard-test-of-the-separated-outgoing-links)

| Spectators retained | Crossings with / without $U_1$ | Determinant with / without $U_1$ | Local positive meridian determinant | Reduced nullity with / without $U_1$ |
| --- | ---: | ---: | ---: | --- |
| Neither | 1,677 / 1,587 | 6 / 3 | 6 | $1/1$ mod $3$ |
| $U_0$ | 1,888 / 1,792 | 1,776 / 72 | 144 | $1/0$ mod $37$ |
| $R$ | 1,859 / 1,769 | 144 / 8 | 16 | $2/0$ mod $3$ |
| $U_0,R$ | 2,074 / 1,978 | 52,736 / 3,328 | 6,656 | $0/1$ mod $13$ |

## Reading the region matrices

Filter the oriented component cycles to crossings with both visits retained, then pair the outgoing half-edge opposite each incoming visit to the next incoming visit. The face cycles turn one slot before following the paired edge. Every projected crossing contributes four sectors, the dual adjacency pairs the two sectors on each edge, and alternating colors follow from a breadth-first traversal of the dual. Each of the eight projected charts gives $C+2$ faces for $C$ crossings. A sector begins at slot $i$ and turns toward $i+1$ cyclically. The two sectors of the selected checkerboard color are opposite. Assign their incidence $+1$ when their slots begin at even under-slots and $-1$ at odd over-slots. A mirror convention negates the entire matrix and preserves the absolute determinant and rank.

The signed Laplacian adds each crossing incidence to the two incident diagonal entries and its negative to their off-diagonal entries. A crossing at a repeated region gives zero. Delete one region to obtain the reduced Goeritz form. The graphs and sparse matrices are reconstructed directly from crossing sectors. Exact rational elimination gives the absolute integer determinants, and a separate pass over each of $\mathbb F_3,\mathbb F_{13},\mathbb F_{37}$ gives the modular nullities. The receipt stores both reduced sparse matrices on each chart and a hash of each exact signed incidence list. [Gordon and Litherland, *On the signature of a link*, §§0–1, Theorem 3, and §5](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/gordlith.pdf)

## Controls and scope

For the archived E145 41-crossing positive pair and its nine-crossing terminal diagram, the determinants are $6$ before and $3$ after deleting $U_1$. The standalone two-crossing positive Hopf chart has determinant $2$, and its one-component deletion has determinant $1$. A small ball containing a disk for $U_1$ with exactly one transverse $K$-hit and no spectator hits displays the local Hopf summand along the $K$ strand. The separating sphere meets that strand twice and has a two-fold branched cover which is a sphere. The resulting branched cover is a connected sum, so the Hopf summand contributes the factor two to the absolute determinant. Consequently the three mismatches obstruct such a disk on the fixed E31 placement with the corresponding spectator retention. The equal determinant for the deleted pair agrees with the archived control, where the disk is known by a separate smooth movie. A proper annulus with the specified slopes would give this disk by adjoining the preferred-longitude collar within the $U_1$ tube and a normal meridian disk in the $K$ tube. The one-hit obstruction concerns the chosen link and its projected spectators. Further supported changes of the link or the signed four-dimensional sewing are outside the calculation. [E145 disk construction](../../../investigations-2/09_embedded_surface_disproof/notes/E145_POSITIVE_PAIR.md#disk-in-the-endpoint-diagram)

## Replay

The pivot code also passed 200 synthetic comparisons against direct permutation determinants and exhaustive mod-3 kernels. The [script](../../numerics/m2c_rim/checkerboard.py) and [receipt](../../numerics/m2c_rim/checkerboard.json) have SHA-256 prefixes `75812875ebd6` and `c20f7822f100`.

```sh
python3 -B papers/master-2/numerics/m2c_rim/checkerboard.py \
  | cmp - papers/master-2/numerics/m2c_rim/checkerboard.json
```
