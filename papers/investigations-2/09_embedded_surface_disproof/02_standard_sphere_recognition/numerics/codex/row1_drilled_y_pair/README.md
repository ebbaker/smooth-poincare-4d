# The single-turn pair is a trefoil with a positive meridian

1 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex on input revision `6945e9e9c890` and the hash-pinned
working-tree witnesses. The bounded SSR-E03cz request specifies
gpt-6.2-sol/ultra. Exact serving telemetry is unavailable. Use the
oriented smooth regular three-sphere, the printed orientations of the
trefoil and disk rim, and the orientation of the rounded loop from the
old material arc toward its return.
[Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_DRILLED_Y_20261201.md) ·
[Replay certificate](receipt.json)

The signed 15-crossing diagram of the rounded single-turn loop
$K$ with the trefoil $m$ reduces to the positive meridian pair in
eight Reidemeister moves. This gives a one-piercing embedded spanning
disk in the pair comparison. The 30-crossing diagram retaining the
rim agrees with the meridian control in each of the tested finite-field
character dimensions. The embedded annulus with the prescribed cut
face and its reserved collar remains open in this comparison.

## The return in the negative face

The old material $\alpha$ runs from $2^-$ on the open edge
`6.2→11.0` to $3^+$ on `4.1→13.0`, each at parameter $1/2$.
Let $a$ be the anchor at **crossing** 3 on the reverse rim collar.
It is distinct from puncture 3, whose spoke reaches the rim at
crossing 4. Write $b=b_1 b_2$ with $b_1$ ending at $a$.
A narrow forward parallel of $b_2^{-1}$ is the stem from puncture
2 to $a$. Its continuation $s$ to puncture 6 lies on the
`20.1→3.0` projection edge, whose trefoil height falls from $+1$
to $-1$ and is zero at 6. The single positive point push with this
stem gives the return homotopy
$$
bY \simeq b_1 b_2 b_2^{-1}s\mu_6s^{-1}b_2 \simeq b_1s\mu_6s^{-1}b_2.
$$
Use the two sides of a narrow band along $s$ and round their far
end around 6 to realize this return by a simple tongue. This is
the simple-arc point push along the stem with support confined to a strip about the tail and stem and a punctured
neighborhood of 6. The retraced parallel tail lies in a rectangle
free of punctures and cancels relative to its ends. The only
winding in the remaining strip and puncture neighborhood is the
displayed positive turn. Equivalently, embedded arcs in that
punctured surface giving the same relative arc homotopy can be
isotoped by removing bigons.
[Spoke and height model](../row1_cap2_upper_disk/independent/README.md) ·
[Point-push conventions](../row1_dot_push_check/README.md)

Near $a$ choose projection coordinates with the reverse collar
traveling east and the negative-normal lobe to its north. The
trefoil travels south through that lobe edge. The incoming side
of the tongue follows the west side of $s$, the outgoing side
its east side. This turns clockwise about 6, positive for the
downward disk normal. The rim crossing of $m$ at 3 lies in the
gap between the two sides. The far tip crosses $m$ once on the
inward side of puncture 6, so this part of $m$ is above $D$.
Displace the tongue into the negative face by less than the
positive trefoil height at that tip. The rest of the two sides
miss the projected trefoil. The signed replacement in the pair
is the over-negative reverse-collar visit at 3 by an
under-positive visit at the tip. The collar at crossing 20 still
passes under $m$ with sign $-1$. With the rim included, the
printed $m$ encounters first the rim at 20, then the collar
near 20, then the tip and finally the rim at 3.

At crossings 4 and 11 the two projected pieces of each spoke,
including the matching old material segment, can be separated by
an arbitrarily small offset in the quadrant of the reverse
collar. At 4 the negative-normal lobe is on the right of the
printed rim and the original arc enters it over the rim. At 11
the positive-normal lobe is on the left of the printed rim and
the original arc exits it under the rim. The inward return rounds
inside the relevant lobe, with no extra rim crossings in those
two neighborhoods. Keep the old material fixed away from
the two joins. The local rounding uses the negative side on
both lobes. Away from the joins the two boundary branches use
distinct original crossing labels. The parallel to the lower
branch of the joining strip at 0 is also locally injective under
projection, which gives a Jordan projection for the rounded
circle. These modifications keep the old overpass at 8 and the
old underpass at 17.
[Reverse-cap projection and original endpoint sectors](../row1_pierced_surface/README.md)

When the rim is retained, the strip at 0 contributes **two**
mixed crossings with $K$. In the strip coordinates, set
$x=s$ and use
$$
y=\varepsilon t\cos(\pi(s+1)/2), \qquad z=\varepsilon t\sin(\pi(s+1)/2).
$$
The rim edges at $t=-1,1$ are respectively lower and upper.
The fixed inward parallel at $t=-1+\delta$, $0<\delta<1$,
has a height strictly between them near the center. Give it
a sufficiently small positive $y$ displacement, the
negative-normal direction at the center of the strip. The
projected lower rim has positive slope, the upper rim has the
opposite slope, and $K$ has smaller positive slope. Thus $K$,
traveling at decreasing $s$, first crosses over its own lower
rim edge with sign $-1$, then under the other rim branch with
sign $+1$. Both rim branches meet their corresponding $K$
crossings just after their visits to 0. The order in the receipt
uses these two crossings, the original over and under passages
at 4 and 11, and the lobe-side placement at every duplicated
trefoil crossing. The signed sums give linking numbers
$\operatorname{lk}(K,m)=1$ and
$\operatorname{lk}(K,\partial D)=\operatorname{lk}(m,\partial D)=0$.
[Half-twisted strip convention](../row1_cap2_upper_disk/independent/README.md)

