# CERT-E28 · Independent replay of the class-two held-relator obstruction

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. This fixed-input E replay inherited the lead's configuration. Exact serving model and reasoning effort are unavailable. Working base `7088ed5d4a402e6cf0147008546d658dbb0c2367` with the E26 comparison and the supplied witness over \(\mathbb F_{29}\). The inspected E26 receipt has SHA-256 `34456da95a897461b049bd19ec5d20e507bac4774095cada705277caf171e436`. The replay uses a new interpreter independent of E26 arithmetic. [E26 receipt](../numerics/e26_held_join_receipt.json) · [Independent E28 checker](../numerics/e28_class_two_replay.py)

**Replayed certificates.** Let `h = XXXYxxxYXXyxxxyyyXY`, `u = XXXYxxy`, and `v = XXyxy`. The class-two base over \(\mathbb F_{29}\) and the finite \(\operatorname{SL}_2(\mathbb F_{43})\) witness each distinguish the signed partner images. The pairs `(h,u)` and `(h,v)` cannot join by holding the signed cyclic class of `h` and performing partner products, conjugations, inversions and free-basis changes that preserve the held class. The E26 input is the shared comparison promoted at the native discovery index 1,961 and the \(K_3\) height-24 discovery index 34,509. The unrestricted native \(P_1\)-to-AK(3) equivalence remains open.

## Quotient and conjugacy

Put \(P=\mathbb F_{29}^4\) with ordered basis \(e_A,e_B,e_C,e_D\). Let \(\omega\) be the alternating form with coefficients \((1,8,5,1,8,1)\) in upper-triangular order \(AB,AC,AD,BC,BD,CD\). Use the group \(N=P\times\mathbb F_{29}\) with
\[
(p,z)(q,w)=(p+q,z+w+\tfrac12\omega(p,q)),\qquad
(p,z)^{-1}=(-p,-z).
\]
Bilinearity gives associativity, and the commutator is \((0,\omega(p,q))\) in the convention \(ghg^{-1}h^{-1}\). Write \(A,B,C,D\) for the four lifts with scalar coordinate zero. Define \(T(p,z)=(Sp,z+22p_A)\), where
\[
 S(a,b,c,d)=(a+b,c,d-2a,3a).
\]
The six values of \(\omega(Se_i,Se_j)\) for \(i<j\) are \((1,8,5,1,8,1)\). The inverse vector map sends \((a,b,c,d)\) to \((d/3,a-d/3,b,c+2d/3)\). These checks give an automorphism of \(N\). Its images are
\[
T(A)=C^{-1}AD^3C^{-1}=((1,0,-2,3),22),\qquad
T(B)=A,\quad T(C)=B,\quad T(D)=C.
\]

Use \(N\rtimes_T\mathbb Z\) with normal form \(nt^k\) and \(tnt^{-1}=T(n)\), and send \(x\mapsto t^{-1}\), \(y\mapsto C\). Reading the word from left to right, each \(y^{\pm1}\) at current degree \(k\) contributes \(T^k(C^{\pm1})\) to the base. For \(h\) the successive degrees at its \(y\)-letters are \(3,0,2,-1,-1,-1,0\), and the final degree is zero. Its base product is \(T(A)^{-1}C^{-1}AD^3C^{-1}=1\). This factors the map through \(F(x,y)/\langle\!\langle h\rangle\!\rangle\). The partners map respectively to \(T(A)^{-1}Bt\) and \(ABt\), with coordinates below.

| Word | Vector | Scalar | Degree |
| --- | --- | ---: | ---: |
| `h` | \((0,0,0,0)\) | 0 | 0 |
| `u` | \((28,1,2,26)\) | 3 | 1 |
| `v` | \((1,1,0,0)\) | 15 | 1 |

The projection to \(\mathbb Z\) is constant on conjugacy classes. Thus conjugacy after inversion of one partner is excluded by degrees \(1\) and \(-1\). For ordinary conjugacy of their images \(\bar u,\bar v\), any putative conjugator \(g\) of degree \(m\) can be replaced by \(g\bar u^{-m}\) with the same conjugation and degree zero. This reduces all basepoint choices to conjugation by \((a,z)\in N\). Simultaneous inversion of both partners is equivalent to the ordinary comparison.

