# SP4-GHM-E53 · Component degrees in the fixed A-arm

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance in the GPT-6 family. The bounded helper inherited the lead configuration. Selected E routing was GPT-6.2 Sol/ultra. Actual serving variant and effort were unavailable. Input `fd274ac32958007de87788c1a8a3aaa609b6adc0`, the [E53 freeze](../research-progress/handoffs/B09_B10_RELATIVE_BRAID_AND_COLLAR_20261203.md) and the working E41 and E48 reviews. The smooth old product chart, both ball collars and the original cap sewing are held.

SHA-256 prefixes at inspection were `700cb51c9da8827f` for the freeze, `2e4824634268aa41` for E41 and `c23c7a628bb882cf` for E48.

**Disposition.** Every transverse proper disk in the horizontal generator of the compact subarm has at least $\sum_j |b_j|$ intersections with the actual arm pieces of the transported disk. This holds for deformed horizontal disks, including disks that are not graphs or constant slices. E41's two product faces have $b_j=+1,-1$, so no disjoint comparison disk exists within this fixed-face class, even after independent proper isotopies of both surfaces respecting the respective faces.

## The proper pieces of the actual transported disk

Write $P=(S_x^2\times D_y)\cup(D_x\times S_y^2)$, with the corner rounded, and take the fixed $z$ outside the $A$-foot and the rounding. Let $\Delta=d(D_z)$ for the given representative supported in $\operatorname{int}P$, with $D_z=\{z\}\times D_y$. Choose a closed smooth $y$-disk $O$ strictly outside $D_y$ with $\operatorname{pr}_y|_\Delta$ transverse to $\partial O$. Take the subarm $H=D_x\times O$ in the unrounded part of the product, with faces

$$
F_x=\partial D_x\times O,\qquad F_y=D_x\times\partial O.
$$

