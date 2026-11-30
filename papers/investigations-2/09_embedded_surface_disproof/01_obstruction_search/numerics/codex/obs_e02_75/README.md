# OBS-E02 return for signed friend #75

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Bounded E packet under frozen revision 1. The helper
was dispatched as gpt-6.2-sol/ultra. Serving telemetry beyond dispatch
settings is unavailable. Repository input commit
`4ff25d1426b5e47859ffed4a75c835107af7b7fd`.
[Frozen request](../../../../research-progress/handoffs/REQUEST_SIGNED_75_20261130.md)

The independent KnotJob replay found a torsion grading error in the first
interpretation of the khoca receipt. The corrected translation below
matches the independent replay in every bidegree. The original interpretation
is preserved with its raw outputs.
[Initial interpretation](INITIAL_INTERPRETATION.md) · [Independent KnotJob receipt](../obs_e05_75/independent/results.json)

For the smooth oriented knot $K$ on the archived 28-crossing diagram, the
even reduced integral Khovanov cohomology is

| $(h,q)$ | $\widetilde{\mathrm{Kh}}^{h,q}(K;\mathbb Z)$ | Use |
| --- | --- | --- |
| $(0,0)$ | $\mathbb Z^8\oplus(\mathbb Z/2)^2$ | Signed criterion and mirror free part |
| $(0,-2)$ | $\mathbb Z^2\oplus(\mathbb Z/2)^3$ | Signed criterion |
| $(0,2)$ | $0$ | Mirror free part |
| $(1,0)$ | $\mathbb Z^2\oplus(\mathbb Z/2)^2$ | Mirror torsion |
| $(1,2)$ | $\mathbb Z^8$ | Mirror torsion test |

The canonical compact-JSON PD SHA-256 is
`c03d1b98efd54dece57d8815309e4e198b3313a4587941e01db22415368dd45b`
and the full source-file SHA-256 is
`1fcdfba66d20db9448d77f86ca28ef456773542c39ce02f7002201ef03f6fb8a`.
The archived numerical comparison identifies the oriented diagram
exterior with the recipient exterior, with peripheral action $-I$.
The original calculation uses the literal PD. The second calculation uses
its own redraw with the signed marking checked in its receipt.
[Archived PD](../../../../numerics/codex/census/gap_1_75_pd.json) · [Signed
comparison](../../../../numerics/codex/census/comparison_1_75.json) ·
[Independent redraw](../obs_e05_75/projection.json)

## Grading correction and exact comparison

