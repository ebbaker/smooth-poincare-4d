# ACS E02 · Native intake for tag 168

3 December 2026 UTC. Prepared for Edward B. Baker III with OpenAI Codex assistance. Request baseline `fd274ac32958007de87788c1a8a3aaa609b6adc0`. The request records selected lead `gpt-6.2-astra`/ultra and bounded executor configuration `gpt-6.2-sol`/ultra. The available runtime identifies Codex/GPT-6. Actual served variant, effort and tier are unavailable. [Frozen E02 request](../research-progress/handoffs/REQUEST_CERT_E01_AND_ACS_E02_20261202.md) · [Independent replay](../numerics/e02_native_replay.py)

The exact fitted middle is $(U,H)\to(V,H)$ in native slot order $0,1$. Logical $A$ is native slot 1 and logical $B$ is native slot 0. Both arms carry two products. The replay recovered the original fit, the literal source and reverse-target arms, all 486 saved elementary states in the four ledgers, and the held quotient certificate. The changed-slot middle remains the question for ACS-B02. [E47 return](../../../05_certificates/research-progress/handoffs/RETURN_CERT_E47_REALIZED_PARTNERS_20261202.md)

## Frozen fit and exact middle

Work in the ordinary free group $F(x,y)$, with capital letters denoting inverses and free reduction after every move. All words below are based. A native update $i\varepsilon$ replaces the word in slot $i$ by its right product with $gR_{1-i}^{\varepsilon}g^{-1}$ and restores the other slot literally. The source arm is $0+,1-$, and the arm **from** the target is $1+,0-$. The latter arm is read in reverse for a comparison ending at $P_4$.

| Object | Ordered literal tuple or images |
| --- | --- |
| $P_1$ | `(XyyxYYY, YxxyXXX)` |
| Source basis $\phi(x),\phi(y)$ | `(y, xYYY)` |
| Inverse basis $\psi(x),\psi(y)$ | `(yxxx, x)` |
| $\phi(P_1)$ | `(YxYYYxyXyyyXyyyX, yyyXyyxYYYYYY)` |
| $P_4$ with `target_swap = 0`, `target_mask = 0` | `(XyyyxYYYY, XYxxY)` |

The generator checks are $\phi(\psi(x))=\operatorname{red}(\mathtt{xYYYyyy})=x$, $\phi(\psi(y))=y$, $\psi(\phi(x))=x$, and $\psi(\phi(y))=\operatorname{red}(\mathtt{yxxxXXX})=y$. Substitution by $\psi$ also returns the literal $P_1$ from $\phi(P_1)$.

| Word | Freely reduced based word | Based length | Cyclic length | Exponent row in $x,y$ |
| --- | --- | ---: | ---: | --- |
| $H$ | `yyyXYYYxYYxYYYxYXYxyyyXyyXyyyxYYYYXyyyxYYY` | 42 | 26 | $(1,-3)$ |
| $U$ | `xYYYxYYYxYXyxYYYXyxyXyyyXyyyXYxYYYxyXyyyXyyyX` | 45 | 21 | $(-1,2)$ |
| $V$ | `XyyyxYXYYYxyyyyXYYYxYYxYYYXyxyXyyyXyyXyyyxYYY` | 45 | 45 | $(-1,2)$ |

The ordered exponent rows along the source arm are $((-1,3),(0,-1))\to((-1,2),(0,-1))\to((-1,2),(1,-3))$. The arm from the target gives $((0,-1),(1,-2))\to((0,-1),(1,-3))\to((-1,2),(1,-3))$. The middle row determinant is $+1$ in native order and $-1$ in logical $(A,B)$ order. Thus the same six-product integer schedule classification applies here as for any equal unimodular ordered rows.

## Arm recovery and replay

The E45 boundary product of five based conjugates freely reduces to the identity. Its first three leaves are the source leaves, with labels $(1,+),(1,-),(0,-)$. Inverting the suffix reverses the two remaining leaves and their signs to give target labels $(1,+),(0,+)$. The script checks the full raw boundary identity against the pinned E45, E47 and E48 data, and both oriented lists against E45 and E47.

Write $C_g(w)=gwg^{-1}$ with implicit free reduction. If $(a,b)=\phi(P_1)$, let $b_0=C_{g_0}(b)$, and take the first source product to give $U=aC_r(b_0)$. The second gives $H=b_0 C_s(U^{-1})$. The source leaves use whiskers $g_0,g_B,g_A$ in their displayed order, with $s=g_A$ and $r=\operatorname{red}(g_A^{-1}g_Bg_0^{-1})$. From $P_4=(c,d)$, first form $d_0=C_{h_0}(d)$, then $H=d_0 C_Y(c)$ and finally $V=cH^{-1}$.

