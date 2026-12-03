# SP4-IWP-E12 · Independent replay of the truncated replacement criterion

2 December 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. The request records lead selection
`gpt-6.2-astra`/ultra and worker launch `gpt-6.2-sol`/ultra. Serving build,
hardware and realized effort are unavailable here. Read the
[frozen request](REQUEST_E12_exterior_replay.md) (SHA-256 prefix
`721c4cdccd4900c4b`) and [§3 of the written note](../../notes/B01_B02_WHITNEY_BALL_20261202.md)
(verified SHA-256 prefix `c5123c25efdcdfbe`), with parent manuscript and
register at `094e9818e098f44378a5c95bf6376a1caa0e4bf8`.

**Disposition.** The equivalence replays for one marked product ball and
the fixed collared truncation specified below. The map from the common
outside to the crossed filling has kernel the normal closure of one
specified based commutator. The old disk places the exact outer loop in
that kernel. A framed immersed replacement in the common outside exists
exactly when the loop is already trivial there. The pinned native inputs
give neither a readout of this class nor a relation that kills it.

## The two seam maps

Use the shared hypotheses of an attached rounded product ball and an
adapted outside collar, with the required exclusions. The native attachment,
the E29 framed disk, the E31 cap and the specified radial germ are inputs.
The following calculation reconstructs the local groups and both maps
directly from the graph and its boundary.

