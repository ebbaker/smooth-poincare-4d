# NSV-E10 · Common partners, commutator powers, and native prefixes

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen E request names GPT-6.2 Sol / ultra. Actual serving settings were unavailable. Baseline fe5ddadc280501b96af2b4d930a818c9c1528fdf with the working B06 and E07–E09 returns. This reader produced none of those inputs. The original ordered words, signed moves, CERT receipts, and candidate matrix assignments were shared. Free-word identities, signed block assembly, based states, HNN substitutions, matrix evaluations and the finite residue calculation were reconstructed independently. [Frozen request](../research-progress/handoffs/REQUEST_E09_E10_20261129.md)

**Disposition.** B06's fixed-basis three-block equivalence, both outer blocks of E08, and E08's obstruction in the middle all replay. E07 excludes the final K3 block for the step-12 and step-34 candidates under every free change of basis. The E09 trace and cycle-type tests exclude 106,470 classes modulo 131,670 in the prescribed commutator family. The first nonnegative exponent outside this exclusion is \(k=3\). The middle relation for that exponent and the smooth type of the native minus sphere remain open.

## Signed fixed-basis criterion

Write \(X=x^{-1}\) and \(Y=y^{-1}\) in literal words. The source is \((r,s)=(\mathtt{XyyxYYY},\mathtt{YxxyXXX})\), and the two possible orientations of the K3 pair are \((h,t)\) and \((h,t^{-1})\), with \(h=\mathtt{XyyyxYYYY}\) and \(t=\mathtt{yXXyx}\). Here \(N_p=\langle\!\langle p\rangle\!\rangle\subset F(x,y)\).

