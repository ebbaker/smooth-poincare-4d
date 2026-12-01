# E125 · The two remaining unit pairs at \(U_0\)

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex
on baseline 726be8d. Actual serving model and effort were unavailable.
Use the oriented smooth regular three-sphere of signed #75 at the
128-crossing row-1 nested corner-13 B endpoint, with raw printed
component arrows and the inherited ordinary-precision qualification
on the exterior identification. The units here mean absolute algebraic
linking one on this fixed chart. [Raw chart](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json)

Every smooth transverse spanning disk for $U_0$ disjoint from $U_1$
and $R=U_2$ meets each of $m$ and $\gamma_u$ at least three times.
For each target curve this bound already holds in its quartet with
the three original dots. It applies in the full six-component diagram
even when intersections with the two other framed curves are allowed.

## Relative meridian comparisons

A disk for $U_0$ clearing both other dots and meeting a target $T$
once yields an ambient isotopy relative to those dots and $T$.
Shrink the disk boundary around its transverse hit to put $U_0$
on a small normal meridian of $T$. Here the raw crossing signs give
$\operatorname{lk}(U_0,T)=+1$ for both $T=m$ and $T=\gamma_u$.
The candidate quartet would therefore be the positive meridian
extension of the actual triple $(U_1,R,T)$. For that extension
keep the actual triple group and adjoin $e_{U_0}$ with relation
$[e_{U_0},\mu_T]=1$. The local punctured sphere and Hopf exterior
give this presentation by van Kampen, as in the [E123 derivation](E123_BOTH_DOTS.md#relative-meridian-control).
Use the positive meridian of the newly added oriented component for
$e_{U_0}$ and the outgoing arc at the stated undercrossing for $\mu_T$.

| Target $T$ | Field | Character on the positive meridians $(U_0,U_1,R,T)$ | Arc for $\mu_T$ in the deletion |
| --- | --- | --- | ---: |
| $m$ | $\mathbb F_5$ | $(2,2,2,4)$ | 46 |
| $\gamma_u$ | $\mathbb F_3$ | $(-1,+1,-1,+1)$ | 127 |

Each character factors through the abelianization of both marked
groups. Any ambient identification preserving the labeled component
arrows preserves this character. Replacing the target-meridian basing
conjugates its element, equivalent to changing the basing of the added
generator by the same conjugation. The marked twist therefore compares
the same local coefficient system on the two candidate exteriors.

The signed reader deletes the two unwanted framed components on each
actual quartet and then deletes $U_0$ separately for its control.
Every remaining undercrossing gives one Wirtinger relation. The
base deletion for $m$ has 61 crossings and that for $\gamma_u$ has
20. The control adds one generator and one relation to each.
The reader follows the signed attaching words at the stated character
and checks $\partial_1\partial_2=0$ on every column.

| Target | Presentation | Generators | Rank of $\partial_1$ | Rank of $\partial_2$ | $\dim H_1$ |
| --- | --- | ---: | ---: | ---: | ---: |
| $m$ | Actual quartet | 98 | 1 | 96 | 1 |
| $m$ | Meridian extension | 62 | 1 | 61 | 0 |
| $\gamma_u$ | Actual quartet | 37 | 1 | 33 | 3 |
| $\gamma_u$ | Meridian extension | 21 | 1 | 18 | 2 |

In each row pair the different twisted dimensions exclude the
relative meridian identification. The two signed linking values
force odd geometric counts. Together the character and parity
arguments give the stated three-hit lower bounds.

## Scope on the unchanged dotted chart

The original framed-to-dotted linking matrix has five unit entries.
The two tests above exclude the $U_0$ entries for $m$ and $\gamma_u$.
E123 excludes the $R$ entry for $\gamma_u$. The earlier keychain
comparison excludes the entries at $U_0$ and $U_1$ for $\gamma_\ell$
even when the third dot is omitted. All positions of algebraic
linking zero have even transverse count. Thus no originally dotted
spanning disk clearing the other two dotted circles certifies a
one-passage first cancellation with any original framed attaching
curve on this unchanged chart. The result ranges over arbitrary
spanning disks with the specified clearances. Slides, changed
pairings and handle presentations are separate geometric questions.
[E123](E123_BOTH_DOTS.md) · [Lower-saddle proof](../02_standard_sphere_recognition/notes/codex/SSR_E03_LOWER_ONE_PASSAGE_20261130.md)

The [replay](../numerics/e125_other_unit_pairs.py) uses the pinned raw
chart and the E123 signed reader. The [receipt](../numerics/e125_other_unit_pairs.json)
contains each exact relator list, the boundary matrices and the pivot
arc lists. Receipt SHA-256
0b388c7ca2a5834139445e0e7d2effeca89ecaf224771b90bb7fbe3887838fcb.
