# NSV-E22 · Finite images of the integer whisker family

29 November 2026, prepared for Edward B. Baker III with OpenAI Codex
assistance. Input revision `7d7a0b949290e23d1aeedcaeab9d703f263d0bf8` and
the working R12 request. The bounded E packet specifies `gpt-6.2-sol` at
ultra effort. Actual serving settings are unavailable.
[Request](../research-progress/handoffs/REQUEST_R12_AND_REPLAY_20261129.md)
· [Exact computation](../numerics/e22_integer_whiskers.py)

Finite images obstruct the fixed-basis middle block for **18,170 of 18,810
residue classes** in the family $g=y^j$, $d=1$. Exactly 640 classes survive
the tested finite groups. The first nonnegative survivor is $j=17$, and
the greatest negative survivor is $j=-37$.

## Fixed words and the finite-image criterion

Use the original ordered basis $(x,y)$ of the rank-two free group $F$,
with capitals denoting inverses. The native and K3 held words are
$r=\mathtt{XyyxYYY}$ and $h=\mathtt{XyyyxYYYY}$. The outer partners are
$s=\mathtt{YxxyXXX}$ and $t=\mathtt{yXXyx}$. Invert $t$ before the checked
K3 suffix. Define
\[
v=h(yhy^{-1}),\qquad
z=r^{-1}(yr^{-1}y^{-1})(y^2r^{-1}y^{-2}),\qquad
A(q)=q^{-1}x^2 q x^{-2},\quad T(q)=q x^{-2}q x.
\]
The B06 formula for $g=y^j$ gives the actual based word
$w_j=A(v)z^jT(z)z^{-j}$. In the quotient by $r$, $v=y$ and $z=1$,
so $w_j=A(y)x^{-1}=s$. In the quotient by $h$, $v=1$ and $z=y$,
so $w_j=y^j t y^{-j}$. These equalities hold for every $j\in\mathbb Z$.
[Common-partner construction](B06_THREE_BLOCK_REDUCTION.md)
· [K3 suffix](../../../05_certificates/notes/E23_K3_POSITIVE_CONTROL_20261129.md)

For an assignment $\rho$ into a finite group, let $Z=\rho(z)$,
$D=\rho(A(v))$, and $U=\rho(T(z))$. Let $m$ be the first positive return
of $U$ under conjugation by $Z$. Then $\rho(w_j)=1$ precisely when
$Z^jUZ^{-j}=D^{-1}$. If $D^{-1}$ lies in this orbit, it has a unique
index $a$ with $0\le a<m$, and the equality holds precisely at
$j\equiv a\pmod m$. The conjugation map is invertible, so this statement
also covers negative $j$. At those indices $\rho$ factors through the
middle one-relator quotient. If $\rho(r)$ and $\rho(h)$ have distinct
traces over a field, or distinct cycle types in a symmetric group, they
are separated up to conjugacy and inversion. Both operations preserve
each displayed invariant in the specified targets. This prevents a
middle block holding $w_j$ and changing $r$ to $h$ in the fixed basis.

## Direct witnesses

Matrix tuples are row-major. Permutation tuples list the images of
$0,\ldots,5$, with composition acting right to left. Each row below has
orbit length $m$ and $D^{-1}$ at index $a$. The two signatures are the
actual traces or sorted cycle lengths of the displayed relator images.
These ten rows suffice for the entire union. The script also prints
matrix or permutation data for the three redundant classes.

| $m$ | $a$ | Target | $\rho(x)$ | $\rho(y)$ | Signatures of $r,h$ |
| ---: | ---: | --- | --- | --- | --- |
| 3 | 0 | $\mathrm{SL}_2(\mathbf F_{17})$ | (0,16,1,11) | (0,4,4,5) | 11, 7 |
| 3 | 1 | $\mathrm{SL}_2(\mathbf F_5)$ | (0,4,1,4) | (0,2,2,2) | 3, 4 |
| 5 | 1 | $S_6$ | (0,2,3,4,5,1) | (1,0,4,5,3,2) | (1,5), (2,4) |
| 6 | 2 | $\mathrm{SL}_2(\mathbf F_{13})$ | (0,12,1,4) | (1,3,6,6) | 10, 5 |
| 9 | 2 | $\mathrm{SL}_2(\mathbf F_{17})$ | (0,16,1,5) | (1,9,0,1) | 12, 5 |
| 9 | 5 | $\mathrm{SL}_2(\mathbf F_{17})$ | (0,16,1,9) | (1,1,12,13) | 6, 9 |
| 11 | 0 | $\mathrm{SL}_2(\mathbf F_{11})$ | (0,10,1,10) | (0,5,2,2) | 4, 6 |
| 19 | 4 | $\mathrm{SL}_2(\mathbf F_{19})$ | (0,18,1,11) | (1,10,7,14) | 2, 4 |
| 19 | 10 | $\mathrm{SL}_2(\mathbf F_{19})$ | (0,18,1,12) | (0,8,7,14) | 5, 16 |
| 19 | 18 | $\mathrm{SL}_2(\mathbf F_{19})$ | (0,18,1,4) | (0,6,3,5) | 14, 3 |

