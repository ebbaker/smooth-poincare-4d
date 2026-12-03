# SP4-ACP-E03 · Independent replay of the six-product distance

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. The lead selected `gpt-6.2-astra`/ultra and requested `gpt-6.2-sol`/ultra for this bounded E packet. The runtime identifies Codex in the GPT-6 family. The independently served variant, effort and tier were unavailable. I reconstructed the word identities and matrix cases by hand in checkout `25a39d80f080d30d889651fe044e2356d4992442`, using the working-tree [outer-product request](../research-progress/handoffs/E03_AND_E05_OUTER_PRODUCTS_20261202.md), [B02 freeze](../research-progress/handoffs/B02_CONTEST_AND_CERT_REQUEST_20261202.md), and [R01/D05](D05_HELD_RELATOR_AND_FAMILY_20261202.md). I compared the resulting schedule table with the [E02 return](../notes/E02_FOUR_SCHEDULES_20261202.md).

**Verdict.** In the fixed basis \(x,y\), with the slots ordered as written and either slot eligible to be multiplied, the distance from \((H,x)\) to \((H,V)\) is exactly six products, where

$$
H=xyxy^{-1}x^{-1}y^{-1},\qquad W=HyH^{-1}y^{-1},\qquad V=xW^3.
$$

The surviving four-product order would give a comparison from \(x\) to \(V\) in at most two products holding \(H\). The explicit six-product path and its reverse both hold \(H\). The derivation applies to arbitrary words at every intermediate step. Its scope is the specified ordered, fixed-rank word metric in \(F(x,y)\).

## Elementary moves and signed normalization

