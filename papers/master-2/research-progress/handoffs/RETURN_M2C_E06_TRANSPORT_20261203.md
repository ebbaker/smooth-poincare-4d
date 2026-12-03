# SP4-M2C E06 · Matched two-rim transporter

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded E dispatch requested GPT-6.2 Sol at ultra effort. The runtime identifies the GPT-6 family. Actual serving variant, realized effort and tier are unavailable. Checkout `e245e5423ddeb4b96b60c6a833533611e9ba6f37` with the working [request](REQUEST_M2C_OPENING_20261203.md) (`3aaa72f127fa`). The task fixes the group, word, subgroups and proof method. The result is an independent group calculation on the source markings.

**R03 result.** In the one-donor split group, for every \(b\in G\) and every subgroup \(H_K\) of any conjugate of \(\langle L\rangle\), the frozen test is

\[
1\in H_K w bHb^{-1}\quad\Longleftrightarrow\quad b\in H,
\qquad H=\langle P_1,P_2\rangle,\quad w=P_1P_2.
\]

The same criterion holds for \(w^{-1}\). It applies at the specified marking in the larger drilled group.

## Source markings

In the oriented smooth native four-dimensional level for the original signed minus \(n=2\) trace, E30 gives the larger split exterior with \(A,B_3,T\) and the intact donor drilled. In the one-donor case its marked presentation is

\[
G=Q*_{\langle y=vu\rangle}F(v,u),\qquad
Q=\langle x,y\mid yx^2y^{-1}=x^3\rangle .
\]

Here \(u\) is the positive physical \(T\)-meridian, \(v\) is the positive donor meridian, and \(vu\) is the common positive outer circle. Eliminating \(u=v^{-1}y\) gives \(G=Q*\langle v\rangle\) with the marked copy of \(Q\) intact. The retraction \(\pi:G\to Q\) that kills \(v\) sends \(u\) to \(y\), in agreement with donor filling. The assignment \(x(t)=t+1\), \(y(t)=3t/2\) on \(\mathbb R\) respects the relation and proves \(L=x^{-9}\) has infinite order. In E30 the sealed core has image contained in a transported \(\langle L\rangle\). The old plate rims in their original band basings give \(P_1=L^2v^{-1}L^{-2}\) and \(P_2=Lv^{-1}L^{-1}\). The ordinary two-plate trim realizes their subgroup, with containment for additional route exclusions. [E30, original trimmed core and plate rims](../../../investigations-2/14_andrews_curtis_and_handle_presentations/03_relative_handle_moves_and_word_lifts/reviews/E30_MARKED_CORE_IMAGE_REPLAY_20261203.md) (`aa890b00bc3a`) · [E26, cut and band basings](../../../investigations-2/14_andrews_curtis_and_handle_presentations/03_relative_handle_moves_and_word_lifts/reviews/E26_DONOR_ONLY_REPLAY_20261203.md) (`3c17aa89dfb9`).

