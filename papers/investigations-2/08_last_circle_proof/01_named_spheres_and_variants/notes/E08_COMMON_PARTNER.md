# NSV-E08 · The constructed common partner fails its middle comparison

29 November 2026, prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen packet records `gpt-6.2-sol` at ultra effort. Serving metadata are unavailable. Input revision `fe5ddadc280501b96af2b4d930a818c9c1528fdf` and the fixed R05 word. Outer based certificates and exact finite witness, pending non-author replay. [Frozen request](../research-progress/handoffs/REQUEST_E08_PATCHED_WORD_20261129.md) · [Generator and replay](../numerics/e08_common_partner.py)

In the original ordered basis $x,y$, both outer blocks reach the prescribed middle word on their respective held relators. The middle block fails in $\mathrm{SL}_2(\mathbb F_{11})$, where the middle word maps to the identity and the two possible partners have traces $7$ and $5$.

## Exact words and outer equalities

Use capitals for inverses. Set $a=x^{-1}yx$, $b=y$, $r=a^2b^{-3}=\mathtt{XyyxYYY}$, and $h=a^3b^{-4}=\mathtt{XyyyxYYYY}$. The symmetric native start is $(r,s)$ for $s=\mathtt{YxxyXXX}$. The certified K3 seed is $(h,t^{-1})$ for $t=\mathtt{yXXyx}$ and $t^{-1}=\mathtt{XYxxY}$. Write ${}^{g} f=gfg^{-1}$. Cancelling the displayed powers of $a,b$ gives the two free-group identities
$$
c=h b r^{-1} b^{-1}=a b^{-1},\qquad
c\,(b c b^{-1})=a^2 b^{-2}=r b.
$$
Consequently the following signed product of conjugates is equal to $b$ as a based free-group word.
$$
L=r^{-1} h\,{}^{b}(r^{-1})\,{}^{b}h\,{}^{b^2}(r^{-1}).
$$
Deleting exactly the $r$ factors gives $v=h\,{}^{b}h$, while deleting the $h$ factors gives $z=r^{-1}\,{}^{b}(r^{-1})\,{}^{b^2}(r^{-1})$. Thus in the quotient by $r$, $v=b$ and $z=1$, and in the quotient by $h$, $v=1$ and $z=b$. For $A(q)=q^{-1}x^2 qx^{-2}$ and $B(q)=qx^{-2}qx^2$, the proposed word $w=A(v)B(z)x^{-1}$ has based reductions as follows.

| Word | Exact freely reduced word |
| --- | --- |
| $v$ | `XyyyxYYYXyyyxYYYYY` |
| $z$ | `yyyXYYxyyyyXYYxyyyyXYYxYY` |
| $w$ | `yyyyyXYYYxyyyXYYYxxyyyxYYYXyyyxYYYYYXXyyyXYYxyyyyXYYxyyyyXYYxYYXXyyyXYYxyyyyXYYxyyyyXYYxYYx` |

Here $w$ has length $91$ and exponent row $(-1,6)$. Its images in the two outer quotients are $A(b)x^{-1}=s$ and $B(b)x^{-1}=t$, respectively. In ordered generator and relator order, the abelianization determinants of $(r,s)$, $(r,w)$, $(h,w)$ and $(h,t)$ are all $-1$. The last inversion on $t$ gives K3 with determinant $+1$. The exact AK(3) endpoint of the separately checked suffix has determinant $-1$. [Native endpoints](../../../../master-2/brainstorm/notes/GATE3_REASSESSMENT_20261129.md) · [K3 seed and suffix](../../../05_certificates/reviews/E24_SEED_REPLAY_20261129.md)

## Signed elementary outer ledgers

To erase one designated conjugate factor in a raw partner $u g p^\epsilon g^{-1}d$, right multiply by the conjugate of $p^{-\epsilon}$ with whisker $d^{-1}g$. The result freely reduces to $ud$, where $p$ is the held relator. Sometimes the raw suffix $d$ already contains other relator factors. It is still an explicit word in the original generators. Each step uses the raw suffix after previous erasures and freely reduces the correction whisker before replay. To reverse the erasures, reverse the list of correction factors and flip every exponent.

The native block uses the intermediate raw product $A(L)B(z)x^{-1}$. Erasing the six $r$ factors in $B(z)$ gives $s$, while erasing the six in $A(L)$ gives $w$. Reverse the former erasure and follow the latter to obtain $(r,s)\to(r,w)$. The target block uses $A(v)B(L)x^{-1}$. Erasing the four $h$ factors in $B(L)$ gives $w$, while erasing the four in $A(v)$ gives $t$. Reverse the former erasure and follow the latter to obtain $(h,w)\to(h,t)$, then invert the partner to obtain the exact ordered K3 seed.

The generator expands each correction into inversions as required, single signed-letter conjugations of the held relator, one right multiplication of the partner, and restoration of the original held word. It emits all literal based pairs and replays every state with the CERT-E24 free reduction algorithm. The three ledgers use the original basis throughout.