Let \((p,r)=((28,1,2,26),3)\) be the base of \(\bar u\). Conjugation by \((a,z)\) gives base \((a,z)(p,r)T(a,z)^{-1}\) and vector \(p+(I-S)a\). The required difference is \((2,0,-2,3)\). In the equation
\[
(-a_B,\ a_B-a_C,\ a_C+2a_A-a_D,\ a_D-3a_A)=(2,0,-2,3)
\]
the first two rows give \(a_B=a_C=-2\), the third gives \(a_D=2a_A\), and the fourth gives \(a_A=-3\). The unique vector is \(a=(26,27,27,23)\). At this vector, \(\omega(a,p)=0\), \(\omega(a+p,Sa)=2\), and \(22a_A=21\) in \(\mathbb F_{29}\). The scalar after conjugation is independent of \(z\) and equals
\[
 r-22a_A+\tfrac12\bigl(\omega(a,p)-\omega(a+p,Sa)\bigr)=10.
\]
The target scalar is 15, so no conjugator exists in the full semidirect product.

## Finite matrix witness modulo 43

Send \(x,y\) to the following matrices in \(\operatorname{SL}_2(\mathbb F_{43})\).
\[
 x\longmapsto\begin{pmatrix}0&42\\1&17\end{pmatrix},\qquad
 y\longmapsto\begin{pmatrix}1&37\\6&8\end{pmatrix}.
\]
Both determinants are 1 modulo 43. Multiply the signed letters from left to right, using the inverse matrix for each uppercase letter. Direct evaluation gives
\[
 h\longmapsto I,\qquad
 u\longmapsto\begin{pmatrix}5&37\\1&42\end{pmatrix},\qquad
 v\longmapsto\begin{pmatrix}8&18\\16&20\end{pmatrix}.
\]
Thus the map factors through the held quotient, and the partner traces are 4 and 28. Trace is invariant under conjugation. For a two-by-two matrix of determinant one the inverse has the diagonal entries exchanged, so inversion preserves trace as well. These unequal residues suffice for signed conjugacy in the finite witness, independently of the class-two argument.

## Full free-basis stabilizer

Use uppercase for inverse letters. The exponent row of \(h\) is \((0,1)\). An automorphism preserving its signed cyclic class has exponent rows \((\varepsilon,k),(0,\delta)\) for signs \(\varepsilon,\delta\) and integer \(k\). A lift is \(x\mapsto x^\varepsilon y^k\), \(y\mapsto y^\delta\). The kernel of the rank-two abelianization representation is \(\operatorname{Inn}(F_2)\), so one such lift per matrix suffices. [E19 rank-two import and source locator](../notes/E19_TWO_ENDED_BASIS_20261129.md#exact-orbit-key)

Between cyclically consecutive \(x\)-letters with signs \(s,s'\), a \(y\)-gap of exponent \(r\) becomes a gap of exponent \(\delta r+k(s+s')/2\). Every original opposite-sign gap has nonzero exponent and shear coefficient zero. A same-sign gap can vanish and leaves identically signed \(x\)-letters. Consequently none of the twelve \(x\)-letters cancels. The first `XX` gap, initially zero, becomes a cyclic gap of absolute size \(|k|\). Every cyclic gap of \(h\) or \(h^{-1}\) has absolute size at most three, giving the finite bound \(|k|\le3\).

More precisely, the four opposite-sign gaps have absolute exponents \(1,1,1,3\). Seven same-sign gaps have exponent zero, and the remaining gap is `XYX`. The cyclic length of the lift is \(18+7|k|+|\delta+k|\), so length 19 forces \(k=0\). The checker compares the least ASCII rotation of the reduced word and its inverse for each of the four remaining lifts.

| \(\varepsilon\) | \(\delta\) | Least signed cyclic representative |
| ---: | ---: | --- |
| 1 | 1 | `XXXYxxxYXXyxxxyyyXY` |
| 1 | −1 | `XXXYxxxYxyyyXXXyxxY` |
| −1 | 1 | `XXXYxxyXXXyyyxYxxxY` |
| −1 | −1 | `XXXYXyyyxxxyXXYxxxY` |

Only the identity lift preserves the class, hence its automorphism stabilizer is precisely the inner automorphism group. Partner multiplication by a conjugate of the held word or its inverse preserves the partner image in the quotient. Signed partner conjugacy survives relator inversions, basepoint changes and inner basis changes. A sequence of simultaneous basis changes can also be tracked by transporting these classes between the corresponding held-word quotients. If the final held word has the original signed class, the composite basis change is inner. The computed mismatch therefore applies at any rewrite length for this held comparison.

The checker ran with Python 3.10.0 on arm64 macOS. From the repository root run

```sh
python3 -B papers/investigations-2/05_certificates/numerics/e28_class_two_replay.py
```
