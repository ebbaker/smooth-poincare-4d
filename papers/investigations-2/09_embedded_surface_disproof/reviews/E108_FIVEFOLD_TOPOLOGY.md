# E108 · Topological audit of the five-fold filled-cover test

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex on
baseline `726be8d`. Requested bounded `gpt-6.2-sol`/ultra. Actual
serving model and effort are unavailable. The chart is the signed
128-crossing postband level in the oriented smooth three-sphere
for #75, with the inherited printed arrows. This review checks the
geometric implication of the E104 and E109 finite targets. The
verification of all presentation relators is an independent task.
[Raw chart](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json) ·
[Five-fold representations](../numerics/e104_fivefold.json) ·
[Enlarged fillings](../numerics/e109_enlarged_fills.json) ·
[Seven-hit and sheet-four comparisons](../numerics/e112_seven_hits.json)

## Cover, peripheral labels and capping

Put $R=U_2$. Let $Y=S^3\setminus\operatorname{int}\nu U_1$, and
take the cyclic cover $\widetilde Y\to Y$ of degree five that sends
the positive $U_1$ meridian to $1\in\mathbb Z/5$. The associated
cover of the full link exterior is obtained by deleting the tubes
of the other preimage cores from $\widetilde Y$. The components
$R,U_0,m,\gamma_u$ have winding zero, so each has five degree-one
lifts. The lower saddle has winding $+1$ and has one degree-five
lift. Its whole boundary torus stays drilled. All five rim tubes
and the axis tube also stay drilled.

The positive meridian based along a high path just after raw
undercrossing 17 generates the deck group. Its five successive
edges join the sheet vertices in cyclic order. Collapsing the four
edges starting at $0,1,2,3$ is a spanning-tree identification in
the lifted presentation, leaving the axis loop of degree five
as a generator. The outgoing high basings on $U_0,R,m,\gamma_u$
are just after crossings 52, 2, 123 and 39 respectively. Following
a non-axis strand advances its lifted meridian sheet by the
printed sign each time it passes under $U_1$. This also follows
by lifting the conjugacy relation between successive meridians
$g_{\mathrm{out}}=g_{\mathrm{over}}^{-e}g_{\mathrm{in}}
g_{\mathrm{over}}^{e}$. Therefore a meridian edge at sheet $s$
on arc $j$ lies at a lift with index $s-\ell(j)$, where $\ell(j)$
is the accumulated signed advance from that component's high
basing. The chart traversals return to level zero for the four
degree-zero components. The 13 signed conjugating meridians read
on $R$ give its preferred longitude based at arc 2. Its writhe
correction is zero since $R$ has no self-crossings. The based
longitude has axis degree zero, and the path starting at zero
is the corresponding longitude on $R_0$.
[Chart and peripheral conventions](../02_standard_sphere_recognition/numerics/codex/row1_drilled_y_global/README.md)

Any embedded spanning disk $D$ for $R$ disjoint from $U_1$ lifts
to $\widetilde Y$ with its boundary at $R_0$. This follows by
ordinary path lifting on the simply connected disk, before
deleting tubes of any other core. A lift of this disk remains
embedded and its interior avoids every other rim lift. Trim
this disk using disjoint thin tubes. Its outer boundary is the
lifted preferred longitude since the projected disk induces
zero self-linking along $R$. The other boundary circles are
meridians of the lifted cores that meet the disk. The fillings
in the test restore ordinary tubular neighborhoods on those
tori. At the level of based groups each filling imposes the
normal closure of the corresponding meridian, which accounts
for all its conjugate arc meridians. In a comparison filling
every tube that the disk meets, cap its meridional boundaries
by the transverse sections to obtain a null-homotopy of the
outer boundary. This remains a necessary implication when
extra tubes are filled. A nonidentity image of the longitude
in a representation of the enlarged quotient therefore excludes
the disk even before the extra fillings. A particular base-path
change conjugates the longitude, and its reverse orientation
inverts it. Both preserve whether its image is the identity.

## Signed supports of the putative disk