In this installation the khoca terminal labels have $h=-t$ on free
summands and $h=1-t$ on torsion, with quantum degree unchanged. The
reduced unknot printed `t^0q^0` and the reduced right-handed trefoil
printed `t^-3q^8 + t^-2q^6 + t^0q^2`. These torsion-free reduced
controls fix the free convention and shift. The distribution's
unreduced right-handed trefoil example prints `t^-2q^7[2]` and
the standard integral trefoil calculation has its cyclic order-two
summand in $(3,7)$. This diagnoses the torsion correction without an
additional backend invocation. [Unknot](unknot.json) · [Right-handed
trefoil](positive_trefoil.json) · [khoca 1.5 distribution
example](https://pypi.org/project/khoca/1.5/) · [Shumakovitch,
Example 1.A and Fig. 1](https://arxiv.org/pdf/1101.5614#page=2)

In the upstream C++ Smith routine, the matrix has column degree
$i+\mathrm{shift}$ and row degree $i+1+\mathrm{shift}$ in the internal
grading. Each nonunit Smith prime-power factor is printed at the row
degree $t=i+1+\mathrm{shift}$. Reversing the complex grades from $t$ to $h$
and transposing the differential carries that Smith factor to degree
$h=1-t$. Equivalently integral duality reverses the free cohomological
degree and sends torsion in degree $t$ to degree $1-t$. This source
inspection uses upstream master. The exact installed-version evidence is
the distribution example and the measured comparison below.
[Upstream Smith routine](https://github.com/LLewark/khoca/blob/master/src/planar_algebra/smith.cpp#L176-L239)
· [Khovanov, §7.3 and Corollary 11](https://arxiv.org/pdf/math/9908171v2#page=43)

The raw API includes signed multiplicity contributions for rank
cancellations. Grouping identical $(t,q,d)$ entries and dropping zero
totals agrees with the full khoca terminal polynomial. After translation,
all 43 nonzero free grades and all 24 nonzero torsion grades agree with
KnotJob, including the multiplicities of all 40 cyclic torsion summands.
Offsets of $-1$, $0$ and $2$ instead of $1$ all yield disagreements.
The comparison parser reads only the saved receipts. In particular,
the first interpretation at $(0,-2)$ missed the three torsion summands
printed by khoca at `t^1q^-2[2]`. [Comparison code](compare_gradings.py)
· [All bidegrees and input hashes](comparison.json)

## Consequences of Schütz’s two-torsion criterion

The inherited ordinary value is $s_{\mathbb F_2}(K)=0$. Theorem 5.8 needs
the two reduced groups in $(0,s)$ and $(0,s-2)$ to have no elements of
order two. These groups both have 2-torsion for $K$. If the theorem
applied, it would force the unreduced even $s_+^{\mathrm{Sq}^1}$ to
ordinary $s_{\mathbb F_2}$ and Proposition 5.5 would also force the
corresponding $r_+$ and reduced $\widetilde s_+$ by contrapositive.
[Schütz, Definition 5.2, Proposition 5.5 and Theorem
5.8](https://arxiv.org/pdf/2202.00445v1#page=15) · [Field
receipt](../../../../numerics/codex/census/gap_1_75_khoca_2.json)

For the mirror, normalize the marked-circle ideal and quotient by
complementary quantum shifts. Multiplication by $X$ identifies them.
The cube pairing then gives the dual based reduced cochain complex with
both degrees reversed. In $(0,q)$ the free rank is that of
$\widetilde{\mathrm{Kh}}^{0,-q}(K;\mathbb Z)$ and the torsion is that of
$\widetilde{\mathrm{Kh}}^{1,-q}(K;\mathbb Z)$. Thus the mirror groups in
$(0,0)$ and $(0,-2)$ are $\mathbb Z^8\oplus(\mathbb Z/2)^2$ and $0$.
With $s_{\mathbb F_2}(\bar K)=0$, the mirror fails the hypothesis at
$(0,0)$. Definition 5.2 uses the mirror’s positive coordinates for the
signed negative coordinates. Theorem 5.8 leaves both sides of the
even $\mathrm{Sq}^1$ test open. [Khovanov, §7.3, Proposition 32 and
Corollary 11](https://arxiv.org/pdf/math/9908171v2#page=43) · [Reduced
convention, Dunfield–Lipshitz–Schütz §2.2](https://arxiv.org/pdf/2312.09114v3#page=6)

## Run receipt

The original exact calculation uses khoca 1.5 over $\mathbb Z[X]/(X^2)$
and reduction root zero. It ran on Darwin arm64 with Python 3.10.0 and
Spherogram 2.4.1, seed 1907, two threads and khoca's default girth
schedule. The process exited 0 in 34.606 seconds with 103,890,944 bytes
peak RSS. The limits were 360 seconds and 2 GiB sampled RSS at 0.1-second
intervals, corroborated by the OS peak RSS. Each control took 0.420
seconds. Their peaks were 97,812,480 and 97,386,496 bytes, respectively.
The installed backend SHA-256 was
`93ac7a7b4f2f64d1cd82fb06741b7cf7a09c6df8dcc670d5e2eb9693bf4594d8`.
Totals were one target attempt and two controls. The correction adds
no new backend runs. [Replay code](reduced_integral.py) · [Signed
receipt and complete terminal output](signed_75.json)
