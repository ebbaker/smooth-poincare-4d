# CERT E48 · Independent realized-partner splice check

2 December 2026, America/New_York, continued on 3 December UTC. Prepared for Edward B. Baker III with OpenAI Codex assistance. The packet designates gpt-6.2-astra/ultra for the lead and gpt-6.2-sol/ultra for bounded execution. The runtime identifies Codex/GPT-6, with actual serving variant, effort and tier unavailable. Input checkout `cf64966eb4d2a835fc98a1dacf6ff0387a61a717` plus the signed-bridge returns. [Frozen request](../research-progress/handoffs/REQUEST_CERT_E48_REALIZED_PARTNER_REPLAY_20261202.md) · [Literal source surfaces](../numerics/e45_control_middle_replay_receipt.json)

## Result

Each of the E45 surfaces at 168/slot 1, 219/slot 1 and 182/slot 0 produces two ordered two-product paths with literally equal based words in its named slot. For these mounts, all 36 signed splice comparisons fail. Every one-product comparison fails in the abelianization. The same-sign zero-product comparisons fail by cyclic length.

| E45 tag | Named slot | $[H]$ | $[U]=[V]$ | Cyclic lengths of $U,V$ | Zero-product misses | One-product misses |
| ---: | ---: | --- | --- | --- | ---: | ---: |
| 168 | 1 | $(1,-3)$ | $(-1,2)$ | $21,45$ | 4 | 8 |
| 219 | 1 | $(-1,3)$ | $(-1,4)$ | $25,45$ | 4 | 8 |
| 182 | 0 | $(0,1)$ | $(-1,3)$ | $64,38$ | 4 | 8 |

Here $H$ is the common named relator and $U,V$ are the actual opposite based relators for the source and reverse-target paths. For each row $[H],[U]$ form an integer basis. Thus a putative splice of $U^\delta$ and $V^\eta$ with one signed factor $H^\epsilon$, where $\epsilon\in\{-1,1\}$, would require $(\delta-\eta)[U]+\epsilon[H]=0$, which fails for every choice. For zero factors the exponent test leaves only $\delta=\eta$. Inverting both inputs preserves their different cyclic lengths, so those two comparisons fail as well. The test allows independent basings and all prescribed signs. Its conclusion concerns these mounted paths and does not constrain alternate surface mounts or paths with more intervening products. [Independent implementation](../numerics/e48_realized_partner_replay.py)

## Mount recovery

The replay checked each stored literal product of the five conjugated boundaries by free reduction. The last boundary block is the inverse of the target half's ordered factors. Inverting that block reverses the entries and signs while retaining their individual whiskers. The two forward products of leaves therefore represent the same based word. The replay also checked the basis map on literal $P_1$ and its inverse in both compositions, the target ordering and inversion mask, and the exponent rows of the full four-update schedule.

Let $A$ denote the relator in the unnamed slot and $B$ the named relator at the start of a half. If $B$ is updated first, its two leaves are a conjugate of $B$ followed by a conjugate of $A^s$. Rebase $B$ using the first leaf's whisker. Keep $A$ literal and temporarily conjugate its signed copy using the second leaf's whisker to perform the product. The second update multiplies the actual opposite $A$ by the resulting based named word with the prescribed sign. The whisker for this last update is the identity, as fixed for these mounts.

If $B$ is updated second, write the first update as $A'=A(r(B')^s r^{-1})$ after rebasing $B'=g_0Bg_0^{-1}$. The second gives $B'(g_A(A')^t g_A^{-1})$. For $t=+1$ the trailing leaves are conjugates of $A$ and $B^s$, in that order. For $t=-1$ they are conjugates of $B^{-s}$ and $A^{-1}$, in that order. Let $g_A$ and $g_B$ be the whiskers of the $A$ and the repeated $B$ leaf, respectively, with signs as supplied by the surface. Set
\[
r=g_A^{-1}g_Bg_0^{-1}.
\]
Then the second update expands to the three specified based leaves exactly. The actual opposite slot remains $A'$. This construction fixes the intermediate parenthesization and retains the opposite word produced in the same sequence.

Every signed update is implemented by temporarily inverting the multiplier when required, conjugating it one letter at a time, multiplying the updated slot on the right, and restoring the multiplier. The elementary forward and inverse replay uses free reduction after each operation.

## Non-author ledger replay

The E47 ledgers and the independent E48 mounts agree on the based $H,U,V$ words and on both ordered pairs after each of the two signed products on each side. The checker verified the stored literal E45 boundary and whisker fields, restored each temporary signed multiplier, and checked the ordered product slots and actual based factors. It checked the starts `(XyyxYYY,YxxyXXX)` and `(XyyyxYYYY,XYxxY)` and the signed target arrangement reached before mounting. It regenerated all 1,568 provided elementary states, undid each listed operation to its previous state and matched the inverse schedules, including the three-move inverse of a right product. It also checked each of E47's 36 signed input tuples, exponent differences and outcomes. [Canonical E47 receipt](../numerics/e47_realized_partners_receipt.json) · [E48 receipt](../numerics/e48_realized_partner_replay_receipt.json)

The combined independent construction and replay used 3,901 operation applications including inverse checks, 666 distinct ordered states, at most 370 raw symbols and zero placement attempts. Python 3.10 completed the check in about 0.02 seconds. E45 and E47 receipt SHA-256 digests were `3ef9fee712a9e6437fd42f6c05ed7b35a468061b8493568966b39b6df4f11931` and `969b46b6d7ede64764dff8640c78a951aa507e37a22fc38aeae0a405f13490c6`, respectively. Run from the CERT `numerics` directory.

```sh
PYTHONDONTWRITEBYTECODE=1 python3 e48_realized_partner_replay.py --peer e47_realized_partners_receipt.json
```
