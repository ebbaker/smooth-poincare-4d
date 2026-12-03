# ACS-E01 · Signed six-product row schedules

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen request specifies an Astra/ultra lead and a Sol/ultra executor. This helper inherited the active GPT-6 Codex route. The served variant, effort and tier are unavailable. The checkout was `fd274ac32958007de87788c1a8a3aaa609b6adc0`, with the working-tree request SHA-256 prefix `db01ca715b99`, the plan `8475c472db96` and the overview `7ac5eb43fb58`. [Frozen request](../research-progress/handoffs/REQUEST_CERT_E01_AND_ACS_E02_20261202.md) · [Plan](../research-plan/PLAN.md) · [Overview](../research-overview/OVERVIEW.md)

**Result.** Of the 16,384 schedule/mask pairs, 260 pass the integral row test. They use 22 chronological orders. The terminal masks are \((+,+)\) in 244 cases and \((-,-)\) in 16. The held-slot and two-change bounds, together with the order of the products, leave 82 cases in eight orders for each word comparison. These are 72 with \((+,+)\) and 10 with \((-,-)\).

## Integral row test

Use logical rows \(A,B\) in that order, with \(A\) the returning word \(H\). The exponent rows for the braid pair are \((1,-1),(1,0)\). They agree at the source and target, since \([H,y]\) abelianizes to zero. For native tag 168 the matching rows are \((1,-3),(-1,2)\), with logical labels \(A,B\) corresponding to native zero-based slots \(1,0\). Both matrices are unimodular. The tag-168 rows and the held comparison input were taken from the existing mount replay. [Braid computation](../../reviews/E03_SIX_PRODUCTS_REPLAY_20261202.md) · [Native replay, tag 168](../../reviews/E06_EIGHT_MOUNT_TRANSFER_20261202.md)

A signed update to one row adds the current other row multiplied by the chosen sign. Its matrix is \(A_e=\left(\begin{smallmatrix}1&e\\0&1\end{smallmatrix}\right)\) or \(B_e=\left(\begin{smallmatrix}1&0\\e&1\end{smallmatrix}\right)\). Conjugation leaves exponent rows unchanged. With chronological labels \(L_i\) and signs \(e_i\), the row endpoint is \(P R\), where \(R\) is the common exponent matrix and

$$
P=L_{6,e_6}\cdots L_{1,e_1}.
$$

Terminal conjugacy to the independently signed rows requires \(P R=\operatorname{diag}(\alpha,\beta) R\), equivalently \(P=\operatorname{diag}(\alpha,\beta)\) since \(R\) is invertible. This is sufficient for agreement of the integral rows and necessary for a word lift. Since \(\det P=1\), any surviving mask has \(\alpha=\beta\).

The [enumerator](../numerics/e01_rows.py) starts with \(P=I\) and applies each new row operation on the left. It visits all four children of every nonterminal prefix and checks all four masks at every depth-six leaf. The counts by depth are \(1,4,16,64,256,1024,4096\), for 5,461 nodes including the root and 5,460 row updates. There were 16,384 comparisons and 16,124 failures. The enumeration used no merging, pruning or symmetry reduction. The run used Python 3.10.0 and took 0.03 s elapsed. Working enumeration data consisted of the depth-six recursion, fixed-size integer matrices, counters and the 260 retained sign tuples, within the 32 MiB working-data cap. The printed assignments occupied under 1 MiB. The timing utility's clock-rate query was denied, so process peak RSS was unavailable.

## Complete sign classification

Read every order and its sign positions chronologically. The following rules give the assignments for each passing order in the table. A cyclic rotation in the rules only identifies a pattern in the enumerated output. The signs rotate with their labels. Cyclically rotating a product conjugates its row matrix by an invertible factor, so it preserves each scalar terminal mask.

| Sign rule | \((+,+)\) | \((-,-)\) |
| --- | --- | --- |
| One label | Three plus and three minus signs | None |
| Runs of four and two | The signs of each label sum to zero | None |
| Two pairs and two singles | In the cyclic form \(CC D CC D\), the signs in each \(CC\) pair are opposite, and the two \(D\) signs are opposite | The two \(D\) signs agree, and each of the four \(C\) signs is their opposite |
| Alternating labels | Repeat a length-three sign tuple twice, with exactly one sign differing from the other two in the triple | Alternate the six signs |

In the two mixed run rules \(C,D\) are distinct labels. The order table identifies the applicable rule and gives the full counts. All other orders and both mixed terminal masks have zero passing assignments. The final column uses the word-level filters below.

