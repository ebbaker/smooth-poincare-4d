# E107 · Independent replay of the fivefold filling obstruction

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex
on `726be8d23549`. Bounded dispatch requested
`gpt-6.2-sol`/ultra; actual serving settings unavailable. The input is
the smooth oriented regular three-sphere of signed positive #75 with
the row-1 nested corner-13 B 128-crossing chart and its printed curve
arrows. Write \(R=U_2\) and orient each disk by \(R\).
The ordinary-precision qualification of the signed exterior
identification is inherited. [Signed raw chart](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json)

Any smooth embedded rim disk clearing \(U_1\) and \(\gamma_\ell\)
has at least nine transverse spectator hits. With exactly one
upper hit it needs at least four \(U_0\) hits, with arbitrary trefoil
count. At four trefoil and one upper hit, it must meet the
\(U_0\) lift at sheet 4 modulo five. The disk and all measurements
refer to the fixed six-link embedding. [Primary witnesses](../numerics/e104_fivefold.json) ·
[Enlarged fillings](../numerics/e109_enlarged_fills.json) ·
[Seven-hit and sheet-4 fillings](../numerics/e112_seven_hits.json) ·
[Independent verifier and outputs](../numerics/e107_fivefold.py) ·
[Replay receipt](../numerics/e107_fivefold_replay.json)

## Why the tested fillings are necessary

Use the degree-five unbranched cyclic cover of the exterior
associated to the positive \(U_1\) meridian. The marked zero
basings on \(U_0,R,m,\gamma_u\) are high just after raw
undercrossings 52, 2, 123 and 39. Each has degree zero about
\(U_1\). The lower saddle has degree \(+1\), hence one connected
lift with degree five over the lower core. The tested exterior
retains this whole lower lift, the axis tube and all rim tubes.
The disk lifts because it is simply connected and misses
\(U_1\). Take its lift with boundary \(R_0\). Trimming its
outer collar gives the marked preferred longitude on the rim
torus. For any set of spectator lifts containing all its hits,
restore the solid tori over just those lifts. The resulting
manifold contains the lifted trimmed disk with outer
longitude. The disk remains disjoint from the tubes of all
retained curves when the neighborhoods are taken sufficiently
small. Thus the marked longitude of \(R_0\) must be nullhomotopic
in this filled exterior. Each restored normal meridian is
killed, by van Kampen along the boundary torus.

For each degree-zero spectator, read oriented underpasses
beneath the axis beginning at its high zero basing. A signed
axis underpass adds its sign to the running sheet. An underpass
beneath the rim at level \(j\) by the zero lift gives its sign
as a linking contribution between that lift and \(R_j\).
Translating to \(R_0\) puts the spectator on sheet \(-j\).
I recovered zero \(U_0\) coefficients at every sheet and the
single upper coefficient \(-1\) on \((\gamma_u)_0\). These
coefficients can also be obtained by rewriting a rim-meridian
event as \(a^j b^{\pm1}a^{-j}\) before abelianizing the lifted
rim meridians, with \(a,b\) the positive meridians of \(U_1,R\).
They remain the signed intersections of the lifted disk
after reduction modulo five. A single upper passage is thus
on sheet zero and negative. The two \(U_0\) passages, when
there are exactly two, have canceling signs on the same
sheet. With zero passages, filling any one \(U_0\) lift is
still allowed. These conclusions are independent of the
trefoil count.

For the bounded four-trefoil comparison I also checked the
raw 30-letter trefoil word on the two-dot unlink, giving
\(b^{-1}a^{-1}b a b a b^{-1}a^{-1}\) cyclically. Cutting the
two-dot exterior along a spanning disk for \(R\) missing
\(U_1\) gives the unknot exterior of \(U_1\) with a ball
removed, up to collars. The cut piece's meridian and the
meridian crossing the disk give an adapted basis. To compare
with the printed basis, first conjugate to align its first
generator with \(a\). Its second generator is \(g b g^{-1}\).
After removing an initial power of \(a\) by common conjugation
and a terminal power of \(b\) from \(g\), a nonempty reduced
\(g\) starts in the \(b\) factor and ends in the \(a\) factor.
In that case every reduced alternating word using
\(g b g^{-1}\) retains an \(a\) syllable and cannot represent
\(b\), contradicting the basis property. Consequently the
two cyclic words agree up to cyclic rotation. Every
\(b^{\pm1}\) in the adapted word is one disk traversal.
At four passages none can cancel. The displayed reduced
word has signed events at levels \(0,-1,0,1\), with signs
\(-,+,+,-\), up to a common shift. The exact linking ledger
for \(R_0\) has \(-1\) on \(m_{-1}\) and \(+1\) on
\(m_1\). This fixes the shift and places all four hits on
the three marked trefoil lifts \(m_{-1},m_0,m_1\).
[Earlier phase comparison](../notes/E99_DIRECT_DISK.md)