In particular the R11 pair over $\mathbf F_5$ gives
$Z=(0,3,3,1)$, $D=(4,1,4,0)$, and the ordered orbit
\[
(1,3,4,3),\quad (0,4,1,4),\quad (2,1,3,2).
\]
The middle orbit entry is $D^{-1}$. Thus this assignment kills $w_1$
and $w_{-2}$, and the other two orbit entries give nonidentity values of
$w_j$. Every accepted pair was also checked against the literal word at
both $j=a$ and $j=a-m$.

## Exhaustion and complement

For each prime $p\le19$, enumerate the $p(p^2-1)$ matrices in
$\mathrm{SL}_2(\mathbf F_p)$. For $\rho(x)$ use the scalar matrices and
the companions $\begin{psmallmatrix}0&-1\\1&u\end{psmallmatrix}$ for
$u\in\mathbf F_p$. A nonscalar matrix has a vector $e$ with $e,\rho(x)e$
independent, and the characteristic polynomial in that basis gives the
companion. Simultaneous conjugation by a general linear matrix preserves
the word equations and signed conjugacy in $\mathrm{SL}_2$. For each
fixed $\rho(x)$, enumerate $\rho(y)$ modulo conjugation by powers of
$\rho(x)$. For $S_n$, take one $\rho(x)$ of each cycle type and reduce
$\rho(y)$ by the same rule. The identity is evaluated exactly in the
target group. When a matrix pair kills $w_j$ and the two traces agree,
the code also checks the actual conjugacy class of $\rho(h)$ and its
inverse by enumerating conjugators inside $\mathrm{SL}_2$. This adds no
witnesses. Cycle type already classifies conjugacy in the full $S_n$.

| Target | Tested pairs | Accepted pairs | $(m,a)$ |
| --- | ---: | ---: | --- |
| $\mathrm{SL}_2(\mathbf F_2)$ | 14 | 0 | ∅ |
| $\mathrm{SL}_2(\mathbf F_3)$ | 86 | 0 | ∅ |
| $\mathrm{SL}_2(\mathbf F_5)$ | 454 | 4 | (3,1) |
| $\mathrm{SL}_2(\mathbf F_7)$ | 1,376 | 0 | ∅ |
| $\mathrm{SL}_2(\mathbf F_{11})$ | 6,030 | 24 | (3,1), (11,0) |
| $\mathrm{SL}_2(\mathbf F_{13})$ | 10,014 | 4 | (6,2) |
| $\mathrm{SL}_2(\mathbf F_{17})$ | 24,512 | 22 | (3,0), (9,1), (9,2), (9,5), (9,7) |
| $\mathrm{SL}_2(\mathbf F_{19})$ | 35,486 | 52 | (3,1), (9,4), (9,7), (19,4), (19,10), (19,18) |
| $S_2$ | 4 | 0 | ∅ |
| $S_3$ | 14 | 0 | ∅ |
| $S_4$ | 74 | 0 | ∅ |
| $S_5$ | 382 | 3 | (3,1), (6,2) |
| $S_6$ | 3,156 | 16 | (3,1), (5,1), (6,2) |

The union of all listed congruences is the exact cover. In particular
$1,4,7\pmod9$ are already included in $1\pmod3$. After excluding classes
$0,1\pmod3$, the six candidate classes modulo 18 are $2,5,8,11,14,17$.
The conditions $2\pmod6$ and $2,5\pmod9$ exclude the first five. The
survivors are precisely the integers satisfying all four conditions
\[
j\equiv17\pmod {18},\qquad j\not\equiv1\pmod5,\qquad
j\not\equiv0\pmod {11},\qquad j\bmod {19}\notin\{4,10,18\}.
\]
The four moduli are coprime in pairs. Their product is 18,810, and the
Chinese remainder theorem gives $1\cdot 4\cdot10\cdot16=640$ surviving
classes per period. The script also verifies the equality of the exact
union and this compressed description over a full positive and a full
negative period. The contribution from $S_6$ removes 160 additional
classes modulo 18,810. Every accepted pair has orbit length at least
three, and no assignment into the tested groups covers all $j$.

This is an exact bounded result for the fixed-basis family $g=y^j,d=1$.
The surviving middle conjugacy comparisons are undecided by these
targets. Other lifts, normal-closure twists, relative free-basis
automorphisms and smooth recognition remain open.

The run took 8.6 seconds using Python 3.10.0.

```sh
python3 -B papers/investigations-2/08_last_circle_proof/01_named_spheres_and_variants/numerics/e22_integer_whiskers.py
```