The product cost assigns one unit to right multiplication of a slot by the other slot. Free operations are individual inversions, individual conjugations and free word reduction. Letter conjugations give conjugation by any finite word when applied in reverse order of its letters. These operations come from Andrews and Curtis, §1, pp. 192–193, with fixed slot labels here. Shehper et al., arXiv v2, §2 uses letter conjugations and illustrates the same right-product convention in Definition 1. [Andrews–Curtis scan](https://scispace.com/pdf/free-groups-and-handlebodies-1ftppv9dqq.pdf#page=1) · [Shehper et al., §2](https://arxiv.org/html/2408.15332v2#S2) · [Project move convention](../manuscript/relator_area_and_handle_presentations.tex)

For a word \(r\), write \([r]_{\pm}=\{a r^\epsilon a^{-1}\mid a\in F,\ \epsilon=\pm1\}\). Write \({}^a r=ara^{-1}\). A normalized product updates based representatives by \((r_i,r_j)\mapsto(r_i t,r_j)\) for \(t={}^a r_j^e\), \(e=\pm1\). It lifts to one elementary product by temporarily replacing \(r_j\) with \(t\) and restoring it after multiplication. Its inverse is another such product with multiplier \(t^{-1}\). Left products, when expressed in this notation, also fit because \(t r_i=r_i({}^{r_i^{-1}}t)\).

To see completeness directly, carry a representative \(q_i\) for each actual slot in its signed conjugacy class, starting at the exact source. Free operations change only the recorded sign and conjugator. Immediately before a charged product, write the actual updated word as \({}^c q_i^\sigma\). Conjugating the actual product by \(c^{-1}\) gives \(q_i^\sigma t\) for some \(t\in[q_j]_{\pm}\). If \(\sigma=1\), use the next normalized representative \(q_i t\). If \(\sigma=-1\), use \(q_i t^{-1}\) since

$$
q_i^{-1}t=t^{-1}(q_i t^{-1})^{-1}t.
$$

Thus each actual product gives one normalized signed product on the same label, with the other normalized representative unchanged. At the end the normalized representatives are conjugates of the independently signed targets. The lift gives the reverse implication for every normalized sequence with these terminal relations. In particular, the four choices per step comprise both updated labels and both multiplier signs, with only a terminal sign mask left to check.

## Rechecking the held distance

For \(V_k=xW^k\) with integer \(k\), any path with \([H]_{\pm}\) held and \(m\) products gives a factorization

$$
z=x^{-1} a V_k^\epsilon a^{-1}=t_1\cdots t_m,\qquad t_i\in[H]_{\pm}
$$

for some \(a\in F\) and \(\epsilon=\pm1\). This follows by choosing the normalized starting representative \(x\) and applying the previous rule at every product. A factorization lifts to a held path using the same temporary rebasing rule and a final free operation. This is the algebraic form of the R01 area identity. The interpretation by disc and annular face counts uses the signed relator factors and the conjugacy minimum in Gillis–Riley, First View 30 November 2026, §§2.2–2.3. [Area manuscript](../manuscript/area.tex) · [D05 replay](D05_HELD_RELATOR_AND_FAMILY_20261202.md) · [Gillis–Riley](https://doi.org/10.1017/S1446788726101724)

Map \(x\mapsto s=(12)\), \(y\mapsto t=(23)\) in \(S_3\), with right-to-left composition. Write \(\rho\) for this map. The relation \(sts=tst\) kills \(H\). Let \(D_y\) be the integral chain counting each positive \(y\) at its starting prefix in \(S_3\) and each negative \(y^{-1}\) with a minus sign at its ending prefix. A cancelling pair has zero net chain, so \(D_y\) is defined on free-group elements and satisfies

$$
D_y(ab)=D_y(a)+\rho(a)D_y(b),\qquad D_y(a^{-1})=-\rho(a)^{-1}D_y(a).
$$

The three left-multiplication orbits under \(\langle s\rangle\) are \(Q_0=\langle s\rangle\), \(Q_1=\langle s\rangle t\), and \(Q_2=\langle s\rangle ts\). Project each term of the chain to its orbit by \(\pi\). Let \(\lambda\) extract the coefficient of \(Q_2\) after projection. Reading the positive \(y\) and two negative \(y^{-1}\) letters in \(H\) gives \(D_y(H)=s-ts-1\). In particular the first negative letter ends at \(stst=ts\). The translate test is

| Orbit of \(g\) | Orbit of \(gs\) | Orbit of \(gts\) | \(\lambda(gD_y(H))\) |
| --- | --- | --- | ---: |
| \(Q_0\) | \(Q_0\) | \(Q_2\) | \(-1\) |
| \(Q_1\) | \(Q_2\) | \(Q_0\) | \(+1\) |
| \(Q_2\) | \(Q_1\) | \(Q_1\) | \(-1\) |

Every signed conjugate of \(H\) maps to the identity and has chain \(\pm gD_y(H)\), where \(g\) is the image of its conjugator. The chains therefore add over the whole factorization and \(|\lambda(D_y(z))|\le m\). Write \(b=\rho(a)\). For each sign, \(\rho(V_k^\epsilon)=s\), so \(\rho(z)=1\) requires \(b\in C_{S_3}(s)=\{1,s\}\). Both possible \(b\)'s preserve the orbit projection. Expanding the chain of \(z\) gives

$$
\pi D_y(z)=\pi\bigl(s^{-1}bD_y(V_k^\epsilon)+(s^{-1}-1)D_y(a)\bigr)
=\pi D_y(V_k^\epsilon).
$$

Also \(\rho(W)=1\), \(D_y(W)=(1-t)D_y(H)\), and \(D_y(x)=0\). The table gives \(\lambda(D_y(V_k))=-2k\) for every integer \(k\). Inversion negates this value because \(D_y(V_k^{-1})=-sD_y(V_k)\). Thus both signs and both admissible quotient conjugators give \(|\lambda(D_y(z))|=2|k|\), yielding the required lower bound. The actual free-group factorization for \(\epsilon=-1\) is ruled out already by its exponent vector \((-2,0)\), which is outside \(\mathbb Z(1,-1)\). Allowing this sign in the quotient calculation still gives the same bound.

For the upper bound each positive copy of \(W\) uses \(H\) followed by \({}^yH^{-1}\). Each negative copy uses \({}^yH\) followed by \(H^{-1}\). This proves \(d_H(x,V_k)=2|k|\), including the empty product at \(k=0\). At \(k=3\) the reverse path from \(V\) repeats \(({}^yH,H^{-1})\) three times and restores \(x\) exactly. The pairs normally generate \(F\) because killing \(H\) makes \(V_k=x\), and \(xyx=yxy\) with \(x=1\) reduces to \(y=y^2\). Signed rebasings and products preserve the normal closure, by their elementary inverses.

## All orders of fewer than six products

In the basis \((x,y)\), both ordered exponent-row matrices are

$$
R=\begin{pmatrix}1&-1\\1&0\end{pmatrix}.
$$

It is unimodular. Label the first slot \(A\) and the second \(B\). Let

$$
A_e=\begin{pmatrix}1&e\\0&1\end{pmatrix},\qquad B_e=\begin{pmatrix}1&0\\e&1\end{pmatrix}
$$

be the normalized matrices for updating the indicated slot by a multiplier of sign \(e\). Matrices act on the left, so the last update is the leftmost factor of their product \(P\). Terminal signs require \(P R=\operatorname{diag}(\alpha,\beta)R\), equivalently \(P=\operatorname{diag}(\alpha,\beta)\). Reducing modulo two forces \(\bar P=I\). Each update acts as a transposition on the three nonzero vectors of \(\mathbb F_2^2\), with different transpositions for the two labels. This excludes all odd lengths. At length zero the partner remains in \([x]_{\pm}\). For length two, only \(AA\) and \(BB\) survive modulo two. The former leaves the partner class unchanged and the latter holds \([H]_{\pm}\) throughout. The held cost six excludes all three cases.

For length four, split the labels into consecutive pairs. Equal letters multiply to the identity modulo two. Unequal letters give opposite three-cycles for \(AB\) and \(BA\). Thus the first and second pairs must both have equal letters, or they must consist of \(AB\) and \(BA\) in one of the two orders. This gives exactly the six rows below. The signs \(e,f,g,h\) are chronological. In an equal-letter block the signs add. A product of a single \(A\)-block and a single \(B\)-block is diagonal only if both sums vanish, since those sums appear as its two off-diagonal entries. For \(ABBA\), writing \(q=f+g\) gives

$$
A_h B_q A_e=
\begin{pmatrix}1+hq&e+h+hqe\\q&1+qe\end{pmatrix}.
$$

The lower-left entry forces \(q=0\), then the upper-right forces \(h=-e\). Exchanging the row indices yields the same condition in \(BAAB\). A diagonal matrix in any of these cases is the identity, so terminal signs are \((+,+)\).

| Order | Necessary and sufficient integral row conditions | Passing sign assignments | Consequence for any word lift |
| --- | --- | ---: | --- |
| \(AAAA\) | \(e+f+g+h=0\) | 6 | Partner unchanged |
| \(AABB\) | \(f=-e,\ h=-g\) | 4 | Two products with \([H]_{\pm}\) held |
| \(ABBA\) | \(g=-f,\ h=-e\) | 4 | Outer-product comparison below |
| \(BAAB\) | \(g=-f,\ h=-e\) | 4 | Two products with \([H]_{\pm}\) held |
| \(BBAA\) | \(f=-e,\ h=-g\) | 4 | Two products with \([H]_{\pm}\) held |
| \(BBBB\) | \(e+f+g+h=0\) | 6 | Four products with \([H]_{\pm}\) held |

For \(AABB\), \(BBAA\) and \(BAAB\), all \(B\) products occur outside the single contiguous block of \(A\) products. Before that block the multiplier lies in the original \([H]_{\pm}\), and after it the multiplier lies in the terminal \([H]_{\pm}\). Thus, even in \(BAAB\), the two multipliers may be realized with the same based \(H\) temporarily conjugated and oriented as required. All rows except \(ABBA\) therefore contradict \(d_H(x,V)=6\). The count agrees with E02. Out of \(256\) signed schedules and four terminal masks, \(28\) pairs pass the row test, of which \(24\) are excluded by these held comparisons. [E02](../notes/E02_FOUR_SCHEDULES_20261202.md)

## Both directions of the outer-product rule

Suppose a product in slot \(A\) turns the class of \(H\) into the class of \(K\), with the other slot in the class of \(U\). At the product there are actual based representatives \(h\in[H]_{\pm}\), \(u\in[U]_{\pm}\) and \(k=hu\in[K]_{\pm}\). Holding \(H\), one product takes \(u\) to \(uh=h^{-1}kh\), a representative of \([K]_{\pm}\). From that representative the multiplier \(h^{-1}\) gives \(u\), so the same single-product rule works in the opposite direction. Conversely, a held product from \([U]_{\pm}\) to \([K]_{\pm}\) has the based form \(u h\in[K]_{\pm}\), which is conjugate to \(h u\). Multiplying the \(H\) slot by the appropriately rebased \(U\) produces that class. If the classes happen to agree the corresponding comparison costs zero. This proof uses only group identities and signed classes.

Now assume an actual \(ABBA\) path. Its first and last \(A\)-products have based equations

$$
h_0u_0=k_0,\qquad k_1v_0=h_1,
$$

where \(h_0,h_1\in[H]_{\pm}\), \(u_0\in[x]_{\pm}\), and \(v_0\in[V]_{\pm}\). The two middle products act on \(B\), so \(k_0\) and \(k_1\) lie in the same signed conjugacy class. These equations allow any actual rebasings at either end of the middle block. With a based \(H\) held, take the partner through the following steps.

1. Choose the free representative \(u_0\) of \(x\). Multiply on the right by \(h_0\) to obtain \(h_0^{-1}k_0h_0\), then restore the held slot to \(H\).
2. Freely rebase and, if needed, invert the partner to \(h_1^{-1}k_1h_1=v_0^{-1}h_1\). This is permitted by \([k_0]_{\pm}=[k_1]_{\pm}\).
3. Multiply on the right by \(h_1^{-1}\) to obtain \(v_0^{-1}\). Restore the held slot to \(H\) and freely rebase or invert the partner to \(V\).

Equivalently, read the last \(A\)-product backwards as \(h_1v_0^{-1}=k_1\) and use the one-product rule with \(V\) as its unchanged slot. The two-product path concatenates through the class of \(K\). Its operations are independent of the middle signs, the orientations of the live words at either outer product, and the lengths of every rebasing word. In particular all four surviving signed \(ABBA\) schedules are excluded by the same contradiction \(6=d_H(x,V)\le2\).

For the manuscript's short-path proposition in any finite free basis of size \(n\), independence of the two rows of \(\bar R\in\mathbb F_2^{2\times n}\) makes \(c\mapsto c\bar R\) injective. The terminal congruence \(\bar P\bar R=\bar R\) therefore forces \(\bar P=I\), and the label-order pruning and word-level replacements above give a held path of no greater cost. [Short-path proposition](../manuscript/relator_area_and_handle_presentations.tex)

The lower bound of six now covers every shorter product count, and the explicit factorization gives the matching upper bound. The proof is an algebraic replay of the frozen ordered comparison. It uses the fixed basis and labels in the exponent test and the held-area bound.

Input SHA-256 prefixes at review intake were `7c8b0c8bc604` for the outer-product request, `b557f9f17816` for the B02 freeze, `1a4ee6877cd3` for D05, `f4b3ac25ad9e` for `area.tex`, `c0cdbee36266` for `terminal.tex`, and `5ea6698e38e8` for the E02 return.
