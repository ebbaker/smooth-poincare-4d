# CERT E55 · Full trace spectra of the eight mounted partial pieces

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead gpt-6.2-astra/ultra. The bounded E packet specifies gpt-6.2-sol/ultra. Runtime identifies Codex/GPT-6. Actual serving variant, effort and tier are unavailable. Checkout `cf64966eb4d2a835fc98a1dacf6ff0387a61a717` plus the preceding signed-bridge returns. [Frozen request](../research-progress/handoffs/REQUEST_CERT_E55_PARTIAL_GROUP_SPECTRA_20261202.md) · [Executable](../numerics/e55_partial_group_spectra.py) · [Receipt](../numerics/e55_partial_group_spectra_receipt.json)

The entire representation sets separate the two attaching-circle classes under **every automorphism of the mounted group in six of the eight splits**. The affected splits are native tags 168 and 219 and E31 tags 34, 876, 972 and 1567. For native tag 182 and E31 tag 81 the two histograms agree at every frozen prime. These two splits remain unresolved by the full representation census. [E47 native mounts](../numerics/e47_realized_partners_receipt.json) · [E48 literal replay](../numerics/e48_realized_partner_replay_receipt.json) · [E53 E31 mounts](../numerics/e53_prefix_mounts_receipt.json)

## Invariant and complete weighting

Use the common based circle $H$ in each of the eight literal mounted splits, with the other circles represented by $U$ and $V$. For a fixed field, the histogram of an element $w$ of $Q_H=F(x,y)/\langle\!\langle H\rangle\!\rangle$ counts homomorphisms $\rho:Q_H\to\operatorname{SL}_2(\mathbb F_p)$ for which $\operatorname{tr}(\rho(w))$ equals each element of $\mathbb F_p$. If an automorphism $\psi$ sends $U$ to a conjugate of $V^{\pm1}$, precomposition by $\psi$ permutes the full homomorphism set, while conjugation and inversion preserve trace. The two histogram functions must then be equal. A mismatch is thus independent of a chosen basis or a chosen single representation.

A nonscalar determinant-one $2\times2$ matrix over $\mathbb F_p$ has a cyclic vector, so its $\operatorname{GL}_2(\mathbb F_p)$ conjugacy class has the companion representative with rows $(0,-1),(1,t)$ for its trace $t$. The remaining classes are singleton scalars, with only one in characteristic two. The program lists all determinant-one matrices, counts them by trace and the scalar test, and verifies the weights separately by the centralizer formula. If the nonscalar characteristic polynomial has zero, one or two distinct roots in $\mathbb F_p$, its centralizer in $\operatorname{GL}_2$ has order $p^2-1$, $p(p-1)$ or $(p-1)^2$, respectively. These are the numbers of units in the irreducible quadratic field, the repeated-root quadratic algebra, and the split product algebra. Dividing $|\operatorname{GL}_2(\mathbb F_p)|$ by the corresponding order gives the weight. The repeated-root cases are included in all characteristics.

For each representative $X$ the program tries every $Y$ in $\operatorname{SL}_2(\mathbb F_p)$. The full slice over any conjugate of $X$ is obtained by simultaneously conjugating $Y$, which preserves the value of $H=I$ and both traces. Thus every successful representative pair contributes exactly its $X$-orbit weight to each selected trace bin. The weights sum to $|\operatorname{SL}_2(\mathbb F_p)|$, and the weighted full pair enumeration sums to its square at every prime. A homomorphism contributes once, regardless of the size of its image. The literal freely reduced words, rather than a substitute relation or previously separating matrix, enter the evaluation. E55 checks the actual basis maps, their inverses, signed target choices and both two-product midpoint paths against the pinned returns, and independently replays the E31 source prefix to its literal endpoint. The receipt retains all literal triples and input hashes.

## Separated and unresolved mounts

Every completed test before the stated separating prime was equal. For the unresolved mounts the recorded homomorphism count is for the last tested prime, $17$. At each separating prime the first differing trace in residue order was $0$.

| Source | Tag / held slot | First separating prime | Homomorphisms | Multiplicities at trace zero, $U,V$ |
| --- | --- | ---: | ---: | --- |
| P1 | 168 / 1 | 11 | 5,280 | 1,430 and 4,070 |
| P1 | 219 / 1 | 11 | 6,600 | 110 and 2,750 |
| P1 | 182 / 0 | Equal through 17 | 4,896 | 306 and 306 at 17 |
| E31, E40 local | 34 / 1 | 7 | 2,016 | 1,722 and 378 |
| E31, E40 local | 81 / 1 | Equal through 17 | 24,480 | 306 and 306 at 17 |
| E31, E49 global | 876 / 0 | 7 | 1,344 | 1,050 and 378 |
| E31, E49 global | 972 / 0 | 7 | 1,344 | 1,050 and 378 |
| E31, E49 global | 1567 / 1 | 7 | 3,360 | 1,050 and 378 |

For example, in trace order $0,1,\ldots,10$ the full tag 168 histograms are

\[
\begin{aligned}
U:&\ (1430,1430,121,132,132,110,110,132,132,121,1430),\\
V:&\ (4070,110,121,132,132,110,110,132,132,121,110).
\end{aligned}
\]

The receipt stores both full histograms at every tested prime, including the preceding equal ones and both seven-prime sequences that remained equal. Its SHA-256 is `f5ad1b16f621651c8f52cd65cafcedee0a9e9ecf2e343b260abc8682fb84a36f`.

All seven primes were visited, with 146,946 distinct representative pair nodes and 352,224 actual mounted evaluations. The maximum was eight mounted evaluations at each node. At $p=17$, for example, 93,024 representative pairs account for all 23,970,816 ordered matrix pairs. Each mount stopped after its first complete separation. There was no cutoff. The longest literal input had 141 letters. Python 3.10.0 on arm64 Darwin took 5.193449 seconds. The fixture uses the closed $X=I$ slice of the already specified characteristic-two graph, with the relation $H=x$. On its six homomorphisms, the histograms of $y$, $y^{-1}$ and $xy^{-1}x^{-1}$ are all $(4,2)$, while replacing the last element by $y^3$ yields $(6,0)$. The fixture checks the equality and separation conclusions on the full slice.

## Geometric scope

The outgoing boundary of the selected first-handle partial piece has fundamental group $Q_H$. The remaining actual attaching circles represent the signed conjugacy classes of $U,V$ in this group. In a separated split, any diffeomorphism of the two chosen partial pieces that matches the two remaining core circles would induce the prohibited group automorphism in their mounted markings. This argument permits the diffeomorphism to move the assembled belt. It concerns those six particular splits and leaves a comparison of the completed fillings that changes the split open. The earlier pointwise E51 witness at native tag 182 still applies to its marked comparison even though its two full histograms agree. The census gives no arbitrary-automorphism conclusion at tags 182 or 81 and establishes no smooth sphere recognition. [Outgoing boundary and circle identification](../../08_last_circle_proof/03_smooth_handle_cancellation/02_signed_presentation_bridge/reviews/E16_PARTIAL_HANDLE_REPLAY_20261202.md) · [Earlier marked E51 result](E51_HELD_MOUNT_20261202.md)

~~~sh
python3 -B papers/investigations-2/05_certificates/numerics/e55_partial_group_spectra.py
~~~
