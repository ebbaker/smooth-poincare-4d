# The opposite-face spectator dot on signed #75

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex on `6945e9e9c890`, packet SSR-E03ct. The request specified `gpt-6.2-sol`/ultra. Exact serving telemetry is unavailable. The input is the 128-crossing postband chart on the nested corner-13 B lineage in the oriented smooth regular three-sphere. Use the inherited printed arrows, including $U_2=\partial D$, to sign the transverse punctures of the originally carried disk $D$. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_PIERCED_20261201.md) · [Chart and inverse](../row1_lower_strip/) · [Common extension of the disk](../../../notes/codex/SSR_B03_LOWER_STRIP_DISK_20261130.md)

The old $U_0$ arc $4^+\to1^-$ is on the positive face of the cut and uses only inherited material. Its opposite-face linking with the old $U_1$ arc $2^-\to3^+$ is zero for every pair of face returns, including the prescribed point-pushed return on the negative face. Each of the two resulting circles is nullhomotopic in the complement of the other considered alone. The calculation leaves open a disk relative to the simultaneous trefoil, both saddles and the other arcs in the original chart.

## Material and faces

The signs specify arrival and departure relative to the two faces of $D$. Crossing $D$ positively enters its positive side. The two punctures on each dot are consecutive in the dot's transverse incidence list. The old $U_0$ arc therefore lies on the positive face at both ends, and the old $U_1$ arc on the negative face. The replay follows each printed cycle from open-edge point to open-edge point and checks which subarc contains the saved sequence of actual rail edges.

| Material arc | Endpoints in raw printed coordinates | Visits | Rail |
| --- | --- | ---: | --- |
| $U_0$, positive face $4^+\to1^-$ | $1/3$ on $15.2\to33.0$, $2/3$ on $29.2\to35.0$ | 19 | None |
| $U_1$, negative face $2^-\to3^+$ | $1/2$ on $18.2\to5.3$, $1/3$ on $64.2\to36.0$ | 36 | None |
| $U_0$, negative face $1^-\to4^+$ | Reversed endpoint order | 27 | Full $U_0$ rail, foot 1 to foot 2 |
| $U_1$, positive face $3^+\to2^-$ | Reversed endpoint order | 14 | Full $U_1$ rail, foot 2 to foot 1 |

There are no new incidences of the rails or lower belt with this disk. The full frozen chart continues to carry 21 names, both complete feet and seam data, both positive half-twisted bands, the three cap slots, $m(+3),\gamma_u(0),\gamma_\ell(0)$ and the closing 4-handle. Its counts are $(2,2,2,1,0)$ in order $U_0,U_1,m,\gamma_u,\gamma_\ell$. [Access receipt](../row1_lower_access/receipt.json) · [Material arcs and crossings](receipt.json)

## Deck linking

Delete the framed curves and read $U_0$ in the complement of $U_1\cup U_2$. The projection of these two retained components has no self or mutual crossings. Their positive meridians $a,b$, respectively, give the free presentation. Using base paths from above the diagram, a test path crossing the projected sheet under a retained strand contributes its meridian with the signed crossing exponent. The visits of $U_0$ are $33(b^+),7(a^+),29(a^-),35(b^-)$, giving $b a a^{-1} b^{-1}$. Only level $+1$ contributes terms to the Laurent linking sum in the cyclic cover for $U_2$, and its two contributions cancel. Hence the linking with every lift of $U_1$ is zero. [Wirtinger presentation, Przytycki, Definition 3.7 and Theorem 3.9](https://arxiv.org/pdf/math/0608172#page=17)

To identify the relative closures, index chambers $B_j$ so the lift of the truncated cut disk $D_j$ separates $B_{j-1}$ from $B_j$, with positive crossings advancing the index. Take the lift of $U_0$ whose positive arc lies in $B_0$ and negative arc in $B_{-1}$. Take the lift of $U_1$ whose negative arc lies in $B_0$ and positive arc in $B_1$. The two lifts then share only $B_0$. Replace their portions in $B_{-1},B_1$ by the desired returns on $D_0,D_1$, respectively. Each change bounds a 2-chain in its own adjacent closed chamber disjoint from the other loop. Thus the deck linking at that translate equals the linking for these opposite-face closures. This argument applies to every choice of either return. Choosing the other extreme deck translate gives the same zero test for the pair whose arcs both include a rail. [Earlier chamber convention and isolated linking proof for the trefoil](../row1_dot_cover_check/README.md)

## The isolated group test

Read the reverse test by retaining $U_0,U_2$. On $U_0$, let $A,B,C$ denote the positive meridians just after the underpasses $35,33,27$, respectively. Its only self-crossing is $27^+$, with incoming $B$, outgoing $C$ and overpass $A$. Therefore $C=A^{-1}BA$. The ordered underpasses of $U_1$ are $6^+,36^-,137^-,19^+$, giving $AC^{-1}A^{-1}B=1$. In particular this calculation uses the $U_0$-over, $U_1$-under twist crossing $137^-$ in the rail complements. The word and its reverse test $ba a^{-1}b^{-1}=1$ lift to nullhomotopies in the cyclic cover in the complement of the corresponding spectator lifts. [Signed word replay](receipt.json)

It is possible to localize the isolated test to the two old closures. For example, take the lifted $U_1$ nullhomotopy disjoint from the chosen $U_0$ lift. A finite chain of chambers contains the nullhomotopy and both lifts in its interior. Embed the chain, a ball, in $S^3$. Cap the separating disk $D_0$ using the outer boundary of the subchain on its negative side, then round and move the outer cap slightly into the chain away from the lifts. The resulting sphere meets the $U_0$ lift twice at the ends of the complementary arc and separates this arc from all of the $U_1$ lift. In the $U_0$-lift knot exterior the sphere cuts along an annulus. Its core is a meridian, of infinite order in the full exterior by linking, hence the annulus group injects into the groups of both sides. Seifert–van Kampen and the normal form for an amalgam give injectivity of the group of the side containing $U_1$. Thus the selected lift of $U_1$ is already nullhomotopic there. Cap $U_0$ along the chosen return on $D_0$, rounding toward the other side, and retain this nullhomotopy. Replace the portion of $U_1$ in $B_1$ by its return on $D_1$, a homotopy disjoint from the now closed $U_0$ arc. This yields the nullhomotopy of the old negative-face closure in the complement of the old positive-face closure. Interchanging the spectator and test lifts gives the reverse implication.

This group test uses one spectator closure at a time. A nullhomotopy in the combined exterior, an embedded punctured bigon and its support relative to the full lower strip require separate arguments. The computation applies to this marked chart alone. The inherited signed drilled-exterior identification retains its ordinary-precision qualification.

## Reproduction

Run `python3 -B replay.py | cmp - receipt.json` from this directory. Python 3.10 or later and the standard library suffice. The replay checks input hashes, sign conventions in both slot conventions, fixed puncture positions, old arcs and complementary rail paths, and both signed words.
