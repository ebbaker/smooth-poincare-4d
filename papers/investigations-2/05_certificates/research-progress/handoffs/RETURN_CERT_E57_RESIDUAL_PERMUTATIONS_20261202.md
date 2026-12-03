# CERT E57 · Degree-seven permutation obstruction for E40-local tag 81

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead gpt-6.2-astra/ultra. Bounded routing gpt-6.2-sol/ultra. The actual serving variant, reasoning effort and tier are unavailable. Input checkout `cf64966eb4d2a835fc98a1dacf6ff0387a61a717` plus the E53/E54 mounted return. The E53 receipt SHA-256 is `851fb8d7bc508e51f0138a2737c2f70bafce67f32967feb26e8642df8b54ce81`. [Frozen request](REQUEST_CERT_E57_RESIDUAL_PERMUTATIONS_20261202.md) · [E53 return](RETURN_CERT_E53_PREFIX_MOUNTS_20261202.md) · [E54 replay](../../reviews/E54_PREFIX_MOUNT_REPLAY_20261202.md) · [Code](../../numerics/e57_residual_permutations.py) · [Receipt](../../numerics/e57_residual_permutations_receipt.json)

**Degree seven excludes the mounted residual both in its fixed basis and under arbitrary abstract automorphisms of its held quotient.** One assignment with $H=1$ gives types $(2,5)$ and $(1,1,1,4)$ for the two original partners. Over all homomorphisms to $S_7$ the weighted type histograms differ. Degrees two through six exhausted with equal histograms and no marked discrepancy.

## Based reduction and scope

In the E53 leg basis $(y,yX)$, with inverse $(Yx,x)$, the common held spelling is

```text
xYxYYXyyyyXXYYYxyyyyxYxYYXYxyyXyyXXYYYxyyyyxYxYYXYxxyXyXYYYYXyyyxxYYxYYXyxyyXyXYYYYXyyyxxYYYYxyyXyXYYYYXyyyx
```

Let $B=\mathtt{YYYxyyX}$ be the aligned original named relator, $g_0$ its first source whisker, and $s$ the whisker of the second source product. With $B_0=g_0Bg_0^{-1}$, the source record gives the free-group identity $H=B_0sUs^{-1}$. The last reverse-target multiplication gives $V=vH$ literally, where $v=\mathtt{yyyyXYYYx}$. Put $u=B^{-1}=\mathtt{xYYXyyy}$ and $g=s^{-1}g_0$. The two exact checks are
\[
U=gug^{-1}\,s^{-1}Hs,\qquad V=vH.
\]
The receipt verifies them by free reduction on the frozen original words. In $Q_H=F(x,y)/\langle\!\langle H\rangle\!\rangle$ the former becomes conjugacy to $u$ and the latter equality to $v$. The direct free-group representatives have different cyclic lengths, seven and nine. The remaining oriented equation before the census was $k u k^{-1}v^{-1}\in\langle\!\langle H\rangle\!\rangle$ for some $k\in F(x,y)$.

A fixed or inner-relative basis comparison would make the projected partners conjugate up to sign, which preserves each action's cycle type. If some $\phi\in\operatorname{Aut}(Q_H)$ carries $u$ to the signed conjugacy class of $v$, precomposition $\rho\mapsto\rho\circ\phi$ gives a bijection of $\operatorname{Hom}(Q_H,S_d)$. The two cycle histograms would then agree, since inversion and conjugation preserve cycle type. These are obstructions to the specified mounted held-word block. Changing the held word or using another mount remains outside this comparison.

## Exact census

For each partition of $d$, use its consecutive cycles as a representative $x$, then enumerate every $y\in S_d$ in lexicographic tuple order. The weight of a partition with $m_i$ parts of size $i$ is $d!/\prod_i i^{m_i}m_i!$. Simultaneous conjugation transports the test at the chosen $x$ to each $x$ of that type and bijects all $y$ for each transport. Thus every $H=1$ node contributes precisely that weight, and the total weight of all tested pairs is $(d!)^2$. The code evaluates the literal $H$ before every accepted assignment and the original $U,V$ at every hit, checking the two based reductions there.

| Degree | Normalized pairs | Weighted pairs | Normalized $H=1$ | Weighted $\operatorname{Hom}$ | Normalized marked discrepancies |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 2 | 4 | 4 | 2 | 2 | 0 |
| 3 | 18 | 36 | 4 | 6 | 0 |
| 4 | 120 | 576 | 12 | 24 | 0 |
| 5 | 840 | 14,400 | 32 | 240 | 0 |
| 6 | 7,920 | 518,400 | 129 | 3,600 | 0 |
| 7 | 75,600 | 25,401,600 | 471 | 30,240 | 12 |

The first marked witness in the declared order uses
\[
x=(2\ 3)(4\ 5\ 6),\qquad y=(0\ 2\ 6)(1\ 4\ 3\ 5).
\]
Products of permutations act rightmost first. This sends the literal $H$ to the identity, $U$ to $(0\ 2\ 6\ 1\ 5)(3\ 4)$ and $V$ to $(0\ 2\ 4\ 1)$, with the omitted points fixed. The corresponding cycle types for the simplified $u,v$ are identical to those for $U,V$ respectively. Exactly two bins of the complete degree-seven histograms differ.

| Cycle type | $u$ count | $v$ count |
| --- | ---: | ---: |
| $(2,5)$ | 5,544 | 504 |
| $(1,1,1,4)$ | 10,290 | 15,330 |

Three degree-three controls verify a signed conjugacy, a marked separation with equal full histograms, and a full histogram separation. Each control also uses a direct census of the 36 labeled pairs to check weighting. The six main censuses used 84,502 normalized nodes, with 54 additional normalized visits charged for controls. The largest raw input had 383 symbols and the recorded run took about 0.56 seconds. No cap was reached, and the degree-seven census was completed before stopping.

```sh
n=papers/investigations-2/05_certificates/numerics
python3 -B "$n/e57_residual_permutations.py" --output /tmp/e57_residual_permutations_rebuild.json
```
