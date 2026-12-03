# SP4-ACG-E03 r1 · Replay of the counting lower bound

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. The request records a selected `gpt-6.2-astra`/ultra lead and specifies `gpt-6.2-sol`/ultra for the bounded review. The review ran as a separate Codex GPT-6 agent. The independently served variant, effort and tier are unavailable. Checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0`. Input SHA-256 prefixes are `d8ca60a3b049` for E01 and `692992d94205` for the E03 r1 freeze. [E01](../notes/E01_COUNT.md) · [Frozen request](../research-progress/handoffs/B03_DIGITS_E03_E05_E06_20261202.md) · [Graph](../research-overview/OVERVIEW.md)

**Verdict.** E01 replays for every integer $k$ in the ordered, fixed-basis graph with either slot eligible for a product and arbitrary independent signed conjugation at zero cost. The explicit homogeneous counting quasimorphism has $\phi(H)=\phi(x)=0$, $\phi(W)=1$ and $2\le D(\phi)\le4$. Every path of $m$ products to the literal $(H,xW^k)$ satisfies $2^mD(\phi)\ge |k|$, so $d(k)\ge\log_2(|k|/4)$ when $k\ne0$. The seven controls agree with this estimate, including the negative endpoints whose small powers have zero count.

## Cyclic words and normalization

Work in the discrete free group $F(x,y)$. Set $X=x^{-1}$, $Y=y^{-1}$ and $P=xyxYX$. Then $H=PY$, $P^{-1}=xyXYX$, and $HyH^{-1}Y=PyP^{-1}Y$. The reduced word of $W=[H,y]$ is $w=\texttt{xyxYXyxyXYXY}$ and its inverse word is $u=\texttt{yxyxYXYxyXYX}$. Both have length twelve and their power junctions are the reduced pairs $Yx$ and $Xy$, respectively.

Compare the first four letters of each length-twelve window of the cyclic period $w$ with the prefixes `xyxY` and `yxyx`. The complete list for starts 1 through 12 is

```text
xyxY yxYX xYXy YXyx Xyxy yxyX xyXY yXYX XYXY YXYx XYxy Yxyx
```

Only start 1 fits either prefix and its full window is $w$. Reversing and inverting each window pairs the $w$-period windows bijectively with the $u$-period windows. Thus only a period-aligned start matches $u$ in $u^\infty$, and $w$ never occurs there. The aligned copies in both cases are disjoint. For $H=\texttt{xyxYXY}$, the cyclic four-letter prefixes in order are `xyxY`, `yxYX`, `xYXY`, `YXYx`, `XYxy`, `Yxyx`. The matching prefix at start 1 has sixth letter $Y$, whereas $w$ has $y$. There are no other candidates. Powers of the single letters $x,y$ contain neither pattern. An ephemeral finite string check confirmed the complete lists, inverse-period matches and small-power values below.

Let $c_v(g)$ count the maximum number of disjoint copies of a reduced pattern $v$ in the reduced word of $g$, and put $h=c_w-c_u$. The period check gives $h(W^n)=n$ and $h(H^n)=h(x^n)=h(y^n)=0$ for $n\ge1$. Inversion reverses and inverts the disjoint intervals, so $h(g^{-1})=-h(g)$. This is the little count of Calegari's *scl*, Definition 2.25. [Author's edition, p. 21](https://math.uchicago.edu/~dannyc/books/scl/scl.pdf#page=30)

## The two defects

Calegari's Proposition 2.30(2) gives $D(h)=2$, since $w=PyP^{-1}Y$ has the second displayed form there as a reduced expression. The size-two defect also has a direct witness. The words $w$ and $yw$ each contain one $w$ and no $u$. In $yw$, the extra possible start has seventh letter $y$, whereas $u$ has $Y$. Their product reduces to $PyyP^{-1}Y$, of length thirteen. Each of its two length-twelve windows contains `yy`, absent in both $w,u$, so $h(w\cdot yw)=0$. [Author's edition, pp. 22–23](https://math.uchicago.edu/~dannyc/books/scl/scl.pdf#page=31)

Lemma 2.21 applies to this finite-defect $h$ and gives $q(g)=\lim_{n\to\infty}h(g^n)/n$, homogeneous, with $\lvert q(g)-h(g)\rvert\le D(h)$. Oddness holds at every $n$ and passes to the limit. For any $t\in F$, comparing $h(tg^nt^{-1})$ with $h(g^n)$ costs at most $2D(h)$ by two product estimates and oddness. Division by $n$ gives conjugacy invariance. To check the homogenization constant directly, expand $(ab)^n=a^n(a^{-(n-1)}ba^{n-1})\cdots(a^{-1}ba)b$. The $n$ joins cost at most $nD(h)$, and replacing the $h$-value of each conjugate of $b$ by $q(b)$ costs at most another $D(h)$ per factor. Division by $n$ and passage to the limit give $D(q)\le 2D(h)=4$, the bound of Corollary 2.59. [Lemma 2.21 and §2.2.3, pp. 18–19](https://math.uchicago.edu/~dannyc/books/scl/scl.pdf#page=27) · [Corollary 2.59, p. 31](https://math.uchicago.edu/~dannyc/books/scl/scl.pdf#page=40)

The period counts give $q(W)=1$ and $q(H)=q(x)=q(y)=0$. A real homomorphism agreeing with $q$ on $H,x$ vanishes, since the exponent rows $(1,-1),(1,0)$ form a basis. The normalization is therefore $\phi=q$. At $(HyH^{-1},Y)$ the $\phi$-defect has magnitude one. At $(x,W^{-2})$ it has magnitude two, by the endpoint computation below. These witnesses and homogenization certify $2\le D(\phi)\le4$. The exact homogeneous defect is undetermined by this replay.

## Literal endpoint computations

For $k>0$, the literal reduced word $xw^k$ is cyclically reduced. In its powers, every occurrence meeting a prefixed $x$ either includes `xx` or ends at the prefixed $x$. Both patterns lack `xx` and end in $Y,X$, respectively. Within each $w^k$ block the complete matches are exactly the $k$ aligned copies of $w$. Thus $\phi(xW^k)=k$ for $k>0$ and $\phi(x)=0$.

For $k=-j<0$, strip the conjugating prefix `xyx` and inverse suffix `XYX` from $xu^j$. In the remaining word the first letter is position 3 of the first $u$ and the last is position 9 of the last $u$. These are both $y$, so the representative is cyclically reduced. Any window crossing a new power junction contains `yy` and misses both patterns. The windows within the remaining substring occur in $u^j$, whose only matches are aligned copies of $u$. Precisely the internal $j-2$ copies remain for $j\ge2$. The case $j=1$ leaves the length-seven word `yxYXYxy`. The formula for all $j\ge1$ is $\phi(xW^{-j})=-\max(j-2,0)$. In particular $\lvert\phi(xW^{-2})-\phi(x)-\phi(W^{-2})\rvert=2$.

## Unrestricted paths and the seven controls

In the project graph a charged update changes $r_i$ to $r_i a r_l^\epsilon a^{-1}$, where $i\ne l$, $a\in F$ is arbitrary, and $\epsilon\in\{1,-1\}$. The other slot can be restored by free operations. For $D=D(\phi)$ and $M=\max_l\lvert\phi(r_l)\rvert$, any free operation preserves $M$. A product yields a changed absolute value bounded by $\lvert\phi(r_i)\rvert+\lvert\phi(r_l)\rvert+D\le 2M+D$, and the untouched slot contributes at most $M$. Starting at $M_0=0$ gives $M_m\le (2^m-1)D$. At the endpoint $M_m=\lvert\phi(xW^k)\rvert\ge |k|-D$, from the product estimate and $\phi(W^k)=k$ for either sign. Consequently $2^mD\ge |k|$. This argument includes arbitrary intermediate lengths and both choices of live slot. The usual underlying operations are in Andrews and Curtis, §1. The slot order, fixed basis and zero-cost operations are the branch conventions. [Original scan, pp. 192–193](https://scispace.com/pdf/free-groups-and-handlebodies-1ftppv9dqq.pdf#page=1) · [Fixed graph](../research-overview/OVERVIEW.md)

The upper bound $2|k|$ follows by holding $H$ and appending the signed factors $H,\,yH^{-1}Y$ for a copy of $W$, or $yHY,\,H^{-1}$ for a copy of $W^{-1}$. The initial tuple normally generates $F$ because killing $x$ leaves $H=y^{-1}$. Each operation preserves normal closure, so the displayed upper-bound paths remain in the specified class of tuples.

For exact control distances I used the parent held-distance theorem $d_H(x,xW^k)=2|k|$ as a shared input. The two endpoint exponent matrices are the same and invertible modulo two. Each product left-multiplies by one of the distinct elementary transvections, which act as transpositions of the three nonzero vectors. This forces even length. At length two the two labels agree. At length four there are zero, two or four first-slot updates, since a single first-slot update and three second-slot updates, or the exchanged assignment, give a conjugate of a nonidentity product of the two transvections. With zero first-slot updates the path already holds $H$. With every update in the first slot, the partner class is constant. With exactly two first-slot updates, their based equations can be written $hu=z$ and $z'v=h'$, with $h,h'$ signed conjugates of $H$ and $z,z'$ in the same signed conjugacy class. The first equation gives a held edge $u\mapsto uh=h^{-1}zh$. The reversed second equation $h'v^{-1}=z'$ gives a held edge $v^{-1}\mapsto v^{-1}h'\sim z'$. The signed conjugacy class of $z,z'$ joins these edges, one reversed, for cost two. All exterior partner products already use signed conjugates of $H$. Thus every path of at most four products has a held comparison of no greater cost. Together with the all-integer upper bound this gives the exact control distances. [Held theorem replay](../../reviews/D05_HELD_RELATOR_AND_FAMILY_20261202.md) · [Parent short-path replay](../../reviews/E03_SIX_PRODUCTS_REPLAY_20261202.md) · [Parent return replay](../../reviews/E05_OUTER_EDGE_AND_TWO_RETURNS_20261202.md)

| $k$ | $\phi(xW^k)$ | $d(k)$ | $2^{d(k)}\cdot2$ |
| ---: | ---: | ---: | ---: |
| $-3$ | $-1$ | $6$ | $128$ |
| $-2$ | $0$ | $4$ | $32$ |
| $-1$ | $0$ | $2$ | $8$ |
| $0$ | $0$ | $0$ | $2$ |
| $1$ | $1$ | $2$ | $8$ |
| $2$ | $2$ | $4$ | $32$ |
| $3$ | $3$ | $6$ | $128$ |

Each last-column entry is at most $2^{d(k)}D(\phi)$ and at least $|k|$. The replay covers the all-integer divergence milestone. A failure of the cyclic-word counts, the cited defect bound for the little count, or the ordered move convention would reopen this proof. [Sole register](../research-progress/REGISTER.md)
