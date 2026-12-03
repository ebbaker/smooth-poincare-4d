# SP4-ACM-E09 · The two based Whitney circles on the original belt

3 December 2026 UTC. Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen request specified GPT-6.2 Astra/ultra for the lead and GPT-6.2 Sol/ultra for bounded readers. The parent launch explicitly specified gpt-6.2-sol and ultra reasoning effort. The exact serving variant, effort and tier are unavailable. Checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0`. Working SHA-256 prefixes are request `ba975e303095`, ACM three-point proof `69935d81f710`, SHC E23 `f9e40e8b3c30`, SHC E20 `02d30bd73031`, GHM E16 `cebc0f42ea11` and GHM E18 `461a15d78329`.
[Frozen E09](../research-progress/handoffs/REQUEST_E09_E12_NATIVE_GUIDES_20261202.md) · [ACM three-point proof](../notes/THREE_INTERSECTIONS_ON_THE_NATIVE_TRACE_20261202.md)

In the original oriented smooth middle level, keep the old belt \(A\), the framed upper sphere \(B_3\), and the reference sphere \(T\) in their prepared placement. The protected ball, collars and unused positive foot are held. The two pushed-off Whitney circles, traversed on \(B_3\) from the positive foot to the negative foot and then returned along \(A\), read
\[
 w_1(j)=x^{-9}m^j,\qquad w_3(j)=y^2x^{-9}m^j,\qquad j\in\mathbb Z,
 \quad m=x^{-1}y^2xy^{-3}.
\]
The least number of transverse interior \(T\)-piercings for a relaxed immersed disk off \(A\) is two on either guide at zero winding and over all windings. The first guide at zero winding forces opposite signs, the alternate forces two positives with the stated boundary orientation. The alternate at winding two also has minimum two, with opposite signs. These are disk minima for specified guides, allowing interior intersections with \(B_3\).

## Physical basing, corner orientation and winding

Use the oriented \(Y_1\cong S^2\times S^2\) left by SHC E14. The drilled group is \(Q=\langle x,y\mid yx^2y^{-1}=x^3\rangle\). The positive meridians are \(m\) for \(A\) and \(y\) for \(T\) in the SHC marking. The foot signs on \(A\) are \((+,-,+)\). They are opposite to the factor signs in the three-term spelling for \(y\), since the orientation of \(B_3\) is chosen for one positive point on \(T\). The paths along the three bands run from the small base disk to the three normal disks of \(A\). With exterior basepoint \(p\), their words as paths to the radial seam points \(q_i\) are \(b_i\tau_i\), where
\[
 (b_1,b_2,b_3)=(x^{-24}y^2,\ x^{-24}y^2x^{-9},\ x^{-24}).
\]
Each \(\tau_i\) uses the same peripheral basing to the small patch on \(A\), followed by a path in its constant-angle section. Choose the common basing for which the positive fiber represents \(m\), and use it for the three band words. The star paths inside the base disk can be based using the same tree without introducing a loop. [SHC E17, the two positive meridians](../../../08_last_circle_proof/03_smooth_handle_cancellation/notes/E17_FINAL_DUAL.md) · [SHC E23, reverse surgery, based bands and cap](../../../08_last_circle_proof/03_smooth_handle_cancellation/notes/E23_UPPER.md)

In the exterior push the two corners out through the prescribed radial rays. The positive-to-negative path on \(B_3\) runs back along the \(i\)-band and then out along the \(2\)-band, reading \((b_i\tau_i)^{-1}(b_2\tau_2)\) in the path groupoid. On the seam \(A\times S^1\), let \(\beta_0\) be the return from \(q_2\) to \(q_i\) through the patch at the fixed angle. Then \(\tau_2\beta_0\tau_i^{-1}=1\). The push-off of the return is a radial strip over the embedded return arc of \(A\), with the angle path equal to the chosen outward angle near the two ends. Its \(j\) full turns give \(\beta_j\simeq\beta_0\mu_{q_i}^{j}\) relative to endpoints, with \(j\) positive in the positive-meridian direction. The radial strip remains embedded at each winding because the arc parameter and radius are coordinates. In particular, rounding within the prescribed corner sectors adds no meridian turn. Based by \(\tau_i\) at the starting foot, the complete loop is
\[
 \tau_i(b_i\tau_i)^{-1}(b_2\tau_2)\beta_j\tau_i^{-1}
   =b_i^{-1}b_2m^j .
\]
The return is an endpoint path, so the \(m^j\) belongs on the right in this basing. Reversing the same based loop gives \(m^{-j}b_2^{-1}b_i\), and changing the initial seam point conjugates the word by the corresponding path. This orientation reverses all piercing signs. [GHM E18, the radial collar and path transport in the reciprocal placement](../../../15_geometric_handle_moves/reviews/E18_TWO_PIERCED_GUIDES_20261202.md)

These readings persist through the preparation of \(B_3\). Before the surgery which restores \(T\), the replacement \(S^1\times D^3\) induces the seam isomorphism on \(\pi_1\) in the \(A\)-exterior. Perform the boundary-circle transport there with the \(A\)-foot germs fixed. The selected spokes and connecting paths lie in the interior of the banded disk. The circle homotopy can be taken off those paths, by relative general position of the two-dimensional track against the one-dimensional paths in dimension four. Then circle isotopy extension can keep them fixed. Equivalently use the path markings carried by the transport, including the base path if the basepoint moves. Drilling the reverse core induces an isomorphism on \(\pi_1\), because loops and their two-dimensional homotopies can avoid that circle. Truncation close to the core leaves the connecting paths outside the surgery tube. The cap exterior radially retracts to its seam in the \(T\)-exterior. The graph cap and square corrections are supported off the guide paths. This uses the word-realized band star specified in the frozen request, with each trial made separately. [SHC E23, the actual surgery and square correction](../../../08_last_circle_proof/03_smooth_handle_cancellation/notes/E23_UPPER.md)

## From disk piercings to meridian spellings

Write \(\ell_y(w)\) for the least number of conjugates of \(y^{\pm1}\) with product \(w\) in \(Q\). Puncture an oriented disk off \(A\) at the transverse preimages of \(T\). Its outer boundary with the given push-off and the positively oriented boundaries of the removed normal caps give exactly such a spelling. The signs of the factors equal the intersection signs of the caps for this disk orientation. Conversely use any such spelling to map a planar surface into the drilled exterior with the actual pushed-off boundary and with whiskered, oriented meridians of \(T\) as its inner boundaries. Cutting along the whiskers gives the null-homotopy of the word equality. Cap by distinct normal disks of \(T\), attach the prescribed Whitney collar, and smooth relative to the caps and boundary. Relative general position gives an immersed disk, whose only \(T\)-preimages are the cap centers. Work in the exterior of the protected region and the small \(A\) tube containing the reserved normal foot germs. Collars along the two arcs can be attached away from the third foot. Thus \(\ell_y(w_i(j))\) is the relaxed minimum, including prescribed winding and corner germs.

The Whitney boundary framing uses the sheet line on the \(B_3\) side and its complementary choice on the \(A\) side with the rounded corners. Its relative Euler number is a separate disk obstruction. If needed it is corrected by signed boundary twists into \(B_3\) along short subintervals of the interior of its arc, away from both reference spheres and the held points. This preserves the \(A\)-return winding and its radial corners, changing the disk collar locally along \(B_3\). Each twist changes the relative Euler number by one and introduces a \(B_3\)-hit, which the relaxed problem permits. The word calculation supplies neither embeddedness nor clearance from \(B_3\). [Powell–Ray–Teichner, §4.1, Whitney section and boundary twists](https://people.mpim-bonn.mpg.de/teichner/Math/ewExternalFiles/DET-and-homotopic-transverse-spheres.pdf#page=10) · [GHM E16, corresponding immersed-disk argument](../../../15_geometric_handle_moves/reviews/E16_RECIPROCAL_WHITNEY_20261202.md)

## Zero and one excluded over all windings

The height \(h(x)=0,h(y)=1\) gives \(h(w_1(j))=-j\), \(h(w_3(j))=2-j\). Every spelling has length at least the absolute height and congruent to the height modulo two. The only candidates for the identity are \(w_1(0)\) and \(w_3(2)\). The first is nontrivial by the affine action \(x(z)=z+1,\ y(z)=3z/2\). In this action \(m(z)=2z/3+5/4\), and \(w_3(2)\) translates by \(-249/16\), also nonzero.

A single conjugate of \(y^{\pm1}\) has cyclic stable-letter length one. In the table, the listed words represent the conjugacy class of the candidate, allowing inversion in the second row. A turn \(y x^a y^{-1}\) pinches only for \(2\mid a\), and \(y^{-1}x^a y\) only for \(3\mid a\). Both conditions are checked cyclically. In the displayed stable-letter runs the relevant exponents are \(1\) at the positive-to-negative turn and \(-10\), \(8\), or \(-1\) at the negative-to-positive turn. [Clay–Forester–Louwsma, Definition 2.5 and Remark 2.6](https://math.ou.edu/~forester/papers/sclbs.pdf#page=7)

| Height-one candidate up to sign | Cyclically reduced representative | Stable-letter length |
| --- | --- | ---: |
| \(w_1(1)\) | \(x^{-10}y^2xy^{-3}\) | 5 |
| \(w_1(-1)^{-1}\) | \(x^8 y^2xy^{-3}\) | 5 |
| \(w_3(1)\) | \(x^{-10}y^2xy^{-1}\) | 3 |
| \(w_3(3)\) | \(x^{-10}y^2xy^{-3}x^{-1}y^2xy^{-3}x^{-1}y^2xy^{-1}\) | 13 |

For the two zero-winding words the exact based upper bounds are
\[
 w_1(0)={}^{x^{18}}y\,y^{-1},\qquad
 w_3(0)=y\,{}^{x^{27}}y,
 \qquad {}^a v=ava^{-1}.
\]
They follow from \(x^{18}y=yx^{12}\), \(yx^{-6}y^{-1}=x^{-9}\) and \(x^{27}y=yx^{18}\). Together with the exclusions this gives two as both the zero-winding minimum and the minimum over all windings for each guide.

## Pointwise counts and bounds at other windings

The following replacement test gives explicit spellings in \(Q\). In a word, select stable letters \(y^{\epsilon}\) at specified positions. Replace each selected letter by an indicated power \(x^a\). If the resulting word is trivial then the original word is a product of that many conjugates of the selected \(y^{\epsilon}\), in order. To see this, expand each selected \(y\) as \(x^{3a}yx^{-2a}\) and each selected \(y^{-1}\) as \(x^{-2a}y^{-1}x^{3a}\). Deleting the inner marked stable letters gives the replaced word. Reading conjugates with successive prefixes of the word with earlier marks deleted proves the claim. The test is constructive. Cyclic rotation conjugates all factors together when returning to the physical basepoint.

For the first guide let \(k=|j|\). The results are
\[
\begin{aligned}
 &\ell_y(w_1(0))=2,\quad \ell_y(w_1(\pm1))=3,\quad \ell_y(w_1(\pm2))=4,\\
 &\ell_y(w_1(j))=k\quad (k>0,\ 9\mid k),\qquad
 \ell_y(w_1(j))\in\{k,k+2\}\quad (k\ge3,\ 9\nmid k).
\end{aligned}
\]
For \(j>0\), replacing the first \(y^{-1}\) of each \(y^{-3}\) in \(m\) by \(x^{4s-1}\) gives \(x^{9s-1}\) for that block. For \(j<0\), replacing the third \(y\) in each leading \(y^3\) of \(m^{-1}=y^3x^{-1}y^{-2}x\) by \(x^{4s+1}\) gives \(x^{9s+1}\). The remaining base power costs at most two, since \(x^n=y\,{}^{x^{2n}}y^{-1}\). It can be made zero when \(9\mid k\). For \(|j|=1\) this bound and the one-factor exclusion give three. The \(|j|=2\) lower bound is below.

The alternate results are
\[
\ell_y(w_3(j))=
\begin{cases}
 2-j & j\le0,\\
 3 & j=1,\\
 j & 2\le j\le4,
\end{cases}
\qquad
\ell_y(w_3(j))\in\{j-2,j\}\quad (j\ge5).
\]
For \(j=-k\le0\), replace the two leading \(y\)'s by \(x^0,x^{9-k}\) and the third \(y\) of each \(m^{-1}\) block by \(x\). This leaves \(x^{-k}(y^2xx^{-1}y^{-2}x)^k=1\). The \(k+2\) factors attain the height. For \(j=1\), the representative in the table is \({}^{x^{17}}y\,{}^{x^{-1}}y\,y^{-1}\). For \(j\ge2\), start with the cyclic representative \(x^{-9}m^j y^2\). Replace one \(y^{-1}\) in each of its first \(j-2\) blocks as above with \(s=0\). In the remaining word \(x^a m^2y^2\), where \(a=-9-(j-2)\), make two further replacements. Rotate it to \(y^2xy^{-3}x^{-1}y^2xy^{-1}x^{a-1}\), replace its first \(y\) by \(x^{-a-2}\) and the last \(y^{-1}\) of the first \(y^{-3}\) by \(x\). This gives \(x^{-a-2}y x^2y^{-1}x^{a-1}=1\). The same cyclic permutation of the remaining word after replacement preserves triviality. This gives \(j\) factors for all \(j\ge2\). At \(j=2\) a based witness uses
\[
 u=x^{10}y^{-2}w_3(2)y^2x^{-10}
   ={}^{x^{21}}y\,{}^{x^7yx y^{-2}x^{-2}}y^{-1}.
\]
The zero- and one-factor exclusions give sharpness at \(j=2,3\). The two possibilities for larger indices follow from height and parity.

### The two-factor test at the next even heights

Here is the additional check used at \(w_1(\pm2)\) and \(w_3(4)\). In the HNN tree the axis of \(y\) has unit translation. If the axes of two conjugate unit translations share a vertex, their product has displacement at most two at that vertex. If they are disjoint, put the first axis in standard position and translate the endpoint of the bridge on it to the base vertex. The resulting product has the form \(y^\epsilon P y^\delta P^{-1}\), where \(P\) carries the base vertex to the other endpoint of the bridge. The signs are fixed by the two proposed factors. This word is cyclically reduced along its stable letters because the bridge leaves each axis away from both of its axis directions. Consequently its cyclic sign string must split as \(\epsilon,\,\operatorname{sign}(P),\,\delta,\,-\operatorname{rev}(\operatorname{sign}(P))\). By the cyclic conjugacy criterion for the HNN group, only cyclic rotation and powers of \(x\) slid across stable letters can affect a given cyclically reduced representative. After deleting the two distinguished stable letters, such slides can be accounted for by replacing them by integer powers of \(x\). It follows that the split also requires a trivial word after these two power replacements. [Clay–Forester–Louwsma, Remark 2.6 and the cyclic form of Collins' lemma](https://math.ou.edu/~forester/papers/sclbs.pdf#page=7) · [Same, §6, axes and translation length](https://math.ou.edu/~forester/papers/sclbs.pdf#page=24)

At \(w_3(4)\) the cyclically reduced sign string is \(\mathtt{++---++---++---++-}\) of length 18. Its opposite turns pass the same divisibility tests as \(w_3(3)\). The two distinguished minus signs must be nine positions apart. The only position pairs, numbering from one, are \((4,13),(5,14),(9,18)\). None has reverse-complement intermediate strings. Thus two factors are excluded and the exact count is four.

At \(w_1(\pm2)\) the strings have length 10. The only admissible splits and affine translations after deleting the two distinguished letters are listed below. Rotate to the first position of the pair before deleting the letters. Reversing which position is first gives the same translation because both half-words have zero height. Replacing either deleted letter by an integer power of \(x\) changes that translation by an integer, since both complementary height changes are zero. The noninteger entries exclude all two-factor spellings, while the general upper bound supplies four.

| Word | Cyclic sign string | Positions | Translation after deletion |
| --- | --- | --- | ---: |
| \(w_1(2)\) | \(\mathtt{++---++---}\) | \((3,8)\) | \(-26/9\) |
| \(w_1(2)\) | \(\mathtt{++---++---}\) | \((5,10)\) | \(-13/2\) |
| \(w_1(-2)\) | \(\mathtt{+++--+++--}\) | \((1,6)\) | \(-23/2\) |
| \(w_1(-2)\) | \(\mathtt{+++--+++--}\) | \((3,8)\) | \(-46/9\) |

The calculations concern the original \((A,B_3)\) guide circles and their \(T\)-piercings. The reciprocal guide problem concerns \((C_3,T)\), the different meridian \(m\) as a spelling generator, and intersections of its disks with \(A\). A geometric move on the original pair still requires an embedded framed disk whose interior and thickening clear the corresponding sheets. [GHM E18, reciprocal guide scope](../../../15_geometric_handle_moves/reviews/E18_TWO_PIERCED_GUIDES_20261202.md)
