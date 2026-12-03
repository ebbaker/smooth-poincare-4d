# CERT-E05 · Native six-product paths in \(\mathrm{SL}_2(\mathbb F_{11})\)

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. The request specifies an Astra/ultra lead and a Sol/ultra executor. This helper inherited the active GPT-6 Codex route. The served variant, effort and tier are unavailable. The checkout was `fd274ac32958007de87788c1a8a3aaa609b6adc0`. The working inputs were the [E05 request](../research-progress/handoffs/REQUEST_E03B_AND_CERT_E05_20261202.md), SHA-256 prefix `6c6b9c41c58e`, [E01 note](E01_SIGNED_ROWS_20261202.md) and [enumerator](../numerics/e01_rows.py), `857f07ea8b00` and `1f277f432e20`, and [E02 replay code](../numerics/e02_native_replay.py), `ff67406f3ec4`. The [E47 stored receipt](../../../05_certificates/numerics/e47_realized_partners_receipt.json) was checked against SHA-256 `969b46b6d7ede64764dff8640c78a951aa507e37a22fc38aeae0a405f13490c6`.

**Result.** All 82 E01 survivor schedules reach the required endpoint in the fixed quotient for native tag 168. This includes all 72 positive masks and all 10 negative masks. No schedule is excluded by E05. The surviving free-group comparison retains both coupled endpoint equations and all 82 signed rows.

## Inputs and quotient implication

In native zero-based slots the exact based endpoints are \((U,H)\) and \((V,H)\), in the fitted basis from E02. Logical order \(A,B\) is native order \(1,0\). Use the literal E47 partners and the B12 map \(\rho:F(x,y)\to G=\mathrm{SL}_2(\mathbb F_{11})\). With entries in row-major order,

| Element | Matrix tuple |
| --- | --- |
| \(\rho(x)\) | \((0,10,1,2)\) |
| \(\rho(y)\) | \((1,0,8,1)\) |
| \(\rho(H)\) | \((1,0,0,1)\) |
| \(\rho(U)\) | \((9,5,3,3)\) |
| \(\rho(V)\) | \((10,9,1,1)\) |
| \(\rho(V)^{-1}\) | \((1,2,10,10)\) |

Evaluating the exact based words with these matrices agreed with E02's images and reproduced traces \(2,1,0\) for \(H,U,V\). In particular, if \(H\) stays held, every partner product has trivial donor image and the partner traces still obstruct the endpoint. Changing \(H\) allows its intermediate image to serve as a nonidentity donor in this representation. [E02 native intake](E02_NATIVE_INTAKE_20261202.md) · [B12 matrix input](../../../08_last_circle_proof/03_smooth_handle_cancellation/02_signed_presentation_bridge/notes/B12_ACTUAL_MIDDLE_LEDGER_20261202.md)

Use oriented conjugacy classes in \(G\). For ordered classes \(([a],[b])\), an \(A_e\) edge leaves \([b]\) in place and replaces \([a]\) by any \([a\,g b^e g^{-1}]\), with \(g\in G\). For \(B_e\) interchange the roles of the two slots. To see that the table is independent of representatives, suppose the actual current pair is \((h a h^{-1}, k b k^{-1})\). An \(A_e\) using the whisker \(h g k^{-1}\) has updated entry \(h(a g b^e g^{-1})h^{-1}\) and leaves its partner in place. This realizes each table edge from every pair of representatives, and the same computation with \(g=h^{-1}w k\) projects any actual whisker \(w\) to a table choice. The \(B_e\) assertion follows by relabeling. Thus every free-group path projects along the same signed itinerary. In \(G\) itself, inductively choosing whiskers from the live pair also realizes every class path.

The target at mask \((\alpha,\beta)\) is \(([I],[\rho(V)^\beta])\). The first factor uses \(\rho(H)^\alpha=I\) and the second uses the class of the specified signed matrix. The computation found \([\rho(V)^{-1}]=[\rho(V)]\) in this group. The two terminal masks remain separate signed row cases. The generation check found \(\langle\rho(x),\rho(y)\rangle=G\). Consequently all the matrix whiskers are images of free words, and the matrix trajectory determines the corresponding lifted values modulo \(\ker\rho\). The required terminal equalities in \(F(x,y)\) remain unresolved by this computation.