## Replay directly from the 512 darts

I used the frozen permutation digits as data and rebuilt
the presentation without importing the producer's code.
I paired both occurrences of each PD edge label, traversed
each printed raw cycle with opposite slots joined through
the crossing and recovered its sign using the independent
arrow directions at slots 0 and 1. The reconstructed
crossing signs agree in all 128 rows. The Wirtinger
generator for an arc is named by its starting undercrossing.
At each crossing I reconstructed the incoming, outgoing
and over-arc generators from the raw visits. For sign
\(e\) the relator is
\[
 g_{\mathrm{over}}^{-e}g_{\mathrm{in}}g_{\mathrm{over}}^e
 g_{\mathrm{out}}^{-1}.
\]
A positive axis generator advances the sheet by one.
A negative generator is the inverse of the positive edge
starting at the advanced coordinate in the negative
direction. This gives 640 lifted relators. Collapsing the
four edges of the axis arc after crossing 17 between
successive sheets 0 through 4 gives a presentation with one
basepoint. All four tree images are the identity in each
witness. For each killed lift I assigned its meridian
edges by adding the running sheet phase to its marked lift
index. All such images are the identity too. In particular
there are 188 killed edges per physical E104 case
\((14+156+18)\). A physical E109 singleton case filling all
trefoil lifts has 292 killed edges \((14+260+18)\).
[Wirtinger relation, Przytycki §3](https://arxiv.org/pdf/math/0608172#page=17) ·
[Tree and gluing presentations, Hatcher §1.2](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf)

The rim has 40 visits with distinct labels, so its signed
underpass word with the high basing after 2 gives the
preferred longitude without a self-writhe correction.
The raw word has 13 signed over-arc letters and closes on
sheet zero. I evaluated every lifted relator and the
longitude by composition of permutations of
\(\{0,1,2\}\). Write \(t\) in the table when the image is
\(x\mapsto x+t\pmod 3\). Each tested row satisfies all
lifted relators and each listed meridian filling.

| Filled \(U_0\) sheet | E104, fill \(m_{-1},m_0,m_1\) | E109, fill every trefoil lift |
| ---: | ---: | ---: |
| 0 | 1 | 2 |
| 1 | 2 | 1 |
| 2 | 1 | 2 |
| 3 | 2 | 1 |
| 4 | 2 | 1 |

The separate E104 control with \(U_0\) sheet 0 and only
\(m_{-1},m_1\) filled gives translation 1. Filling two
\(U_0\) lifts and the three target trefoil lifts gives
nonidentity witnesses for all pairs except \(\{0,4\}\).
With every trefoil lift filled the two-sheet certificates
cover \(\{0,1\},\{0,2\},\{1,2\},\{3,4\}\).
The statements about pairs describe the tested witnesses.
In particular \(\{0,4\}\) remains unexcluded by the
three-trefoil-lift test.

## The remaining seven-hit pattern

The enlarged singleton cases contradict any disk with zero
or two \(U_0\) passages and one upper passage clearing
\(U_1,\gamma_\ell\), proving the four-hit bound on \(U_0\)
for that upper count. The \(U_0\) and trefoil counts are
even because their ordinary signed linking sums vanish.
The upper count is odd and at least one by its signed sum
\(-1\). The trefoil count is at least four by the cyclic
word. To have at most seven hits, a disk with three or
more upper passages would therefore need exactly four
trefoil passages, three upper passages and zero \(U_0\)
passages. At three upper hits their support is contained
in \(\{0,j\}\) for some \(j\) modulo five. One negative
hit is compulsory on sheet zero, and the other two have
opposite signs on one common sheet because each nonzero
sheet has signed coefficient zero.

E112 fills the three required trefoil lifts and independently
tests all five upper filling sets, retaining every \(U_0\)
lift. In the order \(\{0\},\{0,1\},\{0,2\},\{0,3\},\{0,4\}\),
the verified translations are \(1,1,2,1,2\). Together with the
one-upper cases this excludes at most seven hits. The total
is odd, so its lower bound is nine.

E112 also tests the three required trefoil lifts and upper
sheet zero with \(U_0\) sheets \(0,1,2,3\) all filled.
Its translation is 2. This forces a \(U_0\) hit on
sheet 4 when the trefoil and upper counts are four and one.
If \(U_0\) has just four hits at these counts, the
vanishing signed \(U_0\) coefficients allow at most two
sheets. The singleton and pair tests force \(\{0,4\}\),
with an opposite pair on each. The obstructions already
hold in the unmarked full six-component complement and
apply when both rails and the named point and seam data
are prescribed.

From the investigation directory, run
`python3 -B numerics/e107_fivefold.py | cmp - numerics/e107_fivefold_replay.json`.
The verifier reads only the frozen chart and the three
permutation tables. I replayed all 30 cases, including
19,200 lifted relator evaluations.
