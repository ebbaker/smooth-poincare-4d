# E85b · Replay of the fixed trefoil-stem family

1 December 2026 UTC. Prepared for Edward B. Baker III with OpenAI Codex on base `7c644bae2097`. Actual serving variant and effort unavailable. This bounded non-author replay uses the same oriented smooth regular three-sphere and printed curve directions from the signed #75 row-1 movie. The disk is oriented from its rim \(R=I_1=U_2\), and the old material has orientation \(2^-\to3^+\). The original signed exterior identification retains its ordinary-precision qualification. [Frozen comparison](../research-progress/handoffs/REQUEST_E85_E86_CHANGED_SOURCE_20261201.md) · [Old material and access](E81_OLD_CONTROL.md)

Every nonzero exponent in the specified family \(L_n=W X^nYX^{-n}\) fails the meridian test with the rim retained. The trefoil trace leaves \(n=0,-3\). At \(-3\) the based value differs from the marked target, but the unbased trefoil group permits conjugacy. The rim group gives a five-point witness to different conjugacy classes. The exponent zero is the old single turn, which has its separate joint obstruction.

## Marked words and trace

Starting with the normalized move-4 cycles, I walked the open material interval from 2 to 3 and the inward reverse rim return from 4 to 11. The \(X\) stem goes backward from 11 to 46 and follows the inward half-edge to \(5^-\). The \(Y\) stem goes forward from 11 to 3 and reaches \(6^+\). On the oriented face the positive trefoil meridian uses opposite circle directions at 5 and 6. A swept endpoint of the return appends the track in travel order, so \(W X^nYX^{-n}\) is the whole loop, including the old material. The marked meridian \(M\) is reached by the actual initial subarc to the crossing-17 underpass and a short normal access to the overpassing material \(P\). [E03cm and signed stem evidence](../02_standard_sphere_recognition/numerics/codex/row1_dot_push_check/README.md) · [Move-4 source](../02_standard_sphere_recognition/numerics/codex/row1_move4_face_replay/receipt.json) · [E03cw and E03cx](../02_standard_sphere_recognition/numerics/codex/row1_pierced_rim_check/README.md)

With the rim deleted, let \(A,B,C\) be the trefoil generators after underpasses \(16,10,21\), respectively. Rebuilding the underpass relations gives \(A=B^{-1}CB\), \(B=C^{-1}AC\) and \(C=A^{-1}BA\). The underpasses 18 and 17 along the material give \(C^{-1}B\). The reverse collar uses 20 and 2 with word \(A^{-1}C\). Only the 2 underpass on the \(Y\) stem contributes a letter, \(C^{-1}\). Thus

$$
W=C^{-1}BA^{-1}C,\qquad X=C,\qquad Y=C^{-1}AC=B,\qquad
M=C^{-1}BC=WY.
$$

Substitution of

$$
A=\begin{pmatrix}1&1\\0&1\end{pmatrix},\quad
B=\begin{pmatrix}1&0\\-1&1\end{pmatrix},\quad
C=\begin{pmatrix}2&1\\-1&0\end{pmatrix}
$$

verifies all three relations in \(\mathrm{SL}_2(\mathbb Z)\). In row order the entries of \(W\) are \((4,1,-5,-1)\), and those of \(M\) are \((3,1,-4,-1)\). Put \(N=C-I\). Since \(N^2=0\), the power \(C^n=I+nN\) for every integer \(n\). Consequently

$$
\operatorname{tr}(L_n)
=\operatorname{tr}\big(WB+nW(NB-BN)-n^2 WNBN\big)
=2-3n-n^2.
$$

Every positive trefoil meridian has trace two, so this eliminates all \(n\) outside \(\{0,-3\}\) even with conjugation allowed. At \(n=-3\) the resulting matrix has entries \((36,25,-49,-34)\), which differs from the actual based \(M\). The exact conjugacy after deleting the rim is

$$
L_{-3}=(BA^{-2})\,M\,(BA^{-2})^{-1}.
$$

For a direct identity check, eliminate \(C\) and use \(ABA=BAB\). Set \(u=ABA\), \(v=AB\), \(z=u^2=v^3\). This element \(z\) commutes with \(u,v\), and \(A=v^{-1}u\), \(B=u^{-1}v^2\). Substituting in both sides of the displayed equality and collecting \(z\) gives the same power \(z^{-10}\) followed by an alternating string starting and ending with \(u\). All \(u\) exponents are one and the successive \(v\) exponents are \(2,1,1,2,1,1,1,2,2,1\). The based matrix inequality therefore cannot exclude all changes of access.

## Independent rim witness at \(n=-3\)

Retain both \(R\) and \(m\) and derive the fourteen relations from the signed cycle entries. Denote the generator after underpass \(j\) by \(g_j\). The original rim-elbow crossings give the extra material passage \(11^-\) and the reverse-collar passage at the rim's opposite branch near 0. Reading the signed copies, put \(q=g_{20}g_{22}\), so

$$
W=g_{20}^{-1}g_{46}^{-1}g_{48}g_{12}^{-1}q,\qquad
X=g_{22},\qquad
Y=q^{-1}g_{12}q,\qquad M=q^{-1}g_{48}q.
$$