## Exhaustion

The [checker](../numerics/e05_native_quotient.py) regenerates the integer rows using the E01 constants, keeps the eight E01 residual orders, and verifies every order/mask count. A separate comparison matched all 82 exact triples of chronological order, chronological multiplier signs and terminal mask against the output of the original E01 enumerator. The computation visits the start and all six layers for each such triple. Within each layer one state represents each distinct ordered pair of classes. Each transition consults the oriented class of the donor or its inverse, preserves the other coordinate, and retains all resulting states. A single predecessor per state suffices to recover a path since the possible suffixes depend only on the current state and the remaining signed labels.

| Order | \(++\) surviving | \(--\) surviving | Excluded |
| --- | ---: | ---: | ---: |
| AAABBA | 12 | 0 | 0 |
| AABAAB | 8 | 2 | 0 |
| AABBAA | 12 | 0 | 0 |
| ABAABA | 8 | 2 | 0 |
| ABABAB | 6 | 2 | 0 |
| ABBAAA | 12 | 0 | 0 |
| BAABAA | 8 | 2 | 0 |
| BABABA | 6 | 2 | 0 |
| **Total** | **72** | **10** | **0** |

Enumerating the determinant-one matrices gave 1,320 elements. Right multiplication by \(\rho(x),\rho(y)\) from \(I\) reached that same set. Enumerating conjugation orbits gave 15 classes. The 225 ordered table entries, with donor orientation supplied at lookup, contain 1,979 distinct class outputs in total. The layered state totals by depth \(0,\ldots,6\) were \(82,82,786,6016,13214,16282,17306\), for 53,768 including the 82 starts. There were 383,256 visits to successor classes. Constructing the products table required 19,800 multiplications. The instrumented count was 62,999, including matrix evaluation in E05, generation, orbit partition, table construction and example replay. The separate reused E02 image comparison performs 132 more multiplications. The Python 3.10.0 run took 0.140 s elapsed, peaked at 19.22 MiB process RSS and printed 5,921 bytes. All requested caps held.

## One based quotient path

The chronological row is \(A_+B_-A_+B_-A_+B_-\) with mask \((-,-)\). Each row gives the relative whisker \(g\) in the right product \(a\,g b^e g^{-1}\) and the actual resulting ordered entries in \(G\). The last column identifies the corresponding ordered classes by zero-based indices, using the lexicographic order of their least matrix tuples as in the checker.

| Move | \(g\) | \(A\) | \(B\) | Classes |
| --- | --- | --- | --- | --- |
| Start |  | \((1,0,0,1)\) | \((9,5,3,3)\) | \((13,1)\) |
| \(A_+\) | \((0,1,10,0)\) | \((3,8,6,9)\) | \((9,5,3,3)\) | \((1,1)\) |
| \(B_-\) | \((0,1,10,5)\) | \((3,8,6,9)\) | \((8,7,8,3)\) | \((1,0)\) |
| \(A_+\) | \((0,1,10,4)\) | \((0,4,8,0)\) | \((8,7,8,3)\) | \((0,0)\) |
| \(B_-\) | \((0,2,5,2)\) | \((0,4,8,0)\) | \((0,7,3,0)\) | \((0,0)\) |
| \(A_+\) | \((0,4,8,0)\) | \((1,0,0,1)\) | \((0,7,3,0)\) | \((13,0)\) |
| \(B_-\) | \((0,1,10,0)\) | \((1,0,0,1)\) | \((0,7,3,0)\) | \((13,0)\) |

The ending \(B\) equals \(t\,\rho(V)^{-1}t^{-1}\) for \(t=(2,7,4,9)\), and the ending \(A\) equals \(I=\rho(H)^{-1}\). Reversing the six moves with the same whiskers and opposite signs restored the exact based start. These matrix whiskers were chosen for this quotient illustration. The held-slot exclusion and inherited six-product lower bound for the tag-168 middle still apply. E05 supplies neither a longer lower bound through the two frozen arms nor a ten-product certificate.
