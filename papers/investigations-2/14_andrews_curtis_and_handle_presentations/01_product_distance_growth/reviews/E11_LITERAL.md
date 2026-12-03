# SP4-ACG E11 · Independent replay of the literal partner comparison

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. Checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0`. Lead selected GPT-6.2 Astra at ultra effort and the bounded request specifies GPT-6.2 Sol at ultra effort. The runtime identifies Codex in the GPT-6 family. Independently served variant, effort and tier are unavailable. Intake Git blobs are `6f368ae673cec9d50139a8d94cc4d86d5ee6b6af` (B05), `24aa53ef98bffe12889b4a4f5085e9ad06b71ecb` (freeze), `0976e6b749768a0675c966981c927364fa1ed9e5` (E01), `4129996ec19857220bd29174daaa344c2faecde7` (E07), and `0be4043894f94114e6eb4a5c7791b6af8713ceb3` (parent return lemma). This reader wrote E05 and independently checked the B05 transfer, restriction and order comparison. The compression bound is the already replayed E07 input. [B05](../notes/B05_LITERAL_PARTNER.md) · [Frozen request](../research-progress/handoffs/B05_EXIT_E10_E11_E12_20261202.md) · [E07](E07_COMPRESSION.md)

**Verdict.** For all \(k\in\mathbb Z\), the literal path to \((y,V_k)\) and its inverse have cost at most \(C(k)+3\), with \(C(k)\) the E07 bound. The resulting comparison with \(r(k)=\operatorname{dist}((y,V_k),(H,V_k))\) holds in the full ordered graph. The linear restricted-exit estimate replays for paths with zero or two products in the partner slot. Exactly one such product is impossible.

## Literal entry and exit factors

Use \(F(x,y)\) in its fixed basis and slot order. Write \(P=(xy)x(xy)^{-1}\), \(H=P y^{-1}\), and \(V_k=xW^k\). One directly obtains

\[
[H,y]=(Py^{-1})y(yP^{-1})y^{-1}=P y P^{-1}y^{-1}=[P,y],
\qquad [y,P]=[P,y]^{-1}=W^{-1}.
\]

The required product direction is available with the project's right products. For a donor \(D\) and a chosen signed conjugate \(J=gD^\epsilon g^{-1}\), set the donor temporarily to \(J\), right-multiply the receiver \(R\) by \(J\), conjugate that receiver by \(J\), and restore \(D\) by reversing the donor's free moves. The new receiver is \(J(RJ)J^{-1}=JR\). The reversed sequence sends \(JR\) by conjugation with \(J^{-1}\) to \(RJ\), uses the temporary donor \(J^{-1}\) in one right product, and restores \(D\). This explains both directions of every left product below. The permitted moves are Andrews–Curtis §1 (i), (iii), (iv), pp. 192–193, with the fixed slot order and cost from the investigation. [Original scan](https://scispace.com/pdf/free-groups-and-handlebodies-1ftppv9dqq.pdf#page=1) · [Fixed graph](../research-overview/OVERVIEW.md)

First rebase the second slot \(x\) by \(xy\) to \(P\). In slot one the left factor \(P^{-1}\) gives \(P^{-1}H=y^{-1}\), whose free inversion gives \(y\). The inverse at \((y,P)\) inverts the first slot, supplies \(P\) as the left factor to recover \(Py^{-1}=H\), and conjugates the second slot by \((xy)^{-1}\) to recover \(x\). Each direction costs one product. The pair \((y,P)\) normally generates \(F(x,y)\), since killing \(y\) makes \(P=x\). The E07 translation for this pair with integer \(-k\) gives \((y,P[y,P]^{-k})=(y,PW^k)\). Its specified reverse recovers \((y,P)\). This proves the claimed translation sign and works at \(k=0\) by the empty path.

Set \(J_2=xy^{-1}x^{-1}\) and \(J_1=x^2yx^{-2}\). These are conjugates of \(y^{-1}\) and \(y\), respectively, with the donor in slot one. Their order in the terminal left product is

\[
J_1J_2=x^2y x^{-1}y^{-1}x^{-1}=xP^{-1}.
\]

The forward second-slot ledger is \(PW^k\mapsto J_2PW^k\mapsto J_1J_2PW^k=xW^k\). Concretely \(J_2P=x y^{-1}x^{-1}x y x y^{-1}x^{-1}=x^2 y^{-1}x^{-1}=J_1^{-1}x\). The reverse ledger is \(xW^k\mapsto J_1^{-1}xW^k=J_2PW^k\mapsto J_2^{-1}J_2PW^k=PW^k\), with the signed conjugates \(J_1^{-1}=x^2y^{-1}x^{-2}\) and \(J_2^{-1}=xyx^{-1}\). At each stage the first slot returns to \(y\). The same cancellation operates with every \(W^k\), including negative powers and the identity. All three scored entry and exit factors act in their indicated slots. The final power is literally the designated word \(W^k\) on the right.

## Bounds on restricted exits

The E01 witness \(\phi\) has \(\phi(y)=\phi(H)=\phi(x)=0\) and defect \(2\le D\le4\). Set \(f_k=\phi(V_k)\), which is \(k\) for \(k\ge0\) and \(-\max(-k-2,0)\) for \(k<0\). Since the \(x\)-exponents of \(y,H,V_k\) are \(0,1,1\), the homogeneous quasimorphism \(\psi=\phi-f_k\,\operatorname{exp}_x\) has the same defect and values \(0,-f_k,0\) on these three words. Free inversions preserve absolute values and conjugations preserve values. If slot two is held, then each of its signed conjugate multipliers has \(\psi\)-value zero. Thus one product raises the absolute first-slot value by at most \(D\), giving the bound \(|f_k|/D\) on the total cost. This argument includes any final rebasing or inversion of either displayed word. [E01 and its exact endpoint values](../notes/E01_COUNT.md) · [Calegari, §2.2.3, p. 19](https://math.uchicago.edu/~dannyc/books/scl/scl.pdf#page=28)

For exactly two slot-two products, the replacement by a held exit can be reconstructed directly. Write \([u]_\pm\) for its signed conjugacy class. At the first product in slot two the updated word is \(K=vP_1\), with \(v\in[V_k]_\pm\) and \(P_1\) a representative of the first-slot class at that point. The held path instead updates the first slot by \(P_1\mapsto P_1v=v^{-1}Kv\), reaching \([K]_\pm\) with one product. At the second slot-two product, choose \(K'\in[K]_\pm\) as receiver and \(Q_1\) for the first-slot class. If \(K'Q_1=v'\) with \(v'\in[V_k]_\pm\), then \(K'=v'Q_1^{-1}\) and \(Q_1^{-1}v'=(v')^{-1}K'v'\). From the first-slot class at the end of that product there is therefore a one-product held path to \([K]_\pm\) as well. Reverse it and join the two held paths at \([K]_\pm\) by free moves. Carry over all exterior first-slot products from the original path. This gives a held walk using two products plus the exterior first-slot products, at most the original cost. Consequently the same \(|f_k|/D\) estimate applies to the original two-change exit. [Parent return lemma](../../notes/B02_RESTORING_THE_RELATOR_20261202.md)

For exactly one slot-two product, read abelianization in the ordered basis of rows \(a=\operatorname{ab}(y)\), \(b=\operatorname{ab}(V_k)\). Prior to that product the first row is \(\pm a+\ell b\) for some \(\ell\in\mathbb Z\), since all prior products may add only a signed copy of \(b\). At the sole slot-two product the second row acquires \(a\)-coefficient \(\pm1\). It keeps nonzero \(a\)-coefficient under the remaining moves, contradicting the terminal second row \(b\). Hence an exit with sublinear cost as \(|k|\to\infty\) must use slot two at least three times eventually. The unrestricted \(r(k)\) allows all partner changes.

## Comparison and small controls

Put \(S=(H,x)\), \(I_k=(y,V_k)\), \(T_k=(H,V_k)\) and \(a(k)=\operatorname{dist}(S,I_k)\). By reversing the based entry when necessary, the triangle inequalities give

\[
r(k)\le d(k)+a(k),\qquad d(k)\le r(k)+a(k),\qquad
|d(k)-r(k)|\le a(k)\le C(k)+3.
\]

All distances are finite. An explicit path \(S\to T_k\) keeps \(H\) in the first slot and, with \(N=yH^{-1}y^{-1}\), right-appends \(H,N\) for a positive unit of exponent or \(N^{-1},H^{-1}\) for a negative unit. Thus \(d(k)\le2|k|\). A path \(I_k\to S\to T_k\) gives \(r(k)\le C(k)+3+2|k|\). Every displayed unit step reverses by the sign-inverted factors in reverse order.

For \(|k|\ge1\) write \(\ell(k)=\log(1+|k|)\). Then \(C(k)+3=O(\ell(k))\) in both signs by the Fibonacci growth defining E07. The E01 estimate \(2^{d(k)}D\ge |k|\) gives \(d(k)\ge c\ell(k)\) for all sufficiently large \(|k|\) with \(c>0\). The nonzero finite controls and evenness extend the estimate to all \(|k|\ge1\) upon decreasing \(c\). Equivalently, \(|\phi(V_k)|\le D(2^{d(k)}-1)\) excludes distance zero for \(k\ge1\) and \(k\le-3\), and the controls handle \(k=-1,-2\). It follows that \(r(k)+\ell(k)\le d(k)+a(k)+\ell(k)=O(d(k))\), and the other triangle inequality gives \(d(k)=O(r(k)+\ell(k))\). The comparison therefore reads \(d(k)=\Theta(r(k)+\log(1+|k|))\) for the stated domain. The same E01 maximum recurrence on \(S\to I_k\) has its starting maximum zero and endpoint maximum \(|f_k|\), giving \(2^{a(k)}D\ge |k|\). In particular \(a(k)\) itself has logarithmic order for each sign as \(|k|\to\infty\).

| \(k\) | Exact \(d(k)\) in the original graph | Entry upper bound \(C(k)+3\) | \(\lvert f_k\rvert/4\) for a restricted exit |
| ---: | ---: | ---: | ---: |
| \(-3\) | 6 | 9 | \(1/4\) |
| \(-2\) | 4 | 7 | 0 |
| \(-1\) | 2 | 5 | 0 |
| 0 | 0 | 3 | 0 |
| 1 | 2 | 5 | \(1/4\) |
| 2 | 4 | 7 | \(1/2\) |
| 3 | 6 | 9 | \(3/4\) |
| 4 | 8 | 11 | 1 |

The seven inherited ACP controls and the additional positive fourth-power control agree with the \(2|k|\) witness and \(2^{d(k)}D\ge |k|\). At \(k=0\) the one-product entry already reaches \(I_0=(y,x)\) and the inverse gives \(r(0)\le1\). The exponent rows of \(y\) and \(H\) differ even up to sign, giving \(a(0)=r(0)=1\). For the nonzero controls the entry costs displayed above are costs to \(I_k\), and the exact distances recorded in the table are to \(T_k\). The restricted lower bounds are for paths from \(I_k\) to \(T_k\) with the stated number of partner products. [ACP controls](../../continuation-notes/CLOSING_SIX_PRODUCTS_20261202.md) · [ACS fourth-power replay](../../02_six_product_paths/reviews/E04B_FOURTH_POWER_20261202.md)

At all eight tabulated \(k\), a deterministic free-reduction check replayed the entry and closing factors in both directions with the short translation using \(y,Py^{-1}P^{-1}\) for a positive unit of \([y,P]\) and the reversed inverse pair for a negative unit. It also replayed the original held-\(H\) paths through \(|k|\) signed steps of \(W\) in both directions. Both checks recovered the listed literal words.
