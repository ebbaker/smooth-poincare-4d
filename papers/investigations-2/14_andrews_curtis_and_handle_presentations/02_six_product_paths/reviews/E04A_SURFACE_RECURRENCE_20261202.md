# ACS E04a · Independent review of the oriented-surface recurrence

3 December 2026 UTC. Prepared for Edward B. Baker III with OpenAI Codex assistance. Checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0`. The request records selected lead `gpt-6.2-astra`/ultra and bounded executor configuration `gpt-6.2-sol`/ultra. The runtime identifies Codex/GPT-6. Actual served variant, effort and tier are unavailable. I did not author the E06 or E07 method. I read the [frozen E07 request](../research-progress/handoffs/REQUEST_CERT_E07_ORIENTED_SURFACES_20261202.md) at SHA-256 `1b80eab86e1c08663977fb219397debfa7a590370f26cea94c989319234f93d6` and the [E06 weight program](../numerics/e06_pants_weights.py) at `f6cdc58ead742e7e05589f8dfcfd157dc69774bbeea25ec133713f7cbeb22ba0`. The [E02 intake](../notes/E02_NATIVE_INTAKE_20261202.md) fixes the tag-168 based words and their receipt identity.

The cut recurrence is sound and complete for the prescribed oriented, degree-one boundary circles and the componentwise negative Euler budget. A nonannular cut can charge one unit because a disk component cannot result from the allowed same-boundary cut, and an opposite-boundary cut producing a disk is the annular exception. Independently, every E06 signed residual has a necessary degree-one surface of cost at most four. The braid-family failure at that budget therefore exhausts the 82 schedules left by E01. [E01 classification](../notes/E01_SIGNED_ROWS_20261202.md) · [E06 calculation](../notes/E06_PANTS_WEIGHTS_20261202.md)

## Normalized boundary data and cost

Let $S$ be a possibly disconnected compact oriented surface mapping to the two-petal rose, with one boundary circle for each listed oriented word. Use $D(S)=\sum_C\max(0,-\chi(C))$ over its connected components $C$. Closed components can be discarded. A trivial boundary circle can be capped by an extending disk, increasing the affected Euler characteristic by one and reducing the cost or keeping it fixed. Any closed component created by capping can again be discarded. Conversely, restore each specified trivial circle with a separate mapped disk of cost zero. Adjusting boundary parametrizations by free homotopy uses collars. This leaves a multiset of nonempty oriented cyclic necklaces. Rotation, permutation and cyclic reduction preserve this surface problem, with the boundary traversals retaining their orientations.

The cost must be componentwise before normalizing. A once-punctured torus mapping its boundary to `xyXY` together with a separate disk carrying a trivial circle has total Euler characteristic zero. The stipulated commutator boundary cannot occur at cost zero because after filling the trivial circle it would require a single nontrivial boundary on an annulus, the only allowed zero-cost component with nontrivial boundary. With $b$ nontrivial circles, the normalized surface has $D(S)=-\chi(S)=2G+b-2c$, where $G$ is the sum of the genera and $c$ the number of components. Thus $D(S)\equiv b\pmod 2$. A budget is an upper bound, so one can round it down to that parity. At budget zero the test is exactly decomposition of the oriented multiset into inverse pairs, including the empty multiset.

## Why the fixed first letter suffices

Give each normalized boundary its chosen cyclic word as a representative loop. In the open rose edge containing the selected letter, make the map transverse to a regular interior point, relative to the boundary parametrizations. A piecewise-linear perturbation over a small interval in that edge suffices. Its preimage is a properly embedded one-manifold near that point. The component through the selected boundary occurrence is a proper arc, since that occurrence is a boundary point of the preimage. Coorienting the arc by the orientation of the edge gives opposite boundary crossing signs at its two ends. The other end therefore lies at one of the inverse letters tested by the recurrence. Circular preimage components do not affect this argument.

| Placement of the matched inverse | Words after cutting | Effect on admissible cost |
| --- | --- | --- |
| Same circle, rotated to $a s a^{-1}t$ | $s$ and $t$ | Cutting raises $\chi$ by one. Both new arcs are nonempty freely reduced words because the original circle was cyclically reduced. Neither new boundary can lie on a disk. The affected negative cost drops by one. |
| Different circles, rotated to $a s$ and $a^{-1}t$, with $[st]\ne 1$ | $st$ | A proper arc joining different boundary circles is nonseparating. The affected component is still connected after cutting, its Euler characteristic rises by one and its new boundary is nontrivial. The negative cost drops by one. |
| Different circles with $[st]=1$ | Delete the two circles | Their necklaces are mutually inverse. Complete the cut by a disk cap on the trivial merged boundary and discard any resulting closed component, at cost no greater than before. |

In the table, $[st]$ denotes the element of the free group. Orient every cut boundary by its induced boundary orientation. The original remaining arcs are followed in their original directions, and the cut segments map to the regular point. The half-edges adjacent to a cut cancel up to boundary free homotopy, giving the listed words. A proper arc with endpoints on different boundary circles is nonseparating because either endpoint circle, with just its one endpoint removed, connects the two local sides of the cut. In the same-circle case, every newly affected component has at least one of the two new boundaries, so the nonempty reduced arcs rule out a resulting disk in every component. For the inverse-pair case a second proof of valid deletion is to glue the two inverse circles of the given surface along an orientation-reversing homeomorphism, adjusting first through conjugacy collars. Euler characteristic is preserved before discarding any resulting closed component. This argument also covers a pair that was part of a larger component.

For sufficiency, reverse a nonannular move by attaching a mapped pair of pants. The attaching relation is $a s a^{-1}t$ as a product of the indicated conjugates for a split, or $(a s)(a^{-1}t)$ as a product of the indicated words for a merge. With the displayed orientation convention the new pants attach along oppositely oriented cuffs, after free homotopy. Gluing along circles preserves the sum of Euler characteristics and the pants contribute $-1$. The attached components have nontrivial boundaries and nonpositive Euler characteristic, so the componentwise cost increases by one. An inverse-pair deletion is reversed by adding a mapped annulus of cost zero. This proves both implications by induction. Every step removes at least two input letters before further reductions, so the set of possible descendants is finite without a whisker-length bound.

## Why the weighted pants give necessary degree-one tests

At a product $R'=R g S^\varepsilon g^{-1}$ use cuffs representing $R'$, $(g S^\varepsilon g^{-1})^{-1}$, and $R^{-1}$ in that order. Their product is exactly the identity, and their signed formal boundary is $R'-R-\varepsilon S$. For a terminal sign mask $(\alpha,\beta)$, assign coefficient $t$ to terminal $A$ and $\beta$ to terminal $B$. The formal sum of weighted pant boundaries is
\[
tA_6+\beta B_6-\alpha tA_0-B_0.
\]
Under the terminal conjugacy equations this represents $V-U$. The $H$ cuffs cancel even when $\alpha=-1$, because the terminal $A$ loop then carries inverse $H$ orientation. Likewise, terminal $B$ with $\beta=-1$ acquires positive $V$ orientation after weighting. For denominator $d$, take $d|w_j|$ copies of the $j$th pants, reversing their orientations for negative $w_j$, and glue pairs of opposite cuffs. All remaining cuffs can be taken individually with degree one, since gluing identifies whole circles and never combines unglued circles into a multiple cover. There are $d$ copies of each of $V,U^{-1}$. Every surviving component comes from one or more pants, and discarding closed components can only lower the cost. The surface therefore has cost at most $d\sum_j|w_j|$.

I independently enumerated the depth-six integer rows and solved the two coefficient systems by pivoting on the six newly created formal symbols in the $8\times6$ cuff matrix. For the rational minimum I evaluated the affine zeros. For the integer minimum I evaluated their floors and ceilings, which suffice by convexity and coercivity of the sum of absolute values. The 260 row passes, E01's filters, and 82 residual schedules give the following paired minima.

| Rational minimum | Integer minimum | Schedules |
| ---: | ---: | ---: |
| 2 | 2 | 36 |
| 2 | 4 | 4 |
| 3 | 4 | 8 |
| 4 | 4 | 34 |

Each of the eight cost-three schedules has unique rational minimizer $t=\pm\tfrac12$ and $C(0)=4$. Thus failure at degree one and budget four excludes even those schedules. If the degree-one budget-two test succeeds, two separate copies meet degree two and budget six. A degree-one failure at two excludes the 36 schedules with an integer minimum of two. The four `ABAABA` schedules with mask `++`, signs `---+++`, `--+-++`, `++-+--`, `+++---` and rational cost two instead require degree two at budget four. Their rational minima are unique and half-integer. A budget-six failure would also exclude these four and the eight cost-three cases. A budget-six success leaves the smaller doubled budget-four question open. For a future test of that group, budget four at degree two is the direct discriminating input.

For either specimen the nonzero common exponent row $[V]=[U]$ forces each component to carry an equal number of $V$ and $U^{-1}$ circles. Thus a one-copy surface is connected after discarding closed components. At two copies a disconnected surface must split into two one-copy surfaces. On a specimen with a degree-one budget-two failure, each such component costs at least four, so a degree-two budget-six success must be a connected genus-at-most-two surface with four boundary circles. The recurrence allows disconnected surfaces throughout, which is necessary for the general gluing argument.

## Independent replay of the requested specimens

I ran a separate recurrence without importing CERT code. It used the first word in length-then-lexicographic order, its first letter, minimum lexicographic rotations and exact budget-parity rounding. The positive degree-one annulus and the empty normalized control both passed. The following state and match counts are cumulative.

| Specimen | Copies of each boundary | Budget | Outcome | Expanded states | Band matches |
| --- | ---: | ---: | --- | ---: | ---: |
| Braid family | 1 | 0 | No | 3 | 0 |
| Braid family | 1 | 2 | No | 149 | 147 |
| Braid family | 1 | 4 | No | 10,701 | 12,037 |
| Native tag 168 | 1 | 0 | No | 10,702 | 12,037 |
| Native tag 168 | 1 | 2 | No | 10,811 | 12,172 |
| Native tag 168 | 1 | 4 | Yes | 12,459 | 14,053 |
| Native tag 168 | 2 | 6 | State cap | 5,000,000 | 5,800,181 |

A native degree-one witness selects the inverse endpoint at the zero-based boundary and letter indices $(0,11),(2,40),(1,39),(0,26)$ from the re-normalized state at each step, then ends at the inverse pair `XXyxy`, `XYxxY`. These are four pants and one annulus. The conditional double reached the frozen state cap and gives no independent yes/no answer. The braid double was skipped because the degree-one failure at four already excludes every residual. The verified native degree-one existence is only a necessary surface test for the corresponding schedules. The coupled six-product equations remain a separate condition.
