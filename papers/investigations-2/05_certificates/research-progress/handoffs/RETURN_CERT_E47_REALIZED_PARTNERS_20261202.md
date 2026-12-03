# CERT E47 · Realized partners of three native middle surfaces

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead gpt-6.2-astra/ultra. Bounded routing gpt-6.2-sol/ultra. The actual serving variant, reasoning effort and service tier are unavailable. Input checkout `cf64966eb4d2a835fc98a1dacf6ff0387a61a717` plus the working E45 return, whose receipt SHA-256 is `3ef9fee712a9e6437fd42f6c05ed7b35a468061b8493568966b39b6df4f11931`. [Frozen request](REQUEST_CERT_E47_REALIZED_PARTNERS_20261202.md) · [E45 review](../../reviews/E45_CONTROL_MIDDLE_REPLAY_20261202.md) · [Executable](../../numerics/e47_realized_partners.py) · [Receipt](../../numerics/e47_realized_partners_receipt.json)

**All three E45 surfaces mount as exact common based words.** From each endpoint, two signed right products in the prescribed order reach the corresponding common word $H$ in its named slot. All 36 comparisons of the live opposite partners fail. The 24 one-product comparisons and six opposite-sign zero-product comparisons fail in abelianization. The six same-sign zero-product comparisons fail by oriented cyclic conjugacy. This decision concerns the fixed mounts, with the single extra update in the opposite slot and the same common free basis.

## Mount construction

Use the exact $P_1=(\mathtt{XyyxYYY},\mathtt{YxxyXXX})$ and $P_4=(\mathtt{XyyyxYYYY},\mathtt{XYxxY})$ in ordinary rank two. The left leg applies the frozen common basis with its exact inverse verified. The right leg applies its frozen terminal relator order and signs. The E45 witness already supplies the literal leaf order after its Hurwitz interchanges. An identity with left factors $L_1,\ldots,L_i$ followed by inverse right factors $R_j^{-1},\ldots,R_1^{-1}$ gives the same based word $L_1\cdots L_i=R_1\cdots R_j$. Thus the source takes the leading literal whiskers and the reverse-target leg takes the trailing whiskers in reverse order. Each signed relator occurs as the required factor and no further common rebasing is needed.

On either leg let $B$ denote the original relator of the named slot, let $A$ be the other original relator, and let $g_0$ be the whisker of the first $B$ factor. Put $B_0=g_0Bg_0^{-1}$ and keep $A$ literally based. If the named slot updates first with sign $s$, its two factors give $H=B_0 g_1A^s g_1^{-1}$ using their literal second whisker $g_1$. For the second update with sign $t$, take the unconstrained whisker empty, producing the other word $AH^t$.

If the named slot updates second, the opposite slot first becomes
\[
A_1=A R B_0^s R^{-1}.
\]
The named slot then becomes $H=B_0 S A_1^t S^{-1}$. For $t=1$, this expands as $B_0$ followed by conjugates of $A$ and $B^s$ with whiskers $S$ and $SRg_0$. For $t=-1$, the two trailing factors are in the reverse order, with signs $-s,-1$. This follows by expanding $A_1^{-1}=R B_0^{-s}R^{-1}A^{-1}$. If $g_A$ and $g_B$ are the literal whiskers of the $A$ and $B$ leaves, set $S=g_A$ and $R=g_A^{-1}g_Bg_0^{-1}$. Both signs and either order are now the prescribed leaf factors, and the live opposite partner is the actual $A_1$.

Each signed right product temporarily inverts the multiplier for a negative sign, conjugates it by the displayed whisker, multiplies, and restores the unchanged based word. The ledger expands all whiskers into single-letter conjugations, records the live ordered pair after every move, and includes the inverse ordered legs. The terminal swap in tag 182 is an explicit endpoint normalization. Every leg has exactly two right products.

## Splice checks

Write $[W]$ for the exponent row of $W$ in $x,y$. The original schedule and its inverse at the target have equal ordered midpoint exponent matrices under the frozen basis. These matrices are unimodular. The three computations give $[U]=[V]$ and the rows $[H],[U]$ shown below.

| E45 tag and zero-based slot | $[H]$ | $[U]=[V]$ | Cyclic lengths of $U,V$ | Left and right ledger moves |
| --- | --- | --- | --- | --- |
| 168 / 1 | $(1,-3)$ | $(-1,2)$ | 21, 45 | 217, 22 |
| 219 / 1 | $(-1,3)$ | $(-1,4)$ | 25, 45 | 162, 103 |
| 182 / 0 | $(0,1)$ | $(-1,3)$ | 64, 38 | 170, 98 |

For a signed one-product splice to reach $V^\eta$ from $U^\delta$, the necessary equation is
\[
(\delta-\eta)[U]+\varepsilon[H]=0,\qquad
\delta,\eta,\varepsilon\in\{1,-1\}.
\]
It fails by row independence. For a zero-product splice, the abelianization equation has $\varepsilon=0$ and forces $\delta=\eta$. Both same-sign choices fail because the two oriented classes have different cyclic lengths. The receipt preserves the abelian mismatch vectors for all 30 such failures, the oriented cyclic representatives for the other six, and the literal words $H,U,V$ for all three mounts.

All 36 decisions completed. The six original half-ledgers and their six explicit inverse replays used 1,568 recorded operations, of which 1,486 were single-letter conjugations. The largest raw input had 370 symbols. No nontrivial states or surface cuts were needed for the splices. The literal E45 surface witnesses were reused as frozen. The evidence leaves other mounts, basis changes preserving the named conjugacy class, more intervening products and other common middle words open.

```sh
n=papers/investigations-2/05_certificates/numerics
python3 -B "$n/e47_realized_partners.py" --output /tmp/e47_realized_partners_rebuild.json
```
