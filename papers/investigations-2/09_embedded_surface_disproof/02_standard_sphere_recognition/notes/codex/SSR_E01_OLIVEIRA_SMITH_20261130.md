# SSR-E01 · Oliveira-Smith's `18nh_00000601` control

30 November 2026, America/New_York. Prepared for Edward B. Baker III by the
Codex execution helper. This is the fixed E replay of the published
diagram, on repository baseline `4ff25d1426b5` and [frozen request, revision 1](../../../research-progress/handoffs/REQUEST_SIGNED_75_20261130.md).
The lead dispatched this packet to `gpt-6.2-sol` / ultra. The serving backend
was not verified independently. The scope is
one visual replay and a diagram-to-text comparison on this one smooth,
oriented gluing.

## Band and attaching map

Use the ordinary outward orientation on the boundary of the disk exterior.
Let $K_G=\texttt{18nh\_00000601}$, let $K_B$ be its ribbon friend, and take
$\psi_{\mathrm{RBG}}\colon S^3_0(K_G)\to S^3_0(K_B)$ as the boundary
identification from the upside-down trace to the exterior. The trace is
turned upside down for the relative handle decomposition and contributes a
dual 2-handle and the final 4-handle. The diagrams fix the ambient crossing
handedness and integer framing slopes. The individual knots and belt 2-spheres
have no orientation arrows in these panels, so the sign of a single
intersection is relative to a choice of their orientations. [Oliveira-Smith,
§§2.1–2.3 and Theorem 1.1](https://arxiv.org/pdf/2603.23717v1#page=4)

- **Figure 2.** In the enlargement the pink strip has one foot on the
  lower horizontal blue arc and the other on the right-hand vertical blue
  arc. At its waist the blue side running from the lower left toward the
  right passes over the side coming down from the upper right. Use the
  depicted twisted band at this crossing. Cutting at the feet and joining
  along its other sides gives the two unlink components capped by the two
  ribbon minima. In the outward movie the dual band joins these two disks
  in one saddle. The disk is $D_{K_B}$. After carving, the two minima give
  two 1-handles and the saddle gives one 2-handle. [Figure 2, p. 3](https://arxiv.org/pdf/2603.23717v1#page=3)
- **Figures 3–4.** The ordered red, blue and green surgery coefficients are
  $(+1,0,0)$. On the blue side, carry the other components through the
  $B$-over-$R$ moves that give the blue $K_B$ in Figure 4. Keep the green
  component for the duality check. In Figure 4 it is the small green
  0-framed meridian of red beside the band region. Filling the blue
  component at zero and red at $+1$ gives $S^3$ in which green is $K_G$.
  Omitting green surgery on this side leaves the exterior of $K_G$ with
  its ordinary zero slope. Reversing the red surgery identifies its
  attaching curve in $S^3_0(K_B)$ with the framed image of the
  zero-framed meridian of $K_G$. The framed attaching curve is therefore
  the displayed red $R$ with coefficient $+1$. The paper gives the
  before/after drawings of the blue slides, with the intermediate moves
  left implicit. A single elementary $B$-over-$R$ slide on the
  original Hopf sublink would change the original blue coefficient to
  $1\pm2$, whereas the displayed final blue coefficient is zero.
  [Oliveira-Smith, Figures 3–4 and Lemma 2.1](https://arxiv.org/pdf/2603.23717v1#page=5)
- **Independent comparison of the labels.** Dunfield–Gong's Figure 19
  labels the 18-crossing knot as $K=K_G$ and its ribbon friend as
  $K'=K_B$, with the same $(+1,0,0)$ coefficients. Its super-special link
  has geometric Hopf sublinks $R\cup B$ and $R\cup G$ and the two
  indicated fillings in $S^3$. Their Theorem 5.14 and Table 11 specify
  the same pair and disk-exterior construction. In Oliveira-Smith's
  Lemma 2.1 prose the label $K_B$ for the image $J$ of green must read
  $K_G$, as dictated by the definition of $\psi_G$, the preceding and
  following sentences, and Dunfield–Gong's original labeling. The next
  paragraph's $D_{K_G}$ in the carving step must read $D_{K_B}$, as
  indicated by the band in Figure 2 and the displayed exterior in
  Theorem 1.1. [Dunfield–Gong, v1, Definition 5.7 and Figure 19](https://arxiv.org/pdf/2512.21825v1#page=44)
  · [Theorem 5.14 and Table 11](https://arxiv.org/pdf/2512.21825v1#page=47)
- **Figure 5.** Remove green from the handle diagram once its role as the
  surgery-dual witness is accounted for. In the left panel, the dot on
  $K_B$ and the little marked band at the former green neighborhood
  remember the carve. Resolve that band by the ribbon move. The right
  panel has a blue dotted circle and a black dotted circle, with the
  small violet loop labeled $0$ at the band site. This is the saddle
  2-handle. The red component keeps the route seen in Figure 4 and its
  unbracketed $+1$ attaching coefficient. The 4-handle is written on
  both panels. [Figure 5 and Lemma 2.1](https://arxiv.org/pdf/2603.23717v1#page=7)

## Geometric first cancellation

In the left panel of Figure 6 take the short untwisted band at the orange
arrow, from the upper red crown to the adjacent upper blue crown. This is a
passage of the red attaching circle under the **blue dotted 1-handle**, as
a framed band move on its boundary. In the 0-surgery picture a passage
across the surgery dual can be drawn by banding to the zero-framed
push-off of the surgery component. On the right, trace the new red path
around the outside of the nested left dot arcs and back along the interior
of the long blue return on the right. The red $+1$ label has moved to the
left. The purple $0$ label remains at the saddle and both dots are still
present. The red curve after the passage is geometrically unlinked with
the blue dotted circle and forms the displayed Hopf pair with the black
dotted circle. The geometric condition used here is one transverse passage
of the red attaching circle through the belt sphere of the black handle,
with the red curve clear of the blue handle. This permits smooth
1/2-handle cancellation even with the displayed $+1$ framing. In doing
the cancellation the violet curve is carried through the change of
diagram for the remaining 2-handle. The coefficient on the initial violet
loop is $0$. The proof uses a general coefficient $n$ in the post-cancellation
surgery picture. [Figure 6 and proof of Theorem 1.1](https://arxiv.org/pdf/2603.23717v1#page=7)
· [Miller–Zupan, Lemma 2.4 and its proof](https://arxiv.org/pdf/2005.11243#page=5)

The visual comparison uses the specified endpoints and routes in Figures
2–6 and their captions against the proof, with the component labels
checked against the original Dunfield–Gong construction. The source gives
the Hopf-pair recognition in the right panel, with no auxiliary
Reidemeister list or post-cancellation diagram of the carried purple curve.

## Exact Property R input

The surviving handlebody $P$ has one 0-, one 1-, and one 2-handle.
Its boundary is $S^3$ because the retained 4-handle caps it, with no
3-handles in between. Replace the remaining dotted unknot by its
0-surgery description to see the remaining framed attaching knot $C$
in $S^1\times S^2$. Surgery on $C$ with its carried framing gives
$S^3$. Let $C^*$ be the core of this filling in $S^3$. The inverse
surgery on $C^*$ gives $S^1\times S^2$, so its slope is its preferred
longitude. Indeed, for a primitive $p\mu+q\lambda$ on an exterior in
$S^3$, the first homology of the filled manifold is
$\mathbb Z/(p)$, hence here $p=0$ and $|q|=1$.
Gabai's Corollary 8.3 gives genus zero for $C^*$ from the embedded
nonseparating sphere in $S^1\times S^2$. Thus $C^*$ is the unknot and
its zero-surgery core $C$ is a product circle $S^1\times\{*\}$.
The resulting geometric single passage gives the last 1/2 cancellation;
the remaining 0- and 4-handles give the standard sphere. This use of
Property R needs a **single** dual knot in $S^3$ and the actual inverse
filling, both supplied here by the first cancellation and the cap.
[Gabai, J. Differential Geom. 26 (1987), Corollary 8.3 and following Remark, p. 479](https://doi.org/10.4310/jdg/1214441488)
· [Oliveira-Smith, proof of Theorem 1.1, pp. 7–8](https://arxiv.org/pdf/2603.23717v1#page=8)

## Transfer to the signed `#75` input

The row-1 disk and the source-signed right-handed trefoil representative
with framing $+3$ supply the respective disk and surgery data. To reach
Figure 5's role for this case, place that *joint* seed-and-framed-lift
link on the actual row-1 banded movie. The required move or map must
carry the whole lift, including its framing, relative to the row-1
bands and through the carving conversion. The row-1 disk has three
minima and two saddles. The lift is therefore a third 2-handle on the
diagram with three dotted 1-handles. One needs the attaching arcs and
their belt passages at all three dotted handles. To use the same
endpoint on this handle count, exhibit two geometric 1/2 cancellations,
including the transport of the surviving attaching curves at each move.
A framed attaching curve meeting a selected belt sphere once supplies
the geometric hypothesis for one cancellation, after arranging the
other attaching circles for the move. The genuine $S^3$ cap and the
single remaining pair then supply the Property R input. The signed $+3$
coefficient specifies the framing at the initial lift. [Signed case](../../../examples/K13n3162/friend_75/README.md)
· [Inputs and hashes](../../../examples/INPUTS.md)

Primary inspection on 30 November 2026 used arXiv's versioned Figure 2–6
renderings and the downloaded Oliveira-Smith v1 PDF (498,373 bytes,
SHA-256 `a1ad014fb58e3de0dc5e20050e76d6fa5b0688fb027460646c82b03cba148d45`).
Figures and proof pages were read visually in Poppler 26.11.0 renders.
The original Gabai journal PDF was retrieved from [Project Euclid](https://projecteuclid.org/journals/journal-of-differential-geometry/volume-26/issue-3/Foliations-and-the-topology-of-3-manifolds-III/10.4310/jdg/1214441488.full)
(4,884,002 bytes, SHA-256
`11003c874adfbfbb39fc18fb5df60a38e507ef30984c18e9f758fe680e2ab53c`).
Dunfield–Gong v1 and the Miller–Zupan arXiv reading were checked at the
passages cited above. This is diagram-level control evidence for the
published case.

