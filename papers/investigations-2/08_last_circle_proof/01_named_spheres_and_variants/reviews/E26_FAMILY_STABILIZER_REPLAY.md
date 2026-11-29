# NSV-E26 · Independent replay of the integer-whisker stabilizers

29 November 2026 (UTC), prepared for Edward B. Baker III with OpenAI
Codex assistance. Bounded E packet at `7d7a0b949290e23d1aeedcaeab9d703f263d0bf8`
on the working B06, E13, E20 and E22 inputs. The dispatch specifies
GPT-6.2 Sol / ultra. Actual serving settings were unavailable. I used
the fixed words, the normalized-row method and the ten reported finite
assignments. The cyclic templates, gap counts and witness orbits were
recomputed independently of the producer code.
[Frozen request](../research-progress/handoffs/REQUEST_R12_AND_REPLAY_20261129.md)

For every integer \(j\), the full stabilizer of the signed conjugacy class
of \(w_j=A(v)z^jT(z)z^{-j}\) in \(\operatorname{Aut}(F(x,y))\) equals
\(\operatorname{Inn}(F(x,y))\). The ten finite witnesses thus exclude
the specified middle block for 18,170 of the 18,810 residue classes even
when the block allows relative basis changes preserving its held
signed class.

## Normalized words and cyclic junctions

In the original generators write \(r=\mathtt{XyyxYYY}\) and
\(h=\mathtt{XyyyxYYYY}\), with uppercase inverses. In the frozen
construction
\[
v=h(yhy^{-1}),\qquad z=r^{-1}(yr^{-1}y^{-1})(y^2r^{-1}y^{-2}),\qquad
A(v)=v^{-1}x^2vx^{-2},\quad T(z)=zx^{-2}zx.
\]
These give the based words
`XyyyxYYYXyyyxYYYYY` and `yyyXYYxyyyyXYYxyyyyXYYxYY` for \(v,z\).
The original abelianization row of \(w_j\) is \((-1,6)\) for every
\(j\), since \(z\) has row \((0,3)\), \(A(v)\) has row zero, and the
outer powers are conjugating \(T(z)\). Normalize by \(\nu(x)=ab^6\)
and \(\nu(y)=b\), whose inverse sends \(a\) to \(xy^{-6}\) and \(b\)
to \(y\). The normalized row is \((-1,0)\).
[B06 equations](../notes/B06_THREE_BLOCK_REDUCTION.md) ·
[E13 normalized-row method](../notes/E13_FIRST_SURVIVOR.md)

In the normalized alphabet `aAbB`, free substitution and cancellation
give \(\nu(z)=P C P^{-1}\) with \(P=\mathtt{BBB}\). After conjugating
\(\nu(w_j)\) by \(P^{-1}\), its free word is represented by
\(L C^j R C^{-j}\), where \(L=P^{-1}\nu(A(v))P\) and
\(R=P^{-1}\nu(T(z))P\). The reduced constants are

| Factor | Length | Word |
| --- | ---: | --- |
| \(C\) | 21 | `ABBabbbbABBabbbbABBab` |
| \(C^{-1}\) | 21 | `BAbbaBBBBAbbaBBBBAbba` |
| \(L\) | 56 | `bbABBBabbbABBBabbbbbbabbbbbbbbbaBBBAbbbaBBBBBABBBBBBABBB` |
| \(R\) | 61 | `ABBabbbbABBabbbbABBaBBABBBBBBABBBABBabbbbABBabbbbABBabbbbabbb` |

Put \(D=C^{-1}\). Let \(R_+\) be \(R\) with its last `b` removed,
\(D_+\) be \(D\) with its initial `B` removed, and \(R_-\) be
\(R\) with its first 20 letters removed. The full normalized cyclic
templates are
\[
W_0=LR,\qquad
W_n=L C^n R_+ D_+ D^{n-1},\qquad
W_{-n}=L D^{n-1}\mathtt{B}\, R_- C^n\qquad(n\ge 1).
\]
For \(n\ge1\) on the positive ray, the final `b` of \(R\) cancels
the initial `B` of the first \(D\). On the negative ray the first
20 letters of \(R\) are \(D_+^{-1}\), so exactly the last 20 letters
of the last \(D\) cancel against them, leaving its initial `B`.
At \(j=0\), \(L\mid R\) and \(R\mid L\) have adjacent pairs `BA`
and `bb`. On the two rays the full list of pairs between separate
factors, including the cyclic closure, is as follows. Within powers,
\(C\mid C\) has pair `bA` and \(D\mid D\) has pair `aB`.

