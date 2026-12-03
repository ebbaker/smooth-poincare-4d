# CERT E58 · Non-author permutation-action replay of E40-local 81

2 December 2026, America/New_York, continued on 3 December UTC. Prepared for Edward B. Baker III with OpenAI Codex assistance. The packet designates gpt-6.2-astra/ultra leadership and gpt-6.2-sol/ultra execution. The runtime identifies Codex/GPT-6, with actual serving variant, effort and tier unavailable. Input checkout `cf64966eb4d2a835fc98a1dacf6ff0387a61a717` plus the signed-bridge returns. [Frozen E58 request](REQUEST_CERT_E58_RESIDUAL_ACTION_REPLAY_20261202.md)

**The degree-seven histograms exclude every abstract automorphism of $Q_H$ taking the signed conjugacy class of the mounted source partner to that of the mounted target partner.** There are 30,240 homomorphisms into $S_7$. The type $(2,5)$ has multiplicities 5,544 and 504, and type $(1,1,1,4)$ has multiplicities 10,290 and 15,330. All other bins agree. The 12 normalized marked discrepancies also yield a fixed-basis obstruction. No discrepancy occurred at degrees two through six. This is an exclusion for these actual mounted partners, with wider choices of mounts or a change to the distinguished piece outside its scope. [Independent receipt](../../numerics/e58_residual_action_replay_receipt.json) · [Canonical E57 receipt](../../numerics/e57_residual_permutations_receipt.json)

## Literal reduction

The verified E53 receipt is SHA-256 `851fb8d7bc508e51f0138a2737c2f70bafce67f32967feb26e8642df8b54ce81`. Its E40 alternating-local 81 row has common basis `(y,yX)`, inverse `(Yx,x)`, and the following based common held word in slot 1.

```text
xYxYYXyyyyXXYYYxyyyyxYxYYXYxyyXyyXXYYYxyyyyxYxYYXYxxyXyXYYYYXyyyxxYYxYYXyxyyXyXYYYYXyyyxxYYYYxyyXyXYYYYXyyyx
```

Let $b$ be the initial source-arm named-slot whisker and $q$ the source arm's final multiplier whisker. The actual second source product is $H=B' qUq^{-1}$ with $B'=b\mathtt{YYYxyyX}b^{-1}$. Set $c=q^{-1}b$, $u=\mathtt{xYYXyyy}$ and $v=\mathtt{yyyyXYYYx}$. The literal free reductions give
\[
U=(cuc^{-1})(q^{-1}Hq),\qquad V=vH.
\]
The target equation follows from its last reverse multiplier, whose whisker is empty. Thus in $Q_H$ the actual $U$ is conjugate to $u$ and $V$ equals $v$. The explicit based identity removes just the common factor. The unequal histogram proves the resulting signed conjugacy question negative for these words, even with an abstract change of marking. [E53 actual mount](../../numerics/e53_prefix_mounts_receipt.json) · [E54 replay](../../reviews/E54_PREFIX_MOUNT_REPLAY_20261202.md)

## Weighted census

Use a contiguous cycle representative for $x$ of each partition and all $d!$ permutations for $y$. If the partition has $m_\ell$ cycles of length $\ell$, its conjugacy class has size $d!/\prod_\ell \ell^{m_\ell}m_\ell!$. A simultaneous conjugation transfers the entire $y$ census to every member of the given $x$ class. The replay checked these weights against a direct class count of $S_d$ at each degree and recovered $(d!)^2$ weighted pairs before imposing the relation. It evaluated the literal $H$ by following the action of each letter on each point. On every retained pair it evaluated raw $U,V$ as well as $u,v$, checking that the $U$ image was the specified conjugate and the $V$ image equal. The control with $H=\mathtt{xx}$ tested an explicit signed conjugate and a negative comparison with different histograms. The generator-swap control had a marked discrepancy with equal histograms.

| Degree | Normalized pairs | Normalized $H=1$ | Weighted $H=1$ | Normalized marked discrepancies |
| ---: | ---: | ---: | ---: | ---: |
| 2 | 4 | 2 | 2 | 0 |
| 3 | 18 | 4 | 6 | 0 |
| 4 | 120 | 12 | 24 | 0 |
| 5 | 840 | 32 | 240 | 0 |
| 6 | 7,920 | 129 | 3,600 | 0 |
| 7 | 75,600 | 471 | 30,240 | 12 |

If $\alpha$ sends $u$ to a conjugate of $v^\epsilon$, then precomposition by $\alpha$ permutes $\operatorname{Hom}(Q_H,S_d)$. Cycle type survives conjugation and inversion. Consequently the two marginal histograms would coincide. At degree seven the marked witness is $x=(0,1,3,2,5,6,4)$ and $y=(2,4,6,5,3,1,0)$ in image-array convention. The raw $H$ gives the identity and the raw partner images are $(2,5,6,4,3,0,1)$ and $(2,0,4,3,1,5,6)$, of types $(2,5)$ and $(1,1,1,4)$. The histogram inequality then supplies the stronger unmarked conclusion.

The original independent run used 84,502 normalized pairs in about 0.59 seconds with no cutoff. The post-lock comparison matched the full histograms and per-partition counts across all six degrees and 43 partitions, and independently evaluated E57's marked witness. E57 receipt SHA-256 is `0fa7cb7e0eddef4ccd42a829a50df0490b02c51ee9430e17acdb632a5e615835`. [Independent implementation](../../numerics/e58_residual_action_replay.py)

From the CERT `numerics` directory, run

```sh
PYTHONDONTWRITEBYTECODE=1 python3 e58_residual_action_replay.py --compare e57_residual_permutations_receipt.json
```