## The ambient pair comparison

The pair word of $K$, with $O,U$ indicating the over and
under visits, is the following in travel order. Label 3 in this
pair denotes the new tip.
$$
 18U^-,5O^+,17U^+,8O^-,
 20U^-,3U^+,22O^+,2U^+,12O^+,48O^+,34O^-,47O^- .
$$
The complete words and signed planar diagram are in the receipt.
The replay checks each directed face in the planar rotation,
opposite signs and common height on a removable bigon, and
bottom, middle and top edge orders on each triangle.

| Move | Face darts | Remaining crossings |
| --- | --- | ---: |
| III | `10.3,34.2,47.1` | 15 |
| III | `12.0,48.3,16.1` | 15 |
| II | `12.0,47.1` | 13 |
| II | `34.1,48.0` | 11 |
| II | `3.3,20.2` | 9 |
| III | `8.2,22.3,21.2` | 9 |
| II | `2.1,18.0` | 7 |
| II | `5.3,8.2` | 5 |

The trefoil keeps its three positive self-crossings 10, 16 and 21.
On one trefoil edge it passes over $K$ at 17 and under $K$ at
22, with both crossings positive. Two empty bigon faces
`17.0,22.0` and `17.1,22.3` fill the two holes of a regular
neighborhood of this local three-edge subgraph. The resulting
projection disk meets the rest of the diagram in just the two
continuing trefoil ends. This is an isolated positive Hopf clasp
on a trefoil arc. Pull back its meridian disk through the reverse
of the eight moves. Using a thin tube along $m$ disjoint from
$K$, its single positive piercing can be placed in the
prescribed crossing ball at the original 17 when just the pair
is kept.
[Reidemeister theorem and moves, Przytycki, Theorem 0.2](https://matwbn.icm.edu.pl/ksiazki/bcp/bcp42/bcp42120.pdf#page=2)

For the drilled pair take the longitude $\lambda_K$ parallel
to the boundary of a spanning graph over the Jordan projection.
Its graph framing gives zero linking with $K$.
For a thin tube, the inward radial annulus from that longitude
to $K$ has no added meridional turn. Equivalently, the collar of
the disk obtained by the pair comparison gives the preferred
longitude. The small positive meridian at the original 17 has
linking zero with $K$, since its normal disk misses $K$.
Thus any annulus in the drilled exterior whose $K$-end has
longitudinal degree one necessarily has slope
$\lambda_K+0\,\mu_K$, up to its overall orientation. The pair
disk supplies this annulus in the reduced exterior, by deleting
a boundary collar and the small normal disk about its positive
piercing. The local radius may be taken arbitrarily small at
the start, leaving a specified negative face band at the return.
The pair moves give no clearance for the annulus interior
against that reserved band, the remaining cut face, the rim
or the dotted and saddle spectators.

## The rim comparison

The receipt includes the joint words ordered $K,m,\partial D$,
and a control with the same rim and $m$, adding the local
positive Hopf clasp on the physical $m$ edge at 17. For every
nontrivial marked character into $\mathbb F_p^\times$ with
$p$ in $3,5,7,11,13,17,19$, the two diagrams give equal
twisted $H_1$ dimensions in all 12,937 comparisons. The $p=2$ field
has only the trivial character of this form. This check uses the ordinary
Wirtinger relation $j=o^{-e} i o^e$, with $i,o,j$ the
incoming, over and outgoing meridians at sign $e$. If $I,O$
are the two incoming and over character values, the row
coefficients at $i,o,j$ are
$(1,I-1,-O)$ at sign $+1$ and $(O,1-I,-1)$ at sign $-1$.
The boundary to degree zero sends each meridian to its
character value minus one. Its rank is one for these characters.
The calculation uses the two actual drilled-link presentations.
[Fox, *Free Differential Calculus II*, §7](https://www.maths.ed.ac.uk/~v1ranick/papers/fox2.pdf#page=16) ·
[Wirtinger presentation, Przytycki, Theorem 3.9](https://arxiv.org/pdf/math/0608172#page=17)

This finite homology test leaves the rim-retaining marked
annulus undecided. The pair replay deletes all spectators
other than $m$. The character comparison retains the rim as a
third component. No move has been carried on the signed postband
chart. Clearance of the prescribed band, both cut faces, the
dotted daughters including the rails, and both saddle curves
requires a relative support comparison on the actual chart.

Run `python3 -B replay.py | cmp - receipt.json` from this directory.