E45 compares the matched cross-station loop on copy 1 at the negative start with \(L^2(Lv)^{-2}=P_1P_2\) in the old E25 root marking. Its comparison uses matching fiber paths and the side lane on the twice-twisted core ribbon. The ambient comparison strips may enter the additional seals. E45 leaves the basing from the new cap site through the sum tube to the old plate rims as a separate input. [E45, two route readings at the new sites](../../../investigations-2/14_andrews_curtis_and_handle_presentations/03_relative_handle_moves_and_word_lifts/reviews/E45_BALANCED_PIVOT_INTAKE_20261203.md#two-route-readings-at-the-new-sites) (`50c9478b5cbe`) · [E25, cut and matched word](../../../investigations-2/14_andrews_curtis_and_handle_presentations/03_relative_handle_moves_and_word_lifts/reviews/E25_SPLIT_CLUSTER_SECONDARY_20261203.md#the-cut-on-the-old-core) (`9b135f623ece`).

## Proof

If \(h_K w b h b^{-1}=1\) with \(h_K\in H_K\) and \(h\in H\), then \(\pi(h_K)=1\). The retraction is injective on every conjugate of \(\langle L\rangle\), since it sends \(cL^m c^{-1}\) to \(\pi(c)L^m\pi(c)^{-1}\) and \(L\) has infinite order. Hence \(h_K=1\), and the remaining condition is \(w^{-1}\in bHb^{-1}\).

Let \(N=\ker\pi\). It is free on \(t_s=svs^{-1}\) for \(s\in Q\). A word in \(N\) can be written as a product of these powers by conjugating each \(v\)-syllable by the preceding product of its \(Q\)-syllables. The product of all \(Q\)-syllables is the identity. Conversely, a nonempty reduced product \(t_{s_1}^{m_1}\cdots t_{s_r}^{m_r}\), with \(m_i\ne0\) and consecutive indices distinct, expands to

\[
s_1v^{m_1}(s_1^{-1}s_2)v^{m_2}\cdots(s_{r-1}^{-1}s_r)v^{m_r}s_r^{-1}.
\]

Every interior \(Q\)-syllable is nonidentity, so the free product normal form retains the \(v\)-syllables.

Write \(S=\{L^2,L\}\) and \(b=kq\) with \(q=\pi(b)\in Q\) and \(k\in N\). In \(N_{\rm ab}=\bigoplus_{s\in Q}\mathbb Z e_s\), conjugation by \(k\) acts trivially and conjugation by \(q\) sends \(e_s\) to \(e_{qs}\). Thus every element of \(bHb^{-1}\) has abelian support contained in \(qS\). The class of \(w^{-1}\) is \(e_{L^2}+e_L\), so \(S\subseteq qS\), hence \(S=qS\). If \(q\) fixes either element of \(S\), then \(q=1\). Otherwise it swaps both, and \(qL=L^2\) gives \(q=L\). Then \(qL^2=L^3\ne L\) by infinite order. Therefore \(b\in N\).

Now \(N=H*F(\{t_s:s\notin S\})\). If \(b\notin H\), strip any initial and terminal \(H\)-syllables from its free product normal form, writing \(b=h_0 a h_1\), with \(a\) beginning and ending in the complementary factor. For any nonidentity \(h\in H\), the middle \(a(h_1hh_1^{-1})a^{-1}\) retains complementary syllables, as does its conjugate by \(h_0\). Thus \(b h b^{-1}\) cannot equal \(w^{-1}\), a nonidentity element of \(H\). Conversely if \(b\in H\) take \(h_K=1\) and \(h=b^{-1}w^{-1}b\in H\). This proves both directions.

## Controls and site interpretation

- Inverting the matched word negates its abelian vector and preserves its support and nontriviality. Inverting an entire site loop product interchanges the two subgroup factors and leaves the membership of the identity invariant. These checks use the same common marking.
- For \(H_K=\{1\}\) the criterion remains \(b\in H\). For the control word \(1\) instead of \(w\), identity choices in both sheet subgroups make every \(b\) pass. A shift \(b=L\) fails at the kernel abelian support step. A donor meridian \(b=v=t_{1_Q}\) passes that step and fails the reduced-word test.
- In the E45 comparison, let \(p\) be the negative-start site and \(r\) the old secondary reference point for the two rim whiskers. Given the E45 site whisker \(\rho_p\), the old reference whisker \(\rho_r\), and a common route \(\tau:p\to r\) on the new secondary through the sum tube, \(b=[\rho_p\tau\rho_r^{-1}]\) measures their relative transport. The individual plate band whiskers are already included in \(P_1,P_2\). With these conventions the new secondary image in \(G\) is \(b H b^{-1}\) when the accessible image contains both transported old rim generators. Changing \(\tau\) by a loop at \(r\) with old image in \(H\) right-multiplies \(b\) by that element, which preserves \(b\in H\). If its underlying image is only \(J\le H\), the condition in \(G\) is \(b\in H\) and \(b^{-1}w^{-1}b\in J\). In particular, if just one rim generates \(J\), it cannot provide both support indices.

The frozen group test therefore requires an actual common route yielding the measured class \(b\) and the stated plate image. Accessibility of the site and side lane, the class of the resulting tube approach, equality in the exterior with all the extra supports removed, and an embedded framed filling each require separate evidence. This packet ends at the necessary comparison in \(G\).
