# 02 · GTA-E01 r1 word return

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded reader configured `gpt-6.2-sol/ultra`. Actual serving variant and realized effort are unavailable. Checkout `0903a26a6b0e7270d7cc511ba0aae1714cec3503`. The [issued freeze](01_B01_FREEZE_E01_E02.md) has SHA-256 prefix `94854c210707`. The published AGK reading copy has prefix `29127c0147eb`. Independently read the AGK maps and recomputed the pushouts, based word, inverse and effect on the cube. The surface, ribbon, path conventions and choice of handle extraction are shared premises from the freeze. [Source receipt](../../references/README.md)

The frozen cuff reads the literal E08 right product in both bases. In the ordered four slots the readings are \((V,U,1,1)\to(VU,U,1,1)\) and \((yx^{-1},x,1,1)\to(y,x,1,1)\). The old blue meridian paired with \(U\) loses duality with that fixed disk system. At the group level the allowed adjustment preserves the blue map in its fixed coordinates. The cube comparisons are identities.

## Original cube and extraction

Write \(S=\pi_1(\Sigma_6,*)\) for the oriented based surface group. Use the twelve based torus loops \(a_{j,K},b_{j,K}\), where \(j=1,2,3\) and \(K=\mathrm{I},\mathrm{II}\). Write \(A_{j,K},B_{j,K},C_{j,K}\) for the generators of the three rank-six targets in the frozen AGK coordinates. The following table holds for each block \(K\), suppressed in its entries. All maps are onto. A single member of each torus pair survives in each column, so the maps kill the torus commutators and respect the surface relation. [AGK, Definition 1 and p. 1539, Figs. 1–2](https://msp.org/gt/2018/22-3/gt-v22-n3-p06-p.pdf#page=3)

| Based surface loop | \(f_A\) (red) | \(f_B\) (blue) | \(f_C\) (green) |
| --- | --- | --- | --- |
| \(a_1\) | \(A_1\) | \(1\) | \(1\) |
| \(b_1\) | \(1\) | \(B_1\) | \(C_1\) |
| \(a_2\) | \(1\) | \(B_2\) | \(1\) |
| \(b_2\) | \(A_2\) | \(1\) | \(C_2\) |
| \(a_3\) | \(1\) | \(1\) | \(C_3\) |
| \(b_3\) | \(A_3\) | \(B_3\) | \(1\) |

Thus the three kernels \(N_i\) are the normal closures of the corresponding disk boundaries, namely \((b_1,a_2,a_3)_K\) for red, \((a_1,b_2,a_3)_K\) for blue and \((a_1,a_2,b_3)_K\) for green, over both blocks. The six arrows to pairwise pushouts are specified below by listing all nonidentity images, with each row again valid for both blocks. The presentation of \(S/(N_i N_j)\) eliminates every surface generator except the two named in that row and eliminates every torus commutator, leaving the indicated free basis. The three remaining arrows go to \(S/(N_A N_B N_C)=1\), since the three disk sets together kill all surface generators. This computes all vertices and arrows.

| Pushout | Based free generators | Two incoming maps on the surviving letters |
| --- | --- | --- |
| \(Q_{AB}\) | \(z_{3,K}=q_{AB}(b_{3,K})\) | \(A_{3,K},B_{3,K}\mapsto z_{3,K}\) |
| \(Q_{AC}\) | \(z_{2,K}=q_{AC}(b_{2,K})\) | \(A_{2,K},C_{2,K}\mapsto z_{2,K}\) |
| \(Q_{BC}\) | \(z_{1,K}=q_{BC}(b_{1,K})\) | \(B_{1,K},C_{1,K}\mapsto z_{1,K}\) |

On the smooth oriented \((6,2)\) diagram the green \(a_1\) is common to blue in each block. The other green cuffs \((b_3,a_2)_K\) meet the blue \((a_3,b_2)_K\) geometrically once in their respective tori and miss the other displayed blue disks. This is the input duality condition for extracting the four framed 2-handles from the blue side of \(A\cup B\). The upper boundary is \(A\cup C\). The common red and green \(a_{2,K}\) are the seams of the two ordered upper disk doubles in the freeze. The handle counts are \((1,2,4,2,1)\). [Gay–Kirby, Lemma 14, pp. 3122–23](https://msp.org/gt/2016/20-6/gt-v20-n6-p02-p.pdf#page=27) · [Romary–Zupan, §2.4, Lemma 2.8, arXiv v1](https://arxiv.org/pdf/2304.03196v1#page=6)

## Based cuff and inverse

Put \(u=b_{3,\mathrm I}\), \(v=b_{3,\mathrm{II}}\) in \(S\), with images \(U,V\) in \(Q_{AB}\). Let \(t_V,t_U\) run from \(*\) to the respective band feet and write \(v_0,u_0\) for the old oriented loops based at those feet. The core \(d\) runs from the \(V\) foot to the \(U\) foot. In the frozen tree neighbourhood, \(d\simeq t_V^{-1}t_U\) relative to the feet. Collapse the cuff parallels and the ribbon to the two old loops and their joining arc. Starting at the specified foot on the \(V\) side, the directed outside cuff then follows \(v_0 d u_0 d^{-1}\). The parallel basing on the \(V\) spoke gives the surface-group identity

\[
w=t_V v_0 d u_0 d^{-1}t_V^{-1}
=(t_V v_0 t_V^{-1})(t_U u_0 t_U^{-1})=vu.
\]

The same collapse through the inverse seam reads \(w u^{-1}=v\), with negative donor and the same tree basing. The right multiplier has connector \(1\) in both directions. The frozen start and direction on the pants boundary let this calculation retain individual based words. Romary–Zupan's general statement about slides of an R-link concerns their presentation classes. [Romary–Zupan, §§2.1–2.2 and Lemmas 2.3–2.4, arXiv v1](https://arxiv.org/pdf/2304.03196v1#page=2) · [GHM E05 right product and inverse](../../../../investigations-2/15_geometric_handle_moves/notes/E05_TEMPORARY_RELATOR_20261202.md) · [ACM E02 based endpoints](../../../../investigations-2/14_andrews_curtis_and_handle_presentations/03_relative_handle_moves_and_word_lifts/notes/E02_MOVIE_AND_BASED_ENDPOINTS_20261202.md)

| Slot and original green cuff | Block reading, input → output | Frozen lower basis, input → output |
| --- | --- | --- |
| 1, \(b_{3,\mathrm{II}}\) | \(V\to VU\) | \(yx^{-1}\to y\) |
| 2, \(b_{3,\mathrm I}\) | \(U\to U\) | \(x\to x\) |
| 3, \(a_{2,\mathrm I}\) | \(1\to1\) | \(1\to1\) |
| 4, \(a_{2,\mathrm{II}}\) | \(1\to1\) | \(1\to1\) |

The basis conversion \(x=U,\ y=VU\) is invertible with \(U=x,\ V=yx^{-1}\). The forward product reduces \((yx^{-1})x\) to \(y\), and the inverse multiplies \(y\) on the right by \(x^{-1}\), recovering \(yx^{-1}\). Both are identities in the same lower free group and preserve the donor and the two separately labelled spectators. [M3-E08, reversible algebraic reductions, SHA-256 prefix `81bda434e194`](../../../../master-3/research-progress/handoffs/RETURN_E08.md#reversible-algebraic-reductions)

## Blue disk adjustment and cube comparison

Choose the signs of the two old active blue boundaries \(D_V=a_{3,\mathrm{II}}\), \(D_U=a_{3,\mathrm I}\) so that their intersection matrix with the green \((v,u)\) is \(I_2\), with blue curves indexing the rows. Replacing green \((v,u)\) by \((w,u)\) changes their homology columns by \(M=\begin{pmatrix}1&0\\1&1\end{pmatrix}\). In particular \(D_U\) pairs nontrivially with both new curves, so the old displayed blue disks fail the required geometric duality. The contragredient active blue change \((D_V,D_U)\to(D_V,D_U-D_V)\) on homology gives \(M^{-1}I_2 M=I_2\). Its geometric realization and the restored geometric intersection counts are the E02 check. [Gay–Kirby, proof of Theorem 11, p. 3127](https://msp.org/gt/2016/20-6/gt-v20-n6-p02-p.pdf#page=31)

At the level of the surface group, replacing the green boundary \(v\) by \(w=vu\) preserves \(N_C\) because \(u\) stays and \(v=wu^{-1}\). Replacing the blue \(D_U\) by a disk slide of it over \(D_V\) preserves \(N_B\) by the corresponding normal-closure identity. With any chosen basings its new boundary is, up to conjugation and orientation, a product of the old \(D_U\) and a signed conjugate of \(D_V\). The inverse product recovers \(D_U\) in the normal closure with the held \(D_V\). Red has the original disk set. Using the quotient identifications in the old target coordinates therefore gives \(f'_i=f_i\) for all three colours on every named surface generator. The surface identification is \(s=\mathrm{id}_S\), the target identifications are \(h_i=\mathrm{id}_{S/N_i}\), and the three induced pairwise identifications are \(q_{ij}(t)\mapsto q_{ij}(t)\) for \(t\in S\). In particular the lower identification fixes both \(x,y\). The terminal identification is the unique identity of the trivial group. These identities commute with all arrows in both directions while the displayed green and blue disk systems change on the common based surface.

The two upper seams \(a_{2,K}\) retain their individual disk-boundary labels in \(A\) and \(C\), and the upper pushout fixes both \(z_{2,K}\). This is the group and label check. The relative surgery identification carrying the two embedded upper attaching spheres and the surface framing is the geometric part of the frozen test. Both endpoint cubes have \((g,k)=(6,2)\), so the word move gives zero decrease in the frozen complexity \(k\).
