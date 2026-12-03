# E48 · Direct diagram replay of both 42-residue certificates

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance on checkout `e10e5fe0e49b`. The bounded request specified gpt-6.2-sol/ultra. Independent serving variant and realized effort are unavailable. The setting is the smooth oriented regular three-sphere of signed positive #75 with the ordered components and fixed gate of E47. [Revised request](REQUEST_M2C_E48_INTEGER_R_REPLAY_20261203.md) · [E47 relative geometry](RETURN_M2C_E47_INTEGER_R_GEOMETRY_20261203.md)

Both witness tables agree with the direct diagrams at all 42 representatives, with no geometry, sign or rank mismatch. The original first-witness table uses 11 triples and the seven-character table uses seven, all over $\mathbb F_7$ in order $(U_1,R,K)$. They assign different triples to 22 representatives. Each of the 84 assignment comparisons separates the measured and local-meridian dimensions. [First-witness table](../../numerics/m2c_rim/integer_r_residues.json) · [Seven-character table](../../numerics/m2c_rim/integer_r_seven.json) · [Full direct receipt](../../numerics/m2c_rim/integer_r_direct.json)

## Direct diagram checks

The program first reconstructs the canonical signed rotations at $0,+1,-1$ exactly. On each it matches every archived E44 generator count, relation count, rank and nullity for the six named characters. It then rebuilds a six-component diagram for every integer from $-20$ through $21$, retaining both exterior ends of each lane and reversing the two return lanes in its component words. Each new rotation has two signed visits per crossing, exact PD incidence and the connected planar face count. The R32 arc reader reconstructs the actual Wirtinger system with slots $(1,2,3)$ and the deletion with slots $(2,3)$. At the positive $K$ arc after `10.0`, the deletion model adjoins a single meridian of the specified $U_1$ multiplier with its commuting relation. For each table, each residue occurs once, and a sparse rank computation gives the listed dimensions for that representative. [E44 controls and signs](RETURN_M2C_E44_PHYSICAL_CHARACTERS_20261203.md) · [R32 rank routine](../../numerics/m2c_rim/drilled_ranks.py)

| Actual dimension, centralizing dimension | First-witness table | Seven-character table |
| --- | ---: | ---: |
| $1,2$ | 23 | 29 |
| $2,1$ | 12 | 13 |
| $3,2$ | 7 | 0 |

## Exact common period

Read the positive and negative action as reduced words by traversing the oriented crossing slots of the actual E47 cells. For each $K$ multiplier used in either table, specialize these words to the affine group over $\mathbb F_7$ and use the five coordinate translation vectors to recover the complete $5$-by-$5$ matrices. The negative and positive matrices multiply to the identity in both orders. The first return orders are $21,42,42,14$ at multipliers $2,3,5,6$, respectively. Multiplying each positive matrix through power 42 gives the identity. [Matrices and powers](../../numerics/m2c_rim/integer_r_direct.json)

The local words determine the output meridians uniquely from the inputs. The same five-strand box and all boundary gluings intervene in the actual and deletion systems, with the $K$ mark outside the box. Replacing any exponent by its representative modulo 42 thus preserves the local transfer relation on the exterior variables in both systems, including the commuting-meridian equation in the model. The direct results therefore give an affine-count obstruction for every integer winding on this fixed R gate. The one-hit disk condition would make $U_1$ a local meridian of $K$ clear of $R$, giving the centralizing extension tested here. The obstruction concerns these marked projected links. [Disk-to-meridian implication](../../notes/M2C_OUTGOING_ANNULUS_20261203.md#what-the-annulus-would-imply)

```sh
set -o pipefail
python3 -B papers/master-2/numerics/m2c_rim/integer_r_direct.py \
  | cmp - papers/master-2/numerics/m2c_rim/integer_r_direct.json
```