With a based held relator \(p\), a block from the partner \(u\) to \(u'\) exists exactly when \(u'\) and \(u\) have the same signed conjugacy class in \(F/N_p\). Every allowed move preserves the normal closure of the held word and this signed conjugacy class. Conversely choose \(\gamma\in F\) and \(\eta\in\{\pm1\}\) for which \((\gamma u^\eta\gamma^{-1})^{-1}u'\in N_p\). Invert and conjugate the partner as prescribed, then right multiply it by the factors of a finite normal product for that difference. For a factor \(q p^\epsilon q^{-1}\), temporarily invert \(p\) if \(\epsilon=-1\), conjugate by \(q\), perform the multiplication, then conjugate by \(q^{-1}\) and undo the inversion if used. Each word conjugation is a finite sequence of signed-letter conjugations. This restores the exact based \(p\) after each multiplication. The argument gives exact representatives at both switches, with the held slot changing from the first to the second and back to the first.

Put \(a=Xyx,\ b=y,\ r=a^2b^{-3},\ h=a^3b^{-4}\). Direct cancellation in the free group gives

\[
c=hbr^{-1}b^{-1}=ab^{-1},\qquad c(bcb^{-1})=a^2b^{-2}=rb.
\]

Writing \({}^q f=qfq^{-1}\), the resulting product for \(b\) is

\[
L=r^{-1}h\,{}^b(r^{-1})\,{}^bh\,{}^{b^2}(r^{-1})=b.
\]

Deleting the \(r\) factors gives \(v=h\,{}^bh\). Deleting the \(h\) factors gives \(z=r^{-1}\,{}^b(r^{-1})\,{}^{b^2}(r^{-1})\). Thus \((v,z)=(b,1)\) in \(F/N_r\) and \((v,z)=(1,b)\) in \(F/N_h\). This also proves \(N_rN_h=\langle\!\langle y\rangle\!\rangle\) since \(r,h\) themselves lie in \(\langle\!\langle y\rangle\!\rangle\) and \(L=y\).

For every \(g\in F\), the words \(sx\) and \(gtg^{-1}x\) have \(x\)-exponent zero. Substituting \(y\mapsto1\) kills each freely. Consequently

\[
w_g=(sx)(x,v)\,(gtg^{-1}x)(x,z)\,x^{-1}
\]

maps to \(s\) in \(F/N_r\) and \(gtg^{-1}\) in \(F/N_h\). Here \(f(x,q)\) substitutes \(q\) for \(y\) in \(f\) and fixes \(x\).

Any common held word in a three-block route has \(x\)-exponent \(\pm1\) by the first outer quotient. Invert it if needed to make the exponent \(-1\), then conjugate it by the inverse of its first outer whisker to obtain a based \(u\) equal to \(s\) modulo \(N_r\). Its image in \(F/N_h\) now has sign \(+1\) relative to \(t\), since the \(x\)-exponent survives that quotient and \(t\) has exponent \(-1\). Its second whisker is some \(g\), and the common fiber for these two exact images is \(w_g(N_r\cap N_h)\). These normalizations preserve \(N_u\). In the abelianization of \(F/N_u\), the relation row is \((-1,e_y(u))\) and \([y]\) generates a free infinite cyclic group. Both \(r\) and \(h\) map to \(-[y]\). Therefore middle signed conjugacy requires sign \(+1\). Conversely, if \(r\) and \(h\) are conjugate modulo \(N_{w_gd}\) for some \(d\in N_r\cap N_h\), apply the one-block construction to \((r,s)\to(r,w_gd)\to(h,w_gd)\to(h,t)\) and then invert \(t\) for K3. This verifies both implications at the frozen endpoints and with the original generators. [B06](../notes/B06_THREE_BLOCK_REDUCTION.md)

## Exact \(g=1\) word and E08 replay

Independently reducing the above product gives \(v=\mathtt{XyyyxYYYXyyyxYYYYY}\) and \(z=\mathtt{yyyXYYxyyyyXYYxyyyyXYYxYY}\). For \(g=1\), \(sx=b^{-1}x^2bx^{-2}\) and \(tx=bx^{-2}bx^2\). The resulting \(w\) has length 91 and exponent row \((-1,6)\).

~~~text
yyyyyXYYYxyyyXYYYxxyyyxYYYXyyyxYYYYYXXyyyXYYxyyyyXYYxyyyyXYYxYYXXyyyXYYxyyyyXYYxyyyyXYYxYYx
~~~

The letters above have SHA-256 111802749482792c1fb62facfee7357e00f6d23474305795ba83864635a7e6ff without a trailing newline. For a factor \({}^q p^\epsilon\) with raw suffix \(D\), right multiplication by \({}^{D^{-1}q}p^{-\epsilon}\) deletes exactly that factor. Apply the identity to the two raw products \(A(L)B(z)x^{-1}\) and \(A(v)B(L)x^{-1}\), with \(A(u)=u^{-1}x^2ux^{-2}\) and \(B(u)=ux^{-2}ux^2\). The first has two deletion routes of six \(r\) factors each, down to \(s\) and \(w\). The second has two deletion routes of four \(h\) factors each, down to \(w\) and \(t\). Reverse the appropriate deletion route in each case. An independent reducer checked every based pair emitted by the E08 generator, including the final orientation of \(t\), and separately replayed the CERT suffix from its original receipt.

| Based ledger | Letter conjugations | Inversions | Right products | Peak total / single length |
| --- | ---: | ---: | ---: | ---: |
| \((r,s)\to(r,w)\) | 1,036 | 18 | 12 | 212 / 131 |
| \((h,w)\to(h,t^{-1})\) | 264 | 5 | 8 | 112 / 91 |
| K3 to \((\mathtt{xyxYXY},\mathtt{xxxYYYY})\) | 37 | 5 | 5 | 23 / 14 |

The two generated ledger hashes and the source receipt hash agree with E08. The endpoint determinants in generator order \(x,y\) are \(-1,-1,-1,-1,+1,-1\) for \((r,s),(r,w),(h,w),(h,t),(h,t^{-1})\), and AK(3), respectively. [E08 ledger and hashes](../notes/E08_COMMON_PARTNER.md) · [CERT receipt](../../../05_certificates/numerics/e23_k3_control_receipt.json)

Direct matrix evaluation at \(x=(0,10,1,10),\,y=(0,2,5,9)\) in row-major order over \(\mathbf F_{11}\) gives \(A(v)=(2,7,8,1),\, B(z)=(4,6,2,6)\), whose product is \(x\). Both assigned matrices have determinant one and \(w=I\). The images \(r=(8,6,4,10)\), \(h=(0,6,9,5)\) have traces \(7,5\), also the traces of their inverses. This excludes the middle block for this actual partner at every length in the fixed basis. A common basis change carries the obstruction by precomposition. The possible relative stabilizer of the signed middle class remains untested.

## E07 prefix substitutions and conjugacy

An independent literal replay of all 66 CERT-E31 steps confirms the exact ordered pairs at steps 12 and 34 and their chosen cyclic rotations. For a rotated candidate with row \((-m,-1)\), substituting \(x=U,\ y=U^{-m}V^{-1}\) gives row \((0,1)\). The inverse substitution is \(U=x,\ V=y^{-1}x^{-m}\). The independently reduced words are

\[
\begin{aligned}
W_{12}&=U^{-2}VU^2VU^2VUV^{-1}U^{-3}V^{-1},\\
W_{34}&=U^{-7}V^{-1}U^3VU^3VUVUVUV^{-1}U^{-2}V^{-1}.
\end{aligned}
\]

In \(G=\langle x,y\mid x^{-1}y^3x=y^4\rangle\) the abelianization is infinite cyclic on \(x\). The image of \(V\) under a candidate free basis must have free exponent row \((\delta,b_0)\), where \(\delta=\pm1\) is the intended sign of \(T=\mathtt{XYxxY}\). Apply \(\tau_j(x)=xy^j,\ \tau_j(y)=y\) for \(j=-b_0/\delta\). This induces an automorphism of \(G\) because the defining relation is preserved, and \(\tau_{-j}\) is an inverse. The new row of \(V\) is \((\delta,0)\) and unimodularity gives row \((k,\epsilon)\) for \(U\), with \(\epsilon=\pm1\). The lifts \(V=x^\delta,\ U=y^\epsilon x^k\) generate the free group, and rank-two Nielsen uniqueness gives simultaneous conjugacy to any other lift of those rows. Conjugating \(\tau_j(T)\) by \(y^j\) gives \(T_j=x^{-1}y^{-1}xy^jxy^{-1}\). The comparison is signed, with \(T_j^\delta\). [Kassel–Reutenauer, §3 and Corollary 3.3(a)](https://arxiv.org/pdf/math/0507219#page=17) · [CERT-E31 ledger](../../../05_certificates/numerics/e31_ordered_classical_ledger.json)

For the cyclic HNN calculation the \((-,+)\) pinch has divisor 3 and the \((+,-)\) pinch has divisor 4. Expanding the two \(W_i\) into alternating powers of \(y\) and \(x\) and collecting affine \(x\)-powers gives the following lengths. Outside \(k=0,-\delta\), all \(x\)-blocks are nonzero and their intervening \(y\)-powers have exponents \(\pm1\). Splitting \(x\)-powers adds zero turns only between equal signs. Thus the sum of the absolute \(x\)-powers is the cyclic stable-letter length. I checked the affine coefficients and exceptional turns symbolically and replayed each of the 100 substitutions per word for \(|k|\le12\).

| Word | \(k\ne0,-\delta\) | \(k=-\delta\) | \(k=0,\ \delta=-1\) | \(k=0,\ \delta=1\) |
| --- | --- | ---: | ---: | ---: |
| \(W_{12}\) | \(5|k|+3|k+\delta|+2\) | 7 | 5 | 5 |
| \(W_{34}\) | \(11|k|+5|k+\delta|+2\) | 13 | 7 | 3 |

At \(k=-\delta\), the two opposite-sign turns are \((\epsilon,-\epsilon)\) for \(W_{12}\) and \((-\epsilon,-\epsilon)\) for \(W_{34}\). At \(k=0\), \(W_{12}\) has opposite-sign exponents \(\epsilon,-2\epsilon\) and both survive. For \(W_{34}\) at \(k=0\) the first opposite turn has exponent \(3\epsilon\), and the second has exponent \(\epsilon\). The first turn pinches only for \(\delta=1\), producing \(y^{(-7+4+3)\epsilon}=1\) and a subsequent cyclic cancellation. After rotation the candidate is \(x^{-1}y^{-\epsilon}xy^\epsilon xy^\epsilon\).

Each \(T_j\), including the original-basis \(j=0\) control, has cyclic length 3. Collins' cyclic moves preserve the residues at the unique \((-,+)\) and \((+,-)\) turns for the sign pattern \((-,+,+)\), because either incident slide adds a multiple of the appropriate divisor. The residue pair modulo \((3,4)\) is \((2,3)\) for \(T_j\), \((2,1)\) for the \(\epsilon=1\) survivor and \((1,3)\) for the \(\epsilon=-1\) survivor. Both survivors have \(\delta=1\), so the positive target is required and both fail. This independently verifies the final quotient obstruction for the two named prefixes. [Britton, Lemma 4, p. 21](https://lib.ysu.am/articles_art/ff248019fda39fba752a57bb459f99cd.pdf#page=6) · [Clay–Forester–Louwsma, Remark 2.6](https://math.ou.edu/~forester/papers/sclbs.pdf#page=7) · [E07](../notes/E07_K3_NATIVE_PREFIX.md)

## E09 family and exact complement

The commutator \(C=[r,h]\) lies in both normal closures. Thus \(wC^k\) gives the same outer quotient equalities for every integer \(k\). For any finite assignment, \(wC^k=I\) holds exactly in the class \(k=a\bmod d\) if \(C\) has exact order \(d\) and \(wC^a=I\). The E08 control gives \(C=(2,7,0,6)\) of exact order 10, with \(C^5=-I\). It covers \(0\bmod10\) and sends \(w(1)\) to the nonidentity \(C\). The separate \(p=7\) calculation does exclude \(k=1\).

I directly checked determinants, both traces, evaluation of the reduced \(w\) and of \(C\), the first return \(C^d=I\), and the identity at the claimed exponent for each of the 15 displayed matrix pairs and all 90 emitted accepted pairs. A separate enumeration generated the groups, reduced the second coordinate under conjugation by powers of the first, and directly evaluated the reduced words. Its tested, separated and accepted counts agreed in all listed groups. Coverage follows because a nonscalar first matrix admits a cyclic vector, putting it in a determinant-one companion form by \(\mathrm{GL}_2\) conjugation, which preserves the traces and word identities. For permutations, the first assignment is determined up to conjugation by its cycle type. The largest count was 35,486 at \(p=19\). [E09 witness table and executable enumeration](../notes/E09_COMMUTATOR_FAMILY.md)

The raw classes \(2,9\bmod14\), \(7,16\bmod18\), and \(7,17\bmod20\) combine pairwise into \(2\bmod7\), \(7\bmod9\), and \(7\bmod10\), respectively. The complement requires all of the following conditions.

| Modulus | Residues outside the witnessed exclusions |
| ---: | --- |
| 7 | \(0,3,4,5\) |
| 9 | \(2,3,4,5,6\) |
| 10 | \(1,2,3,4,6,8,9\) |
| 11 | Every residue except \(9\) |
| 19 | Every residue except \(4\) |

The Chinese remainder theorem gives \(4\cdot5\cdot7\cdot10\cdot18=25{,}200\) such classes per period \(131{,}670\). The first nonnegative exponent is \(k=3\), and independent free reduction gives length 151 for \(wC^3\). The complement is exact for the trace comparisons at the eight frozen primes and the cycle-type tests through degree six. Those classes remain candidates for other conjugacy tests. Further common partners in B06 may use other elements of \(N_r\cap N_h\) or nontrivial relative whiskers. The algebraic results here leave geometric recognition and transport of the original marks open.