For the one-sheet test, straighten the stationary disk to
\(z=0\) in a round ball in \((q,z)\in\mathbb R^2\times\mathbb R^2\).
Radial projection gives a retraction of its complement onto the boundary
unknot complement. The angular map \(z/|z|\) sends the same positive
\(C_3\) meridian to a generator on both sides. Van Kampen therefore gives an
inclusion isomorphism upon deleting \(K\) in the three-sheet exterior.
The open outside and the outside with its punctured seam included give
the same group by an outward collar push. The old disk also has a relative
geometric rerouting in this three-sheet exterior. In extended round
coordinates, use a radial field with nonnegative cutoffs in the radial
coordinate and \(|z|\). Its support lies in the outer collar extension and
it vanishes near \(z=0\). The part of the compact disk in the closed
extension has a positive lower bound on \(|z|\). Take the field equal to
the dilation field on that range through a radius strictly past the ball
boundary. All disk points initially in \(K\) pass the boundary in finite
time, and those outside stay outside. The ambient time map carries the
normal framing and double points of the disk. The support misses the full
radial germ and \(L\), so it preserves the singleton. With the cap held as
a reference, the rerouted disk may meet its unchanged portion in the
outer collar. [Hatcher, Theorem 1.20](https://pi.math.cornell.edu/~hatcher/AT/ATch1.pdf#page=23)

For the two-sheet test, recenter \(v\) at \(a\) and call the two graphs
\(y=h_t(x,u)\). The rounding takes place in product collars, so the
complement calculation can be made in the unrounded box. On \(u=0\)
the two roots for \(t<1/2\) are
\(x=\pm\sqrt{2-1/(1-t)}\), with opposite derivative signs. The cutoff
region adds no roots. At \(t=1\) the disks lie in \(y=0\) and \(y=1\)
and are split by the ball in \(y=1/2\). Their unchanged boundary circles
form the split unlink. For example, the caps on the boundary in
\(u=0, y\le 0\) and \(v=0, y\ge 1\) are separated by the splitting
sphere. Use a common basepoint at the splitting sphere on the positive
\(x\)-face, with one whisker in each side. The seam group is
\(F(p,c)\), with \(p\) the cap meridian and \(c\) the comparison
meridian. Split the flat ball at the middle ball and apply the one-disk
calculation on both sides. This gives the seam isomorphism on this basis.

For the crossed graph put \(h=h_0\), write \(Q\) for the \((x,y,u)\)
box, and remove the line \(A_0=\{y=u=0\}\) from \(Q\). Write
\(G_0=\{y=h(x,u)\}\). Cover the crossed complement by
\(U_\pm=\{\pm v>-d(x,y,u)\}\), with \(d\) the distance to \(G_0\)
capped at a positive value below the \(v\)-half-width. Each set retracts
to a constant nonzero \(v\)-slice of its own sign, giving \(Q-A_0\) and
group \(\mathbb Z\). The intersection retracts to
\(Q-(A_0\cup G_0)\) at \(v=0\), with two path components given by
\(y<h(x,u)\) and \(y>h(x,u)\). Each graph side before removing
\(A_0\) is connected, and removing the line leaves it path-connected by
general position for paths in dimension three. Each component carries a
positive meridian of \(A_0\): take its small circle at a fixed \(x\)
with \(h(x,0)>0\) for the lower side or \(h(x,0)<0\) for the upper
side. The angular map \((y,u)/|(y,u)|\) shows that the two inclusions
of each component have the same winding number in the cyclic vertex
groups. Two-basepoint van Kampen thus identifies the meridians along
the lower component and imposes commutation with the switching loop
along the upper component. On the positive \(x\)-face, the boundary
meridian \(c\) is the lower-side loop. The boundary meridian \(p\)
goes once around \((y,v)=(1,0)\) in \(u=0\) and switches through both
components, giving the switching generator up to orientation. Thus on
the common seam basis the crossed map is exactly
\(F(p,c)\twoheadrightarrow\langle p,c\mid[p,c]=1\rangle\).
The Clifford torus argument in the standard finger description gives
the same based commutator relation. The two-component calculation also
determines the full kernel of the seam map.
[Brown, Theorem 3.4](https://groupoids.org.uk/pdffiles/brownvk.pdf#page=8) ·
[Powell–Ray, §15.1, pp. 217–218](https://people.math.ethz.ch/~dkosanovic/24-FS/DET-book-chapter-15.pdf#page=1)

Transport the seam basis on a single outside whisker in the component of
the outer loop. In the notation of the note, use
\(H=\pi_1(O)\) and let \(w\) be the image of \([p,c]\) in \(H\).
The adapted collars give the same seam inclusion into the outside for
both restorations. The pushouts give the inclusion isomorphism
\(H\to\pi_1(Y_-)\) and
\(H\twoheadrightarrow\pi_1(Y_+) = H/\langle\!\langle w\rangle\!\rangle\).
No injectivity condition on the outside seam map enters the pushout.
The free seam commutator survives in the thin adapted collar and bounds
a disk map in the crossed ball. This local example records the failure
of arbitrary two-sheet collar rerouting.

## Fixed truncation and prescribed disk

Fix the collared exterior of the chosen \(F\)-tube, with the entire rim
\(L\) inside the excised region. The cut has the smooth radius
\(r_0\) face near the prescribed radial annulus, with
\(r_L<r_0\) below the clearance of the old compact noncollar disk and
within its embedded radial collar. In particular the old disk has
exactly its boundary annulus on the inner side. The common outside
includes the cut face near the literal outer boundary \(\ell\). An
equivalent open-face convention uses its specified radial push just into
the exterior. Require a short continuation of that same radial germ
on the exterior side, clear of the cap and all other held sets, and keep
the ball and its collar disjoint from the cut. The same argument applies
to an equivalent collared excision with these properties. Excising just
a local neighborhood of the annulus would require a separate check
that the new body cannot meet another part of \(L\).

The old disk is proper after cutting in \(Y_+\) by the old cap clearance
and the choice of radius. Hence
\([\ell]_H\in\langle\!\langle w\rangle\!\rangle\). If a replacement
agrees with the prescribed annulus and has its remaining body proper
in the truncated common outside, cutting gives a nullhomotopy of the
same \(\ell\) in \(O\). Conversely, given that nullity, choose a short
outward continuation of the germ and push a nullhomotopy into the
interior using the cut-face collar. Glue along the prescribed
continuation and smooth relative to a smaller fixed collar. Relative
general position for a disk in a smooth four-manifold gives an
immersion with transverse double points. The uncut annulus reattaches
with precisely its original parametrization and germ. Since the body
lies past the excision containing all of \(L\), the intersection on
the annulus over \(\delta\cap\lambda\) is still the same positive
transverse singleton.

For framing use the spin structure of the oriented residual
\(S^2\times S^2\) restricted to the level. The oriented boundary
four-frame along \(\lambda\) is fixed by the germ and the prescribed
surface conormal \(s\). In a disk trivialization the tangent frame
turns once, and the normal frame turns by the relative Euler number
\(e(\nu D,s)\). Its spin lifting obstruction is therefore \(1+e\)
modulo two. The old framed disk gives obstruction one, so the new
disk has even relative Euler number. In a clean embedded interior patch,
a signed kink changes the double-point sum by \(\sigma\) and the Euler
number by \(-2\sigma\), since the fixed-boundary push-off intersection
is \(e+2\sum\sigma\) and is preserved by the cusp homotopy in that ball.
Both signs are available, and finitely many kinks restore zero without
changing the germ or singleton. This is a fresh smooth immersed body,
with no prescribed relative homotopy class or double-point set.
[Parent collar and framing calculation](../../../manuscript/common_torus.tex) ·
[Kasprowski–Powell–Ray–Teichner, Theorem 2.32(4) and proof](https://www.maths.gla.ac.uk/~mpowell/surface-embedding-01-02-23.pdf#page=18)

## Native scope and next input

The parent E27 cyclic group omits the cap, and the one-sheet flow may pass
through the cap in the outside collar. Every element of the normal closure
of \(w\) has zero abelianization. As a group-level control,
\(H=F(p,c)\), \(w=[p,c]\) and \([\ell]=w\) satisfy both the crossed
quotient and cyclicity after killing \(p\), while \([\ell]\ne1\) in
\(H\). This is a check of the logical inference between the groups.
It assigns no word to the native radial longitude. The criterion covers
the specified truncation. A replacement body allowed to enter the
excised region away from the fixed annulus need not give a disk map
in \(O\) by cutting, even if it preserves the rim singleton.

B02 needs a marked exterior calculation of the actual \(\ell\) with its
seam inclusion, or a direct construction of a proper filling of that
particular loop in \(O\). The replay leaves the native realization of the
chosen Whitney ball and the native nullity open.
[Parent E27–E32 record](../../../research-progress/REGISTER.md) ·
[E06 placement audit](RETURN_E06_guide.md)
