# OBS-E05 · independent replay of signed friend #75

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance on baseline `4ff25d1426b5`. The lead dispatched
the fixed E packet to `gpt-6.2-sol` / ultra. The serving backend was
not independently verified. The [frozen request, revision 1](../../../../research-progress/handoffs/REQUEST_E03_E05_COORDINATE_75.md)
fixes the redraw, engines, controls, and bounds. The runner and parser were
written separately for this check. The E03 target result was withheld
throughout this calculation and reconciliation.

## Selected even Sq¹ coordinate and reduced integral groups

For the smooth source-signed recipient knot $J$ on the frozen redraw,
KnotJob `-sqe` printed **$(0,0,0,0)$**, so the selected second entry
$s^{\mathrm{Sq}^1}_+(J)$ is **0**. The chartreuse source
`SqOneInvariant.lipSarkize` assembles the tuple in the order
$(r_+,s_+,r_-,s_-)$. This retires the selected coordinate as a sliceness
obstruction on $J$. The disk and the closed gluing remain open.
[Exact terminal output and execution receipts](results.json)
· [Schütz's KnotJob release](https://www.maths.dur.ac.uk/users/dirk.schuetz/knotjob.html)

The `-kr0` output gives the following ordinary even, reduced integral
**cohomology** groups. The unknot generator is in $(0,0)$.

| $(h,q)$ | $J$ | Role |
| --- | --- | --- |
| $(0,0)$ | $\mathbb Z^8\oplus(\mathbb Z/2)^2$ | Signed test and mirror free rank |
| $(0,-2)$ | $\mathbb Z^2\oplus(\mathbb Z/2)^3$ | Signed test |
| $(0,2)$ | $0$ | Mirror free rank |
| $(1,0)$ | $\mathbb Z^2\oplus(\mathbb Z/2)^2$ | Mirror torsion |
| $(1,2)$ | $\mathbb Z^8$ | Mirror torsion |

The released command documentation defines `-kr0` as the reduced even
theory over $\mathbb Z$. In the output path,
`KnotJobCommand.printData` passes `integralKhovHomology(true)` to
`khovanovOutput` with undoubled torsion. The free and torsion routines in
`HomologyInfo` take their degrees directly from `hdeg()` and `qdeg()`.
The receipt preserves the complete free and torsion polynomials.
[Calculation and output parser](replay.py) · [Full receipt](results.json)

## Signed identity from the two fillings

Replay the row-1 decorated two-cusp exterior $Y$ with cusp 0 the original
knot cusp and cusp 1 the drilled cusp. Fill cusp 0 at $(0,1)$.
The raw remaining basis sends the redraw's meridian to $(0,1)$ and its
longitude to $(-1,0)$. Meridional filling of this remaining cusp gives a
closed connected orientable 3-manifold with trivial simplified $\pi_1$
and $H_1=0$, hence $S^3$. Filling at the other slope gives $H_1=\mathbb Z$.
The raw one-cusp comparison has matrix
$\left(\begin{smallmatrix}0&-1\\1&0\end{smallmatrix}\right)$, oriented
with determinant $+1$. It is the unique ordinary-precision isometry
returned both to the freshly filled $Y$ and to the separately archived
one-cusp $X$. Marking $X$ by these two slopes gives matrix $+I$ with the
meridian-preserving extension flag. The marked comparison uses the
source orientation and demonstrates the sign rather than inferring it
from volume or knot names. The isometry check uses floating-point
SnapPy. [Frozen redraw](../projection.json)
· [Shared signed input](../../../../../examples/K13n3162/friend_75/README.md)
· [Recorded maps and volumes](results.json)

## Khoca torsion grading and the mirror

The initial OBS-E02 interpretation used $h=-t$ on both free and torsion
terms, which disagreed with the direct `-kr0` result. Retain the
[original khoca output](../../obs_e02_75/signed_75.json). On every term
of this input the correct cross-program translation after collecting
raw multiplicities is
$$
h=-t\quad\text{for the free part},\qquad
h=1-t\quad\text{for torsion},\qquad q_{\mathrm{KnotJob}}=q_{\mathrm{khoca}}.
$$
Applying it gives identical multiplicities at all 67 nonzero triples
$(h,q,\text{order})$, comprising 43 free entries and 24 torsion entries.
With no extra torsion shift the comparison differs at 32 triples. With
shift $-1$ it differs at 46. For a source convention check independent
of these target polynomials, khoca's documentation displays the
unreduced right trefoil with free exponents $t^{-3}q^9$ and $t^{-2}q^5$
and its unique $\mathbb Z/2$ term at $t^{-2}q^7$. Shumakovitch's
right-trefoil example gives the corresponding free grades $(3,9)$ and
$(2,5)$ and the torsion at $(3,7)$. The shift is the usual integral
duality shift. A two-term summand
$\mathbb Z\xrightarrow{m}\mathbb Z$ with cokernel torsion in degree
$h$ gives cokernel torsion at $1-h$ upon transposing the differential
and reversing indices.
[Khoca documentation, §2.2](https://github.com/LLewark/khoca#22-usage-inside-a-python-session-or-program)
· [Shumakovitch, Example 1.A and Figure 1](https://arxiv.org/pdf/1101.5614#page=2)
· [Comparison code](compare_grading.py) · [Grading receipt](grading_reconciliation.json)

For the based even reduced complex, the pairing for mirror diagrams
identifies the marked-circle quotient with the dual of the marked-circle
ideal, using the complementary normalizing shifts. Multiplication by
$X$ identifies quotient and ideal with those shifts, as seen on every
resolution. Thus the mirror's free rank in $(h,q)$ comes from
$(-h,-q)$ in $J$, and the mirror's torsion comes from $(1-h,-q)$.
The corrected mirror groups are
$$
\widetilde{\mathrm{Kh}}^{0,0}(\bar J;\mathbb Z)
  =\mathbb Z^8\oplus(\mathbb Z/2)^2,\qquad
\widetilde{\mathrm{Kh}}^{0,-2}(\bar J;\mathbb Z)=0 .
$$
With ordinary $s_{\mathbb F_2}=0$, Schütz's Theorem 5.8 requires absence
of 2-torsion in both chosen degrees. Its hypothesis fails in both degrees
for $J$ and in degree $(0,0)$ for $\bar J$. The source definition takes
the negative coordinates for $J$ by negating the positive ones for the
mirror. The all-zero signed tuple therefore also determines the mirror
tuple by duality. The calculation used the original handedness throughout.
[Khovanov, Proposition 32 and Corollary 11](https://arxiv.org/pdf/math/9908171v2#page=43)
· [Reduced complex convention](https://arxiv.org/pdf/2312.09114v3#page=6)
· [Schütz, Definition 5.2 and Theorem 5.8](https://arxiv.org/pdf/2202.00445v1#page=15)

## Reproducibility and controls

The [frozen redraw](../projection.json) has compact-JSON PD SHA-256
`f7dbe63e4c3b1654782697b3db661f3ea1a46ff8ee01a1b9240960de215ab6e5`
and complete file SHA-256
`9aec20535802b362690eadada15d5fcd4e2b77cde924f866c571705145272fb0`.
The archived row-1 and official chartreuse JAR hashes are checked before
calculation. The exact input file for both target invocations adds a
terminal newline to the compact JSON, giving
`b9155346e7be0893b0a67ab97336eb5e1c80c9f2c197f457ca1b82ecc08ae18e`.
The JAR hash is
`b63daf5f689660a276ed37bbca3393cb26fe62e097427cdd599647b874304718`.

| Action | Result | Wall s | Sampled peak RSS MiB |
| --- | --- | ---: | ---: |
| Two-curl unknot from positive braid $\sigma_1\sigma_2$, `-kr0` | $\mathbb Z$ in $(0,0)$ only | 0.384 | 56.31 |
| Right trefoil from positive braid $\sigma_1^3$, `-sqe` | $(2,2,2,2)$ | 0.434 | 55.34 |
| Frozen signed #75, `-kr0` | Integral groups above | 2.054 | 417.77 |
| Frozen signed #75, `-sqe` | $(0,0,0,0)$ | 2.051 | 452.12 |

Each action used a fresh headless Temurin 25.0.5.1+2 JVM, two reported
active processors, a 1536 MiB heap, 240-second wall bound, and 2 GiB RSS
bound sampled with Darwin's `proc_pid_rusage` every 0.05 seconds. The
geometry check used SnapPy 3.1.1 and Spherogram 2.4.1. The first two
wrapper attempts ended on the same unknot control. The sandbox rejected
`/bin/ps` with `PermissionError: [Errno 1] Operation not permitted`, and
the next wrapper could not serialize the SnapPy `Number` type for the
volume. The final wrapper uses the Darwin library call and serializable
float volume diagnostics. Each target mode then ran once. The submitted
PD, arguments, full stdout/stderr, and limits are stored in the receipt.

The E03 and E05 even runs share the official JAR, Java release and
signed knot identity. Their inputs use independently marked
projections and independent driver code. The integral comparison also
uses separate engines, one on each projection. These checks depend on
the recorded oriented filling pair, the SnapPy peripheral comparison,
and the exact stated grading and normalization. [Replay](replay.py)
· [Raw receipts](results.json) · [Cross-engine grading comparison](grading_reconciliation.json)