The strip along $F_x$ is on the outer arm side where $d$ fixes the $P$-collar. The proper transported fiber has its only $P$-boundary over $\partial D_y$, so it cannot meet $F_x$. Its actual intersection with $H$ is a finite disjoint union of compact oriented surfaces $S_j$ whose boundaries are properly on the relative interior of $F_y$. Transversality makes this a compact manifold with boundary, with no corner points on the $S_j$. A closed component inside $H$ would also be open and closed in the connected disk $\Delta$, which has boundary outside $H$. Thus a nonempty component has boundary. The outside coordinate cap $E_z=\{z\}\times D_y^c$ misses $H$ entirely. [E41, actual proper projection and cap](E41_HORIZONTAL_ARM_20261203.md#signed-intersection-and-the-area-test)

Orient $H$ by the ordered product of $D_x$ and $O$, and use the transported orientation of the normal fiber capped as $A$. Define

$$
b_j=\deg(\operatorname{pr}_y:S_j,\partial S_j\longrightarrow O,\partial O).
$$

Projection is a homotopy equivalence of pairs $(H,F_y)\to(O,\partial O)$. Hence $[S_j]=b_j[\{x\}\times O]$ in $H_2(H,F_y;\mathbb Z)$. For a common regular value $y$ in the interior of $O$, the signed sum over all $S_j$ is the signed list of $\Delta$ on $D_x\times\{y\}$. E41's closed pairing with $d(F_z)$ is $+1$, already supplied by the fixed cap $E_z$ at the horizontal sphere $S_x^2\times\{y\}$. Consequently $\sum_j b_j=0$. If $\Delta$ is instead oriented as the negative native disk, each $b_j$ reverses, as does the outside cap charge. [E48, the closed pairing with the retained cap](E48_ENERGY_REPLAY_20261203.md#fixed-chart-degree-and-the-gap-criterion)

## Any horizontal generator pairs separately with every component

Let $B$ be an oriented properly embedded comparison disk in $H$, with its boundary on the relative interior of $F_x$, representing the positive horizontal generator in $H_2(H,F_x;\mathbb Z)$. This includes every deformed horizontal disk with the same boundary winding in $F_x$, even if its projection onto $D_x$ has folds. The mixed-face intersection pairing

$$
H_2(H,F_x;\mathbb Z)\otimes H_2(H,F_y;\mathbb Z)\longrightarrow\mathbb Z
$$

sends the horizontal product disk and the vertical product disk to $+1$ in that order. One can round the corner of the manifold triad away from the held boundaries. Relative duality computes the pairing, or equivalently one uses relative intersection chains. The two boundary faces ensure the intersections cannot escape through the boundary in the comparison. Thus the signed interior count of $B$ with $S_j$ is $b_j$ for *each* $j$, and for transverse intersections

$$
\#(B\cap\Delta)=\sum_j\#(B\cap S_j)\ \ge\ \sum_j |b_j|.
$$

An orientation reversal of $B$ reverses all signed counts. At nontransverse points the appropriate bound is on transverse count or on local intersection indices, since a single isolated point can have index of magnitude greater than one. In either case a nonzero component degree rules out disjointness. The signed cancellation of different components in $\sum b_j$ cannot remove the lower bound for their separate geometric counts. [Hatcher, Theorem 3.43, relative duality for a decomposed boundary](https://pi.math.cornell.edu/~hatcher/AT/ATch3.pdf#page=70)

This also covers independent simultaneous proper isotopies of the horizontal disk and the vertical pieces, with their boundaries held on the respective faces and their interiors in the subarm. Each isotopy gives a relative homology between its end surfaces. An ambient isotopy preserving the two faces tracks all components, so each retains its degree. For an isotopy of the whole transported disk, the same conclusion holds whenever the intersections with the face $F_y$ remain regular and the disk stays off $F_x$: the preimage of the subarm in the disk times the parameter has a proper submersion to the parameter, including on its boundary, and the components can be tracked. A move changing this decomposition through a critical contact with $F_y$ is outside that argument.

## The two product faces and what a different guide would need

In the E41 control the new disk comes from sweeping the original disk patch over the boundary of $I_x\times Q_y$, where $I_x\subset\operatorname{int}D_x$ and $Q_y=S_y^2\setminus\operatorname{int}D_0$ with $D_0\subset\operatorname{int}D_y$. Over $O$, the two components are exactly the two product faces $\{x_\pm\}\times O$ from the ends of $I_x$. Their orientations are opposite, and, labeling them by those signs, the degrees are $+1$ and $-1$. The side annulus projects to $\partial D_0$, and the rounded attachments, joining tube and original patch have their projecting support inside $D_y$. None adds a component of the cut. There is no relative cap charge in $H$. The fixed outside cap still accounts for the positive intersection in the closed calculation. Constant horizontal disks attain the lower bound two. Arbitrary transverse horizontal generators and all fixed-face isotopies as above retain that lower bound, so the control obstructs disjointness for genuinely deformed disks too. [E41, the exact product-face control](E41_HORIZONTAL_ARM_20261203.md#smooth-sharp-control)

The E41 disk is nevertheless obtained by an ambient isotopy in $P$ relative to the original fiber collar and marked balls. Reversing the finger-like sweep can take it back to the original disjoint coordinate disk, but the two nonzero components of this subarm cannot remain separate proper pieces throughout that move. The obstruction is therefore specific to the fixed subarm and fixed-face comparison. For native $\Delta$, no individual nonzero $b_j$ has been measured here. Even if every $b_j$ vanishes, separate cancellation guides and Whitney data are still needed. To evade a nonzero component degree one must at least change the cut components, for example through the $F_y$ interface, or allow the comparison surface to leave the relative horizontal class in this subarm. A global deformed horizontal dual also needs an exterior cap matching its actual seam germ and a single geometric point on $A$; a horizontal generator gives the algebraic point condition only. This test supplies neither such a global disk nor a numerical bound for the native stabilized endpoint.
