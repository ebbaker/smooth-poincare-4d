# CERT-E06 · Oriented pants weights for six products

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. Checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0`. The selected research lead is GPT-6.2 Astra/ultra and the requested bounded executor is GPT-6.2 Sol/ultra. This helper inherited the GPT-6 Codex route. Actual served variant, effort and tier are unavailable. Input SHA-256 prefixes are `a5709c27a0ef` for the [frozen request](../research-progress/handoffs/REQUEST_CERT_E06_PANTS_20261202.md), `857f07ea8b00` for the [E01 classification](E01_SIGNED_ROWS_20261202.md) and `1f277f432e20` for the [E01 row code](../numerics/e01_rows.py).

**Result.** Of 82 residual signed schedules, 40 have minimum cost 2, eight have minimum cost 3, and 34 have minimum cost 4. For the braid-family pair $(H,x),(H,x[H,y]^4)$, the oriented surface bound rules out the 40 cost-2 cases for all conjugators. The eight cost-3 cases attain their minima at half-integers and survive the integer check, as do the 34 cost-4 cases. For the native pair the same weights give a surface for its two partner boundaries if a lift exists.

## Formal boundaries and gluing

Let $P_j$ be the oriented pants associated with a normalized product at step $j$. Use one formal symbol for each initial slot value and for each new value, carrying the other symbol forward through every step at which it is unmodified. Distinguish the symbols $A_0,B_0,A_6,B_6$ of the initial and final states. If $r'=r a s^{e_j}a^{-1}$, the three words $r'$, $(a s^{e_j}a^{-1})^{-1}$, $r^{-1}$ have product 1 in that order. Thus $P_j$ maps to the rose $K(F(x,y),1)$ with formal boundary $r'-r-e_j s$. Reversing the surface orientation reverses all three signs. [Signed normalization](../research-overview/OVERVIEW.md#word-metric)

Let $(\alpha,\beta)$ be the terminal mask, so $A_6$ and $B_6$ represent conjugates of $H^\alpha$ and $V^\beta$, while $A_0=H$ and $B_0=U$. Start from the coefficient row $(t,\beta)$ on the final symbols. At step $j$ in reverse order, take $w_j(t)$ equal to the current coefficient of the updated slot, keep that coefficient on the old symbol, and add $e_j w_j(t)$ to the multiplier's coefficient. The E01 product matrix is $\operatorname{diag}(\alpha,\beta)$, so the row at the initial symbols is $(\alpha t,1)$. The resulting identity is

$$
\sum_{j=1}^6 w_j(t)\,\partial P_j
= tA_6+\beta B_6-\alpha tA_0-B_0.
$$

For either sign of $\alpha$, the first-slot endpoints cancel against the common $H$. In mask $--$, the formal first-slot terms are $tA_6+tA_0$, and these have opposite orientations after substituting the loop for $H^{-1}$ at $A_6$. The formal partner terms are $-B_6-B_0$ in the same mask, which become $V-U$. This gives the same oriented partner chain in both terminal masks.

For rational $t$, choose a positive integer $d$ clearing its denominator. Use $d|w_j(t)|$ copies of each pants with orientation set by its weight. Pair oppositely oriented cuffs labeled by each interior symbol. Use free homotopies through annuli for conjugate representatives, including the first-slot endpoint identification. The remaining boundary has $d$ copies of $V$ and $d$ copies of $U^{-1}$. The Euler cost is $dC(t)$, where $C(t)=\sum_j |w_j(t)|$. These statements hold for any assignments of conjugators satisfying the six product equations and both terminal equations.

## Exact arithmetic

The calculation uses the E01 constants and generates the same signed integer tree from the identity. It compares all four masks at each of the 4,096 leaves, retains all 260 row matches, and applies the E01 word filters to reach 82 strings. For each string it computes the six affine weights and also checks the formal cuff sum directly on all eight symbols. It evaluates $C$ at its rational breakpoints and at zero. The weight at the final $A$-step has slope one, since trailing $B$-steps add constants to the coefficient of $A$ in the reverse recursion. Therefore $C$ tends to infinity in both directions. Its convex piecewise-linear form attains the minimum at a breakpoint, with an interval of minima possible between breakpoints. The script prints the exact interval and six affine forms for every signed string. It used 178 parameter evaluations, 0.04 seconds elapsed and under 6 KiB of output. The fixed-size records for 260 row matches and 82 filtered schedules require well under 32 MiB of working data. A denied clock-rate query prevented a peak-RSS measurement. [Calculation](../numerics/e06_pants_weights.py)

| Order | Mask | Cost 2 | Cost 3 | Cost 4 |
| --- | --- | ---: | ---: | ---: |
| `AAABBA` | `++` | 12 | 0 | 0 |
| `AABAAB` | `++` | 0 | 0 | 8 |
| `AABAAB` | `--` | 0 | 2 | 0 |
| `AABBAA` | `++` | 12 | 0 | 0 |
| `ABAABA` | `++` | 4 | 0 | 4 |
| `ABAABA` | `--` | 0 | 0 | 2 |
| `ABABAB` | `++` | 0 | 2 | 4 |
| `ABABAB` | `--` | 0 | 0 | 2 |
| `ABBAAA` | `++` | 12 | 0 | 0 |
| `BAABAA` | `++` | 0 | 0 | 8 |
| `BAABAA` | `--` | 0 | 2 | 0 |
| `BABABA` | `++` | 0 | 2 | 4 |
| `BABABA` | `--` | 0 | 0 | 2 |
| **Total** | | **40** | **8** | **34** |

| Cost-3 order | Mask | Chronological signs at $t=-1/2$ | Chronological signs at $t=+1/2$ |
| --- | --- | --- | --- |
| `AABAAB` | `--` | `++-++-` | `--+--+` |
| `ABABAB` | `++` | `--+--+` | `++-++-` |
| `BAABAA` | `--` | `+--+--` | `-++-++` |
| `BABABA` | `++` | `-++-++` | `+--+--` |

Each sign string in the second table has the indicated unique minimizer. Every cost-3 string has $C(0)=4$, which is also its minimum over integer $t$ by the parity check below. All 34 cost-4 strings have an integer minimizer. Of the cost-2 strings, 36 have an integer minimizer, and four in `ABAABA` have a unique half-integer minimizer.

## Braid-family implication and integer check

Take $U=x$, $W=[H,y]$ and $V=UW^4$. The oriented pants with cuffs $W^4,U,V^{-1}$ attach to the partner boundaries at a cost of $d$ more pants. The remaining $d$ boundary circles all have degree four over the loop for $W$. The surface formula for stable commutator length gives

$$
4\operatorname{scl}_{F(x,y)}(W)\le\frac{1+C(t)}2.
$$

The formula applies to compact oriented surfaces with a positively oriented boundary covering, including disconnected surfaces. Each component here containing a boundary circle has at least one pants, so there are no disk components. Closed components may be discarded and have nonpositive Euler characteristic. The commutator word $W$ freely reduces to a cyclically reduced word of length twelve, so the free-group gap applies. It yields $\operatorname{scl}(W)\ge 1/2$, and hence $C(t)\ge3$ at every rational $t$ for a realizable schedule. The minimum on the tested affine functions is rational. [Chen, §2 and Lemma 2.1, surface formula](https://www.ams.org/proc/2018-146-07/S0002-9939-2018-13899-X/S0002-9939-2018-13899-X.pdf#page=2) · [Chen, Corollary B, free-group gap](https://www.ams.org/proc/2018-146-07/S0002-9939-2018-13899-X/S0002-9939-2018-13899-X.pdf#page=1) · [Calegari, Theorem 4.111, Duncan–Howie gap](https://math.uchicago.edu/~dannyc/books/scl/scl.pdf#page=140)

For integer $t$ take $d=1$. Each formal pants boundary contributes its weight modulo two to the sum of all coefficients. The two first-slot endpoint weights have even sum modulo two, as do the partner endpoint weights. Thus $C(t)$ is even on the integer lattice. The same parity holds geometrically because pairing the $3(C(t)+1)$ cuffs must leave exactly one. The component carrying $W^4$ has one boundary and $2g-1$ pants for some integer genus $g$, and each closed component has an even pants count. If $C(t)\le3$, that boundary component has at most three pants and gives $4\operatorname{scl}(W)\le3/2$, regardless of whether the complete surface is connected. This adds no exclusions here. In each cost-3 case the unique half-integer $t$ gives eight total pants and two $W^4$ boundaries at $d=2$. The count is compatible with a genus-four surface with two boundary circles, and the stable bound allows equality. This computation leaves 42 braid schedules for further tests.
