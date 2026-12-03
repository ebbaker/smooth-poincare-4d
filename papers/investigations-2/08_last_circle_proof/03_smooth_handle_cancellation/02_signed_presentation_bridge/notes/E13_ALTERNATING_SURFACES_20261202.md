# SP4-SPB E13 · Four-boundary tests for alternating products

3 December 2026 (UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen packet specifies a gpt-6.2-astra/ultra lead and gpt-6.2-sol/ultra bounded execution. Codex/GPT-6 identifies the session. Actual serving variant, effort and tier are unavailable. Inputs are checkout `cf64966eb4d2a835fc98a1dacf6ff0387a61a717` and the pinned working-tree packet and signed-bridge notes below. [Frozen request](../research-progress/handoffs/REQUEST_SPB_E13_20261202.md) · [B05 prediction](../brainstorm/notes/B05_THREE_PRODUCTS_20261202.md)

## The common intermediate class

Work in $F=F(x,y)$, with `X=x⁻¹`, `Y=y⁻¹`. The ordered raw inputs are the E31 terminal pair `(XXXXXyxxxYxYXYXYxyy,XXXYxxy)` and the P4 seed `(XyyyxYYYY,XYxxY)`. Take the common basis lift, terminal slot order and terminal orientations as fixed by the comparison. Denote the resulting source and target in slot order $(i,j)$ by $(A,B)$ and $(C,D)$. Write $\alpha,\beta,\gamma\in\{1,-1\}$ for the multiplier signs in the update order $i,j,i$. These signs are in the frozen convention that moves representative changes out to the comparison, allowing rebasing between products. [Signed inputs](SIGNED_JOINS_20261202.md) · [Alignment convention](../research-progress/handoffs/TO_CERT_SIGNED_LEDGERS_AND_IMPORTS_20261202.md)

Use $[u]_{\rm c}$ for the oriented conjugacy class of $u$ and put

$$
P(U,V)=\{[U g V g^{-1}]_{\rm c}:g\in F\}.
$$

Equivalently, $P(U,V)$ consists of classes of products of independently conjugated copies of $U,V$. Conjugating such a product by the inverse first whisker gives the displayed form. Exchanging its factors gives a conjugate product, so $P(U,V)=P(V,U)$. If $[H]_{\rm c}$ is the class created by the first update, it must satisfy

$$
[H]_{\rm c}\in P(A,B^\alpha)\cap P(C,D^{-\gamma})\cap P(D^\beta,B^{-\beta}). \tag{1}
$$

The first set is the forward product. For the last update, take a representative $C_0=H kD^\gamma k^{-1}$ of $C$, then $H=C_0 k D^{-\gamma}k^{-1}$. For the middle update, take $D_0=B hH^\beta h^{-1}$ in the class of $D$. Then $H^\beta=h^{-1} B^{-1}D_0 h$. For $\beta=1$, read the two factors as $D,B^{-1}$ up to conjugacy. For $\beta=-1$, the inverse product has factors $D^{-1},B$.

These steps reverse. Membership in the first set permits a first update from $A,B$ to a representative of $H$. Membership in the third writes $H^\beta$ as a product of conjugates of $B^{-1}$ and $D$, so after rebasing the first factor to $B^{-1}$, multiplication by $B$ produces a representative of $D$. Membership in the second gives $H$ as a product of conjugates of $C$ and $D^{-\gamma}$, so appending the inverse of that last conjugate produces a representative of $C$. The freely adjustable relative whiskers realize these products from the live representatives. Thus a witness to (1) suffices for the fixed pattern up to the declared endpoint normalization.

## The three sphere equations

For a row $(w_1,w_2,w_3,w_4)$, ask for independently chosen $u_1,u_2,u_3,u_4\in F$ such that

$$
\prod_{\ell=1}^4 u_\ell w_\ell u_\ell^{-1}=1. \tag{2}
$$

In general $P(U,V)\cap P(S,T)\ne\varnothing$ exactly when (2) holds for $(U,V,T^{-1},S^{-1})$. A common class lets one rebase the second product to equal the first and brings the inverse product to the right. Conversely (2) gives equality of products by inverting its final two factors in reverse order. Applying this to (1) gives

| Compared expressions for $H$ | Four boundary words in induced boundary orientations |
| --- | --- |
| First and reversed last | $(A,B^\alpha,D^\gamma,C^{-1})$ |
| First and solved middle | $(A,B^\alpha,B^\beta,D^{-\beta})$ |
| Reversed last and solved middle | $(C,D^{-\gamma},B^\beta,D^{-\beta})$ |

In particular, the middle term appears with $B^\beta,D^{-\beta}$ when moved to the other side. Each passing row supplies its own intersection witness. A three-product certificate has to supply one class and compatible whiskers for all three expressions in (1).

An immediate quotient consequence uses the full normal closure $N=\langle\!\langle B,D\rangle\!\rangle_F$. In $F/N$ the middle update forces $H^\beta=1$ up to conjugacy, hence $H=1$, and the outer updates force $A=C=1$. Thus $N=\langle\!\langle A,B\rangle\!\rangle_F=\langle\!\langle C,D\rangle\!\rangle_F$ along such a chain. The second and third surface rows already imply this equality by projection. A quotient where $B,D$ die and $A$ or $C$ survives therefore gives an independent short receipt for a failure.

## Exact finite test for one row

Let $R$ be the rose with two oriented circles labelled $x,y$. Choose any cyclic word representatives for the prescribed boundary classes. Throughout, each boundary circle of an oriented surface carries its induced orientation. Equation (2) is equivalent to a continuous map from a connected oriented genus-zero surface with four labelled boundary circles into $R$ whose boundary loops represent the four classes. Cutting the surface along paths from a common boundary basepoint to the other boundary basepoints gives a disc with boundary word as in (2), up to a common rebase. In the reverse direction, use the $u_\ell$ on the cut paths and extend over this disc by free reduction. The same argument applies to any $r\ge1$ boundary circles.

Mark each letter position on its oriented circle. Pair all positions in inverse pairs, $x$ with `X` and $y$ with `Y`. For any such matching start with $r$ annuli and attach an oriented band for each pair to disjoint intervals on the inner circles at its marked positions. The original outer circles stay marked. Let $m$ be the number of bands, $k$ the number of connected components and $f$ the number of resulting unmarked boundary circles. Then the test accepts a matching exactly when

$$
f=2k-r+m,\qquad r=4 \text{ here}. \tag{3}
$$

**Necessity.** Read a conjugate-product identity (2) around the cut disc. Successive adjacent inverse cancellations give disjoint arcs in the disc pairing letter midpoints on its boundary. For each cancellation an arc can be placed next to the edge of the remaining disc between the two adjacent positions. Upon gluing the cuts, matching whisker positions on opposite copies agree as points and have opposite signs. The arcs concatenate to embedded arcs and circles. Each surviving arc between original boundary positions joins inverse letters: passing from one end of a cancellation arc to its other end switches sign, and every passage across a cut also switches sign. Discard the closed components. The union of thin boundary collars and strips about the surviving arcs is exactly an annulus-and-band surface for the resulting matching. It embeds in an oriented genus-zero surface, so each component has genus zero. Capping its $f$ unmarked boundaries gives Euler characteristic $f-m=2k-r$, proving (3).

**Sufficiency.** Give a band the map obtained by projection to a small interval about the midpoint of its target edge. Its two ends have opposite induced directions, so the band map fits the two inverse boundary occurrences, using projection on the annuli. Arrange the letter crossings so their chosen attachment intervals traverse the entire small midpoint interval once and their complements avoid its interior. The unmarked boundaries then map to the tree obtained by removing the interiors of these two midpoint intervals from $R$. Cap them by discs mapped into that tree. Before capping, the collars contribute zero to Euler characteristic and each band subtracts one. After capping the characteristic is $f-m=2k-r-2\sum g_t$, where $g_t$ are the component genera. Equation (3) forces every $g_t=0$. If there are several components, take interior connected sums, making the map constant on small summing disks and mapping the joining cylinders along paths in $R$. This preserves all labelled boundary loops and gives a connected genus-zero domain. Allowing the band surface to have several components is essential, for example when one prescribed boundary word is empty.

**Counting without constructing a surface.** The graph with the $r$ annuli as vertices and the bands as edges gives $k$, counting isolated vertices. Let $\sigma$ send each occupied position to the next one around its circle and $\tau$ exchange the two positions of each pair. The unmarked boundary count $f$ is the number of cycles of $\sigma\tau$, plus one per empty circle. Tracing these boundaries takes a band crossing followed by an adjacent step around the corresponding inner circle. Using the opposite convention for circle orientation gives $\sigma^{-1}\tau$, with the same cycle count since it is conjugate to $(\sigma\tau)^{-1}$. If inverse letter counts differ, no matching exists. Otherwise, for $n_x,n_y$ positive occurrences of $x,y$, there are $n_x!n_y!$ inverse matchings. The count uses only boundary positions, even when the whiskers in (2) are arbitrarily long.

## Hand controls

**Positive alternating chain.** Start with $A=x,B=y$ and take $(\alpha,\beta,\gamma)=(1,1,1)$ with trivial relative whiskers. Then $H=xy$, $D=yxy$, and $C=xyyxy$. The first surface row is `(x,y,yxy,YXYYX)`. Number positions consecutively across the four words. Use $\tau=(1\ 10)(2\ 9)(3\ 8)(4\ 7)(5\ 6)$ and $\sigma=(1)(2)(3\ 4\ 5)(6\ 7\ 8\ 9\ 10)$. The cycles of $\sigma\tau$ are $(1\ 6\ 3\ 9\ 2\ 10),(4\ 8),(5\ 7)$. Here $k=1,m=5,f=3$, satisfying (3). In the second and third rows the final $D^{-1}$ can be represented by $Y D^{-1}y=YYX$. The second then reads `xyyYYX`, which freely reduces to empty. In the third, the initial $C D^{-1}=xy$ leaves the same `xyyYYX`. This verifies all three signs on an actual chain.

**Cancellation-free failure.** Take four copies of `xyXY`. Each boundary and their literal concatenation are cyclically reduced. Their inverse counts balance. To check that every matching fails, evaluate in the integer group of triples with multiplication

$$
(p,q,t)(p',q',t')=(p+p',q+q',t+t'+p q').
$$

Use $x\mapsto(1,0,0)$, $y\mapsto(0,1,0)$. The image of `xyXY` is $(0,0,1)$, central by the multiplication formula. Thus any product in (2) has image $(0,0,4)$, different from the identity. By the sufficiency proof every matching has positive total genus. This control rejects with balanced exponent sums and candidates for inverse matching.

## CERT input and failure scope

For each fixed alternating comparison, take the four words $A,B,C,D$ after alignment and the sign triple in product order. Form the three rows literally, including the reversed order of the inverse factors. Freely and cyclically reduce individual boundary words, record the resulting spellings, index positions by boundary number and then letter number, and enumerate the bijections from each positive-letter list to its negative-letter list in lexicographic order. For each row report the balance test, the matching count, the first passing matching and its $k,m,f$ if one exists, or the completed count when all matchings fail. A balance failure or a completed negative row rules out that alignment and signed $i,j,i$ pattern for every choice of relative whiskers and at every intermediate word height. A capped negative enumeration leaves the remaining matchings open. A passing row certifies its surface equation, and a full set of passing rows leaves (1) to be checked. Any exclusion across multiple alignments or signs requires a rejected row in each comparison claimed. Other slot orders require their own equations. Execution in this packet consists of the two hand controls.

| Working-tree input | SHA-256 |
| --- | --- |
| Frozen E13 request | `729d49fd942fdbd551b06937d1c080a9b4bc8ffc828b9d6db412b70bd2b58b19` |
| B05 prediction | `3e6263f124b06c760cedd34f537deada0d02f5fb62145518bf4204a0c85f1336` |
| Signed joins | `3cae06aa615fc8c3c290b33d580dcd7b601e69bc2762034eb80629492c3d461d` |
| CERT alignment convention | `5a6b0d76443ba9fa143f78a281b9b4ccfa83c8fea356fe458a76bedbd40d5af9` |
