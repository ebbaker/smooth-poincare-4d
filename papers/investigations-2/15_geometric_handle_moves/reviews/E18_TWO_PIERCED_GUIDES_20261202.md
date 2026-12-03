# SP4-GHM-E18 · Two opposite piercings on each reciprocal guide

3 December 2026 UTC. Prepared for Edward B. Baker III with OpenAI Codex
assistance. The bounded helper launch specified gpt-6.2-sol and ultra effort. The exact
serving variant, effort and tier are unavailable. Checkout
`fd274ac32958007de87788c1a8a3aaa609b6adc0`. Working SHA-256 prefixes are
B06 `7557b3577230`, E16 `87bcecf40018`, SHC E19 `b500ec50d639`,
SHC E20 `02d30bd73031`, SHC E22 `b2bbc4e42ec0` and ACM E06
`6762efa09ab2`. The input is the oriented smooth reciprocal model on
the native \(Y_1\cong S^2\times S^2\), with the protected product
collar held. Write \(C=C_3\).
[B06 E18](../research-progress/handoffs/B06_ENDPOINT_CONTEST_20261202.md) ·
[E16](E16_RECIPROCAL_WHITNEY_20261202.md) ·
[ACM E06](../../14_andrews_curtis_and_handle_presentations/03_relative_handle_moves_and_word_lifts/reviews/E06_SHORT_SPELLING_GEOMETRY_20261202.md)

**Result.** On either specified band guide, the least number of
transverse \(A\)-piercings over Whitney disks with interior off \(T\)
and with adjustable collar winding is two. A pair-of-pants filling
supplies an immersed disk. A separate construction with an anchored
seam arc also supplies a smooth embedded disk, still with one positive
and one negative \(A\)-piercing. A local boundary twist into \(C\)
can frame it. The disk may hit \(C\) in its interior. This last count
is uncontrolled, so neither construction proves a clean Whitney move
or a smaller ambient-isotopy minimum.

## The two based paths survive the surgery

In the SHC E19 construction, before surgery on the actual circle
\(\gamma_A\), the fixed sphere \(T\) has meridian \(y\) and
\(\gamma_A\) reads the free class of \(m\) in
\[
Q=\langle x,y\mid y x^2 y^{-1}=x^3\rangle,
\qquad m=x^{-1}y^2xy^{-3}.
\]
Here \(\gamma_A\) is the core of the prescribed \(S^1\times D^3\)
surgery chart. The E20 disk plane has three normal fibers of \(T\),
with based whiskers \(b_i\tau_i\), where \(\tau_i\) are the
reference paths to the three fibers in the product tube basing and
\[
(b_0,b_1,b_2)=(x^{-1},x^2yx,x^{-3}).
\]
Each actual central band represents the relative whisker from
\(b_0\tau_0\) to \(b_i\tau_i\). Consequently, with the reference
paths attached in the tube, its exterior path has class
\(b_0^{-1}b_i\). The arcs on the banded disk run radially near the
centers of their normal fibers, and can be taken in the interior of
the disk away from its outer boundary. The E19 transport of the
outer boundary to \(\gamma_A\) fixes a neighborhood of \(T\) and
the protected collar. It carries the arcs and their path classes.
One may carry the exterior basepoint along the isotopy, identifying
the endpoint fundamental group by this base path.
[SHC E19, band star and boundary transport](../../08_last_circle_proof/03_smooth_handle_cancellation/research-progress/handoffs/RETURN_E19_RELAXED_DUAL.md) ·
[SHC E20, the three whiskers](../../08_last_circle_proof/03_smooth_handle_cancellation/research-progress/handoffs/RETURN_E20_THREE_FACTORS.md)

