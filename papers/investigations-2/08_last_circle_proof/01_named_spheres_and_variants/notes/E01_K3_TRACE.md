# NSV-E01b · Trace comparisons at the K3 endpoint

29 November 2026, prepared for Edward B. Baker III with Codex assistance.
Bounded E execution on checkout `fe5ddadc280501b96af2b4d930a818c9c1528fdf`
and the working request. The request specifies GPT-6.2 Sol / ultra. Actual
serving settings are unavailable. [Frozen packet](../research-progress/handoffs/REQUEST_R01_R02_20261129.md)
· [Exact matrix computation](../numerics/e01_k3_trace.py)

**Result.** A rank-two, unstabilized route with one switch from a held native
word to a held K3 word is excluded when the last held word is
`XYxxY`, for either choice of the first held native word. A witness over
$\mathbf F_{17}$ makes the exclusion independent of word length and the
common free basis. If the last held word is `XyyyxYYYY`, the prescribed
trace test has no witness over any field. That row remains unresolved.

## Input and necessary condition

In $F(x,y)$ write $X=x^{-1}$ and $Y=y^{-1}$. For the original coordinate-framed
minus sphere, the native signed pair `XyyxYYY,XyxxYXX` becomes
$P_1=(\mathtt{XyyxYYY},\mathtt{YxxyXXX})$ by the simultaneous inversion of $y$
and the recorded inversion and rotations of relators. Its two words exchange
under $x\leftrightarrow y$. The E31 ledger also starts at this exact ordered
$P_1$. The comparison ends at $K_3=(U,V)$ with
$U=\mathtt{XyyyxYYYY}$ and $V=\mathtt{XYxxY}$. The distinct $n=3$ source
$K_3$ has an E23 ledger to
$\mathrm{AK}(3)=(\mathtt{xyxYXY},\mathtt{xxxYYYY})$. Running the E24 interpreter
replayed its exact 47 moves, with five inversions, 37 single-letter
conjugations and five right multiplications. [Native handle realization](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md)
· [Native signs and normalization](../../../../master-2/brainstorm/notes/GATE3_REASSESSMENT_20261129.md)
· [E31 ordered ledger](../../../05_certificates/numerics/e31_ordered_classical_ledger.json)
· [E24 replay](../../../05_certificates/reviews/E24_SEED_REPLAY_20261129.md).
Carreras, v1, Theorems 1 and 4, separately certify the native normalization
and the $n=3$ endpoint equivalence, respectively. [Checked primary passage](https://arxiv.org/html/2607.23611v1#S3)

Let $H$ be the first held native word and let $S$ be the final held K3 word,
with $T$ its K3 partner. After accounting for any common free-basis change,
the switch starts its second block with the signed conjugacy classes of
$\alpha(H)$ and $S$ for some $\alpha\in\operatorname{Aut}(F(x,y))$.
Inside the second block, quotient by the normal closure of $S$.
Multiplication by a conjugate of either sign of $S$ has no effect on
the other word in this quotient. Its signed conjugacy class is also
preserved by inversion and whisker changes. If basis changes occur within
either block, identify successive free groups by the inverse of each basis
change to keep the quotient and the held signed class identified. Thus the
final $T$ must be conjugate to $\alpha(H)$ or its inverse in
$F/\langle\!\langle S\rangle\!\rangle$. Every representation of that quotient
into $\mathrm{SL}_2(K)$ must give equal traces for these two words.

For a representation $x\mapsto A,\ y\mapsto B$ define $t=\operatorname{tr} B$
and $k=\operatorname{tr}(ABA^{-1}B^{-1})$. With
$R=\mathtt{XyyxYYY}$, Cayley–Hamilton gives
\[
 B^2=tB-I,\qquad B^{-3}=(t^2-1)B^{-1}-tI,\qquad
 \operatorname{tr}(R(A,B))= f_k(t):=t+t(t^2-1)(k-2).
\]
Indeed only the mixed term in the product
$A^{-1}(tB-I)A((t^2-1)B^{-1}-tI)$ depends on $A$ after tracing. It has
coefficient $t(t^2-1)$ and trace factor
$\operatorname{tr}(A^{-1}BAB^{-1})=k$, since this is the trace of a conjugate
of the inverse commutator. For $A=I$, the product becomes $B^{-1}$ and
the mixed trace factor is $2$. For the swapped native word use
$t=\operatorname{tr}A$. In either case $k$ is unchanged under a free-basis
change. The rank-two Nielsen–Dehn criterion sends the basis commutator to a
conjugate of either sign of itself. The preservation also follows on
Nielsen generators from $[xy,y]=[x,y]$, $[x,yx]=[x,y]$, and signed
conjugacy under interchange and inversion of a basis generator.
Consequently it suffices that the target trace lie outside
$f_k(K)$, allowing every field value for the trace of the
transformed native generator. [Nielsen, 1917, p. 393](https://doi.org/10.1007/BF01457113).
The commutator criterion was checked in [Kassel–Reutenauer, v1, §4, PDF p. 19](https://arxiv.org/pdf/math/0507219#page=19)
and the primary article metadata was checked at the publisher.

## Holding V

Use the following reductions of integral matrices in $\mathbf F_{17}$:
\[
 A=\begin{pmatrix}0&-1\\1&1\end{pmatrix},\qquad
 B=\begin{pmatrix}2&1\\3&2\end{pmatrix}.
\]
Both determinants equal one. The relation $V=1$ is equivalent to
$BAB=A^2$, or $(BA)^2=A^3$. Here $BA=\begin{pmatrix}1&-1\\2&-1\end{pmatrix}$,
and $(BA)^2=A^3=-I$ already over the integers. Direct multiplication yields
\[
 [A,B]=\begin{pmatrix}7&12\\6&8\end{pmatrix},\qquad
 U(A,B)=A^{-1}B^3AB^{-4}=\begin{pmatrix}7&13\\12&3\end{pmatrix}
 \quad\text{in }\mathbf F_{17}.
\]
Thus $k=15$ and $\operatorname{tr}U=10$. Evaluating
$f_{15}(t)=13t^3+5t$ on the entire field gives exactly
\[
 \{0,1,2,5,6,8,9,11,12,15,16\}.
\]
The absence of $10$ rules out the necessary signed conjugacy for both
choices of $H$ and every $\alpha$.

## Holding U

The equality $B^3 A=A B^4$ implies equality of the eigenvalue multisets of
$B^3$ and $B^4$ over the algebraic closure of the field.

- If $B$ has a repeated eigenvalue $\lambda$, then
  $\lambda^3=\lambda^4$, so $\lambda=1$. For $B=I$, $k=2$. For a nontrivial
  unipotent $B$, $B^3$ and $B^4$ either both share its unique eigenline or
  exactly one is scalar. The scalar case contradicts conjugacy. Otherwise
  $A$ preserves that eigenline and the commutator is triangular with
  diagonal $(1,1)$. In both admissible cases $f_2(t)=t$.
- If $\lambda,\lambda^{-1}$ are distinct, then
  $\lambda^3=\lambda^4$ or $\lambda^3=\lambda^{-4}$. The first possibility
  forces $\lambda=1$. The second gives $\lambda$ of order $7$. Since the
  two eigenspaces of $B^4$ agree with those of $B$, and the fourth power on
  each agrees with the third power on the other, $A$ exchanges the two
  eigenspaces. So $A$ is antidiagonal in this eigenbasis, and $A^2=-I$.
  The matrix $V(A,B)=A^{-1}B^{-1}A^2 B^{-1}$ is antidiagonal there and has
  trace zero. This is $f_k(0)$ in the original field.

This proves membership of the partner trace in $f_k(K)$ for every
representation with $U=1$. For an explicit nontrivial instance in
$\mathbf F_{29}$, choose $A=\begin{pmatrix}0&-1\\1&0\end{pmatrix}$ and
$B=\operatorname{diag}(16,20)$. They give $U=I$ and
$V=\begin{pmatrix}0&5\\23&0\end{pmatrix}$ with trace zero.

## Enumeration and control

The Python script enumerates all trace signatures $(k,\operatorname{tr}T)$
for primes through $43$. It reduces one generator at a time to its
$\mathrm{GL}_2(\mathbf F_p)$ conjugacy representatives in
$\mathrm{SL}_2(\mathbf F_p)$. A nonscalar matrix has a cyclic vector and
is conjugate to the companion determined by its trace and determinant.
Conjugating both generators preserves the equations and traces.
For $U$ held, choose a representative for $B$. If $B^3$ and $B^4$ are
nonscalar with the same trace, take a cyclic vector $v$ of $B^4$ and choose
every possible $Av$. The equation determines $A(B^4v)=B^3(Av)$.
The characteristic polynomials agree, so these assignments suffice.
If one power is scalar, a solution requires both powers to be the same
scalar, and then $B=I$; enumerate the representatives of $A$ in this case.
For $V$ held, choose a representative for $A$ and put $C=BA$. When $A^3$
is nonscalar, $C$ commutes with $A^3$ and lies in the span of $I,A^3$.
Indeed an operator commuting with a nonscalar matrix $D$ is determined by
its value on a cyclic vector of $D$, and that value is realized by some
$sI+tD$. When $A^3$ is scalar, Cayley–Hamilton implies that nonscalar
$C$ has trace zero and square $-I$. The remaining scalar choices are
$\pm I$ with square $I$. All enumerated pairs are checked by direct word
evaluation. Including rejected matrix parameters gives at most
$(p+2)(p^2+p+2)\le 85{,}230$ per prime and row.

| $p$ | $U$ held: pairs / signatures / outside | $V$ held: pairs / signatures / outside |
| ---: | ---: | ---: |
| 2 | 3 / 2 / 0 | 8 / 3 / 0 |
| 3 | 5 / 3 / 0 | 16 / 5 / 0 |
| 5 | 7 / 5 / 0 | 66 / 10 / 0 |
| 7 | 9 / 7 / 0 | 92 / 13 / 0 |
| 11 | 35 / 11 / 0 | 230 / 20 / 0 |
| 13 | 83 / 16 / 0 | 376 / 24 / 0 |
| 17 | 19 / 17 / 0 | 630 / 34 / 4 |
| 19 | 21 / 19 / 0 | 704 / 38 / 8 |
| 23 | 71 / 23 / 0 | 1,034 / 44 / 6 |
| 29 | 115 / 32 / 0 | 1,770 / 58 / 12 |
| 31 | 33 / 31 / 0 | 1,892 / 62 / 12 |
| 37 | 113 / 37 / 0 | 2,848 / 71 / 4 |
| 41 | 169 / 44 / 0 | 3,486 / 82 / 16 |
| 43 | 171 / 46 / 0 | 3,656 / 85 / 16 |

For a same-endpoint control, order the K3 pair as $(T,S)$ and put
$\psi(x)=xy,\ \psi(y)=y$. Take the source
$(\psi(x(TS)^{-1}x^{-1}),\psi(S))$. Apply $\psi^{-1}$ to both words.
Conjugate the first word by $x^{-1}$ and invert it to obtain $TS$. Invert
$S$, right multiply the first word by $S^{-1}$, then restore $S$. This gives
the actual ordered pair $(T,S)$ with the second signed conjugacy class
held. The script checks the corresponding quotient matrices by evaluating
the source at $(AB^{-1},B)$ and the target at $(A,B)$, separately for the
nontrivial $\mathbf F_{17}$ and $\mathbf F_{29}$ examples. In particular
the former recovers partner trace $10$ from the known matching K3 source
under the shear, at the same commutator trace $15$.

```sh
python3 -B papers/investigations-2/08_last_circle_proof/01_named_spheres_and_variants/numerics/e01_k3_trace.py
python3 -B papers/investigations-2/05_certificates/numerics/e24_seed_ledger_replay.py
```

The exclusion is a necessary-condition failure for the specified
two-block prefix to this exact K3 endpoint. Smooth unmarked recognition
of the native minus sphere and transport of its markings remain open.
