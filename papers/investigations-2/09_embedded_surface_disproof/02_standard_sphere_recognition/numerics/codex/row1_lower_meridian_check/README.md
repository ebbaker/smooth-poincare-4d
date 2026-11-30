# SSR-E03v · Independent lower meridian comparison

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance on checkout 797cedb6ec4af1f919236980e91f2fca82a98854. The fixed dispatch requested gpt-6.2-sol/ultra. Exact serving telemetry is unavailable. This calculation concerns the oriented lower attaching link for the specified signed #75 disk, before any handle slides. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_LOWER_MERIDIANS_20261130.md) · [Pinned inputs, matrices and counts](receipt.json) · [Independent replay](replay.py)

## A disk would give a keychain

Let $A$ be either $U_0$ or $U_1$ and let $B$ be the other. Suppose an embedded disk $D$ with boundary $A$ is disjoint from $B$ and meets $\gamma_\ell$ transversely once. First work with the sublink omitting $U_2$. Removing a small disk from $D$ at its intersection with $\gamma_\ell$ gives an annulus between $A$ and a small meridian of $\gamma_\ell$. It lies in the complement of $B$ and $\gamma_\ell$. Shrink $A$ across the annulus to that meridian. If $D$ also avoids $U_2$, this isotopy fixes $U_2$ as well.

The original lower-saddle section disk spans $\gamma_\ell$ and meets each of $A,B$ once and $U_2$ zero times. In the sublink omitting $A$, the same annulus argument puts $\gamma_\ell$ on a small meridian of $B$, relative to $B$ and, when retained, $U_2$. Extend this second isotopy ambiently relative to the fixed dots. Apply that ambient map to the meridian representing $A$ as well. Its small normal disk moves to a disk meeting the moved $\gamma_\ell$ once. The first meridian can be chosen sufficiently small that its whole image lies in a normal chart of the final $\gamma_\ell$, where it straightens to a meridian. This carries the peripheral circle during the second isotopy without requiring it to avoid the original section disk. [Saddle section and cap slots](../row1_belts/README.md)

The cap $B$ is an unknot from the archived cap movie. The pair $(B,\gamma_\ell)$ is now its standard geometric Hopf pair. In the solid torus exterior of $\gamma_\ell$, $B$ is the core and the small meridian representing $A$ is a parallel core. The ordered triple is the keychain with axis $\gamma_\ell$. If $D$ avoided $U_2$, the pure unlink lets the last two meridians lie arbitrarily close to $B$ in a ball split from $U_2$. This is the necessary four-component model. Both implications apply with either dot chosen for $A$. [Archived unlink movie](../row1_movie/stage_2.json)

## Exact independent color count

I replayed the four mixed RIII moves and the fixed lower RIII from the repaired lower chart. The result agrees on every labeled rotation, crossing sign and component arrow with the marked post-move-3 endpoint. Deleting only $U_2$ removes crossings 3, 4, 5 and 9. The replay checks both the consecutive oriented darts and the mate walks of the retained projection. [Repaired lower chart](../row1_lower_common/receipt.json) · [Signed move-3 endpoint](../row1_lower_move3/receipt.json)

Use meridian classes $(\text{transposition},\text{transposition},1,\text{transposition})$ in the order $(U_0,U_1,U_2,\gamma_\ell)$. An identity meridian on $U_2$ makes a crossing with that strand over identify the incoming and outgoing under arcs, while a crossing with $U_2$ under supplies no relation on a retained arc. This is the Fox three-color calculation after deleting $U_2$. Write the three transpositions as $s_a(x)=2a-x$ on $\mathbb F_3$. Because $s_b s_a s_b=s_{2b-a}$, a crossing with over color $b$ has the relation that its two under colors sum to $2b$. The two Wirtinger conjugation signs give the same equation since the over meridian has order two. The count includes constant colorings and counts each distinct assignment to the ordered arcs.

The keychain exterior is a twice-punctured disk times a circle, with both arm meridians commuting with the axis meridian. The split cap contributes a free meridian. In $S_3$ two transpositions commute exactly when they coincide. There are three choices for the axis, and each forces both arms to that choice. The identity class contributes one choice for the split cap.

| Input and class assignment | Fox matrix | Rank | Homomorphisms | Necessary model |
| --- | --- | ---: | ---: | ---: |
| $U_2$ identity, other meridians transpositions | $11\times11$ | 9 | 9 | 3 |
| All four meridians transpositions | $15\times15$ | 13 | 9 | 9 |

The first matrix comes from the three-component sublink. The second row is the nondistinguishing control. Standard two-component Hopf and unlink diagrams give three and nine transposition homomorphisms respectively, agreeing with their group counts. The distinguishing class closes the test at $S_3$.

## Consequence for direct cancellation

Even after omitting $U_2$, no embedded disk at either named dot meets $\gamma_\ell$ transversely once and misses the opposite dot. Since the two dots have linking number zero, any transverse one-passage disk must meet the opposite dot at least twice. Conversely, a disk disjoint from the opposite dot must meet $\gamma_\ell$ at least three times, by its odd linking number with the boundary cap. These bounds range over all such disks of the fixed lower link. The previously exhibited one-passage disks attain two against the opposite dot. The repaired $U_1$ disk with count $(0,0,3)$ also attains the three-passage bound while avoiding $U_2$. [Independent disk audit](../../../reviews/codex/SSR_E03_LOWER_DISKS_20261130.md)

From this directory, <code>python3 -B replay.py | cmp - receipt.json</code> reproduces the calculation on Python 3.10.0. It uses the earlier independent [signed rotation reader](../row1_move3_check/replay.py).
