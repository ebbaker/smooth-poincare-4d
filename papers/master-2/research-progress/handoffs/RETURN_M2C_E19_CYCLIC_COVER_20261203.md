# SP4-M2C E19 · Cyclic-cover and reverse peripheral tests on the rim turns

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E19 routing was GPT-6.2 Sol/ultra. Independent serving variant and realized effort are unavailable. The working charts were read at HEAD 40e0744a5bc6. The input is the smooth oriented regular three-sphere of the signed positive #75 row-1 chart, with inherited printed arrows and the actual dotted unlink \(U_1,R=U_2\). The signed gluing identification has the inherited ordinary-precision qualification. [Frozen request](../02_PROGRESS.md#r19--reverse-the-peripheral-comparison-on-the-same-two-rim-charts--before-reading-the-free-words)

**Disposition.** The positive R17 rim turn is excluded by both tests. The negative R17 turn passes both. Its cyclic-cover polynomial is \(t\) in the frozen basing, and its free word is conjugate to the positive \(U_1\)-meridian. No geometric spanning disk follows. The reverse peripheral test sharpens the power-sum test for general band basings, while the two tests agree on these two material bands.

## The independent chart reading

Let \(u,r\) be positive meridians of the printed \(U_1,R\) with the common high basing. In the raw and three slid rotations each has an embedded projected circle after omitting spectators, and the circles have no mutual crossings. The retained link is the two-component unlink, with exterior group \(F=\langle u,r\rangle\). Traverse an attachment in its printed direction. At a visit under either retained dot append the dot meridian with the recorded crossing sign. Visits over a dot contribute no letter. The sign rule is the local Wirtinger convention of E139. As an orientation control, the raw lower parallel crosses \(U_1\) at two positive crossings, of which exactly one is an underpass, giving the expected positive meridian. The full reads here used the incoming slot parity and the owner of the other visit in each receipt, independent of the E17 and E18 calculation code. [Raw 128-crossing receipt](../../../investigations-2/09_embedded_surface_disproof/02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json) · [E139 sign rule](../../../investigations-2/09_embedded_surface_disproof/reviews/E139_SURVIVOR_REPLAY.md#meridian-filling-and-the-based-comparison)

The ordered visits for the raw \(m\) from 70.0 are given below. An uppercase letter denotes the inverse. Each label is an underpass of \(m\) below the corresponding dot.
\[
\begin{array}{r|l}
\text{crossing labels} & \text{letters in order}\\ \hline
110,55,109,45,125,22,123,46,47,99 & r\,U\,R\,r\,u\,R\,U\,R\,r\,U\\
12,119,100,120,135,60,133,74,131,65 & R\,r\,u\,R\,U\,r\,u\,r\,U\,u\\
73,3,66,59,34,5,48,113,56,114 & R\,r\,U\,R\,r\,u\,R\,r\,u\,R
\end{array}
\]
The reduction is \(M=u^{-1}r^{-1}u^{-1}r\,u\,rur^{-1}\). For the raw lower attachment from 141.1 the visit 141.1 is over \(U_1\). The sole retained underpass is \(140.0\) with sign \(+1\), giving \(L=u\). The positive E142 slide begins at the same 70.0, retains the \(m\)-read and follows the physical copy of the lower attachment. That copy has corresponding visits 144.1 and 143.0, with 143.0 contributing \(u\). The four added trefoil-gate crossings are self-crossings of the slid curve. Neither rail contributes a dot meridian on E142. Its based word is \(M u\). Both original attachments and this slide have rim height zero, measured by the net exponent of \(r\). [E142 material band and inverse](../../../investigations-2/09_embedded_surface_disproof/notes/E142_TREFOIL_GATE.md#rotation-and-inverse) · [Positive E142 rotation](../../../investigations-2/09_embedded_surface_disproof/numerics/e142_trefoil_gate.json)

On the two new full charts start 70.0, traverse the original \(m\) piece, then the forward rail, the copied lower parallel and the return rail. The portal crossings are under \(U_1\) on both rail visits in each direction. The table records every new underpass of the two rails against either dot, with the signs read from the charts.

| E17 turn \(n\) | Forward underpasses | Return underpasses | Relative rail words |
| --- | --- | --- | --- |
| \(-1\) | \(153.0:U,\ 157.0:R,\ 150.2:u\) | \(151.0:U,\ 156.2:r,\ 152.2:u\) | \(u^{-1}r^{-1}u,\ u^{-1}ru\) |
| \(+1\) | \(153.0:U,\ 154.2:r,\ 150.2:u\) | \(151.0:U,\ 155.0:R,\ 152.2:u\) | \(u^{-1}ru,\ u^{-1}r^{-1}u\) |

The unchanged lower copy contributes \(u\) between these rails, so the full word is \(M g_n u g_n^{-1}\), \(g_n=u^{-1}r^nu\). The outgoing sign is the relative change \(n\) in the rim height of the lower copy. The four portal visits affect the conjugator even though each rail has zero portal exponent sum. All raw \(m\) visits, the unchanged lower copy, and both matching inverse rail words were compared directly. [E17 full signed rotations](../../numerics/m2c_rim/charts.json)

## Cyclic cover and unsigned bound

Orient the deck transformation \(t\) of the \(R\)-exterior by the positive meridian \(r\). The exterior is a solid torus and its cover has the homology of a point. The rim-height kernel of \(F\) has free generators \(u_j=r^j u r^{-j}\) for \(j\in\mathbb Z\). They are meridians of successive lifts of \(U_1\) in the cover. In the common high basing a positive \(u\)-letter read at accumulated rim height \(j\) contributes \(+t^j\) and a negative letter there contributes \(-t^j\). On a height-zero closed curve this is the Laurent polynomial
\[
 P_C(t)=\sum_{j\in\mathbb Z}
 \operatorname{lk}(\widetilde C,t^j\widetilde U_1)t^j .
\]
Indeed, the meridians \(u_j\) have one positive linking with their respective lifts and zero with the other lifts. The signed visits on \(m\) at heights \(j=-1,0,1\) sum respectively to \(-1,0,1\). The lower underpass has height zero. Hence \(P_m=t-t^{-1}\) and \(P_\ell=1\). The positive E142 slide gives \(t+1-t^{-1}\).

The physical band and oriented lower parallel give the pair of pants in the exterior of the retained dots. It can be taken in a thin neighborhood of the two attachments and the band, with the signed slide on the third boundary. It lifts because both original boundaries have zero rim winding and generate its fundamental group. In the lift selected by the \(m\)-foot, changing the band height by \(n\) shifts the lower boundary alone by \(t^n\); the \(m\)-lift stays fixed. Additivity of linking gives \(P_{K_n}=t-t^{-1}+t^n\), also obtained independently by reading the new underpasses. Its coefficient norm is \(1\) for \(n=-1\), with \(P_{K_{-1}}=t\), and \(3\) for every other \(n\), including \(P_{K_{+1}}=2t-t^{-1}\).

For any oriented smooth spanning disk \(D\) for \(U_1\) that misses \(R\), the lifts of \(D\) are compact pairwise disjoint disks with the prescribed boundary lifts. Each coefficient is the signed count of \(\widetilde K\) on the corresponding lift of \(D\). Every point of \(K\cap D\) lifts to exactly one point of the fixed \(\widetilde K\) on one such disk. Thus \(\#(K\cap D)\geq\lVert P_K\rVert_1\) for every transverse such disk. Changing the chosen lifts multiplies \(P_K\) by a monomial and leaves the bound unchanged. No selected spanning disk is required for this lower bound. If \(D\) has one \(K\)-hit on a norm-three row then \(D\) must hit \(R\), with zero signed total and hence at least two hits in transverse position. Other link components may meet \(D\) in this necessary test.

## Reverse conjugacy and the choice of disk

Cut the \(U_1,R\) exterior along any candidate disk \(D\) disjoint from \(R\), truncated properly near its \(U_1\)-boundary. Let \(X_D\) be the cut exterior. It is connected because a small \(U_1\)-meridian meets the cut disk once, giving a path between its two sides after cutting. Gluing back the disk product adds one free stable letter, represented, using a short peripheral comparison, by an actual positive meridian of \(U_1\). Van Kampen gives \(F\cong\pi_1(X_D)*\langle u_D\rangle\) with \(u_D\) conjugate to \(u\). Killing \(u_D\) identifies \(\pi_1(X_D)\) with \(\langle r\rangle\) through the rim-linking map. If \(K\) meets \(D\) once, the linking \(+1\) makes the crossing positive, and its conjugacy class reads \(u_D h\) with \(h\in\pi_1(X_D)\). The actual \(K\) has zero rim height, so \(h=1\). This necessity works for every choice of spanning disk, even though the cut subgroup and paths used in the splitting can vary with that choice.

The positive R17 word cyclically reduces to \(R\,U\,r\,u\,r\,u\,R\,U\,r\,u\,R\) of length 11, incompatible with a meridian. The positive E142 control has cyclic reduction \(R\,U\,r\,u\,r\,u\,R\) of length 7. For the negative R17 turn set
\[
 a=u_0,\qquad b=u_{-1},\qquad c=u_1,\qquad x=a^{-1}ba.
\]
Then \(M=a^{-1}b^{-1}ac=x^{-1}c\) and \(g_{-1}u g_{-1}^{-1}=x\). Hence the actual negative word is \(x^{-1}cx\), conjugate first to \(c\), then to \(u\). This agrees with direct cyclic reduction on the negative full rotation. It certifies the free-group condition for this chart, with the smooth embedded disk still open.

## All basing words for the one-meridian equation

For a general retained band with forward comparison \(g\in F\) giving the same oriented additive pair, the equation tested is \(M g u g^{-1}\sim_F u\). The coefficient condition forces rim height \(-1\) for \(g\) and forces the meridian lift on the right to be \(c=u_1\). Thus \(g=h r^{-1}\) with \(h\) in the height kernel, and the equation becomes \(x^{-1}c\,h b h^{-1}\sim_{\ker} c\). Equivalently, writing \(v=h a\) and a kernel conjugator \(z\), it is
\[
 M=z c z^{-1} v x^{-1}v^{-1}.
\]
The kernel has a free basis containing \(c,x\), since replacing \(b\) by \(a^{-1}ba\) is a basis change. Write \(z^{-1}v=c^i d x^j\) with \(d\) reduced and with no initial \(c^{\pm1}\) or terminal \(x^{\pm1}\), unless \(d\) is empty. The right-hand side is conjugate to \(c d x^{-1}d^{-1}\), cyclically reduced of length \(2+2|d|\). Its left-hand side \(M=x^{-1}c\) has length two, so \(d\) is empty. For \(w=z c^i\) this gives \(M=w c x^{-1}w^{-1}\) and \(v=w x^j\). Since \(c x^{-1}=x M x^{-1}\), \(w x\) centralizes \(M\). The centralizer is \(\langle M\rangle\), because this cyclically reduced two-letter word on distinct generators has no proper root. Thus \(v\in\langle M\rangle\langle x\rangle\), and conversion back shows
\[
 \bigl\{g\in F:M g u g^{-1}\sim_F u\bigr\}
 =\bigl\{M^k u^{-1}r^{-1}u^\ell:k,\ell\in\mathbb Z\bigr\}.
\]
Conversely every displayed \(g\) gives a conjugate of \(c\). The physical negative R17 rail corresponds to \(k=0,\ell=1\). Other band words of height \(-1\) can fail the reverse test despite passing the cover test. For instance \(g=r^{-1}\) yields \(M b=a^{-1}b^{-1}acb\), cyclically reduced of length five in the \(a,b,c\) basis, so it is not conjugate to \(c\) in the kernel. This classification is about based comparisons with these attachments and this meridian control. The geometry with both remaining framed attachments and the signed four-dimensional return is still untested by either condition.

## Receipts

SHA-256 prefixes are raw 128-crossing receipt ae12a8c785b4, E139 rotation a0abb3425b4f, positive E142 signed-rotation receipt 40ff07ea717f, E17 signed rotations a0bb3bfdab33, and the R19 freeze register 8134502bbd27. A direct Python traversal of the archived input records supplied the signed words. Their reductions, coefficient norms and cut-disk necessity use the algebra and geometry above. The E18 representation calculation is independent of this return.
