# NSV-E09 · Commutator powers of the common partner

29 November 2026, prepared for Edward B. Baker III with Codex assistance.
Input revision `fe5ddadc280501b96af2b4d930a818c9c1528fdf` with the working B06
and E08 inputs. The frozen bounded E request specifies GPT-6.2 Sol / ultra.
Actual serving settings are unavailable. [Request](../research-progress/handoffs/REQUEST_E09_E10_20261129.md)
· [Exact computation](../numerics/e09_commutator_family.py)

Finite quotient witnesses exclude **106,470 of 131,670 residue classes**
of the fixed-basis family $w(k)=w[r,h]^k$. The first surviving nonnegative
exponent is $k=3$. The computation covers every pair in the finite
matrix and permutation groups listed below up to simultaneous conjugacy.

## Fixed inputs and quotient test

Use the original $x,y$, with capitals denoting inverses. The actual
native first word is $r=\mathtt{XyyxYYY}$. The last held word is
$h=\mathtt{XyyyxYYYY}$ in $K_3$ with the second word inverted.
Set $C=[r,h]=r h r^{-1} h^{-1}$, $v=h(yhy^{-1})$, and
$z=r^{-1}(yr^{-1}y^{-1})(y^2r^{-1}y^{-2})$. The $g=1$ word is
\[
 w=(v^{-1}x^2v x^{-2})(z x^{-2}z x^2)x^{-1}.
\]
Free reduction yields this exact 91-letter word.

```text
yyyyyXYYYxyyyXYYYxxyyyxYYYXyyyxYYYYYXXyyyXYYxyyyyXYYxyyyyXYYxYYXXyyyXYYxyyyyXYYxyyyyXYYxYYx
```

The common-partner construction verifies the two outer comparisons for $w$.
The commutator lies in both normal closures and so those comparisons
hold for every $w(k)$. If a representation has different traces for $r,h$
or different cycle types, then their images also differ up to inversion and
conjugacy. Such a representation obstructs the middle block whenever
$wC^k=1$. For each evaluated pair let $d$ be the exact order of $C$. If
$w^{-1}\in\langle C\rangle$, its unique exponent $a$ in $0\le a<d$
identifies precisely the represented class $k\equiv a\pmod d$. This
argument includes negative $k$. [Three-block criterion and outer identities](B06_THREE_BLOCK_REDUCTION.md)
· [E08 construction and outer ledgers](E08_COMMON_PARTNER.md)

## Witnesses

Matrices below are row-major tuples over $\mathbf F_p$. $x$ and $y$ are
the two generator assignments. $(t_r,t_h)$ gives the directly evaluated
traces. The order column is checked by iterating powers of the displayed
$C$ through its first return to identity. In every row the displayed
$w C^a$ equals the identity.

| $p$ | $x$ | $y$ | $(t_r,t_h)$ | $w$ | $C$ | $d$ | $a$ |
| ---: | --- | --- | --- | --- | --- | ---: | ---: |
| 7 | (0,6,1,4) | (0,3,2,2) | (5,1) | (1,4,0,1) | (1,3,0,1) | 7 | 1 |
| 13 | (0,12,1,4) | (2,2,1,8) | (6,8) | (8,5,6,12) | (8,5,6,12) | 7 | 6 |
| 17 | (0,16,1,11) | (0,4,4,5) | (11,7) | (1,0,0,1) | (6,15,6,1) | 9 | 0 |
| 17 | (0,16,1,12) | (0,4,4,2) | (16,13) | (12,9,14,12) | (12,8,3,12) | 9 | 1 |
| 19 | (0,18,1,18) | (1,18,0,1) | (8,14) | (18,9,18,8) | (18,9,18,8) | 9 | 8 |
| 11 | (0,10,1,10) | (0,5,2,2) | (4,6) | (1,0,0,1) | (6,3,0,2) | 10 | 0 |
| 11 | (0,10,1,1) | (0,5,2,9) | (7,5) | (10,0,0,10) | (6,8,0,2) | 10 | 5 |
| 11 | (0,10,1,9) | (1,4,6,3) | (7,2) | (1,5,0,1) | (1,8,0,1) | 11 | 9 |
| 13 | (0,12,1,9) | (1,9,3,2) | (1,2) | (0,12,1,8) | (8,11,2,11) | 14 | 2 |
| 13 | (0,12,1,4) | (1,3,9,2) | (1,2) | (1,12,10,4) | (6,2,6,0) | 14 | 9 |
| 17 | (0,16,1,14) | (2,14,2,6) | (4,15) | (0,6,14,10) | (6,15,1,14) | 18 | 7 |
| 17 | (0,16,1,3) | (2,10,3,7) | (13,2) | (8,10,11,16) | (3,9,15,0) | 18 | 16 |
| 19 | (0,18,1,14) | (1,13,5,9) | (12,16) | (0,1,18,2) | (6,14,5,15) | 19 | 4 |
| 19 | (0,18,1,14) | (1,9,3,9) | (2,5) | (14,5,2,13) | (13,8,7,0) | 20 | 7 |
| 19 | (0,18,1,5) | (1,3,9,9) | (2,5) | (17,2,15,13) | (9,12,14,4) | 20 | 17 |

