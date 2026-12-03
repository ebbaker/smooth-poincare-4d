# CERT E56 · Independent replay of the eight partial-group spectra

3 December 2026 (UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. The E56 packet specifies gpt-6.2-astra/ultra leadership and gpt-6.2-sol/ultra bounded execution. Codex/GPT-6 identifies the session. Actual serving variant, effort and tier are unavailable. Computation uses checkout cf64966eb4d2a835fc98a1dacf6ff0387a61a717 and the pinned E47 and E53 working-tree receipts. [Frozen request](../research-progress/handoffs/REQUEST_CERT_E56_PARTIAL_GROUP_SPECTRA_REPLAY_20261202.md) · [Executable](../numerics/e56_partial_group_spectra_replay.py) · [Locked receipt](../numerics/e56_partial_group_spectra_replay_receipt.json)

For six exact mounts, no automorphism of the common partial group carries the signed conjugacy class of the native partner $U$ to that of the control partner $V$. This excludes a diffeomorphism matching the remaining attaching circles for those particular partial splits, even if it moves the mounted belt. The tested spectra agree for native tag 182 and E31 tag 81 at every prescribed prime, leaving the arbitrary-automorphism comparison open in those two cases.

## Automorphism test

Write $Q_H=F(x,y)/\langle\!\langle H\rangle\!\rangle$ and $\overline W$ for the image of a word $W$ in $Q_H$. For $G=\mathrm{SL}_2(\mathbb F_p)$ the histogram has one bin for each $r\in\mathbb F_p$, with multiplicity

$$
N_{H,W,p}(r)=\#\{\phi\in\operatorname{Hom}(Q_H,G):\operatorname{tr}(\phi(\overline W))=r\}.
$$

Precomposition by any automorphism of $Q_H$ is a bijection of the entire finite set $\operatorname{Hom}(Q_H,G)$. It therefore preserves this histogram. Conjugating the word preserves each individual trace, and inversion does as well because a determinant-one matrix and its inverse have the same trace. If $\alpha(\overline U)$ is conjugate to $\overline V$ or its inverse for some $\alpha\in\operatorname{Aut}(Q_H)$, then the two histograms agree bin by bin. A single representation with unequal traces can be paired with another representation under $\alpha$, so only an inequality for the full census gives this obstruction.

## Census and verification

Replay independently checked all 4,636 elementary operations across the 32 forward and inverse ledgers from literal P1 or E31 and P4. For E47 this compares every ordered word state. For E53 it recomputes the compact trace of intermediate states and verifies its SHA-256. Every lift and inverse composition is checked on the two free generators, and the resulting endpoints give the exact displayed $H,U,V$. The E31 start was checked against the terminal state of the original ledger. The longest input word has 141 letters. [Native E47 receipt](../numerics/e47_realized_partners_receipt.json) · [Changed-source E53 receipt](../numerics/e53_prefix_mounts_receipt.json)

For each $p$, filter all $p^4$ matrix entries by determinant one. Partition the resulting $\mathrm{SL}_2$ elements by trace among nonscalars and by actual matrix among scalars. Every nonscalar $2\times2$ matrix has a cyclic vector, so its degree-two characteristic polynomial gives its $\mathrm{GL}_2$ conjugacy class. Choose the lexicographically last matrix in each class and use the directly counted class size as its weight. Independently check each nonscalar weight by counting invertible matrices $aI+bX$ with $a,b\in\mathbb F_p$. A cyclic vector guarantees that the centralizer algebra of $X$ consists exactly of these matrices. The orbit weight equals $|\mathrm{GL}_2|$ divided by that invertible centralizer count. For a scalar the centralizer is all of $\mathrm{GL}_2$ and the weight is one. This includes the single scalar at $p=2$ and the nonscalar repeated-eigenvalue classes.

For each representative $X$ test every $Y\in\mathrm{SL}_2$. Any simultaneous conjugation taking $X$ to another class member gives a bijection on the entire list of $Y$ and preserves the equation $H(X,Y)=I$ and both traces. Thus the weighted count is over all ordered generator pairs, including reducible and nonsurjective representations. The orbit sizes sum to $|\mathrm{SL}_2|$ and the corresponding weighted pair count is $|\mathrm{SL}_2|^2$, checked at every prime. With $H=I$ the two trace totals both equal the counted number of homomorphisms. The script checks the first contributing pair of each mount and prime directly on all three literal based words, independently of the cyclic-word and syllable-power evaluation in the main sweep.

At $p=2$ and $p=3$ a separate direct enumeration of all 36 and 576 uncompressed pairs agrees with the weighted calculation for the actual native tag 168 and four synthetic controls. Taking $H=y$, the $x$ histogram agrees with both $yX$ and $yXY$, checking inverse cosets and signed conjugation. Taking $H=xyXY$, the $x$ and $y$ histograms agree under the generator swap of the quotient. The altered $x^2$ partner in $Q_y$ shares the $x$ histogram at $p=2$ but separates at $p=3$, where the two histograms in trace order are $(6,9,9)$ and $(0,6,18)$.

| Source and held tag | First separating prime | $\lvert\operatorname{Hom}(Q_H,\mathrm{SL}_2(\mathbb F_p))\rvert$ | First differing trace | $U$ count | $V$ count |
| --- | ---: | ---: | ---: | ---: | ---: |
| P1, 168/1 | 11 | 5,280 | 0 | 1,430 | 4,070 |
| P1, 219/1 | 11 | 6,600 | 0 | 110 | 2,750 |
| P1, 182/0 | Equal through 17 | 4,896 at 17 | — | — | — |
| E31, 34/1 | 7 | 2,016 | 0 | 1,722 | 378 |
| E31, 81/1 | Equal through 17 | 24,480 at 17 | — | — | — |
| E31, 876/0 | 7 | 1,344 | 0 | 1,050 | 378 |
| E31, 972/0 | 7 | 1,344 | 0 | 1,050 | 378 |
| E31, 1567/1 | 7 | 3,360 | 0 | 1,050 | 378 |

The shared campaign visits 146,946 distinct $(p,X\text{ class},Y)$ nodes and makes 352,224 mount evaluations. It stops each mount at its first complete separating field and otherwise finishes all seven prescribed primes. The separate direct controls add 612 raw pairs. The Python 3.10.0 run takes 3.521 seconds. After locking E56, comparison with E55 matches all eight literal triples, all 40 complete field histograms and homomorphism totals, all 71 orbit weights and every first differing bin. The two programs use different chosen representatives. [Canonical E55 receipt](../numerics/e55_partial_group_spectra_receipt.json)

## Geometric scope

In each tested split, attach the named $H$ handle first to the oriented five-dimensional $0,1$ body on both sides. The resulting partial fillings $W_L,W_R$ have outgoing four-dimensional boundaries $N_L,N_R$. Circle surgery on the initial boundary removes a codimension-three tube and glues $D^2\times S^2$. Removing the tube leaves the fundamental group unchanged by general position for loops and homotopies, and the new cap kills the longitude $H$. Thus the two chosen markings identify $\pi_1(N_L)$ and $\pi_1(N_R)$ with $Q_H$. The remaining attaching curves represent the images of the respective based partners, with the basepoint affecting only conjugacy. [Partial handle construction and markings](../../08_last_circle_proof/03_smooth_handle_cancellation/02_signed_presentation_bridge/reviews/E16_PARTIAL_HANDLE_REPLAY_20261202.md#the-outgoing-circle-and-the-second-framing)

Any partial-piece diffeomorphism restricts to the boundary and induces an isomorphism of these fundamental groups. Under the two chosen identifications with $Q_H$ this is an automorphism up to inner automorphism, with no restriction from the mounted belt. If that boundary map carries the two attaching cores to one another up to ambient isotopy and orientation, their group elements are carried to signed conjugates. The same holds for a map carrying the attaching tubes as subsets, since an isomorphism of the infinite cyclic groups of the tubes sends a generator to a generator with either sign. The unequal spectra therefore exclude this comparison even for belt-moving maps and before considering the framing. The argument also applies to boundary diffeomorphisms matching the indicated attachments.

A diffeomorphism comparing the completed fillings by carrying the designated partial subbody and the corresponding last-handle interface would induce the prohibited boundary comparison at each of the six mounts. A diffeomorphism carrying the partial subbody to a different intermediate split need not compare those interfaces or those partner classes. The census imposes no obstruction to such a diffeomorphism or to an identification of the completed fillings on its own terms.

~~~sh
python3 -B papers/investigations-2/05_certificates/numerics/e56_partial_group_spectra_replay.py
~~~

| Pinned item | SHA-256 |
| --- | --- |
| E56 request | 698c29a110ba6c91c1e095aa36575869f44c629dd2958e081c95c25b72e03a57 |
| E47 receipt | 969b46b6d7ede64764dff8640c78a951aa507e37a22fc38aeae0a405f13490c6 |
| E53 receipt | 851fb8d7bc508e51f0138a2737c2f70bafce67f32967feb26e8642df8b54ce81 |
| E31 literal ledger | 6423dbf82e12ddd19e338211f95332da531eb030130d07e6f89ae0b2452dd63f |
| E56 executable | b57835ed3d57d96a74398d14676998d9cbb577f0bf88a1a46c6e21bf9204e62a |
| E56 locked receipt | 95ef0bb00526796cf4e5f9f987b797cecbbb01be623054282eff224506560bf4 |
| E55 compared receipt | f5ad1b16f621651c8f52cd65cafcedee0a9e9ecf2e343b260abc8682fb84a36f |
