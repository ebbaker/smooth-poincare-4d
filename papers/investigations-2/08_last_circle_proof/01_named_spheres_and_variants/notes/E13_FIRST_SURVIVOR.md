# NSV-E13 · The first surviving exponent and the two signed stabilizers

29 November 2026, prepared for Edward B. Baker III with OpenAI Codex
assistance. Bounded E packet on `fe5ddadc280501b96af2b4d930a818c9c1528fdf`
with working B06, E08 and E09. The dispatch specifies GPT-6.2 Sol / ultra.
Actual serving settings are unavailable. [Frozen request](../research-progress/handoffs/REQUEST_E13_E14_FIRST_SURVIVOR_20261129.md)
· [Exact checker](../numerics/e13_first_survivor.py)

**Result.** The middle quotient at $k=3$ separates $r,h$ by an
$\mathrm{SL}_2(\mathbf F_{29})$ representation. Both $k=0$ and $k=3$
have trivial signed cyclic stabilizer in $\operatorname{Out}(F_2)$.
The E08 and E13 obstructions for these two chosen middle words therefore
also apply to middle blocks allowing free-basis changes that carry
their held signed class to itself at the endpoints.

## Exact words

Work in the original fixed generators $x,y$, with uppercase inverses.
Use $r=\mathtt{XyyxYYY}$, $h=\mathtt{XyyyxYYYY}$ and
$C=[r,h]=r h r^{-1}h^{-1}$. From the signed native presentation and the
K3 endpoint with second word inverted, use
\[
 v=h(yhy^{-1}),\qquad
 z=r^{-1}(yr^{-1}y^{-1})(y^2r^{-1}y^{-2}),\qquad
 w=(v^{-1}x^2v x^{-2})(z x^{-2}z x^2)x^{-1}.
\]
The middle word is $w(k)=wC^k$. The outer comparisons of B06 and E08
hold for both values tested here because $C$ belongs to both normal
closures. The following exact freely reduced strings have lengths
$91$ and $151$, respectively. [B06 outer identities](B06_THREE_BLOCK_REDUCTION.md)
· [E08 construction](E08_COMMON_PARTNER.md) · [E09 finite sieve](E09_COMMUTATOR_FAMILY.md)

| $k$ | Based word $w(k)$ |
| ---: | --- |
| 0 | `yyyyyXYYYxyyyXYYYxxyyyxYYYXyyyxYYYYYXXyyyXYYxyyyyXYYxyyyyXYYxYYXXyyyXYYxyyyyXYYxyyyyXYYxYYx` |
| 3 | `yyyyyXYYYxyyyXYYYxxyyyxYYYXyyyxYYYYYXXyyyXYYxyyyyXYYxyyyyXYYxYYXXyyyXYYxyyyyXYYxyyyyXYYxxYYYXyyyxYXYYxyyyyXYxYYYXyyyxYXYYxyyyyXYxYYYXyyyxYXYYxyyyyXYYYx` |

## Matrix separation

Use row-major notation for the exact images.

| $k$ | Field | $x$ | $y$ | $r$ | $h$ | $(\operatorname{tr}r,\operatorname{tr}h)$ |
| ---: | --- | --- | --- | --- | --- | --- |
| 0 | $\mathbf F_{11}$ | (0,10,1,10) | (0,2,5,9) | (8,6,4,10) | (0,6,9,5) | (7,5) |
| 3 | $\mathbf F_{29}$ | (0,28,1,25) | (1,5,4,21) | (18,9,25,19) | (25,24,5,6) | (8,2) |

Each assignment has determinant one. The first row gives $w=I$, as in
E08. For the second row direct multiplication gives
\[
 w=-I,\qquad C=\begin{pmatrix}26&17\\18&4\end{pmatrix},\qquad C^3=-I.
\]
For the cube check, $\det C=1$ and $\operatorname{tr}C=1$ in
$\mathbf F_{29}$, so $C^2=C-I$ by Cayley–Hamilton.
Thus $wC^3=I$, also checked by direct evaluation of the full 151-letter
word. In each quotient the traces exclude conjugacy to either sign of
the other word since $\operatorname{tr}(G^{-1})=\operatorname{tr}G$ in
$\mathrm{SL}_2$.

