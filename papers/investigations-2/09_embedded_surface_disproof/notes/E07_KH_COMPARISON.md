# E07 · Khovanov obstruction to both Kinoshita–Terasaka midpoints

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance.
Actual serving model and effort unavailable. Baseline `fe5ddadc2805`.
[Frozen execution request](../research-progress/handoffs/REQUEST_THICK_MIDPOINT_20261129.md) ·
[Computation](../numerics/e07_kh_comparison.py) · [Result record](../numerics/e07_kh_comparison.json)

Let \(K\) be the literal first single-knot PD in [WEX E08](../../07_counterexample_tests/01_examples/notes/E08_SIGNED_INPUT.md).
Neither chirality of the Kinoshita–Terasaka knot can be the midpoint of an
oriented embedded \(BBMSX\) disk movie for \(K\) in the standard four-ball.
The Khovanov Euler coefficients at \(j=-13,13\) force nonzero rational
unreduced homology of \(K\) in both quantum degrees. The Knot Atlas hand
of \(11n42\) lacks \(j=13\) and its mirror lacks \(j=-13\).

## Direction and permissible comparison

The upper part of a proposed \(BBMSX\) disk movie runs from an oriented
midpoint knot \(J\) to the oriented boundary \(K\), with one split saddle
and one maximum. It is connected with two knot boundary components
and Euler characteristic zero, hence an annulus. Reverse time in the
fixed oriented \(S^3\) level chart. The reversed annulus goes from \(K\)
to \(J\), with one index-zero event and one index-one event. Thus it is a
ribbon concordance in the sense of Levine–Zemke, p. 1. Time reversal keeps
the spatial levels fixed. Reversing the knot orientation keeps its
crossing signs. [Levine–Zemke, arXiv:1903.01546v2, pp. 1–2](https://arxiv.org/pdf/1903.01546)

Theorem 1 gives a split injection on unreduced Khovanov homology in each
bidegree \((i,j)\). The authors allow coefficients in any ring. Use
\(\mathbb Q\), and write \(R_L(j)=\sum_i\dim_{\mathbb Q}Kh^{i,j}(L;\mathbb Q)\)
and \(\chi_L(q)=\sum_{i,j}(-1)^i q^j\dim_{\mathbb Q}Kh^{i,j}(L;\mathbb Q)\).
In each fixed quantum degree a necessary condition for this ribbon
concordance is

$$
\bigl|[q^j]\chi_K(q)\bigr| \ \le\ R_K(j)\ \le\ R_J(j).
$$

The left inequality uses the alternating Euler sum. The right inequality
uses the bigraded injection. Each exclusion below compares a lower bound
on a source homology rank with the target's actual homology rank.
[Levine–Zemke, grading statement on p. 1 and Theorem 1 on p. 2](https://arxiv.org/pdf/1903.01546)

The candidate names denote the literal Atlas PD and its reflected PD.
Giller calls the dotted-band knot \(KT\) in Figure 21. The two tests cover
the choice of chirality of that knot as a midpoint. [Giller, 1982, Figure 21 and remarks, p. 101](https://people.dm.unipi.it/frigerio/files/giller.pdf#page=27) ·
[Knot Atlas \(11n42\), revision 110869, quick notes and PD](https://katlas.org/index.php?title=K11n42&oldid=110869)

## Signed convention and exact computation

The first WEX PD has compact ASCII JSON SHA-256
`f8102835b2008bc535970e1ac34a868333d2ce338bed21b364bc0ac1c13e5348`.
Start each tuple \((a,b,c,d)\) at the incoming under-edge and read
counterclockwise. Arc labels follow the knot orientation. In this convention
the crossing is negative when the oriented overpass goes from \(b\) to
\(d\). For \(K\) this gives \((n_+,n_-)=(7,9)\) and writhe \(w=-2\).
Reflection sends \((a,b,c,d)\) to \((a,d,c,b)\). The Atlas trefoil has
three negative crossings with these rules.
[Knot Atlas PD convention](https://katlas.org/wiki/Planar_Diagrams) ·
[Knot Atlas Jones computation and trefoil writhe](https://katlas.org/index.php?title=The_Jones_Polynomial&oldid=1719525)

Use \(0=(a,b)(c,d)\) and \(1=(a,d)(b,c)\), respectively weighted \(A^{-1}\)
and \(A\) in the bracket. For every bit vector \(s\) of length \(n\), union
the paired arc labels and let \(k(s)\) count the resulting circles. The
bracket normalized to give the single circle value \(1\) is

$$
B(A)=\sum_{s} A^{2|s|-n}(-A^2-A^{-2})^{k(s)-1}.
$$

The packet computes \(\chi(q)=(q+q^{-1})(-A^3)^w B(A)\big|_{A^2=q}\).
The ordinary Jones variable is \(q^2\) in this formula. The independent
expansion of the Euler sum uses
\(i=|s|-n_-\) and \(j=|s|+n_+-2n_-+\deg v\), where each circle factor
has basis degrees \(+1,-1\). Its coefficients agree with the bracket
evaluation. The JSON includes the \(65{,}536\)-state tally for \(K\),
grouped by \((|s|,k(s))\), as well as the reduced bracket and Jones
coefficients. [Bar-Natan, 2002, §§2 and 3.1](https://arxiv.org/pdf/math/0201043)

For each candidate PD, the rational cube independently computes homology.
On a merge use multiplication in \(V=\mathbb Q[x]/(x^2)\), with \(1,x\)
in degrees \(+1,-1\). On a split use
\(\Delta(1)=1\otimes x+x\otimes 1\) and \(\Delta(x)=x\otimes x\).
For a \(0\)-to-\(1\) edge at crossing \(p\) multiply the saddle map by
\((-1)^{\sum_{r<p}s_r}\). For every generator the program checks \(d^2=0\)
and verifies that each nonzero edge map has grading change \((1,0)\).
In each \((i,j)\) block it uses sparse integer elimination with rationally
invertible rescalings, so the ranks are over \(\mathbb Q\). From these it
subtracts both adjacent differential ranks from the chain group dimension.
Each hand has \(2{,}048\) states, \(23{,}118\) generators in 80 bidegree
blocks, and total rational homology rank 34. The nonzero ranks of the
Atlas hand equal the free ranks in that page's integral Khovanov table.
[Bar-Natan, 2002, §3.2](https://arxiv.org/pdf/math/0201043#page=6) ·
[Knot Atlas \(11n42\), Khovanov tables](https://katlas.org/index.php?title=K11n42&oldid=110869#Khovanov_Homology)

The unknot control produces \(Kh^{0,-1}=Kh^{0,1}=\mathbb Q\) and
\(\chi=q^{-1}+q\). The literal Atlas trefoil PD produces rank one at
\((-3,-9),(-2,-5),(0,-3),(0,-1)\) and Euler polynomial
\(-q^{-9}+q^{-5}+q^{-3}+q^{-1}\). These are the Atlas trefoil entries.
Computing again on the reflected trefoil and \(11n42\) PDs gives the
reflection \((i,j)\mapsto(-i,-j)\) of the corresponding ranks.
[Knot Atlas \(3_1\), PD and Khovanov table](https://katlas.org/wiki/3_1)

## Degree comparisons

All nonzero coefficients of the source Euler polynomial are in the second
column. Both rank columns give the sums over homological degree. A bold
entry is a strict deficit in the target rank.

| \(j\) | \([q^j]\chi_K\) | \(R_{11n42}(j)\) | \(R_{\overline{11n42}}(j)\) |
| ---: | ---: | ---: | ---: |
| \(-13\) | 1 | 1 | **0** |
| \(-11\) | \(-2\) | **1** | **0** |
| \(-9\) | 2 | 2 | **1** |
| \(-7\) | \(-1\) | 4 | 1 |
| \(-5\) | \(-1\) | 3 | 2 |
| \(-3\) | 2 | 5 | 4 |
| \(-1\) | \(-2\) | 6 | 4 |
| 1 | 4 | 4 | 6 |
| 3 | \(-2\) | 4 | 5 |
| 5 | 1 | 2 | 3 |
| 7 | 1 | 1 | 4 |
| 9 | \(-2\) | **1** | 2 |
| 11 | 2 | **0** | **1** |
| 13 | \(-1\) | **0** | 1 |

The full bidegrees for the literal \(11n42\) PD appear below using
\(\delta=j-2i\). Every omitted rank is zero. For the reflected PD one
obtains the full ranks by sending \((i,\delta)\) to \((-i,-\delta)\).

| \(i\) | \(\delta=-3\) | \(\delta=-1\) | \(\delta=1\) |
| ---: | ---: | ---: | ---: |
| \(-6\) | 0 | 1 | 0 |
| \(-5\) | 0 | 1 | 1 |
| \(-4\) | 0 | 1 | 1 |
| \(-3\) | 0 | 2 | 1 |
| \(-2\) | 1 | 1 | 2 |
| \(-1\) | 1 | 2 | 1 |
| 0 | 1 | 3 | 2 |
| 1 | 2 | 1 | 1 |
| 2 | 1 | 2 | 0 |
| 3 | 1 | 1 | 0 |
| 4 | 1 | 1 | 0 |
| 5 | 0 | 1 | 0 |

The source's two extremes also force \(b_{\mathrm{Kh}}(J)\ge 26\) for any
midpoint \(J\) in this movie. The bound \(b_{\mathrm{Kh}}(J)\le 2c(J)+2\)
then requires \(c(J)\ge 12\), irrespective of the lower band.
[Levine–Zemke, p. 2 and Corollary 3](https://arxiv.org/pdf/1903.01546#page=2)

## Replay and evidence

With Python 3.10 or newer and its standard library, run from the repository
root and compare the output with the checked result record.

```sh
python3 papers/investigations-2/09_embedded_surface_disproof/numerics/e07_kh_comparison.py
```

The run used Python 3.10.0. A second circle-counting implementation
traced the paired half-edges and reproduced all 56 bins of the source
histogram. The obstruction is a finite calculation on the frozen signed PD,
the two candidate hands, and the cited ribbon theorem. The full Khovanov
bidegrees of \(K\) and the existence of a disk for \(K\) remain undetermined
here. The geometric identification of Giller's figure with a particular
signed PD is unnecessary for the two-hand exclusion.
