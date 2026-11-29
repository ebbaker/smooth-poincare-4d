# E25 — Independent replay of the two-switch unknotting

29 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Exact serving model and effort unavailable. Checkout `7d7a0b949290e23d1aeedcaeab9d703f263d0bf8`. Python 3.10.0. The first WEX-E08 PD has compact JSON SHA-256 `f8102835b2008bc535970e1ac34a868333d2ce338bed21b364bc0ac1c13e5348`. The E17 witness file read for the proposed moves has SHA-256 `8e734b7f1ce572d8a1119594417f08cb18764d0333466e46551bedeac845be63`. The replay reads the literal PD and the move tuples, and implements changes in the rotation system of the planar diagram. [Signed input and conventions](../../07_counterexample_tests/01_examples/notes/E08_SIGNED_INPUT.md#literal-diagrams-and-primary-row-check) · [Frozen moves](../numerics/e17_unknotting_witness.py)

Rows 1 and 7 of the one-based signed WEX diagram can be switched to obtain a diagram of the unknot. The 18 cited Reidemeister moves all have the required planar supports and local heights. This gives \(1\leq\operatorname{Ord}_v(16n68278)\leq2\) in the one-variable minus theory over \(\mathbb F_2\). The two-minimum obstruction requires deciding between those two orders.

## Local changes in the planar diagram

The input rows are cyclic counterclockwise from the incoming lower strand, with one component traversing labels in ascending order. A switch rotates the crossing row so the incoming upper edge becomes the initial lower edge. The other fourteen rows retain their tuples. For row 1 this is \((4,2,5,1)\mapsto(1,4,2,5)\), and for row 7 it is \((29,10,30,11)\mapsto(10,30,11,29)\). The first crossing goes from positive to negative and the second goes from negative to positive. [Knot Atlas, PD conventions](https://katlas.org/wiki/Planar_Diagrams) · [E07 crossing convention](../numerics/e07_kh_comparison.py)

Use slots \(0,1,2,3\) at each crossing and let \(\tau\) exchange the two darts of an edge. Each face is an orbit of \(\rho\tau\), where \(\rho\) adds one to the slot modulo four. The certificate gives the rows and departing edge labels on a face, compared up to cyclic shift. At every step the selected face is unique and has distinct vertices, the rotation system has \(n+2\) faces for \(n\) crossings, and the oriented traversal consists of one component. For a monogon the successive rays have different heights. For a bigon one internal strand is lower at both corners and the other is upper at both corners, and the two crossings have opposite signs. To contract either support, pair opposite rays at each disappearing vertex and identify edge labels through these pairs. Renumber the surviving arcs in order of their old outgoing labels after contraction, starting at the first surviving visit.

For a triangle with ordered corners \((v_i,s_i)\), \(s_i\) is the departing slot and \(s_i-1\) the incoming face slot. The \(i\)-th side joins \((v_i,s_i)\) to \((v_{i+1},s_{i+1}-1)\). Its strand runs between the external rays at \((v_i,s_i+2)\) and \((v_{i+1},s_{i+1}+1)\). These two external edge labels are exchanged while holding the internal side label fixed. Carry out all three exchanges simultaneously and then rotate any affected crossing row by two slots where needed to restore its incoming lower entry. This reverses the order of the two crossings along each strand, with unchanged external connection, cyclic order and crossing signs. It is the local Reidemeister III change when the three strand heights are ordered. In each triangle the sides have respectively two lower visits, two upper visits, and one of each. The four cyclic orientations of the boundary arrows are compatible with this height order. [Polyak, Figures 1–4](https://doi.org/10.4171/QT/10)

## Move receipts

`U` denotes lower at both ends, `O` upper at both ends and `M` one of each. Arrows are `+` for outgoing along the listed face side and `-` for incoming. Row numbers are current, and the entries in each cell are ordered around the selected face. The last column is the first 12 hexadecimal digits of SHA-256 of the compact JSON PD after the move.

| Step | Move | Rows | Face edges | Heights | Arrows | Signs | Crossings after | PD digest |
| ---: | --- | --- | --- | --- | --- | --- | ---: | --- |
| 1 | III | 12,13,16 | 19,26,32 | UMO | `+--` | `+-+` | 16 | `85e2a15fbc44` |
| 2 | III | 14,16,15 | 27,31,23 | UMO | `---` | `-++` | 16 | `bce0b49df09e` |
| 3 | II | 7,8 | 29,11 | OU | `--` | `+-` | 14 | `4f41c2ffb005` |
| 4 | I | 14 | 26 | M | `-` | `+` | 13 | `218c296f03f7` |
| 5 | II | 12,13 | 25,21 | UO | `++` | `-+` | 11 | `fb223ab324d1` |
| 6 | II | 10,11 | 17,22 | UO | `-+` | `+-` | 9 | `eb15f1bdb555` |
| 7 | III | 7,8,9 | 10,15,17 | MOU | `+--` | `---` | 9 | `23384ce685aa` |
| 8 | I | 9 | 16 | M | `-` | `-` | 8 | `9e29f9f23605` |
| 9 | II | 6,8 | 9,14 | UO | `+-` | `+-` | 6 | `2b5f20c6568b` |
| 10 | III | 1,2,3 | 1,7,3 | UMO | `+++` | `-++` | 6 | `9b6fbe8b39b9` |
| 11 | III | 3,4,5 | 4,10,6 | OMU | `+++` | `+--` | 6 | `119529d8b47d` |
| 12 | I | 3 | 5 | M | `+` | `+` | 5 | `c60e6b62e0cb` |
| 13 | III | 3,4,5 | 4,7,9 | MOU | `+--` | `---` | 5 | `dc80bffe3ac2` |
| 14 | I | 5 | 8 | M | `-` | `-` | 4 | `bd4318a017ea` |
| 15 | III | 2,4,3 | 6,4,8 | OMU | `+++` | `+--` | 4 | `d48215379c14` |
| 16 | I | 4 | 5 | M | `+` | `-` | 3 | `1b1e642c5a38` |
| 17 | II | 2,3 | 4,6 | OU | `--` | `+-` | 1 | `d461270e40f1` |
| 18 | I | 1 | 2 | M | `-` | `-` | 0 | `4f53cda18c2b` |

The final nonempty row is \((2,1,1,2)\), followed by its monogon removal. This leaves one crossingless component. Reflecting the input tuples by \((a,b,c,d)\mapsto(a,d,c,b)\) flips each crossing sign and reverses all face walks. Replaying the reflected face data independently gives the reflected PD after every move, including the cyclic oriented triangles at steps 2, 10, 11 and 15. Two rejection checks also succeeded. The first triangle has three mixed-height sides if row 12 is additionally switched before step 1, and the checker rejects that false move. The original directed face walk at step 1 is rejected on the mirror until the face order is reversed.

## Floer consequence

Alishahi–Eftekhary's Theorem 1.1 bounds the one-variable maximum \(U\)-torsion exponent above by the unknotting number. Their Corollary 4.3 gives positivity for a nontrivial knot. In the Juhász–Miller–Zemke notation this is \(\operatorname{Ord}_v\) of \(HFK^-\) over \(\mathbb F_2[v]\). Their Corollary 1.5 forces \(\operatorname{Ord}_v\leq1\) if an ordinary-ball slice disk has at most two radial minima. The replay leaves the order-one and order-two cases open and hence leaves that geometric obstruction undecided. [Alishahi–Eftekhary, Theorem 1.1 and Corollary 4.3](https://msp.org/gt/2020/24-5/gt-v24-n5-p04-s.pdf) · [Juhász–Miller–Zemke, Definition 1.1 and Corollary 1.5](https://arxiv.org/pdf/1904.02735) · [E05 one-variable input](../notes/E05_FLOER_INPUT.md)