During boundary transport the group comparison can be made in the
exterior of \(T\) before drilling \(\gamma_A\). Drilling the
codimension-three circle induces an isomorphism on \(\pi_1\) by
relative general position for loops and their two-dimensional
homotopies. The transported band paths are disjoint from
\(\gamma_A\) because they lie in the interior of the spanning
disk. Use a small surgery tube disjoint from them. The exterior of
\(A\) in the attached \(D^2\times S^2\) is a radial product on its
seam, so in the exterior of \(A,T\) the marking of \(Q\) is
unchanged and the new \(A\)-meridian is \(m\) in the chosen
basing. E19's change from the small radius to the actual chart keeps
the angular and sphere coordinates. The cap and the subsequent square
correction by parallels of \(A\) leave the band arcs in the lower
disk part. Reversing orientation in E19 makes the central
\(T\)-crossing negative and the other two positive.
[SHC E17, the peripheral marking](../../08_last_circle_proof/03_smooth_handle_cancellation/notes/E17_FINAL_DUAL.md) ·
[SHC E19, cap and square correction](../../08_last_circle_proof/03_smooth_handle_cancellation/research-progress/handoffs/RETURN_E19_RELAXED_DUAL.md#square-zero-framing-and-the-three-factor-specialization)

For either pairing let \(\alpha\) be the indicated band arc on
\(C\) from the central crossing, and let \(\beta\subset T\) return
along an embedded arc avoiding the unused point. In a small product
tube of \(T\), use endpoint angular directions given by the radial
segments of \(\alpha\). Along \(\beta\), the Whitney collar
can be the radial strip with coordinates
\((\beta(s),r e^{i\theta(s)})\), with the angles constant near
the two endpoints in the product charts. Altering the path
\(e^{i\theta(s)}\) by a full winding changes the seam return path
by one meridian, with a choice of sign. The strip remains embedded
because \(\beta\) is embedded and radius is a coordinate.
This changes neither arc, the corner germs, nor the framing charts
of the spheres. The pushed-off loops in the common product basing
therefore read, up to cyclic rebase and reversal,
\[
b_0^{-1}b_1 y^j=y x^3 y^j\sim x^3y^{j+1},\qquad
b_0^{-1}b_2 y^j=x^{-2}y^j.
\]
Choose \(j=-1\) on the first guide and \(j=0\) on the second.
The first displayed based word at this choice is \(yx^3y^{-1}\).
Use the corresponding simultaneous conjugation of the two factors
when the basepoint is held.

## Factor reduction and sharpness

In the SHC E22 table let \({}^a z=aza^{-1}\). The literal
negative factor \(F_6\) has conjugator
\(y^{-1}x^{-1}y^2x^{-4}y^{-2}x=y^{-1}x^{-9}\), since
\(y^2x^{-4}y^{-2}=x^{-9}\). The positive \(F_5\) has
conjugator \(y^{-1}\). The reductions
\[
m^{-1}x^9m=y^3x^4y^{-3}=yx^9y^{-1},\qquad
F_6F_5=y^{-1}x^{-9}(m^{-1}x^9m)y=x^3
\]
use \(y^{-2}x^9y^2=x^4\) and \(y^{-1}x^{-9}y=x^{-6}\).
Also \(x^{-2}=y^{-1}(F_6F_5)^{-1}y\). Its ordered factors are
\({}^{y^{-1}}(F_5^{-1})\) and \({}^{y^{-1}}(F_6^{-1})\).
Each product has one factor of each sign.
[SHC E22, literal conjugators](../../08_last_circle_proof/03_smooth_handle_cancellation/research-progress/handoffs/RETURN_E22_RECIPROCAL.md#the-nine-factor-certificate) ·
[ACM E06, exact reduction](../../14_andrews_curtis_and_handle_presentations/03_relative_handle_moves_and_word_lifts/reviews/E06_SHORT_SPELLING_GEOMETRY_20261202.md#the-spelling-and-its-native-realization)

If a disk off \(T\) avoids \(A\), its pushed-off boundary
is trivial in \(Q\). The height \(x\mapsto0,y\mapsto1\)
forces the winding exponent of \(x^3y^n\) or \(x^{-2}y^n\)
to be zero, leaving a nontrivial base element. If the disk has one
transverse \(A\)-piercing, its punctured annulus makes that word
conjugate to \(m^{\pm1}\). Height forces \(n=\pm1\);
the cyclic stable-letter length is then one. The length of
\(m\) is five because both of its opposite-letter turns have
unit \(x\)-exponents and neither pinches. This excludes one
transverse piercing on either guide for every winding.
[E16, the guide exclusions](E16_RECIPROCAL_WHITNEY_20261202.md#what-the-native-factorization-says-about-the-guides)

For the chosen windings, realize the product by mapping a
pair of pants into the drilled exterior, with the literal pushed-off
outer curve, matching boundary collars, and with whiskered fiber
meridians as the two inner curves. Cutting along the two whiskers
reduces existence to a null-homotopy of the displayed equality.
Cap the two holes by distinct normal disks of \(A\), with opposite
signs, and attach the prescribed Whitney collar. Smooth in product
collars, and use relative general position on the planar part for a
smooth immersion. Rank drop for maps from a surface to a four-manifold
has codimension three in the first jet space. The modification
is away from the two caps and the chosen corner charts. There are
exactly two interior \(A\)-piercings and no interior \(T\)-points.

## Embedded realization with the seam arc fixed

For a separate geometric realization let \(X\) be the exterior
of a small product tube of \(T\) and of the protected ball and
collar in \(Y_1\), keeping \(A\) in its interior. Denote the
seam by \(S=T\times S^1\), the truncated band arc by
\(\alpha'\subset X\), and the wound seam arc by
\(\beta'\subset S\). Near the endpoints, \(\alpha'\)
is radial. The inside radial strip between \(\beta\) and
\(\beta'\) gives the two fixed Whitney corners. Extend this
strip a short distance radially into \(X\) and round only its
far corners. The resulting disk \(E\) in \(X\) has
\(E\cap S=\beta'\) and a return arc in the interior except at its
ends. Choose it to agree with the short radial segments of
\(\alpha'\) at both ends.

Attach two narrow bands from the return arc of \(E\) to
distinct signed fiber disks on \(A\). Choose the paths of the
band cores and the order of the attaching intervals from the two
based factors above. To see that these are freely selectable,
base at one endpoint of \(\beta'\), go along the return arc to
a band's foot, then use the path that completes the chosen
whisker to its meridian. Relative general position makes the
core arcs embedded, disjoint from one another, and clear of
\(A\), the three disk interiors and the seam away from their
specified ends. Narrow product strips can match the oriented
disk-boundary germs. The tree of bands gives one embedded disk
\(D_0\) with boundary \(\beta'\cup\alpha_0'\) and exactly
two opposite \(A\)-piercings. Its collar along \(\beta'\) is
still the radial one. Traversing the boundary starting at the
common endpoint reads the two factors in order, since the
initial disk \(E\) contracts its own boundary. This is the
E19 band construction with its central disk anchored to the
seam.

The loops \(\beta'\cup\alpha_0'\) and
\(\beta'\cup\alpha'\) have the same **based** class in
\(X-A\) by the chosen rebasing of the factors. Cancelling
the identical seam path in their path classes shows that the
two return arcs are homotopic relative to endpoints in
\(X-A\), and relative to the common short radial germs after
truncating them. Push the varying part of this homotopy into
the interior by the boundary collar, keeping the endpoint
germs. One-parameter relative general position makes it an
isotopy of the arcs: two distinct arc parameters at a common
time have dimension three against the diagonal of codimension
four, and a zero tangent derivative has codimension four
against a two-dimensional domain. The compact moving portion
is away from the seam, \(A\) and the protected collar. Extend
by a supported ambient isotopy there and apply it only to
\(D_0\). Its final image is an embedded disk with the
prescribed boundary in \(X\), the same two piercings and the
same radial collar at \(\beta'\). Glue to the inside strip
along that literal collar. This yields an embedded Whitney disk
with the actual arcs \(\alpha,\beta\) and with interior off
\(T\). The argument realizes either guide individually.
[SHC E19, relative transport and fixed products](../../08_last_circle_proof/03_smooth_handle_cancellation/research-progress/handoffs/RETURN_E19_RELAXED_DUAL.md#boundary-transport-and-capping-in-the-existing-surgery) ·
[Gay–Kirby, §4.1, p. 2095, general-position circle comparison](https://msp.org/gt/2007/11-4/gt-v11-n4-p03-p.pdf#page=21)

The relative normal Euler number is measured against the Whitney
boundary framing. Boundary-twist along a short interval of
\(\alpha\) off \(A,T\) and the corners. Each twist changes
the number by one with a choice of sign and introduces an
interior hit on \(C\). The modification can keep an embedded
disk embedded. Locally one keeps the arc coordinate and describes
the normal slices of the twisted collar by a radial length times
a varying direction in the transverse three-space. Radial length
and the arc coordinate recover both parameters, including when
the direction passes transversely through the sheet. Choose the
box to contain only this collar of the disk and use separate
intervals for repeated twists. These operations neither change the
prescribed arcs nor create points on \(A,T\). The resulting
embedded framed disk retains two opposite \(A\)-piercings.
Control of its interior intersections with \(C\) would be
needed to deduce a reduction of the reciprocal intersection
list by moving \(T\). There is no such control in this
construction.
[Powell–Ray, §15.2.2 and Figure 15.4](https://doi.org/10.1093/oso/9780198841319.003.0015) ·
[Powell–Ray–Teichner, §4.1, p. 10](https://people.mpim-bonn.mpg.de/teichner/Math/ewExternalFiles/DET-and-homotopic-transverse-spheres.pdf#page=10)