For the search, scalar $x$ forces $r=h=y^{-1}$. A nonscalar determinant-one
$x$ is $\mathrm{GL}_2$ conjugate to
$\begin{psmallmatrix}0&-1\\1&a\end{psmallmatrix}$ for $a=\operatorname{tr}x$.
For each proposed $(a,b,c)=(\operatorname{tr}x,\operatorname{tr}y,
\operatorname{tr}(xy))$ in this basis, put
$y=\begin{psmallmatrix}u&v\\q&b-u\end{psmallmatrix}$.
The trace condition determines $v=c+q-a(b-u)$. To impose determinant
one, solve
\[
 q^2+(c-a(b-u))q+1-u(b-u)=0.
\]
Visit $u$ in ascending order and choose the smallest available $q$
in canonical residues at the first successful $u$. This constructs
at most one matrix lift per signature. At each $a$ evaluate the chosen
lifts in ascending $(u,q,v,b-u)$ order, using canonical residues.
For unequal partner traces test $wC^3=I$ by its factored formula and
replay the exact reduced word on a hit. The run considered 12,167
signatures and tested 12,145 lifts in $\mathbf F_{23}$, with no
separation in that screen. It considered 21,866 signatures and tested
21,502 lifts in $\mathbf F_{29}$ up to the first separation, whose
signature is $(25,22,4)$. The remaining primes in the packet were
unreached.

## Signed stabilizers

Both words have abelianization row $(-1,6)$ in original coordinates.
Normalize by the automorphism
\[
 x\longmapsto y^{-1}x^6,\qquad y\longmapsto x.
\]
Its inverse sends $x\mapsto y,\ y\mapsto y^6x^{-1}$, checked on both
generators in both compositions. After normalization the exponent row
is $(0,1)$. For a stabilizer of the signed cyclic class, its generator
rows must then have form $(\varepsilon,j),(0,\delta)$ for
$\varepsilon,\delta\in\{1,-1\}$ and $j\in\mathbb Z$. Use the lift
$x\mapsto x^\varepsilon y^j,\ y\mapsto y^\delta$. In rank two the kernel
of abelianization on automorphisms is $\operatorname{Inn}(F_2)$, so
testing one lift of each matrix suffices. [Nielsen's rank-two kernel theorem via Kassel–Reutenauer, v1, proof of Proposition 1.12, PDF p. 11](https://arxiv.org/pdf/math/0507219#page=11)
· [CERT-E22](../../../05_certificates/notes/E22_HELD_STABILIZER_20261129.md)
· [CERT-E29](../../../05_certificates/notes/E29_ALL_HELD_STABILIZERS_20261129.md)

In a normalized cyclically reduced word, a gap $y^m$ between
successive $x$-letters with signs $s,t$ becomes a gap with exponent
$\delta m+j(s+t)/2$. If $s=-t$, cyclic reduction of the original word
gives $m\ne0$, so the changed gap is still nonzero. A vanishing
same-sign gap leaves two equally signed $x$-letters. No $x$-letters
cancel, and cyclic length is therefore
\[
 L_x+\sum_i \left|\delta m_i+j(s_i+t_i)/2\right|.
\]
If length is preserved and there is a same-sign gap with exponent $m$,
its changed length is at most the original total $L_y$, giving
$|j|\le L_y+|m|$. Each of the two words has an adjacent same-sign pair
with $m=0$.

| $k$ | Normalized cyclic length | $L_x$ | $L_y$ | Bound on $|j|$ | Checked lifts | Length-preserving lifts | Signed class preserved |
| ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| 0 | 117 | 92 | 25 | 25 | 204 | all four signs at $j=0$ | $(1,1,0)$ |
| 3 | 181 | 138 | 43 | 43 | 348 | all four signs at $j=0$ | $(1,1,0)$ |

For all 552 lifts the checker freely and cyclically reduces the
substitution and verifies the length formula. On the length-preserving
lifts it compares least rotations to both orientations of the original
normalized cyclic word. The only match on either word is the identity
lift. Conjugating back by the normalization gives
$\operatorname{Inn}(F_2)$ as the full stabilizer in the original
generators.

If basis changes occur during a proposed middle block, carry the
quotients by the tracked held class along the induced isomorphisms. The
composite basis change preserves the signed held class and hence is
inner here. Conjugate products by the held word vanish in its quotient.
The required partner comparison then reduces to conjugacy up to
inversion in the fixed middle quotient, which the two representations
exclude. This settles the specified middle blocks at $0$ and $3$.
Different middle words, endpoint alignments and smooth recognition of
the native minus boundary remain open.

```sh
python3 -B papers/investigations-2/08_last_circle_proof/01_named_spheres_and_variants/numerics/e13_first_survivor.py
```
