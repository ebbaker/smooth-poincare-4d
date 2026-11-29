# NSV-E25 · Signed stabilizers of the integer whisker family

29 November 2026, prepared for Edward B. Baker III with OpenAI Codex
assistance. Input revision `7d7a0b949290e23d1aeedcaeab9d703f263d0bf8`
and the working E22 return. The bounded E packet specifies `gpt-6.2-sol`
at ultra effort. Actual serving settings are unavailable.
[Request](../research-progress/handoffs/REQUEST_R12_AND_REPLAY_20261129.md)
· [Exact checker](../numerics/e25_family_stabilizers.py)

For every integer $j$, the signed cyclic stabilizer of the prescribed
middle word $w_j$ is exactly $\operatorname{Inn}(F_2)$. Here the signed
cyclic class consists of the conjugacy classes of $w_j$ and $w_j^{-1}$.
The proof uses normalized cyclic words and counts of probes of at most
three letters. Independent E26 replay is pending.

## Normalization and possible twists

Use the E22 words $w_j=A(v)z^jT(z)z^{-j}$ with the same ordered basis and
uppercase inverse convention. In what follows write $A=A(v)$ and
$T=T(z)$. Their exponent rows are $(0,0)$ and $(-1,6)$, so every $w_j$
has row $(-1,6)$. The automorphism $\nu$ sends $x\mapsto y^{-1}x^6$,
$y\mapsto x$. Its inverse sends $x\mapsto y$, $y\mapsto y^6x^{-1}$.
Let $W_j$ be the cyclically reduced form after applying $\nu$. Its row is
$(0,1)$. In generator-row convention, any outer stabilizer must have
rows $(\varepsilon,\ell)$ and $(0,\delta)$ with
$\varepsilon,\delta\in\{1,-1\}$ and $\ell\in\mathbb Z$. A lift is
$x\mapsto x^\varepsilon y^\ell$, $y\mapsto y^\delta$. By Nielsen's
rank-two theorem the kernel of abelianization on automorphisms is
$\operatorname{Inn}(F_2)$. Thus the one displayed lift tests each possible
outer class. [E22 words](E22_INTEGER_WHISKERS.md) · [E13 normalization](E13_FIRST_SURVIVOR.md)
· [Kassel–Reutenauer, arXiv:math/0507219v1, proof of Proposition 1.12 and reference 26](https://arxiv.org/pdf/math/0507219#page=11)

For consecutive $x$-letter signs $s,t$ with cyclic gap $y^m$, the lifted
exponent of the gap is $\delta m+\ell(s+t)/2$. An opposite-sign gap has
$m\ne0$ and retains a nonzero exponent. A same-sign gap can vanish and
leave two equally signed $x$-letters. Therefore every $x$-letter survives
cyclic reduction. A same-sign gap originally zero adds $|\ell|$ to
length. A same-sign gap originally nonzero reduces length by at most
$|\ell|$, by the reverse triangle inequality. Opposite-sign gaps leave
length unchanged. If $N_0,N_1$ are the numbers of the two kinds of
same-sign gaps, the lift increases cyclic length by at least
$(N_0-N_1)|\ell|$. The counts below force $\ell=0$ on both rays and at zero.

## Cyclic words on the two rays

Write $\operatorname{red}$ for free reduction. Direct substitution gives
$\operatorname{red}(\nu(z))=PDP^{-1}$ with these words and the following
two conjugated factors.

| Factor | Word |
| --- | --- |
| $P$ | `XXX` |
| $D$ | `yXXYxxxxyXXYxxxxyXXYx` |
| $\alpha=\operatorname{red}(P^{-1}\nu(A)P)$ | `xxyXXXYxxxyXXXYxxxxxxYxxxxxxxxxYXXXyxxxYXXXXXyXXXXXXyXXX` |
| $\tau=\operatorname{red}(P^{-1}\nu(T)P)$ | `yXXYxxxxyXXYxxxxyXXYXXyXXXXXXyXXXyXXYxxxxyXXYxxxxyXXYxxxxYxxx` |

The word $D$ is cyclically reduced and has length 21. For
$j=\sigma n$, $\sigma\in\{1,-1\}$, $n\ge3$, put $D_\sigma=D^\sigma$
as a reduced word and set
\[
U_\sigma=\operatorname{red}(D_\sigma^{-1}\alpha D_\sigma),\qquad
V_\sigma=\operatorname{red}(D_\sigma\tau D_\sigma^{-1}).
\]
Then a cyclically reduced rotation of $W_j$ is
\[
U_\sigma D_\sigma^{n-2}V_\sigma D_\sigma^{-(n-2)}.
\]
Indeed, expanding the fixed factors gives
$D_\sigma^{-1}(\alpha D_\sigma^n\tau D_\sigma^{-n})D_\sigma$,
and $\alpha D_\sigma^n\tau D_\sigma^{-n}$ is conjugate to $\nu(w_j)$.
The two $U_\sigma$ have length 98. The $V_\sigma$ have lengths 101 and
63 for $\sigma=+1,-1$, respectively. The endpoint-letter pairs across
all possible junctions are as follows, including the cyclic seam.

| $\sigma$ | $U_\sigma D_\sigma$ | $D_\sigma D_\sigma$ | $D_\sigma V_\sigma$ | $V_\sigma D_\sigma^{-1}$ | $D_\sigma^{-1}D_\sigma^{-1}$ | $D_\sigma^{-1}U_\sigma$ |
| --- | --- | --- | --- | --- | --- | --- |
| $+1$ | `xy` | `xy` | `xy` | `YX` | `YX` | `YX` |
| $-1$ | `YX` | `YX` | `YX` | `xy` | `xy` | `xy` |

Every listed pair is reduced. Thus the displayed cyclic representative
is reduced for every $n\ge3$, with no growth in the number of junction
types. For a cyclic probe of length at most three, the block containing
its start determines whether it meets a junction. Since each of the
four blocks has length at least the probe length, a probe crosses at
most one junction. Starts in $U_\sigma,V_\sigma$ and the last copies
of $D_\sigma,D_\sigma^{-1}$ contribute the same values at every $n\ge3$.
Each increase of $n$ adds one copy of each period with the same period
following it. The increment in the cyclic tally is therefore the sum
of the cyclic tallies of $D$ and $D^{-1}$. This proves the affine formulas
from the base at $n=3$ and the two short periods. Direct reduction of
$w_{-2},w_{-1},w_0,w_1,w_2$ handles the exceptional indices.

## Tally and sign exclusions

Let $C(p)$ count starts of the cyclic probe $p$ in $W_j$. The count of
`yy` and `YY` is zero in the ray bases, both periods and all exceptional
words. Since $W_j$ is cyclically reduced, every gap has length at most
one. Thus $N_0=C(\mathtt{xx})+C(\mathtt{XX})$ and $N_1$ is the sum of
the counts of `xyx`, `xYx`, `XyX` and `XYX`. Define
$D_1=C(\mathtt{xx})-C(\mathtt{XX})$ and
$D_2=C(\mathtt{xy})-C(\mathtt{yx})$. The two periods together give the
increment $(42,18,0,0,0)$ in the columns below. The checker also verifies
the counts and the cyclic representatives directly through $|j|=5$.

| Index | Cyclic length | $N_0$ | $N_1$ | $D_1$ | $D_2$ |
| ---: | ---: | ---: | ---: | ---: | ---: |
| $j=-n$, $n\ge3$ | $77+42n$ | $51+18n$ | 7 | 3 | 6 |
| $-2$ | 161 | 87 | 7 | 3 | 6 |
| $-1$ | 119 | 69 | 7 | 3 | 6 |
| $0$ | 117 | 67 | 9 | 5 | 5 |
| $1$ | 157 | 83 | 11 | 3 | 6 |
| $2$ | 199 | 101 | 11 | 3 | 6 |
| $j=n$, $n\ge3$ | $115+42n$ | $65+18n$ | 11 | 3 | 6 |

In every row $N_0>N_1$, hence $\ell=0$. The abelianization row requires
comparison to $W_j$ when $\delta=+1$ and to $W_j^{-1}$ when $\delta=-1$.
For $(\varepsilon,\delta)=(-1,+1)$ the count of `xx` in the image is
$C(\mathtt{XX})$, whereas in $W_j$ it is $C(\mathtt{xx})$, so $D_1>0$
excludes this sign. For $(+1,-1)$ the image count of `xx` is
$C(\mathtt{xx})$, whereas the count in $W_j^{-1}$ is $C(\mathtt{XX})$,
again excluded by $D_1>0$. For $(-1,-1)$ the image count of `XY` is
$C(\mathtt{xy})$ and the count of `XY` in $W_j^{-1}$ is
$C(\mathtt{yx})$. The positivity of $D_2$ excludes this sign.
The only remaining outer lift is the identity.

After independent replay, for any E22-covered index this calculation
allows the middle-block obstruction to include relative basis changes
whose composite preserves the specified signed held class. Transport
the quotient by the normal closure of the held word through each basis
change. The composite induces inner conjugation in the middle quotient,
and the partner's relator multiplications by conjugates of the held
word vanish there. The E22 trace or cycle-type comparison therefore
continues to obstruct those blocks. This application concerns each
covered $j$ separately with the two prescribed outer partners. The
E22 complement and the smooth identification remain open.

The checker ran in 0.042 seconds using Python 3.10.0.

```sh
python3 -B papers/investigations-2/08_last_circle_proof/01_named_spheres_and_variants/numerics/e25_family_stabilizers.py
```