In the solid torus $\widetilde Y$ all spanning disks for $R_0$
have the same algebraic intersections with a specified preimage
core. The difference of their relative two-chains is null
homologous since $H_2(\widetilde Y;\mathbb Z)=0$. Equivalently
these signed sums are the coefficients of the oriented rim
meridians recovered by lifting after deleting the spectators.
The $U_0$ underpass events on $U_1,R$ occur in the order
$33:b,\ 7:a,\ 29:a^{-1},\ 35:b^{-1}$ for the positive meridians
$a,b$ of $U_1,R$. The two rim events cancel at level zero and
there are no other rim events. Every $U_0$ lift has signed
intersection zero with $D_0$. Hence each occupied $U_0$ lift
must contribute an opposite-sign pair or more. In particular
zero $U_0$ hits allows arbitrary extra filling of one lift and
two $U_0$ hits occupy the same lift. The same parity statement
holds for residues modulo five directly in $\widetilde Y$.

The upper rim-underpass coefficients on a marked $D_0$ are
$-1$ on $(\gamma_u)_0$ and zero at the other residues. At a
single upper hit the sign is therefore negative and the relevant
tube is precisely $(\gamma_u)_0$. At four trefoil hits the
cyclic word on the two dots and the nonzero lifted linking
coefficients give the $1,2,1$ distribution on $m_{-1},m_0,m_1$
with signs $-,(-,+),+$ in that order. These are actual cover
lift allocations, independent of the geometry of $D$.
[E99 lift argument and phases](../notes/E99_DIRECT_DISK.md#four-hit-allocation-and-the-signed-comparison)

It follows that a disk with counts $(2,0,4,1,0)$ forces a
null longitude in one of the five E104 fillings, occupying
the corresponding residue for $U_0$. This contradicts the
reported order-three longitude images once the original
lifted Wirtinger relators, fill meridians and longitude word
have been independently certified. The wrong-phase trial
with middle trefoil sheet $1$ is unnecessary for this
implication.

## Larger counts

The E109 tests that fill all five trefoil tubes have the same
topological interpretation. For a disk with both lower
clearances and exactly one upper hit, any single occupied
$U_0$ residue would force a null longitude in one of those five
quotients. Thus the $U_0$ hits must occupy at least two residues
and number at least four, regardless of the trefoil count.
The algebraic upper intersection is $-1$, so upper hits are
odd in number. Consequently for disks with both lower
clearances and at most two $U_0$ hits, the minimum upper count
is three. The archived right-side graph attains three upper
hits with two $U_0$ and six trefoil hits. This graph supplies
attainment in the class with $U_0\le 2$ and also in the class
with exactly two $U_0$ hits.
[Right-side geometry and replay](../02_standard_sphere_recognition/numerics/codex/row1_dot_graph_check/README.md)

## Total minimum and the sheet-four requirement

For a disk with both lower clearances, the trefoil count is even
and at least four, the old-dot count is even, and the upper count
is odd and positive. With a single upper hit the E109 result
already forces at least four old-dot hits, giving total at
least nine. With three or more upper hits, a disk with at most
seven total hits would necessarily have zero old-dot, four
trefoil and three upper hits. At four trefoil hits the permitted
lifts are the same three as in E104. At three upper hits, there
must be one net negative hit on residue zero and a canceling
pair on a common residue. If that residue is zero, all three
hits are on $(\gamma_u)_0$. Otherwise the disk meets
$(\gamma_u)_0$ once and the selected other lift twice. Filling
only the allowed trefoil tubes and the indicated one or two upper
tubes gives exactly the first five E112 cases. Thus their five
nonidentity images exclude every disk with a total at most
seven. The total is always odd, and the right graph attains
eleven. The minimum is either nine or eleven. The count vectors
with total nine left by E104, E109 and E112 are $(0,0,4,5,0)$,
$(0,0,6,3,0)$, $(2,0,4,3,0)$, and $(4,0,4,1,0)$. The separate
E113 degree-one comparison forces at least two old-dot hits
regardless of the trefoil and upper counts, leaving
$(2,0,4,3,0)$ and $(4,0,4,1,0)$ at total nine.
[Old-dot obstruction and independent replay](E113_OLD_DOT_REPLAY.md)

The last E112 case fills old-dot residues $0,1,2,3$ and the
four-trefoil and single-upper tubes. Its nonidentity image
forces every disk with four trefoil hits and one upper hit
and both lower clearances to hit old-dot residue $4$, with at
least two hits there by cancellation of the signed sum.
This argument puts no upper bound on the number of old-dot
hits. When the count is exactly four, the E109 single-residue
test forces two pairs on two different residues. Of the ten
two-residue supports, the nine E109 detectors at the
trefoil minimum exclude their respective choices. The only
remaining support is $\{0,4\}$. This is a necessary condition
for the count vector $(4,0,4,1,0)$. An embedded realization
with the required positions and seam support remains open.