| Ledger | Single-letter conjugations | Inversions | Right multiplications | Based peak total / single length | SHA-256 |
| --- | ---: | ---: | ---: | ---: | --- |
| $(r,s)\to(r,w)$ | 1036 | 18 | 12 | 212 / 131 | `89f14008cc1dcd05e8bf119353bb7a505f1bbf6a4f03a535a24d591bbe9e5a7a` |
| $(h,w)\to(h,t^{-1})$ | 264 | 5 | 8 | 112 / 91 | `31b89c16c02e03af342c1d6567414102c72bff30414048c12dc941d178bb7a13` |
| K3 to exact AK(3) | 37 | 5 | 5 | 23 / 14 | `a483dc206afe28f09fdf89d6070b255b611e3e964022f6bd782db1e0acf44e41` |

For the first two rows the hash covers the generated ledger object encoded as UTF-8 JSON with sorted keys, comma and colon separators without spaces, and no terminal newline. The last row hashes the entire original CERT-E23 receipt. That suffix was replayed anew by the CERT-E24 interpreter and ends at `(xyxYXY,xxxYYYY)`. [Original suffix receipt](../../../05_certificates/numerics/e23_k3_control_receipt.json) · [Suffix replay interpreter](../../../05_certificates/numerics/e24_seed_ledger_replay.py)

## Fixed-basis middle obstruction

If the middle block changes $r$ to $h$ while holding the signed conjugacy class of $w$, their images in $F(x,y)/\langle\!\langle w\rangle\!\rangle$ must be conjugate up to inversion. Take the assignments
$$
\rho(x)=\begin{pmatrix}0&10\\1&10\end{pmatrix},\qquad
\rho(y)=\begin{pmatrix}0&2\\5&9\end{pmatrix}
\qquad\text{over }\mathbb F_{11}.
$$
Both determinants are $-10\equiv1$. Evaluation gives
$$
\rho(A(v))=\begin{pmatrix}2&7\\8&1\end{pmatrix},\qquad
\rho(B(z))=\begin{pmatrix}4&6\\2&6\end{pmatrix},\qquad
\rho(A(v))\rho(B(z))=\rho(x),
$$
so $\rho(w)=I$. The images of the two partners are
$$
\rho(r)=\begin{pmatrix}8&6\\4&10\end{pmatrix},\qquad
\rho(h)=\begin{pmatrix}0&6\\9&5\end{pmatrix}.
$$
Their determinants are $56\equiv1$ and $-54\equiv1$. Their traces are $7$ and $5$. Conjugation and inversion preserve the trace in $\mathrm{SL}_2(\mathbb F_{11})$. Hence the middle block with these actual original-basis outer pairs is impossible at every word length. The conclusion is equivariant under a common simultaneous change of basis on all three words. A relative automorphism of one outer leg that stabilizes the signed conjugacy class of $w$ could change the other relator in that leg. That stabilizer action remains unchecked. Smooth identification of the native boundary remains open.

## Bounded search and reproduction

The search took one $x$ representative of each cycle type with every $y$ in $S_n$. The matrix search used the scalars and one determinant-one companion $\begin{pmatrix}0&-1\\1&t\end{pmatrix}$ per trace for $x$, and every $y$ of determinant one. These are representatives up to simultaneous conjugation by $\mathrm{GL}_2$: for a nonscalar $x$ choose a vector $u$ independent of $xu$ and use $(u,xu)$ as the basis. The search used at most 100,000 pairs per prime and stopped on the first witness at $p=11$. The stated pairs are tested in lexicographic $y$ order, with scalars before companions in ascending trace order for the matrices. Counts of pairs tested and of those killing $w$ are

| Target | Tested | Kill $w$ | Discriminator |
| --- | ---: | ---: | --- |
| $S_1$ | 1 | 1 | Equal cycle types |
| $S_2$ | 4 | 2 | Equal cycle types |
| $S_3$ | 18 | 9 | Equal cycle types |
| $S_4$ | 120 | 26 | Equal cycle types |
| $S_5$ | 840 | 86 | Equal cycle types |
| $S_6$ | 7920 | 483 | Equal cycle types |
| $\mathrm{SL}_2(\mathbb F_2)$ | 18 | 9 | Equal traces |
| $\mathrm{SL}_2(\mathbb F_3)$ | 120 | 24 | Equal traces |
| $\mathrm{SL}_2(\mathbb F_5)$ | 840 | 80 | Equal traces |
| $\mathrm{SL}_2(\mathbb F_7)$ | 3024 | 178 | Equal traces |
| $\mathrm{SL}_2(\mathbb F_{11})$ | 15861 | 571 | First unequal trace at last tested pair |

Reproduce with Python 3.10.0 from the repository root. The optional flag exports the literal based states.

```sh
python3 -B papers/investigations-2/08_last_circle_proof/01_named_spheres_and_variants/numerics/e08_common_partner.py
python3 -B papers/investigations-2/08_last_circle_proof/01_named_spheres_and_variants/numerics/e08_common_partner.py --ledgers /tmp/sp4-nsv-e08-ledgers.json
```