| Index | Adjacent pairs at cyclic junctions |
| --- | --- |
| \(n=1\) | \(L\mid C\) `BA`, \(C\mid R_+\) `bA`, \(R_+\mid D_+\) `bA`, \(D_+\mid L\) `ab` |
| \(n\ge2\) | \(L\mid C\) `BA`, \(C\mid R_+\) `bA`, \(R_+\mid D_+\) `bA`, \(D_+\mid D\) `aB`, \(D\mid L\) `ab` |
| \(-1\) | \(L\mid\mathtt B\) `BB`, \(\mathtt B\mid R_-\) `BB`, \(R_-\mid C\) `bA`, \(C\mid L\) `bb` |
| \(-n\), \(n\ge2\) | \(L\mid D\) `BB`, \(D\mid\mathtt B\) `aB`, \(\mathtt B\mid R_-\) `BB`, \(R_-\mid C\) `bA`, \(C\mid L\) `bb` |

Each listed pair and each factor's interior are reduced by inspection
of the displayed constants. Thus the templates are cyclically reduced
at every index, including the two shortest nonzero powers. The cyclic
lengths are \(117\) at zero, \(157+42(n-1)\) at \(n\) and
\(119+42(n-1)\) at \(-n\), in the normalized basis. They agree with
E25, which shifts both ends of the ray templates and treats \(|j|=2\)
as additional finite cases. [E25](../notes/E25_FAMILY_STABILIZERS.md)

## Gaps and the whole automorphism group

For a cyclic template write \(N(s,p,t)\) for the count of successive
\(b\)-letters of signs \(s,t\in\{+1,-1\}\) with intervening
\(a\)-exponent \(p\in\mathbf Z\). These include the gap wrapping
around the end of the written word. If each factor has a \(b\)-letter,
the count is the sum of the gaps within factors and the single gap
across every factor junction. Its boundary exponent is the sum of the
\(a\)-exponents after the last \(b\)-letter and before the next first
\(b\)-letter. The two letters give the boundary signs.

Increasing \(n\) by one adds precisely the cyclic gap multisets of
\(C\) and \(D\) on each ray. In both templates expanding the block
of copies of \(C\) repeats its cyclic gap multiset. On the positive
ray \(D_+\) has the same final \(b\)-letter and trailing \(a\)-word
as \(D\). Appending \(D\) after \(D_+\) or after another \(D\)
therefore adds the same boundary gap as at \(D\mid D\) along with
the interior gaps of \(D\), while leaving the gap to \(L\)
unchanged. On the negative ray the singleton `B` has the same
initial \(b\)-letter and empty leading \(a\)-word as \(D\).
Prepending \(D\) to that block leaves its incoming gap unchanged and
adds one \(D\) cyclic gap multiset by the same boundary rule. This
proves the increments at the first extension and at each later one.

| Cyclic word | \(N(+,0,+)\) | \(N(-,0,-)\) | Same-sign gaps with \(p\ne0\) | \(N(-,1,+)\) | \(N(+,1,-)\) |
| --- | ---: | ---: | ---: | ---: | ---: |
| \(W_0=LR\) | 36 | 31 | 9 | 7 | 2 |
| \(W_1=LC R_+D_+\) | 43 | 40 | 11 | 10 | 4 |
| \(W_{-1}=L\mathtt{B}R_-C\) | 36 | 33 | 7 | 8 | 2 |
| One period of \(C\) | 6 | 3 | 0 | 3 | 0 |
| One period of \(D\) | 3 | 6 | 0 | 0 | 3 |