The E08 control is a separate pair at $p=11$. Use
$x=(0,10,1,10)$, $y=(0,2,5,9)$. These give
$r=(8,6,4,10)$, $h=(0,6,9,5)$, $w=I$ and $C=(2,7,0,6)$ of order $10$.
The traces are $7$ and $5$ and this certifies $k=0\pmod{10}$. On the
same assignment, $w(1)=C\ne I$. The $\mathbf F_7$ row of the table
provides a different witness at $k=1$.

## Bounded search and exact complement

For a prime $p$, take $x$ from the two scalar determinant-one matrices
(with duplicates removed in characteristic two) and the companions
$\begin{psmallmatrix}0&-1\\1&t\end{psmallmatrix}$ for all $t\in\mathbf F_p$.
Any nonscalar determinant-one matrix has a cyclic vector, giving one of
these companions by conjugation in $\mathrm{GL}_2(\mathbf F_p)$.
Generate $y$ from all $p(p^2-1)$ determinant-one matrices, modulo
conjugation by powers of this fixed $x$. Every simultaneous conjugacy
class of pairs is still represented. For permutations, take one $x$ of
each cycle type and similarly take $y$ modulo its conjugation orbit under
$\langle x\rangle$. It suffices to test one pair per such orbit since
all conditions are conjugacy invariant. The program verifies both the
factorized formula and direct evaluation of the reduced word on each
accepted pair. The accepted column counts pairs whose $r,h$ are separated
and whose $w$ has its inverse in $\langle C\rangle$.

| Finite group | Tested pairs | Unequal invariants | Accepted pairs | $(d,a)$ |
| --- | ---: | ---: | ---: | --- |
| $\mathrm{SL}_2(\mathbf F_2)$ | 14 | 0 | 0 | ∅ |
| $\mathrm{SL}_2(\mathbf F_3)$ | 86 | 0 | 0 | ∅ |
| $\mathrm{SL}_2(\mathbf F_5)$ | 454 | 64 | 0 | ∅ |
| $\mathrm{SL}_2(\mathbf F_7)$ | 1,376 | 328 | 4 | (7,1) |
| $\mathrm{SL}_2(\mathbf F_{11})$ | 6,030 | 1,720 | 18 | (10,0), (10,5), (11,9) |
| $\mathrm{SL}_2(\mathbf F_{13})$ | 10,014 | 3,108 | 12 | (7,6), (14,2), (14,9) |
| $\mathrm{SL}_2(\mathbf F_{17})$ | 24,512 | 11,200 | 20 | (9,0), (9,1), (18,7), (18,16) |
| $\mathrm{SL}_2(\mathbf F_{19})$ | 35,486 | 17,260 | 36 | (9,8), (19,4), (20,7), (20,17) |
| $S_2$ | 4 | 0 | 0 | ∅ |
| $S_3$ | 14 | 0 | 0 | ∅ |
| $S_4$ | 74 | 5 | 0 | ∅ |
| $S_5$ | 382 | 63 | 0 | ∅ |
| $S_6$ | 3,156 | 836 | 0 | ∅ |

The degree-one permutation action is trivial. The largest tested number
of matrix pairs is 35,486, within the 100,000 limit per prime. For each
orbit representative the program starts by directly evaluating the two
relators and testing their traces or cycle types. No untested orbits
remain inside the listed finite groups.

Combining $2,9\bmod14$ into $2\bmod7$, $7,16\bmod18$ into $7\bmod9$,
and $7,17\bmod20$ into $7\bmod10$ gives the following exact surviving
conditions, which must all hold.

| Modulus | Surviving residues |
| ---: | --- |
| 7 | $\{0,3,4,5\}$ |
| 9 | $\{2,3,4,5,6\}$ |
| 10 | $\{1,2,3,4,6,8,9\}$ |
| 11 | all except $9$ |
| 19 | all except $4$ |

The moduli are pairwise coprime. Their product is 131,670 and the product
of the numbers of surviving values is $4\cdot 5\cdot 7\cdot 10\cdot 18=25{,}200$.
The script also compares the original union and the displayed compressed
conditions on the entire original period, 263,340. The first nonnegative
surviving exponent $k=3$ gives a freely reduced $w(3)$ of length $151$.
Its middle relation remains undecided by this comparison. The geometric
recognition question, other common partners and relative basis changes
remain open.

The run used Python 3.10.0. The optional flag emits the actual
matrix data, order and exponent for each accepted pair.

```sh
python3 -B papers/investigations-2/08_last_circle_proof/01_named_spheres_and_variants/numerics/e09_commutator_family.py --all
```
