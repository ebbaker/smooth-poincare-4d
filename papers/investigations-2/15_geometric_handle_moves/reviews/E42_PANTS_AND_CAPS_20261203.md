# E42 · The exterior pants and the three capped disks

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Frozen E42 at `fd274ac32958007de87788c1a8a3aaa609b6adc0`. Requested routing was GPT‑6.2 Sol/ultra. This helper inherited the parent configuration, and the actual serving variant, effort and tier are unavailable. SHA-256 prefixes of the assignment and E24, E28 and E29 are `86a5f67c2c0e`, `6bb228096742`, `09feaafda31e` and `bd92fdb8193a`, respectively. Work on the oriented smooth native old level \(Y\), with the two collared balls \(K,J\) and the E24 sewing chart fixed. [E42 assignment](../research-progress/handoffs/B09_B10_RELATIVE_BRAID_AND_COLLAR_20261203.md) · [E24 fiber](E24_STABILIZATION_FIBER_20261202.md) · [E28 caps](E28_THREE_DISK_ENDPOINT_REPLAY_20261202.md) · [E29 ball support](E29_LOCALIZED_MINIMUM_20261202.md)

For arbitrary \(d\) in the E24 stabilization fiber, the total capped count is the actual count on \(d(T)\) plus the cap count minus the pants count. That difference is even and consists of the same excess in each sign. A capped singleton still forces a ball-supported representative of \(\kappa\). If \(N=\#(C_3\cap d(T))\le7\) and \(\kappa\) has no ball-supported representative, the caps must exceed the pants by at least \(9-N\) points in total. The separation of the cap and pants interiors gives no upper bound on that excess.

## The relative orientations and exact ledger

Write \(C=C_3\), \(W=\overline{Y\setminus P}\), and use the thin native plumbing of E28. The actual \(T\) decomposes into the three normal disks \(D_i\subset P\) and the entire exterior pair of pants \(\Pi\subset W\). Give these four pieces the orientations inherited from \(T\). Choose disjoint standard complementary cap disks \(E_i\subset W\) with boundary \(\partial E_i=-\partial D_i\), so the closed fiber \(F_i=D_i\cup E_i\) has class \(\epsilon_i[A]\) where \((\epsilon_1,\epsilon_2,\epsilon_3)=(+1,+1,-1)\). The negative cap has the orientation dictated by \(T\)'s negative disk. The oriented pants boundary is
\[
 \partial\Pi=-\sum_i\partial D_i=\sum_i\partial E_i.
\]
Hence \(\Pi-\sum_i E_i\) is a closed chain in the standard complementary four-ball. It is zero in its second homology, also if the interiors of the two marked balls are removed. This argument works for intersecting interiors and does not require disjointness between caps and pants.

Take \(d\in\sigma^{-1}(\kappa)\). Use \(C\) transverse to the image pieces and avoiding the transported boundary circles. Equivalently these are conditions on the actual \(d^{-1}(C)\) in the original product charts. A sufficiently small generic relative perturbation arranges the conditions, retaining the actual \(N\) if \(C\pitchfork d(T)\) was already transverse. Use \(a_i,b_i,p\) for the unsigned counts against \(d(D_i),d(E_i),d(\Pi)\) and \(\alpha_i,\beta_i,\pi\) for their signed sums. Since \(d_*=1\) on \(H_2(Y)\), and by the oriented chain in \(W\),
\[
 N=\sum_i a_i+p,\qquad
 \alpha_i+\beta_i=\epsilon_i,\qquad
 \pi=\sum_i\beta_i,\qquad
 \sum_i\alpha_i+\pi=1 .
\]
Each unsigned number is at least the absolute value of its signed sum and has the same parity. In particular \(f_i=a_i+b_i=\#(C\cap d(F_i))\) is positive odd, and \(N\) is positive odd. Let \(\Delta=\sum_i b_i-p\), which can have either sign. The exact consequences in the two signs are
\[
 \sum_i f_i=N+\Delta,\qquad
 \sum_i b_i^+-p^+=\sum_i b_i^--p^-=\frac{\Delta}{2},\qquad
 \sum_i f_i^\pm=N^\pm+\frac{\Delta}{2}.
\]
Here plus and minus superscripts count points individually. In particular \(\Delta\) is even, \(p\ge|\sum_i\beta_i|\), and \(\Delta\le 2\min(\sum_i b_i^+,\sum_i b_i^-)\). The signs and the unsigned counts of the individual cap disks are distinct data. Simply replacing \(\Pi\) with the three \(E_i\) in the unsigned count omits \(\Delta\).

## Singletons and the low-count cases

If a capped \(d(F_i)\) has a singleton on \(C\), orient it positively with class \([A]\). It has the literal common geometric dual \(C\) with \(A\). The two spheres are homotopic in the simply connected old level, also with the two balls deleted. Align the crossing germs and use Gabai's relative light-bulb theorem. Because \(F_i\) is isotopic to \(A\), this gives \(d(A)\) isotopic to \(A\). The E28/E29 argument applies without a support assumption on \(d\). Postcompose first to fix \(A\), then compare the image of \(C\) to \(C\) using their common dual \(A\), and straighten the ordered product germs. The complementary ball of the thin standard plumbing is standard. The resulting closed class is represented by support in this ball, which can be shrunk and moved to a small ball away from both marked balls and the sheets. The twice-marked capping discrepancy is the order-two kernel, killed by \(\sigma\). Thus \(\kappa\) is represented by a map supported in an interior coordinate four-ball of the stabilized cut. Conversely such support for \(\kappa\) can be moved into the old chart off the caps and \(C,T,A\), so some representative has all three capped counts one and actual list \(+,+,-\). This is an existence converse about representatives in the fiber. [Gabai, Theorem 1.2](https://web.math.princeton.edu/facultypapers/Gabai/Light.Bulb.pdf#page=1) · [E28 and the two-mark support issue](E28_THREE_DISK_ENDPOINT_REPLAY_20261202.md#converse-and-the-precise-support-conclusion) · [Giansiracusa, Propositions 3.1 and 3.7](https://arxiv.org/pdf/math/0510599#page=11)

If \(\kappa\) has no such ball-supported representative, every \(f_i\ge3\). Consequently \(b_i\ge \max(3-a_i,|\epsilon_i-\alpha_i|)\), with its prescribed parity, and \(\Delta\ge9-N\). The possibilities for small counts obey the following necessary bounds.

| Actual count \(N\) | Least algebraically allowed \(\Delta\) if all \(f_i\ge3\) | Excess per sign in the caps at equality |
| --- | --- | --- |
| 7 | 2 | 1 |
| 5 | 4 | 2 |
| 3 | 6 | 3 |
| 1 | 8 | 4 |

At equality all three \(f_i\) are exactly three. The first two then each have two positive and one negative point, and the negative fiber has one positive and two negative points. For example, if \(p=0\), \(N=7\), and \(\Delta=2\), the two cap points have opposite signs. They either lie on one cap, giving disk counts \(1,3,3\) up to order, or lie on two caps, giving \(2,2,3\). In the former placement the disk singleton acquires two extra capped points. The \(\Delta=0\) case, and in fact \(N+\Delta\le7\), forces a capped singleton. The table for \(N=1\) is an arithmetic implication, without a non-ball-supported example.

## Alternative shallow caps and a local sharpness check

Literal product caps and \(\Pi\) can agree on their small vertical seam collars. They need not have disjoint interiors in those fixed coordinates. There is a changed standard cap choice with interiors disjoint from the actual pants. The three boundary circles in \(\partial W\) lie on the face \(D_x^c\times\partial D_y^c\) at the three distinct basepoints \(x_i\). Disjoint arcs from \(x_i\) to distinct points of \(\partial D_x^c\) give disjoint spanning disks for these circles in the boundary, by taking the circular annulus over each arc and its disk on the other face. Push these disks into a shallow collar. Smooth gluing to \(D_i\) can be seen in the rounded product chart by using graph caps: over \(y\in D_y^c\) move \(x_i\) a positive distance along its chosen arc for every interior \(y\), starting flat at \(\partial D_y^c\) and ending near the outer side face when \(y\) leaves its boundary collar. In the \(y\)-collar the pants have just the three vertical sheets. Away from that collar the compact pants miss a sufficiently small collar of the outer side face. These graphs therefore avoid the pants in their interiors. The graphs interpolate to the coordinate caps through disjoint graphs, fixing the boundary. This can be done before rounding the product corners, with the collar construction transported to the smooth rounding. As in E28 the two fixed ball charts can be placed in model coordinates off the finite three-dimensional sweeps. Such a coordinate choice leaves the actual marked balls and exterior sewing unchanged. If an entire already shared seam germ must be kept, instead retain a thinner common collar and separate the cap interiors outside it. A new cap choice requires a new geometric count.

Even with cap and pants interiors separated, the sharp numerical patterns for \(N=3,5,7\) occur on representatives of the identity component. Begin with the identity, for which each \(D_i\) has one point of sign \(\epsilon_i\) and each cap and the pants have zero. For each \(i\) choose either \(D_i\) or \(E_i\) to receive one ordinary local finger across \(C\) away from all seams. Realize the finger by an ambient postcomposition supported on a small clean guide to a regular patch of \(C\). The guides and patches can avoid all other pieces and both balls by general position and thinning. Each finger adds one point of each sign to its own piece, so every capped count is three, \(p=0\), and using zero, one or two disk fingers gives \((N,\Delta)=(3,6),(5,4),(7,2)\), respectively. A cap-only finger increases \(\Delta\) by two without changing \(d(T)\). A pants-only finger increases \(N\) by two and decreases \(\Delta\) by two. These operations exhibit why cap/pants disjointness gives no bound on the excess even within a fixed relative component.

The capped fibers and their images all pair zero with \(d(T),T,A\), since their classes are \(\pm[A]\) and \(d_*=1\). Nor is a new dual obtained by capping the exterior pants. With disjoint interiors this gluing can be rounded to a sphere in the ball, with class zero in \(Y\). The common dual \(C\) to a transported capped fiber and \(A\) follows from an actual capped singleton. The pants ledger does not produce such a singleton from a total \(\le7\) alone.
