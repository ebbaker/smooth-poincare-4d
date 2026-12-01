# Independent SSR-E03co cyclic-cover replay

30 November 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex on `31ec30b9b93e`. Bounded E request specifies
gpt-6.2-sol/ultra. Exact serving telemetry is unavailable. Use the
oriented smooth regular three-sphere and the inherited printed arrows
of the 128-crossing signed #75 chart. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_DOT_COVER_20261130.md) · [Full signed input](../row1_lower_strip/receipt.json)

**The Laurent linking polynomial is $t-t^{-1}$ up to a deck shift.**
No smooth spanning disk for this $U_2$ can miss $U_1$ and have
exactly two transverse trefoil intersections. On the exhibited
carried disk, the two opposite-face linking numbers are $+1$ for
the negative-face dot arc 2 to 3 and $-1$ for the complementary
positive-face arc 3 to 2, with their respective opposing trefoil
arcs oriented below.

## Word and linking coefficients

The two dot cycles visit 50 and 40 distinct crossing labels
respectively. The label sets are disjoint. Each dot therefore
projects as a Jordan curve, and the $U_1,U_2$ subdiagram is
crossing-free. Its Wirtinger presentation has two free meridians
$a,b$, for $U_1,U_2$ respectively. Both use the printed orientations
and base paths from a common high level. A passed overstrand makes
no contribution if $m$ lies above it. If $m$ passes below one of
the dots, the sweep back to the high level gives its meridian to
the exponent of the signed crossing. At an oriented positive
crossing take the overstrand along $+y$ and the understrand along
$-x$. A swept underpass turns clockwise in the $(x,z)$ plane,
the positive meridian about $+y$. Reversing either arrow reverses
the turn. The two dots have no undercrossings of their own in the
dot complement, so each of their overstrands uses the same based
meridian as the rest of that component. [Signed passage convention](../row1_dot_twist_check/README.md#signed-word-and-matrix-check)

Read from before the raw $m$ entry `2.1`. Of 30 underpasses, the
18 letters in $b$ determine the running level and return it to
zero. The 12 letters in $a$ contribute as follows. Each entry is the
trefoil's incoming dart with the recorded sign. The full cyclic
order, including the $b$ visits, is in the receipt. [Exact word](receipt.json)

| Level | Positive $a$ visits | Negative $a$ visits | Coefficient |
| ---: | --- | --- | ---: |
| $-1$ | | `135.0` | $-1$ |
| $0$ | `100.0`, `133.2` | `123.0`, `99.0` | $0$ |
| $1$ | `65.0`, `5.0`, `56.2`, `125.2` | `131.0`, `66.0`, `55.2` | $1$ |

In the infinite cyclic cover of the exterior of $U_2$, the exponent
sum in $b$ records the oriented sheet displacement. As that sum is
zero, the trefoil lifts to a closed circle. A lifted $a$ letter
links the lift of $U_1$ at the current level with sign equal to its
exponent. Algebraically this letter contributes
$b^j a^{\pm1} b^{-j}$ when the current level is $j$. Geometrically
the lifted meridian disk meets just the indicated lift of $U_1$.
The paths for the $b$ letters cancel after rewriting the word this
way. Thus the coefficient $c_j$ is the linking of the chosen
trefoil lift with the $j$th deck translate of the chosen lift of
$U_1$. Both lifts can be relabeled, multiplying the polynomial by
a power of $t$. The convention takes a positive passage across a
disk oriented by $U_2$ to raise the level.

## Bound for disks clearing the dot

For an arbitrary smooth spanning disk for $U_2$, trim a boundary
collar in the exterior and cut along a bicollar of the remaining
proper disk. The cut pieces of the exterior cover are chambers
$B_j$ with $D_j$ between $B_{j-1}$ on the negative side and $B_j$ on
the positive side. A rounded product neighborhood of the full
disk is a ball. Mayer–Vietoris along its boundary gives trivial
first homology for its complement. Cutting the exterior gives
this complement with collars. Copies of the cut
exterior glued in order give the cyclic cover since crossing a
face counts the oriented intersection with the disk.

If the disk misses $U_1$, each lift of $U_1$ lies in one chamber
and its translate occupies the correspondingly translated chamber.
If the disk meets $m$ exactly twice, the signs must be opposite
because $\operatorname{lk}(U_2,m)=0$. A lifted $m$ then occupies
just two adjacent chambers. In every other chamber the $U_1$
lift bounds a singular two-chain in its interior, disjoint from
the trefoil lift, so its linking coefficient is zero. Hence the
support can have span at most one. The measured span two excludes
this case. Zero intersections would use only one chamber, so by
parity any such disk disjoint from $U_1$ would need at least four
trefoil passages.

## Marked cuts and both opposite faces

On the actual carried disk orient the two $U_1$ arcs $2^-\to3^+$
on the negative face and $3^+\to2^-$ on the positive face. The
positive-face arc uses the late $U_1$ rail. The trefoil arcs are
$5^-\to6^+$ on the negative face and $6^+\to5^-$ on the positive
face. Fix the trefoil lift whose two passages are on $D_0$. It
occupies $B_{-1}$ and $B_0$. A dot lift whose passages are on
$D_n$ occupies $B_{n-1}$ and $B_n$. Consequently the support,
when indexed by the dot's interface, is contained in $\{-1,0,1\}$.
The computed span two forces the minimum to align with $-1$ and
the maximum with $+1$. No sign reversal enters this alignment.
[Marked punctures](../row1_lower_strip/receipt.json) · [Carried disk](../../../notes/codex/SSR_B03_LOWER_STRIP_DISK_20261130.md)

For either nonzero translate, split each closed lift at its own
interface. Close the two arcs of that lift by opposite copies
of a connector on its interface, so the added one-chains cancel.
Those two interfaces are distinct. The connectors can be pushed
slightly into their chambers without meeting the other component.
Linking is bilinear on these cycle sums. All pairs of curves in
different chambers give zero by the chamber homology argument.
The only shared chamber at $n=+1$ contains the negative-face
dot arc 2 to 3 and the positive-face trefoil arc 6 to 5. Closing
them on the two disjoint faces yields linking $+1$, the
coefficient at $+1$. At $n=-1$ the shared chamber contains the
positive-face dot arc 3 to 2 and the negative-face trefoil arc
5 to 6. Their opposite-face closures give linking $-1$. Changing
either connector in its own face changes the cycle by a boundary
on that face, disjoint from the opposite closure. This calculation
therefore gives both signed face obstructions without choosing
projected connectors through the joining strip.

The face integers concern bigons whose interiors lie in the cut
chamber and miss the opposite trefoil arc. The span bound also
applies to a changed spanning disk for the same sublink that
clears $U_1$ while retaining two trefoil passages. The exhibited
full link has counts $(2,2,2,1,0)$ on
$(U_0,U_1,m,\gamma_u,\gamma_\ell)$. Its framings are
$m(+3),\gamma_u(0),\gamma_\ell(0)$ and its handle inventory is
$(1,3,3,0,1)$ including the closing 4-handle. The cover uses
the fixed $U_1,U_2,m$ sublink. A changed sublink or an increase
in trefoil passages needs its own comparison. [Six-component placement](../row1_lower_access/receipt.json)

Run `python3 -B replay.py | cmp - receipt.json` from this directory.
The standard-library replay checks the frozen hashes and reconstructs
the word and lift coefficients from the raw cyclic orders.