| Order | \(A\) count | Sign rule | \(++\) | \(--\) | Word cases after filters |
| --- | ---: | --- | ---: | ---: | ---: |
| AAAAAA | 6 | One label | 20 | 0 | 0 |
| AAAABB | 4 | Runs of four and two | 12 | 0 | 0 |
| AAABBA | 4 | Runs of four and two | 12 | 0 | 12 |
| AABAAB | 4 | Two pairs and two singles | 8 | 2 | 10 |
| AABBAA | 4 | Runs of four and two | 12 | 0 | 12 |
| AABBBB | 2 | Runs of four and two | 12 | 0 | 0 |
| ABAABA | 4 | Two pairs and two singles | 8 | 2 | 10 |
| ABABAB | 3 | Alternating labels | 6 | 2 | 8 |
| ABBAAA | 4 | Runs of four and two | 12 | 0 | 12 |
| ABBABB | 2 | Two pairs and two singles | 8 | 2 | 0 |
| ABBBBA | 2 | Runs of four and two | 12 | 0 | 0 |
| BAAAAB | 4 | Runs of four and two | 12 | 0 | 0 |
| BAABAA | 4 | Two pairs and two singles | 8 | 2 | 10 |
| BAABBB | 2 | Runs of four and two | 12 | 0 | 0 |
| BABABA | 3 | Alternating labels | 6 | 2 | 8 |
| BABBAB | 2 | Two pairs and two singles | 8 | 2 | 0 |
| BBAAAA | 4 | Runs of four and two | 12 | 0 | 0 |
| BBAABB | 2 | Runs of four and two | 12 | 0 | 0 |
| BBABBA | 2 | Two pairs and two singles | 8 | 2 | 0 |
| BBBAAB | 2 | Runs of four and two | 12 | 0 | 0 |
| BBBBAA | 2 | Runs of four and two | 12 | 0 | 0 |
| BBBBBB | 0 | One label | 20 | 0 | 0 |

| \(A\) count | \(++\) | \(+-\) | \(-+\) | \(--\) | Total row passes | Word cases after filters |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 0 | 20 | 0 | 0 | 0 | 20 | 0 |
| 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| 2 | 96 | 0 | 0 | 6 | 102 | 0 |
| 3 | 12 | 0 | 0 | 4 | 16 | 16 |
| 4 | 96 | 0 | 0 | 6 | 102 | 66 |
| 5 | 0 | 0 | 0 | 0 | 0 | 0 |
| 6 | 20 | 0 | 0 | 0 | 20 | 0 |
| Total | 244 | 0 | 0 | 16 | 260 | 82 |

The frozen B01 braid proposal \(A_+B_-A_+B_-A_+B_-\) with terminal signs \((-,-)\) is row-admissible. The sign computation imposes no condition on its six conjugators.

## Word-level filters

The inherited held distance is eight for the braid family at \(k=4\). For native tag 168 it is infinite, since the held-\(H\) quotient has distinct partner traces \(1,0\) over \(\mathbb F_{11}\), unchanged by signed rebasing. For either target, with no \(A\)-products the path is held and costs at most six. With two \(A\)-products and \(m,\ell\) partner products exterior to them, the two-change lemma gives a held path of cost at most \(m+\ell+2\le 6\). These bounds exclude 20 and 102 row-admissible pairs respectively. With six \(A\)-products the partner signed class is unchanged, which would give a held path of cost zero. This excludes another 20. [Held distance and signing](../../reviews/E03_SIX_PRODUCTS_REPLAY_20261202.md) · [Two-change lemma](../../reviews/E05_OUTER_EDGE_AND_TWO_RETURNS_20261202.md) · [Native held obstruction](../../reviews/E06_EIGHT_MOUNT_TRANSFER_20261202.md)

With four \(A\)-products in a single contiguous block, both \(B\)-products occur outside that block. The first-slot class is \([H]_{\pm}\) before and after the block, and the partner signed class is preserved through it. Thus the two exterior products can be taken with \(H\) held, with free partner rebasing if needed across the block. This excludes 12 assignments each for \(\mathrm{AAAABB},\mathrm{BAAAAB},\mathrm{BBAAAA}\). The remaining six four-\(A\) orders and both alternating orders retain their sign assignments as listed. Their free-group lift requires simultaneous endpoint equations on the shared live words. E01 completed the row classification and these filters without a word or conjugator search.