| Parameter | Exact whisker |
| --- | --- |
| $g_0$ | `yyyXYYYxyyyyXYYxyyyXYYxYYY` |
| $g_B$ | `yyyXYYYxyyyyXYYxYYYxYYYxYXyxYYYXyyxYYYYYY` |
| $s=g_A$ | `yyyXYYYxyyyyXYYYxYYYxyXyyyXyyyX` |
| $r$ | `xYYYxYYYxYXyyyXyxYYYxYYYxYXyxYYYXyyxYYYXyyxYYYXyyxYYYYXyyyxYYY` |
| $h_0$ | `yyyXYYYxYYxYYYxY` |

The replay constructs the elementary move sequences from the E45 witnesses and the frozen mounting convention. It checks the two full based states and the actual signed multiplier for every product, expands outer conjugation letter by letter from the rightmost letter to the leftmost, and verifies the stored state after each operation. The inverse of an elementary right multiplication inverts the current multiplier, performs the same right multiplication, and restores the multiplier. Inverting each operation in reverse order generates the two inverse ledgers, including the final inverse basis move on the source side. Both inverse ledgers replay back to their original tuples.

| Ledger | Basis | Inversions | Single-letter conjugations | Right products | Saved elementary states |
| --- | ---: | ---: | ---: | ---: | ---: |
| $P_1\to(U,H)$ | 1 | 2 | 212 | 2 | 217 |
| $(U,H)\to P_1$ | 1 | 6 | 212 | 2 | 221 |
| $P_4\to(V,H)$ | 0 | 2 | 18 | 2 | 22 |
| $(V,H)\to P_4$ | 0 | 6 | 18 | 2 | 26 |

E48 agrees on the fitted tuples, the before and after states of every signed product, the exact partners and their cyclic cores. In E47 and E48 the eight signed one-product comparisons and two opposite-sign zero-product comparisons fail in abelianization. The other two zero-product comparisons fail by cyclic length. The replay recomputed all twelve sign and outcome entries. [E48 independent replay](../../../05_certificates/reviews/E48_REALIZED_PARTNER_REPLAY_20261202.md)

## Held-slot control

In the B12 representation over $\mathbb F_{11}$, use $x\mapsto\bigl(\begin{smallmatrix}0&10\\1&2\end{smallmatrix}\bigr)$ and $y\mapsto\bigl(\begin{smallmatrix}1&0\\8&1\end{smallmatrix}\bigr)$. Both have determinant one. Multiplying along the exact based words gives
\[
 H\longmapsto I,\qquad
 U\longmapsto\begin{pmatrix}9&5\\3&3\end{pmatrix},\qquad
 V\longmapsto\begin{pmatrix}10&9\\1&1\end{pmatrix}.
\]
The representation factors through $F(x,y)/\langle\!\langle H\rangle\!\rangle$, and the partner traces are $1$ and $0$. Conjugacy and inversion preserve trace in $\mathrm{SL}_2$. Every product in a middle holding the signed class of $H$ leaves the partner unchanged in the quotient up to signed conjugacy. The trace difference therefore excludes such a middle of any length for these partners in the fitted basis. A product targeting the common slot changes the premise of this argument. [SPB B12](../../../08_last_circle_proof/03_smooth_handle_cancellation/02_signed_presentation_bridge/notes/B12_ACTUAL_MIDDLE_LEDGER_20261202.md)

## Reproduction and scope

Run from the repository root. Python 3.10.0 completed the replay in roughly 0.05 seconds. The script imports no CERT implementation and generates no search states or placements.

```sh
python3 -B papers/investigations-2/14_andrews_curtis_and_handle_presentations/02_six_product_paths/numerics/e02_native_replay.py
```

| Input receipt | SHA-256 |
| --- | --- |
| [E45](../../../05_certificates/numerics/e45_control_middle_replay_receipt.json) | `3ef9fee712a9e6437fd42f6c05ed7b35a468061b8493568966b39b6df4f11931` |
| [E47](../../../05_certificates/numerics/e47_realized_partners_receipt.json) | `969b46b6d7ede64764dff8640c78a951aa507e37a22fc38aeae0a405f13490c6` |
| [E48](../../../05_certificates/numerics/e48_realized_partner_replay_receipt.json) | `be2b033b74fe4cb90349942229976095e89095b091dbf182fb19722e7e39155f` |

The compared objects are the sole original tag-168 fit and its exact two arms. ACP E06 gives the inherited six-product lower bound on their middle. A six-product changed-slot witness would attain ten through these arms. [ACP E06](../../reviews/E06_EIGHT_MOUNT_TRANSFER_20261202.md)