The initial material prefix at 17 is \(g_{20}^{-1}g_{46}^{-1}=q^{-1}\), using crossing 46. This is the same \(M\) as \(WY\). In the table, \((i,o,s)\) specifies \(g_j=g_o^{-s}g_i g_o^s\). A string specifies the images of \(1,2,3,4,5\) in order, and products of these functions compose right to left. I substituted into all fourteen relations, including the relations at 12, 20 and 22.

| \(j\) | \((i,o,s)\) | Image in \(S_5\) |
| --- | --- | --- |
| 0 | \(2,20,-1\) | `31245` |
| 2 | \(20,22,-1\) | `51342` |
| 3 | \(12,0,+1\) | `34521` |
| 10 | \(34,47,+1\) | `45213` |
| 12 | \(16,20,-1\) | `45213` |
| 16 | \(47,10,+1\) | `34152` |
| 20 | \(0,12,+1\) | `12453` |
| 21 | \(48,3,+1\) | `24513` |
| 22 | \(45,2,-1\) | `34521` |
| 34 | \(3,20,+1\) | `53214` |
| 45 | \(21,20,+1\) | `23154` |
| 46 | \(22,20,-1\) | `45132` |
| 47 | \(46,20,+1\) | `34521` |
| 48 | \(10,20,-1\) | `53421` |

The image of \(L_{-3}\) is `41352` of cycle type \((1,4)\), whereas \(M\) maps to `45132` of type \((2,3)\). Inversion leaves the cycle type unchanged. Thus no basing change conjugates the trial to a meridian or its inverse.

For a finite check of the exceptional index, assign \(r=g_{20}\) and \(x=g_{22}\). The relations at 2 and 0 give \(g_0=(rx)r(rx)^{-1}\). The relation at 20 then makes \(g_{12}=rx c\) with \(c\) in the centralizer of \(r\). Given \(r,x,c\), the remaining images are determined by the relations at \(2,0,46,47,3,34,10,16,48,21,45\). Test the two relations at 12 and 22 and recheck every relation. In the trefoil comparison choose the images of \(A,B\), set \(C=A^{-1}BA\) and check all three relations. The exhaustive counts below classify actual homomorphisms into the labeled permutation groups, with one compare of the entire loop and \(M\) for each one. The rim assignment above is the first type discrepancy in lexicographic tuple order for \(r,x,c\).

| Degree | Trefoil homomorphisms | Trefoil unequal based values | Rim homomorphisms | Rim unequal based values | Rim unequal cycle types |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | 1 | 0 | 1 | 0 | 0 |
| 2 | 2 | 0 | 4 | 0 | 0 |
| 3 | 12 | 6 | 30 | 6 | 0 |
| 4 | 96 | 48 | 336 | 48 | 0 |
| 5 | 600 | 360 | 4080 | 1560 | 480 |

These are new evaluations of the \(-3\) excursion on the E03cw/cx presentations. The trefoil cycle types agree in every degree by the exact conjugacy. [E03cw signed relation receipt](../02_standard_sphere_recognition/numerics/codex/row1_pierced_rim/receipt.json) · [E03cx independent relation receipt](../02_standard_sphere_recognition/numerics/codex/row1_pierced_rim_check/receipt.json)

## Scope of the upper-word extension

When only \(m,\gamma_u\) are kept, the move-4 chart gives \(T*\langle G\rangle\). Here \(T\) is the trefoil group and \(G\) the upper meridian. In the original commutator return \(WY[Z,Y]=M Z Y Z^{-1}Y^{-1}\), a cyclic change of start puts \(S=Y^{-1}M\) first. This element of \(T\) is nontrivial because its matrix has trace three. For any \(Z\) outside \(T\), write \(Z=a z b\) with \(a,b\in T\) and the reduced word \(z\) beginning and ending in the upper factor. Conjugating the whole loop by \(a^{-1}\) yields

$$
(a^{-1}Sa)\,z\,(bYb^{-1})\,z^{-1}.
$$

This is cyclically reduced of syllable length \(2+2|z|\), since both trefoil factors are nonidentity and the ends of \(z\) belong to the upper factor. A meridian has cyclically reduced length one. The same proof for the conjugated-turn version \(W ZY Z^{-1}\) uses \(S=W\), whose matrix also has trace three. In particular a conjugate of \(G^{\pm1}\) always lies outside \(T\), by its upper exponent sum. This extension concerns actual projected loop words with the original \(W,Y,M\) and any specified upper excursion. It does not supply the geometric path or certify complementary support for a changed return. [Original upper word and chart](../notes/E81_UPPER_RETURN.md) · [Independent upper replay](E84_UPPER_REPLAY.md)

For the trefoil-stem family, the only possible one-piercing class with the rim retained is \(n=0\). This test preserves the disk, both seams, both bands and the original handle ledger by using a necessary condition after deleting spectators. A once-pierced disk for any nonzero \(n\) would yield a prohibited annulus in the rim–trefoil exterior. Its signed trefoil linking is \(+1\), so at least three trefoil piercings are required for such a disk clearing the rim at a nonzero index. At zero, the old joint control excludes the once-pierced disk clearing the full specified spectator support. The comparison concerns the prescribed point pushes and leaves different connectors and spanning disks open. [Full old control](E81_OLD_CONTROL.md)

Inspected receipt SHA-256 prefixes are `0c3df4ff655b` for move 4, `785d6af75b81` for E03cm, `8608ce53d69f` for E03cw and `12d0149eea6d` for E03cx.
