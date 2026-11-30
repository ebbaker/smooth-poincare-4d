# OBS-E02 return for signed friend #75

> Historical first interpretation. Its torsion-degree assignments are superseded by the [corrected return](README.md).

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Bounded E calculation under the lead's frozen
revision 1. The helper was dispatched as gpt-6.2-sol/ultra. Serving telemetry
beyond the dispatch settings is unavailable.
Repository input commit `4ff25d1426b5e47859ffed4a75c835107af7b7fd`.
[Frozen request](../../../../research-progress/handoffs/REQUEST_SIGNED_75_20261130.md)

For the smooth oriented knot $K$ on the archived signed 28-crossing PD,
ordinary even reduced integral Khovanov cohomology is

| $(h,q)$ | $\widetilde{\mathrm{Kh}}^{h,q}(K;\mathbb Z)$ | Use |
| --- | --- | --- |
| $(0,0)$ | $\mathbb Z^8\oplus(\mathbb Z/2)^2$ | Signed criterion and mirror free part |
| $(0,-2)$ | $\mathbb Z^2$ | Signed criterion |
| $(0,2)$ | $0$ | Mirror free part |
| $(1,0)$ | $\mathbb Z^2\oplus\mathbb Z/2$ | Mirror torsion |
| $(1,2)$ | $\mathbb Z^8\oplus\mathbb Z/2$ | Mirror torsion |

The archived input has canonical compact-JSON PD SHA-256
`c03d1b98efd54dece57d8815309e4e198b3313a4587941e01db22415368dd45b`
and complete source-file SHA-256
`1fcdfba66d20db9448d77f86ca28ef456773542c39ce02f7002201ef03f6fb8a`.
The numerical comparison records an orientation-preserving PD-to-friend
exterior match with peripheral action $-I$, which reverses both peripheral
basis elements. Calculations here use the literal input PD and inherit that
signed identification. [Archived PD](../../../../numerics/codex/census/gap_1_75_pd.json)
· [Signed comparison](../../../../numerics/codex/census/comparison_1_75.json)
· [Comparison code](../../../../numerics/codex/census/check_candidate.py)

## Normalization and evidence

The reduced unknot with positive one-crossing braid closure gave
$\widetilde{\mathrm{Kh}}^{0,0}(U;\mathbb Z)=\mathbb Z$. The closure of the
positive two-strand braid with three crossings, through the same PD path,
printed `t^-3q^8 + t^-2q^6 + t^0q^2`. Its quantum and cohomological degrees
are $(h,q)=(0,2),(2,6),(3,8)$ in the usual cohomological convention. The
trefoil convention agrees with Bar-Natan's right-handed diagram and
unreduced rational support in §4.1, and its reduced Jones normalization
$q^2+q^6-q^8$. Together the controls give $h=-t$ and the displayed quantum
degree for $q$, with zero reduced quantum shift. [Bar-Natan, Fig. 3 and
§4.1](https://arxiv.org/pdf/math/0201043) · [Unknot](unknot.json) ·
[Right-hand trefoil](positive_trefoil.json)

The replay uses khoca 1.5, its graded integral Frobenius algebra
$\mathbb Z[X]/(X^2)$ with reduction root zero, Spherogram 2.4.1 for the
controls and Python 3.10.0 on Darwin arm64. The computation used the
installed `Calc0` backend's reduced branch. The raw result records
$(t,q,d,m)$ with $d=0$ denoting the free part, $d>0$ a cyclic summand of
order $d$, and signed intermediate contributions $m$. Collecting identical
triples and dropping zero totals agreed with the backend's separately
printed polynomial at all 67 nonzero target triples and all control
triples. The receipt of this single exact backend run on the original
PD contains the full terminal text and raw records. The installed
extension SHA-256 was
`93ac7a7b4f2f64d1cd82fb06741b7cf7a09c6df8dcc670d5e2eb9693bf4594d8`.
[khoca documentation](https://people.math.ethz.ch/~llewark/khoca.php) ·
[Replay](reduced_integral.py) · [Signed receipt](signed_75.json)

The original PD run exited 0 in 34.606 seconds with 103,890,944 bytes peak
worker RSS, below both frozen limits. The worker used seed 1907, two threads
and khoca's default girth schedule. The monitor enforced a 360-second
wall limit and a sampled 2 GiB RSS limit at 0.1-second intervals. The
worker's OS-reported peak RSS checked for a missed transient. Both
controls exited 0 in 0.420 seconds per calculation, with peak RSS
97,812,480 bytes for the unknot and 97,386,496 bytes for the trefoil.
Totals were one target attempt and two controls.

## Consequences of the two-torsion test

The inherited field receipt gives $s_{\mathbb F_2}(K)=0$. Schütz Theorem
5.8 requires both $\widetilde{\mathrm{Kh}}^{0,s}$ and
$\widetilde{\mathrm{Kh}}^{0,s-2}$ to have no elements of order two. It
would force the unreduced even $s^{\mathrm{Sq}^1}_+$ to equal ordinary
$s_{\mathbb F_2}$, and Proposition 5.5 would force the corresponding
$r_+$ and reduced $\widetilde s_+$ by contrapositive. The signed
positive-side test fails its hypothesis at $(0,0)$.
[Schütz, arXiv v1, Definition 5.2, Proposition 5.5 and Theorem
5.8](https://arxiv.org/pdf/2202.00445v1#page=15) ·
[Field receipt](../../../../numerics/codex/census/gap_1_75_khoca_2.json)

For the mirror, use integral duality on the based reduced complex. The
normalized marked-circle ideal and quotient identify by multiplication by
$X$ with the complementary quantum shifts. The Khovanov cube pairing then
gives the dual reduced cochain complex with both degrees reversed.
Consequently $\widetilde{\mathrm{Kh}}^{0,q}(\bar K;\mathbb Z)$ has free
rank that of $\widetilde{\mathrm{Kh}}^{0,-q}(K;\mathbb Z)$ and torsion
isomorphic to that of $\widetilde{\mathrm{Kh}}^{1,-q}(K;\mathbb Z)$.
The calculated groups therefore give
$\widetilde{\mathrm{Kh}}^{0,0}(\bar K;\mathbb Z)
=\mathbb Z^8\oplus\mathbb Z/2$ and
$\widetilde{\mathrm{Kh}}^{0,-2}(\bar K;\mathbb Z)=\mathbb Z/2$.
With $s_{\mathbb F_2}(\bar K)=0$, the mirror positive-side test fails
the hypothesis in both degrees. Definition 5.2 gives the negative-side
coordinates of $K$ from the positive ones of $\bar K$.
[Khovanov, §7.3, Proposition 32 and Corollary 11](https://arxiv.org/pdf/math/9908171v2#page=43)
· [Reduced convention, Dunfield–Lipshitz–Schütz §2.2](https://arxiv.org/pdf/2312.09114v3#page=6)

Theorem 5.8 leaves the signed even $\mathrm{Sq}^1$ panel open. The graded
groups provide inputs for a filtered calculation. Coordinate selection
returns to OBS-B01.
