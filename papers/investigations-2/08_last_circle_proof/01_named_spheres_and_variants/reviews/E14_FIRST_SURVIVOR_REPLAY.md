# NSV-E14 · Independent replay of the first surviving commutator exponent

29 November 2026 (UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. The request designates GPT-6.2 Sol at ultra effort. Actual serving settings were unavailable. Working base `fe5ddadc280501b96af2b4d930a818c9c1528fdf` plus the frozen E08, E09, and E13 witness inputs. I reconstructed the reduced words, the stabilizer and the matrix products independently. [Frozen packet](../research-progress/handoffs/REQUEST_E13_E14_FIRST_SURVIVOR_20261129.md) · [E08 input](../notes/E08_COMMON_PARTNER.md) · [E09 input](../notes/E09_COMMUTATOR_FAMILY.md)

Both prescribed middle words have signed cyclic-class stabilizer exactly \(\mathrm{Inn}(F_2)\). The two fixed-basis trace witnesses therefore also exclude the middle block with arbitrary relative free-basis change preserving the specified middle class. This concerns the two given words at exponents \(0\) and \(3\) and their actual native and \(K_3\) partners.

## Original words and outer comparisons

Write \(X=x^{-1}\) and \(Y=y^{-1}\). The source \(P_1=(r,s)\) is \((\mathtt{XyyxYYY},\mathtt{YxxyXXX})\). Use \((h,t)=(\mathtt{XyyyxYYYY},\mathtt{yXXyx})\) at the other end, so that inverting \(t\) gives the exact \(K_3\) pair. Put
\[
 v=h(yhy^{-1}),\qquad z=r^{-1}(yr^{-1}y^{-1})(y^2r^{-1}y^{-2}),\qquad
 w=(v^{-1}x^2vx^{-2})(zx^{-2}zx^2)x^{-1}.
\]
Writing \(a_0=x^{-1}yx\), one has \(r=a_0^2y^{-3}\), \(h=a_0^3y^{-4}\), and \(h y r^{-1}y^{-1}=a_0y^{-1}\). Multiplying that last word by its \(y\)-conjugate gives \(r y\), hence \(r^{-1}h(yr^{-1}y^{-1})(yhy^{-1})(y^2r^{-1}y^{-2})=y\). Reducing this identity in \(F/\langle\!\langle r\rangle\!\rangle\) and \(F/\langle\!\langle h\rangle\!\rangle\) gives \((v,z)=(y,1)\) and \((v,z)=(1,y)\), respectively. It follows that \(w=s\) and \(w=t\) in the respective quotients. Multiplying by \(C^k\) for \(C=[r,h]=rhr^{-1}h^{-1}\) preserves both equalities because \(C\) lies in both normal closures. [Outer construction](../notes/B06_THREE_BLOCK_REDUCTION.md) · [Checked \(K_3\) suffix](../../../05_certificates/reviews/E24_SEED_REPLAY_20261129.md)

Independent free reduction gives \(C=\mathtt{XyyxYYYXyyyxYXYYxyyyyXYYYx}\) and the following exact based words \(w(0),w(3)\), in order. Both are cyclically reduced and have exponent row \((-1,6)\).

~~~text
yyyyyXYYYxyyyXYYYxxyyyxYYYXyyyxYYYYYXXyyyXYYxyyyyXYYxyyyyXYYxYYXXyyyXYYxyyyyXYYxyyyyXYYxYYx
yyyyyXYYYxyyyXYYYxxyyyxYYYXyyyxYYYYYXXyyyXYYxyyyyXYYxyyyyXYYxYYXXyyyXYYxyyyyXYYxyyyyXYYxxYYYXyyyxYXYYxyyyyXYxYYYXyyyxYXYYxyyyyXYxYYYXyyyxYXYYxyyyyXYYYx
~~~

| \(k\) | Length | SHA-256 of word bytes |
| ---: | ---: | --- |
| 0 | 91 | `111802749482792c1fb62facfee7357e00f6d23474305795ba83864635a7e6ff` |
| 3 | 151 | `e61729642b7e15835e0647cbd2182b6186ddd6858053ae5eacaeeb73597fee8f` |

## Full signed stabilizers

Substitute \(x=ab^6,\ y=b\), with inverse \(a=xy^{-6},\ b=y\), and cyclically reduce to \(W\). Then \(\exp(W)=(-1,0)\) in \(a,b\). A signed-class stabilizer has exponent rows \((\epsilon,0),(j,\delta)\) with \(\epsilon,\delta\in\{\pm1\}\) and \(j\in\mathbb Z\). One free lift of each such matrix is \(a\mapsto a^\epsilon,\ b\mapsto a^j b^\delta\). By the rank-two Nielsen kernel theorem all lifts of a fixed matrix differ by an inner automorphism. Thus the cyclic class of each displayed lift tests its whole outer class. [Kassel–Reutenauer, §3](https://arxiv.org/pdf/math/0507219#page=14) · [CERT-E22](../../../05_certificates/notes/E22_HELD_STABILIZER_20261129.md)

Read around the \(b\)-letters of cyclic \(W\), recording each gap \(b^\lambda a^p b^\mu\) by \((\lambda,p,\mu)\), with each endpoint sign \(\pm1\). The lift changes the gap exponent to \(\epsilon p+j(\lambda+\mu)/2\) and the signs to \((\delta\lambda,\delta\mu)\). Every opposite-sign gap has \(p\ne0\) because \(W\) is cyclically reduced. That gap retains a nonzero exponent, whereas a vanishing same-sign gap leaves equal signs next to each other. Thus all \(b\)-letters survive and the length is their count plus the sum of absolute gap exponents. For a same-sign gap the absolute term is \(\lvert j+\epsilon\lambda p\rvert\). The independent cyclic gap tally gives

| \(k\) | \(b\)-letters | Sum of opposite-sign \(\lvert p\rvert\) | Same-sign \(\lambda p=0\) | Same-sign \(\lambda p=1\) | Same-sign \(\lambda p=-1\) | Cyclic length of \(W\) |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 0 | 92 | 16 | 67 | 8 | 1 | 117 |
| 3 | 138 | 30 | 95 | 10 | 3 | 181 |

The exact lift lengths are \(108+67|j|+8|j+\epsilon|+|j-\epsilon|\) and \(168+95|j|+10|j+\epsilon|+3|j-\epsilon|\). Subtracting their values at \(j=0\) gives lower bounds \(58|j|\) and \(82|j|\) by the reverse triangle inequality. Thus \(j=0\) is forced in both cases. This bounds every integral shear, including those outside the finite range needed to test the four sign choices.

For \(j=0\), the image can match \(W\) only when \(\epsilon=1\) and \(W^{-1}\) only when \(\epsilon=-1\) by the exponent row. Two independently counted cyclic gap imbalances suffice for the sign test.

| \(k\) | \((+,0,+)\) | \((-,0,-)\) | \((-,1,+)\) | \((+,1,-)\) |
| ---: | ---: | ---: | ---: | ---: |
| 0 | 36 | 31 | 7 | 2 |
| 3 | 53 | 42 | 11 | 6 |

For \((\epsilon,\delta)=(1,-1)\) the image swaps the first two counts while the target \(W\) retains them. For \((-1,1)\) the image retains them while the target \(W^{-1}\) swaps them. For \((-1,-1)\) the lift inverts letters individually. Matching \(W^{-1}\) would then require \(W\) to be a cyclic rotation of its letter reversal. Reversal interchanges the final two counts in the table, which differ in each row. I also compared least rotations over both signs of every surviving lift. The only stabilizing outer matrix is the identity for each word, and every inner automorphism stabilizes its signed class.

### Positive control with a nonzero shear

Use the normalized word \(P=a^2ba^2ba^{-5}b^{-2}\), of exponent row \((-1,0)\). Its four gaps have triples \((+,2,+),(+,-5,-),(-,0,-),(-,2,+)\). Their length formula is \(11+|j+2\epsilon|+|j|\). Equality with the original length \(13\) requires \(j\in\{0,-\epsilon,-2\epsilon\}\). I compared the twelve signed lifts by exact cyclic rotations. Besides the identity, precisely \((\epsilon,\delta,j)=(-1,1,2)\) survives. Indeed \(\alpha(a)=a^{-1},\ \alpha(b)=a^2b\) sends \(P\) to \(P^{-1}\) literally.

The control changes the based partner \(b\) to \(a^2 b\). Applying \(\alpha\) to the ordered pair \((P,b)\), then inverting the held word, gives \((P,a^2 b)\). A fixed-basis trace test really would separate these two partners. Over \(\mathbb F_7\), take \(a=(0,6,1,5)\) and \(b=(0,1,6,1)\) in row-major order. Then \(P\) evaluates to the identity and \(a^2 b=(5,1,4,1)\). The traces are \(1\) for \(b\) and \(6\) for \(a^2 b\). The basis action explains why this fixed-basis separation does not obstruct the control when a relative basis change is admitted.

## One-relator witnesses and relative-basis conclusion

I evaluated both the reduced words and the displayed factorizations over the indicated finite fields with integer arithmetic reduced modulo the prime. Both generator matrices have determinant one in each row.

| \(k\) | Field | \(x\) | \(y\) | \(r\) | \(h\) | Partner traces |
| ---: | --- | --- | --- | --- | --- | --- |
| 0 | \(\mathbb F_{11}\) | \((0,10,1,10)\) | \((0,2,5,9)\) | \((8,6,4,10)\) | \((0,6,9,5)\) | \(7,5\) |
| 3 | \(\mathbb F_{29}\) | \((0,28,1,25)\) | \((1,5,4,21)\) | \((18,9,25,19)\) | \((25,24,5,6)\) | \(8,2\) |

In the first assignment \(w=I\) directly. In the second assignment \(w=-I\), \(C=(26,17,18,4)\), \(C^2=(25,17,18,3)\), and \(C^3=-I\). Therefore \(w(3)=I\). Both representations descend to the respective quotients by the normal closure of \(w(k)\). Conjugation and inversion preserve the trace in \(\mathrm{SL}_2\), so each witness separates the two images even as signed classes.

In a middle block with basis changes, push the individual changes through its signed products by applying them to all the whiskers and both relators. The composite between the two actual outer pairs has to preserve the signed class of \(w(k)\). Its action on the quotient is inner by the computation above, so it conjugates the relevant partner and leaves its signed trace invariant. Thus the same two finite witnesses obstruct the full relative-basis comparisons for these actual words. The checked outer comparisons and \(K_3\) suffix leave other middle words, other commutator exponents and other endpoint data open. The calculation gives an algebraic path exclusion. Smooth recognition and transport of the native framed belts, closing maps, puncture and pole still require separate evidence.

## Comparison with E13

The producer normalizes by \(x\mapsto y^{-1}x^6,\ y\mapsto x\), which is the normalization here followed by \(a\mapsto y^{-1}, b\mapsto x\). Its checker ran successfully in Python 3.10.0, with 204 and 348 lifts for the two rigorous finite bounds and only the identity outer matrix in each stabilizer. The exact words and both matrix witnesses agree. The \(\mathbb F_{23}\) miss is the outcome of the producer's selected-lift screen. The E14 proof depends only on the verified witnesses and the complete signed stabilizers. [E13 derivation](../notes/E13_FIRST_SURVIVOR.md) · [E13 checker](../numerics/e13_first_survivor.py)
