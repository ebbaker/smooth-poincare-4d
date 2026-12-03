# CERT E52 · Independent replay of the three held mounts

3 December 2026 (UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen packet specifies gpt-6.2-astra/ultra leadership and gpt-6.2-sol/ultra bounded execution. Codex/GPT-6 identifies the session. Actual serving variant, reviewer effort and tier are unavailable. Checkout cf64966eb4d2a835fc98a1dacf6ff0387a61a717 and the locked E47 working-tree input. [Request](../research-progress/handoffs/REQUEST_CERT_E52_HELD_MOUNT_REPLAY_20261202.md) · [Executable](../numerics/e52_held_mount_replay.py) · [Locked receipt](../numerics/e52_held_mount_replay_receipt.json)

All three exact E47 mounts fail signed partner conjugacy in the quotient by their common held word. A finite trace witness separates each pair, and each held word has trivial signed stabilizer in $\operatorname{Out}(F_2)$. As a result, an arbitrarily long block that keeps the named relator held cannot splice either leg to the other at any of these three realized mounts, including changes by the compatible signed basis stabilizers. The result applies to these particular based partners and their held classes. Other realizations of the two-ended surfaces and routes that change the held relator are separate questions. [E47 mounts and elementary ledgers](../numerics/e47_realized_partners_receipt.json)

## Literal mount replay

The three mounts use E45 rows 168/slot 1, 219/slot 1 and 182/slot 0. The replay independently reduced the exact E45 products of conjugates recorded by E47 and checked their original oriented boundary words and whiskers. It checked each common basis lift and its inverse on both generators, recovered the literal P1 source, and applied the recorded permutation and orientation mask to literal P4. The reverse two-update schedules have reversed slot order and negated multiplier signs. For each expanded product, tracking whether a live relator is temporarily inverted yields the signed abelian addition in that schedule. Separately evaluating the based multiplier from its stated whisker and live partner reproduces the based product at the end of each expanded block.

Every elementary step reproduced the recorded ordered pair and the based peaks. In each tag the raw forward legs start at literal P1 and P4, reach the pairs with the exact displayed $H,U,V$, and the two inverse ledgers recover the corresponding literal endpoints. Across three mounts and four ledgers per mount this is 1,568 elementary operations. Each ledger has two mixed right products. [E45 witness receipt](../numerics/e45_control_middle_replay_receipt.json)

| Tag and held slot | $[H]$ | $[U]=[V]$ | $\det([H],[U])$ | Left / right / inverse left / inverse right steps |
| --- | --- | --- | ---: | --- |
| 168/1 | $(1,-3)$ | $(-1,2)$ | $-1$ | 217 / 22 / 221 / 26 |
| 219/1 | $(-1,3)$ | $(-1,4)$ | $-1$ | 162 / 103 / 166 / 107 |
| 182/0 | $(0,1)$ | $(-1,3)$ | $1$ | 170 / 98 / 174 / 102 |

In the fixed basis these independent exponent vectors preclude one further held product even after independently signing the two partners. More generally, a held block has net signed coefficient of $[H]$ equal to zero, by expressing the partner exponents in the basis $([H],[U])$. In $Q_H=F_2/\langle\!\langle H\rangle\!\rangle$, every whiskered held factor is trivial. The remaining operations preserve signed conjugacy of the partner. If a relative basis map preserves the signed held class it descends to $Q_H$, where its image of $U$ must be conjugate up to sign to $V$. Conversely, such an equality in $Q_H$ means the adjusted difference of based words is in the ordinary normal closure of $H$. To realize a positive case one would express that difference as an explicit product of signed conjugates and replay the moves on the two actual words.

## Signed stabilizers

For each mount use the basis $(a,t)$ whose abelian rows are $[H],[U]$. An exact Nielsen lift and its inverse give normalized exponent vectors $[H]=(1,0)$ and $[U]=[V]=(0,1)$. The stabilizer of the signed free conjugacy class of $H$ must preserve the primitive line through $[a]$. By the rank-two kernel theorem each possible outer lift has representative

$$
a\mapsto a^\eta,\qquad t\mapsto a^j t^\delta,\qquad
\eta,\delta\in\{1,-1\},\quad j\in\mathbb Z.
$$

Here $\eta$ is also the target orientation of $H$. For a cyclically reduced normalized word, record the traversal sign of each stable edge $t^{\pm1}$ and the exponent $q$ of $a$ between that edge and the next. The lift multiplies stable signs by $\delta$. Its turn is $\eta q+j$ on two originally positive edges, $\eta q-j$ on two originally negative edges, and $\eta q$ at a mixed turn. In particular any nonzero mixed turn stays nonzero, so the stable-letter cycle is preserved. [Rank-two kernel statement](../../08_last_circle_proof/03_smooth_handle_cancellation/02_signed_presentation_bridge/reviews/E06_ONE_PRODUCT_REPLAY_20261202.md#abelianization-and-the-target-length)

Each of the three source cycles has a same-sign adjacent pair. An alignment with a rotation of the oriented target cycle fixes $j$ using that pair. For each sign pair and both target orientations, run through every stable-letter phase, require the stable sign sequence, and test the resulting integral lift by literal substitution and oriented cyclic equality. The stable phase counts per orientation are 12, 16 and 6, giving 96, 128 and 48 phase/sign comparisons. They produce 2, 1 and 2 distinct lifts requiring literal conjugacy checks. Only $(\eta,\delta,j)=(1,1,0)$ passes for each mount. Since a common inner map changes $U$ by a conjugation in the quotient as well, the identity comparison covers the full compatible signed stabilizer.

## Finite images and canonical comparison

Evaluate the exact words in $\mathrm{SL}_2(\mathbb F_p)$. For $x$ take scalar classes and one companion matrix for every trace. A nonscalar determinant-one matrix in dimension two has a cyclic vector, so it is $\mathrm{GL}_2$-conjugate to the fixed companion matrix for its characteristic polynomial. For each such $x$ the search includes every determinant-one $y$. Simultaneous $\mathrm{GL}_2$ conjugation preserves $H=I$ and traces. The executable sweeps primes in increasing order across the frozen mount order. It finds a witness at each mount before reaching the global bound. At a witness the image of $H$ is exactly $I$ and the images of $U,V$ have unequal traces. Conjugation and inversion preserve trace in $\mathrm{SL}_2$, so this rejects both partner orientations.

| Tag and slot | $p$ | Image of $x$ | Image of $y$ | Image of $U$ | Image of $V$ | Traces |
| --- | ---: | --- | --- | --- | --- | --- |
| 168/1 | 11 | $\left(\begin{smallmatrix}2&10\\1&0\end{smallmatrix}\right)$ | $\left(\begin{smallmatrix}1&3\\0&1\end{smallmatrix}\right)$ | $\left(\begin{smallmatrix}3&8\\6&9\end{smallmatrix}\right)$ | $\left(\begin{smallmatrix}1&10\\2&10\end{smallmatrix}\right)$ | $(1,0)$ |
| 219/1 | 11 | $\left(\begin{smallmatrix}2&10\\1&0\end{smallmatrix}\right)$ | $\left(\begin{smallmatrix}1&2\\9&8\end{smallmatrix}\right)$ | $\left(\begin{smallmatrix}4&7\\8&6\end{smallmatrix}\right)$ | $\left(\begin{smallmatrix}10&7\\6&1\end{smallmatrix}\right)$ | $(10,0)$ |
| 182/0 | 5 | $\left(\begin{smallmatrix}1&4\\1&0\end{smallmatrix}\right)$ | $\left(\begin{smallmatrix}1&1\\1&2\end{smallmatrix}\right)$ | $\left(\begin{smallmatrix}4&4\\1&0\end{smallmatrix}\right)$ | $\left(\begin{smallmatrix}2&1\\2&4\end{smallmatrix}\right)$ | $(4,1)$ |

The independent run tests 19,415 matrix pairs. It exhausts primes 2, 3, 5 and 7 for tags 168 and 219 and primes 2 and 3 for tag 182. It stops each mount at the listed first witness. The E52 receipt was locked before examining the E51 outcomes. Exact words, raw basis alignments, determinants, signed stabilizers, phase counts and the counts of $H=I$ representations on completed fields agree. E51 and E52 reach the same prime and trace pair for each mount with different generator matrices and search order. A third matrix multiplication routine independently re-evaluated all six witness triples and both generator determinants in each case. [Canonical E51 receipt](../numerics/e51_held_mount_receipt.json)

~~~sh
python3 -B papers/investigations-2/05_certificates/numerics/e52_held_mount_replay.py --mounts papers/investigations-2/05_certificates/numerics/e47_realized_partners_receipt.json
~~~

| Pinned item | SHA-256 |
| --- | --- |
| E52 request | 7ebb0c2ae69c34cbf403871cb64af908fd24431bd31689657f4058d6a40a0022 |
| E47 receipt | 969b46b6d7ede64764dff8640c78a951aa507e37a22fc38aeae0a405f13490c6 |
| E45 receipt | 3ef9fee712a9e6437fd42f6c05ed7b35a468061b8493568966b39b6df4f11931 |
| E52 executable | d332eedebd1dd6b2c0ce64ec759ad9907e223a8287d5042e292aedb51cb6cb2b |
| E52 locked receipt | 02e19950f063ab6884e3e4a38b50014d6754079b404a34bb86ca33af05f1bb34 |
| E51 compared receipt | bafc9887ce31280e3a3584b42629dafc9f10613b4ee6600ee3e9269eea8b363f |