For example the five columns can be reproduced directly on each
literal row by listing the positions \(i\) of `b` or `B`, pairing
them with the next position including the first position shifted by
the length, and recording
\[
\big(\operatorname{sgn}W_i,
\#\{\mathtt a\text{ in }(W W)_{i+1:k}\}
-
\#\{\mathtt A\text{ in }(W W)_{i+1:k}\},\operatorname{sgn}W_{k\bmod |W|}\big)
\]
for each successive pair \((i,k)\). Here the sliced word ends just
before \(k\). On each ray the two zero-gap columns each grow by nine
per further copy, the same-sign nonzero column stays constant, and
the last two columns each grow by three.

Use the row convention for generator images. Preservation of the
normalized row up to sign forces the generator rows to be
\((\epsilon,0),(k,\delta)\), with \(k\in\mathbf Z\) and
\(\epsilon,\delta\in\{1,-1\}\). Use the automorphism
\(a\mapsto a^\epsilon,\ b\mapsto a^k b^\delta\) for each such
matrix. Nielsen's rank-two theorem identifies the kernel of the
abelianization action with \(\operatorname{Inn}(F_2)\). One lift per
matrix therefore suffices for a signed cyclic-class comparison.
[Nielsen, Math. Ann. 78, pp. 385–397](https://doi.org/10.1007/BF01457113) ·
[Checked formulation in Kassel–Reutenauer, arXiv:math/0507219v1, §3, PDF p. 14](https://arxiv.org/pdf/math/0507219#page=14)

Under the lift the exponent in gap \((s,p,t)\) is
\(\epsilon p+k(s+t)/2\) and the two \(b\)-signs are multiplied by
\(\delta\). The \(a^k\) factor contributed by the next letter
appears when \(t=+1\), and the \(a^{-k}\) factor contributed by
the previous letter appears when \(s=-1\). When the old signs are
opposite, \(p\ne0\) by cyclic reduction and the new exponent
remains nonzero. At any vanishing new exponent the adjacent
\(b\)-letters have equal signs, so the word made from these gaps and
letters is already cyclically reduced. All opposite-sign gaps keep
their length. Each same-sign zero gap adds \(|k|\), and each
same-sign nonzero gap can lose at most \(|k|\) by the reverse triangle
inequality. The two zero-gap columns together exceed the
same-sign nonzero column at zero and on both rays. Thus every
nonzero \(k\) strictly increases cyclic length.

The remaining lifts are sign flips. The row \((-1,0)\) fixes the
target orientation as \(W_j\) when \(\epsilon=1\) and as
\(W_j^{-1}\) when \(\epsilon=-1\).

- At \((\epsilon,\delta)=(1,-1)\), the lift must be a rotation of
  \(W_j\). It exchanges \(\mathtt{bb}\) with \(\mathtt{BB}\).
  Their counts differ by five at zero and by three on each ray.
- At \((-1,1)\), the lift must be a rotation of \(W_j^{-1}\).
  The lift preserves the counts of \(\mathtt{bb}\) and
  \(\mathtt{BB}\). Inversion exchanges these counts, so the same
  inequality rules out this lift.
- At \((-1,-1)\), the lift is letter inversion without reversal.
  Its equality up to rotation with \(W_j^{-1}\) would make \(W_j\)
  a rotation of its reversal, after applying letter inversion to
  both sides. Reversal exchanges \(N(-,1,+)\) and \(N(+,1,-)\).
  Their difference is five at zero and six on each ray.

This leaves only the identity abelianization matrix. Conjugating
back by \(\nu\) preserves the inner automorphism subgroup, giving
the stated stabilizer in the original generators.

## Consequence for the finite witnesses

For each of the ten E22 assignments I independently evaluated the
original words \(r,h,z,A(v),T(z)\), iterated conjugation of \(T(z)\)
by \(z\) to its first return, and verified the recorded period,
target index of \(A(v)^{-1}\) and distinct partner signatures. I also
evaluated the literal \(w_j\) at the target index and that index
minus one period. The classes are
\[
0,1\pmod 3;\quad 1\pmod 5;\quad 2\pmod 6;\quad
2,5\pmod 9;\quad 0\pmod {11};\quad 4,10,18\pmod {19}.
\]
The conjugation orbit is a permutation, so these are certificates at
all integers in the corresponding classes. The other trace and
cycle-type assignments and the target exhaustion are recorded in
E22 and E20.
[E22 assignments and exhaustion](../notes/E22_INTEGER_WHISKERS.md) ·
[E20 independent finite replay](E20_WHISKER_RECONSTRUCTION.md)

For each certified \(j\), the image of \(w_j\) is the identity and the
two partner images of \(r,h\) have distinct traces or distinct cycle
types, both invariant under conjugation and inversion. Therefore
\(r\) and \(h\) are in distinct signed conjugacy classes in
\(F/\langle\!\langle w_j\rangle\!\rangle\). If a middle block uses
relative basis changes, transport it through the one-relator
quotients by its tracked held class. Up to the induced isomorphisms,
partner inversions and conjugations give signed conjugacy and
multiplication by a conjugate of the held relator induces equality.
At the two endpoints the composite basis change preserves the same
signed class of \(w_j\). The stabilizer result makes this change
inner, and its induced quotient map preserves the partner signed
conjugacy class. This contradicts the separating finite image.

The complement of the certificates requires simultaneously
\(j\equiv17\pmod{18}\), \(j\not\equiv1\pmod5\),
\(j\not\equiv0\pmod{11}\), and
\(j\bmod19\notin\{4,10,18\}\). The Chinese remainder theorem
gives \(640\) classes per period \(18{,}810\), as also checked by
enumerating that period. The middle conjugacy problem on these
classes remains open under the bounded screen. The stabilizer and
its consequence concern \(g=y^j,d=1\), the original based partners,
and the specified endpoint alignment. Other lifts and the smooth
type of the native minus sphere remain open.
