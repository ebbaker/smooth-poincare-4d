# CET-E02a · The returning-edge twist families fail the two-disk test

5 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance at `fcf83d50164b7568fcc7212ee15d4667bd702708`. The frozen packet calls for a bounded Sol/ultra reader. Actual serving model and effort are unavailable to this reader. I reconstructed the local braid and integral presentation argument and recomputed the finite arithmetic. The placed geometry and the three absolute control orders use the shared ESD inputs. [Frozen E02a packet](04_TWIST_FAMILY_FREEZE.md)

**Result.** For every \(k\in\mathbb Z\) in either E59 chart, the complete two-component output after the prescribed reverse-row saddle and the unique exterior correction to zero mutual linking fails to bound two disjoint properly embedded smooth disks in the standard \(B^4\). The determinant and congruence filters leave only \(k=0\), whose complete double branched cover has first homology of order \(240\). This excludes this cap construction for the first signed \(16n68278\) input with the E22 upper movie and E51 lower feet.

## The three strands in the stem ball

Use E51's underbridge from the arc-13 attachment to the stem in lane \(u=-0.60\). Its tip disk has radius \(0.06\) about the returning upper edge \(h_r\) in lane \(u=-0.40\), beyond the old arc-3 disk. The departing edge at \(u=-0.20\) and the core are outside this tip. A narrow product neighborhood following the stem joins the attachment collar to the tip and contains both adjacent lower edges and \(h_r\). The clean interval, the old disk and exterior mouths, and the E22 birth and reverse cap are outside the braid modification. For the output link omit the auxiliary pushed input \(J'\), including \(h_r'\). Retain the two lower edges, with opposite orientations along the strip, and the stationary \(h_r\subset C_1\). [E51 exact positions and collars](../../../../investigations-2/09_embedded_surface_disproof/notes/E51_REMOTE_PLACEMENTS.md#bridge-tip-and-lane-order-for-the-two-signs) · [E22 upper movie and cap](../../../../investigations-2/09_embedded_surface_disproof/notes/E22_AXIS_PATTERN.md#the-marked-band)

In each chart the two moving points make a common lap about the stationary point with constant small displacement in the transverse disk, tapering in the product collars. Their difference has zero winding. Choose positions \(1,2,3\) with the moving pair at \(1,2\), and write \(a,b\) for the adjacent half twists at \((1,2),(2,3)\). A lap has word \(b a^2 b\) in one projection hand. The pair passes the stationary point by first moving position 2 across it, then position 1, giving \(b a\) and the order \(3,1,2\). The second half passes back with \(a b\), restoring the three positions. One model has the stationary point at the origin and the two moving points at \(p(t)\pm\delta/2\), with \(p(t)\) following the circle and \(\delta\) fixed and small along the projection axis. The two passages in each half-lap are in the stated order and there is no crossing between the moving points. The other hand gives \(b^{-1}a^{-2}b^{-1}\). The annular path in the straightened chart and the product collars realize these words with the E59 transverse framing. Each E51 chart uses its own product straightening. [E59 transverse framing](../../../../investigations-2/09_embedded_surface_disproof/notes/E59_REMOTE_TWIST_LINE.md#two-strands-in-the-ball-following-the-stem) · [E60 ball and controls](../../../../investigations-2/09_embedded_surface_disproof/reviews/E60_REMOTE_TWIST_LINE_REPLAY.md#the-ball-after-forgetting-the-short-component)

Write \(\sigma=-1\) for the no-roll chart and \(\sigma=+1\) for the rolled chart as in E51, and let \(\varepsilon\in\{1,-1\}\) be the local projection hand in that chart. At \(k=0\) the stem block is the identity and the exterior correction is \(+1\) full twist. At \(k=1\) deleting the short edge from the three-strand word leaves the two crossings of the parallel long edge with \(h_r\), giving the E59 full-twist neighbor. The short edge's crossings with \(h_r\) supply the oriented linking change \(\sigma\). The pair of moving edges has zero relative winding, so the mutual linking before the exterior correction is \(-1+\sigma k\). In the separately marked exterior ball the correction, counted by its change in mutual linking, is \(n(k)=1-\sigma k\). At \(k=1\) this gives \(+2\) for no roll and \(0\) for the rolled chart. E62 uses a rolled blackboard reference with linking \(-1\), where one exterior full twist gives this same rolled zero-linking control. Deleting the short edge leaves a single graph arc in the exterior box, which straightens rel collars. [E51 transported twists](../../../../investigations-2/09_embedded_surface_disproof/notes/E51_REMOTE_PLACEMENTS.md#linking-zero-twists-and-the-short-knot) · [E62 comparison with blackboard](../../../../investigations-2/09_embedded_surface_disproof/reviews/E62_REMOTE_FULL_PAIR_REPLAY.md#signed-crossing-sums-and-the-two-references)

## Integral Fox congruence on each parity

Use column colors and the half-twist transfer \(T(x,y)=(2x-y,x)\). Let \(A,B\) act by \(T\) in the first and last adjacent pairs. The braid relation gives \(a^2 b a^2 b=(ab)^3\), so if \(M=BA^2B\) and \(Z=(AB)^3\), then \(A^2M=Z\). Direct multiplication gives

\[
Z=\begin{pmatrix}1&-2&2\\2&-3&2\\2&-2&1\end{pmatrix},\qquad
M=\begin{pmatrix}3&-4&2\\4&-5&2\\2&-2&1\end{pmatrix},\qquad
M^{-1}=\begin{pmatrix}-1&0&2\\0&-1&2\\2&-2&1\end{pmatrix}.
\]

Here \(Z^2=I\) and \(Z\) commutes with \(A\). The stem transfer is \(M^{\varepsilon k}\). Put \(k=e+2j\) with \(e\in\{0,1\}\) and \(j\in\mathbb Z\). Since \((A-I)^2=0\),

\[
M^{2\varepsilon j}=A^{-4\varepsilon j}=I-4\varepsilon j(A-I).
\]

Thus the stem transfer is congruent to its \(e\) control modulo \(4|j|\) for \(j\ne0\). The two-strand exterior transfer is \(T^{2\eta n(k)}\) for a fixed projection hand \(\eta\) of its own. Its exponent changes by \(-4\eta\sigma j\) from the \(e\) control. The relation \((T-I)^2=0\) gives the same entrywise congruence there. Both formulas hold for inverse powers as well.

Freeze the diagram outside both balls separately for each chart. Retain all boundary colors as variables, ground one fixed exterior arc, and keep all exterior crossing and continuity relations. At each box replace its crossing rows by relations \(x_{\mathrm{out}}-S x_{\mathrm{in}}=0\) for the corresponding transfer \(S\). Splitting an arc at a boundary only adds a variable and its identifying row. Each forward or inverse crossing solves for the outgoing colors by integral unit pivots, so this removes the interior variables and rows while preserving the integral group presentation. The resulting grounded matrix \(P_k\) has a fixed number of rows and columns within the chart, and \(P_k\equiv P_e\pmod{4|j|}\). The determinant argument uses all column-sized minors of these grounded presentations.

These relations present \(H_1(\Sigma_2(C_0\cup C_1);\mathbb Z)\). In the Wirtinger group modulo meridian squares the grounded meridian \(s\) splits the parity quotient. Writing each meridian as \(a_i s\), conjugation by \(s\) inverts \(a_i\) and the crossing gives \(2a_{\rm over}-a_{\rm in}-a_{\rm out}=0\) after abelianizing the kernel. The conjugate relation gives its negative. This also explains why the opposite strand orientations do not change the transfer matrices. [E62 grounded integral presentation](../../../../investigations-2/09_embedded_surface_disproof/reviews/E62_REMOTE_FULL_PAIR_REPLAY.md#integer-homology-from-the-complete-diagrams)

## Homology order and exhaustive arithmetic

If the components bounded two disjoint proper disks in ordinary \(B^4\), its double branched cover would have the mod-two homology of a circle. In a triangulation with disk subcomplex \(D\), summing the two lifts of each cell off \(D\) identifies the kernel of projection with \(C_*(B^4,D;\mathbb F_2)\). The relative homology is one-dimensional in degree one and zero elsewhere. The branched cover therefore has rational \(b_i=0\) for \(i\ge2\), and its Euler characteristic gives \(b_1=1\). Duality gives \(H_1(W,\partial W;\mathbb Q)=0\) for this cover \(W\), so \(H_1(\partial W;\mathbb Q)\) surjects onto a one-dimensional space. [ESD-E46 disk-cover proof](../../../../investigations-2/09_embedded_surface_disproof/reviews/E46_TWO_SWITCH_LINK_REPLAY.md)

The presentation \(P_k\) would then have rank less than its number of columns, so all column-sized minors would vanish. Entrywise congruence forces each corresponding minor of \(P_e\) to vanish modulo \(4|j|\). The parity controls have finite homology and its order is the gcd of these minors by Smith normal form. Consequently \(4|j|\mid240\) when \(e=0\), and \(4|j|\mid232\) when \(e=1\) in either chart. This uses the group orders of the complete pairs and is independent of cyclicity. At \(j=0\) the control orders themselves already exclude both disks. [E62 complete-link orders](../../../../investigations-2/09_embedded_surface_disproof/reviews/E62_REMOTE_FULL_PAIR_REPLAY.md#integer-homology-from-the-complete-diagrams)

For \(j\ne0\), the positive divisors \(d=|j|\) and their translated parameters are as follows.

| Parity \(e\) | Positive allowed \(d\) | All \(k\) tested |
| --- | --- | --- |
| \(0\) | \(1,2,3,4,5,6,10,12,15,20,30,60\) | \(0\) and both signs of \(2,4,6,8,10,12,20,24,30,40,60,120\) |
| \(1\) | \(1,2,29,58\) | \(-115,-57,-3,-1,1,3,5,59,117\) |

The long knot must also have square determinant by evaluating the Fox–Milnor slice factorization at \(-1\). Use the E59/E60 law \(|1089+bk|\) with the two possible signed slopes retained in each chart. For each of the four rows below I enumerated these parameters and tested `isqrt(abs(1089 + b*k))**2 == abs(1089 + b*k)`. One Python process completed the integer matrix checks and four finite square searches within the frozen limit. [Fox–Milnor, Theorem 2](https://ir.library.osaka-u.ac.jp/repo/ouka/all/7307/ojm03_02_08.pdf#page=7) · [E60 signed slope ambiguity](../../../../investigations-2/09_embedded_surface_disproof/reviews/E60_REMOTE_TWIST_LINE_REPLAY.md#arithmetic-and-scope)

| Chart | \(b\) | \(1089+b\) at \(k=1\) | Square survivors, even | Square survivors, odd |
| --- | ---: | ---: | --- | --- |
| No roll | \(-710\) | \(379\) | \(0\) | None |
| No roll | \(-1468\) | \(-379\) | \(0\) | None |
| Rolled | \(1468\) | \(2557\) | \(0\) | None |
| Rolled | \(-3646\) | \(-2557\) | \(0\) | None |

At \(k=0\) the long determinant \(1089=33^2\) passes the square test and the complete-pair order \(240\) excludes disjoint disks. The sign ambiguity has no effect on this result. The two \(k=1\) controls have order \(232\) and their long determinants \(379,2557\) are nonsquares, consistent with both filters. [E62 control receipts](../../../../investigations-2/09_embedded_surface_disproof/reviews/E62_REMOTE_FULL_PAIR_REPLAY.md#inspection-record)

## Comparison and evidence scope

The missing input to the signed \(16n68278\) reverse row remains an ordinary smooth seed disk. The tested recipe would cap this specific two-component output after the saddle and keep the marked upper movie. Oliveira-Smith's standard RBG sewing starts with its own specified ribbon disk and proves the resulting closed sphere standard by Kirby moves. For \(18nh\_00098198\), the marked zero-framed unknot lift of #11 identifies its zero trace with the seed's, giving equivalent ordinary sliceness, whereas #4 is the distinct nonslice recipient. Those comparisons motivate the search for a disk or a trace embedding with the correct marking. The exclusion concerns the marked two-component outputs. Ordinary sliceness of the original signed seed remains open in the reviewed record. [Dunfield–Gong, Theorem 5.14 and Table 11](https://arxiv.org/pdf/2512.21825v1#page=47) · [Oliveira-Smith, Theorem 1.1, §2 and Corollary 1.1.1](https://arxiv.org/html/2603.23717v1#S2) · [Marked #4/#11 comparison](../../../../investigations-2/09_embedded_surface_disproof/examples/18nh_00098198/README.md)

Inspection receipts, as SHA-256 prefixes, were E22 `6c3fc6d602198f25`, E51 `6bb245ba562f75d6`, E59 `b142d902a3eb84e4`, E60 `816704549470a5db`, E61 `b90cd53fba8e0c9b`, E62 `37bfd34c0c48e19c` and the freeze `04b84b5132fe70dc`. The input PD digest is `f8102835b2008bc535970e1ac34a868333d2ce338bed21b364bc0ac1c13e5348`. The complete control PD digests begin `b44340fc1eb5a8e6`, `2fec961208a0c51b` and `577300ae417a7e5e` as recorded in E62. The full control diagrams and their large presentation orders are inherited from that replay. The new checks above use only the stated small transfer matrices and divisor bounds. Return the exclusion to B02 for assessment at the scope of the frozen families.

The lead also replayed the braid-matrix identities, both divisor lists and the four signed determinant slopes from the integral inputs. [Arithmetic replay](../../numerics/02_twist_filter.py)
