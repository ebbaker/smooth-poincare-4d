# The remaining simultaneous equations on native tag 168

2 December 2026, New York. Prepared for Edward B. Baker III, OpenAI Codex assistance. Base fd274ac32958007de87788c1a8a3aaa609b6adc0. Selected lead gpt-6.2-astra/ultra, bounded readers configured gpt-6.2-sol/ultra, actual served variants, effort and tier unavailable. The literal E47 words and all four arm ledgers are fixed in [E02](E02_NATIVE_INTAKE_20261202.md).

**One open statement.** Does any row below admit a single consistent assignment of oriented conjugacy classes to its four intermediate variables $K,L,M,N$? Equivalently, does the corresponding based system (1) have a solution in $F(x,y)$? Here $A$ is native slot 1 carrying $H$, and $B$ is slot 0 carrying $U$ initially. Concatenated signs are chronological. The mask is the ordered pair $(\alpha,\beta)$ of returning and partner signs.

| Order | Mask | Surviving signed strings |
| --- | --- | --- |
| ABAABA | ++ | `-+-+-+`, `-++--+`, `+--++-`, `+-+-+-` |
| ABAABA | -- | `-+--+-`, `+-++-+` |
| ABABAB | ++ | `--+--+`, `-+--+-`, `-++-++`, `+--+--`, `+-++-+`, `++-++-` |
| ABABAB | -- | `-+-+-+`, `+-+-+-` |
| BABABA | ++ | `--+--+`, `-+--+-`, `-++-++`, `+--+--`, `+-++-+`, `++-++-` |
| BABABA | -- | `-+-+-+`, `+-+-+-` |

Write $P_e(R,S;T)$ for the oriented condition $T\sim RgS^eg^{-1}$ for some $g\in F(x,y)$, with $\sim$ ordinary conjugacy. Set $D=H^\alpha$, $E=V^\beta$. Each triple in the next table supplies its own $P_{e_j}$, but every repeated letter is the *same* oriented class throughout the six triples. Terminal classes $D,E$ are prescribed by the mask. The first two entries of a triple give the updated and multiplier inputs, in that order.

| Order | 1 | 2 | 3 | 4 | 5 | 6 |
| --- | --- | --- | --- | --- | --- | --- |
| ABAABA | $(H,U;K)$ | $(U,K;L)$ | $(K,L;M)$ | $(M,L;N)$ | $(L,N;E)$ | $(N,E;D)$ |
| ABABAB | $(H,U;K)$ | $(U,K;L)$ | $(K,L;M)$ | $(L,M;N)$ | $(M,N;D)$ | $(N,D;E)$ |
| BABABA | $(U,H;K)$ | $(H,K;L)$ | $(K,L;M)$ | $(L,M;N)$ | $(M,N;E)$ | $(N,E;D)$ |

In based form put $(a_0,b_0)=(H,U)$ and require $g_1,\ldots,g_6,c,d\in F(x,y)$, with no length constraint. With $C_g(z)=gzg^{-1}$ the single system is
$$
(a_j,b_j)=
\begin{cases}
(a_{j-1} C_{g_j}(b_{j-1}^{e_j}),b_{j-1})& A,\\
(a_{j-1},b_{j-1} C_{g_j}(a_{j-1}^{e_j}))& B,
\end{cases}
\qquad a_6=C_c(H^\alpha),\quad b_6=C_d(V^\beta). \tag{1}
$$
All operations freely reduce. Local oriented classes give precisely this based system. Indeed if a pants relation has input representatives $C_s(a),C_t(b)$ and whisker $g$, conjugate the product by $s^{-1}$. The normalized based output becomes $a C_{s^{-1}gt}(b^e)$ in the required output class. Keep the unaffected slot literal and repeat. This constructs common based intermediate representatives and both final conjugators. Conversely any solution of (1) supplies all six local relations. To reach the exact target apply $C_{c^{-1}}, C_{d^{-1}}$ to the respective slots, then the indicated terminal inversions. Undo these operations first on reverse replay, and undo the products with the same $g_j$ and sign $-e_j$ in reverse order.

### What changed

The row/held reductions leave 82. A one-copy genus-one surface fails on the literal partners and excludes 36. The connected doubled genus-one test excludes four further cases with half-integer optimum. The exposed six-boundary planar tests exclude all ten AABAAB and all ten BAABAA cases that reached them. The resulting disjunction has 22 members. The same fully evaluated finite quotient accepts all 82 initially admitted cases. The actual genus-two surface for the partner pair and the positive H-cuff surface each forget some identifications of the same intermediate words. The exposed eight- and ten-boundary storage limits are inconclusive. [E08](E08_CONNECTED_CUTS_20261202.md) · [E11 planar exclusions](E11B_NATIVE_PLANAR_EXCLUSIONS_20261202.md) · [Eight-cuff returns](E12B_EIGHT_CUFF_RETURNS_20261202.md)

A based solution of any one member, rejoined to the two verified arms, would give ten. Inconsistency of every remaining member gives at least twelve on these arms by parity. A specific route to further exclusion is the eight-boundary planar key $H,H,U,U,H^{-1},H^{-1},V^{-1},V^{-1}$, required by four positive-mask rows. A completed no-certificate for that key would remove precisely its four tagged cases at this stage. A solution of the surface problem would retain the simultaneous-variable requirement in (1). The two opposite-mask ABAABA rows also require the connected ten-boundary planar surface in E10. Acceptance in a relaxed graph never supplies a middle by itself. [Eight-boundary row membership](E12_COMPONENTS_20261202.md) · [Two-seam condition](E10_TWO_CUFFS_20261202.md)

The [constructive midpoint test](E13_NATIVE_MIDPOINT_20261202.md) used all 25 relative conjugators in its frozen alphabet on each of the two canonical three-step halves. It found no common ordered pair on any of the 22 rows. A solution of (1) must therefore escape that exact two-half subclass. The [non-author challenge](../reviews/E04C_NATIVE_RESIDUAL_20261202.md) independently recovered the same 22 rows and the precise lift from shared oriented classes. Another discriminating target is the genus-one version of the doubled eight-cuff key above. Its failure would additionally rule out all four corresponding negative-mask rows, for eight exclusions in total.
