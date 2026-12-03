# SP4-M2C-E68 · The 406 two-change intervals in the B44 presentation

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E audit on checkout `67d962dafe80`, with `gpt-6.2-sol`/ultra configured for the reader and `gpt-6.2-astra`/ultra selected for the lead. Independent serving variant and realized effort are unavailable. The frozen marked payload starts `dddc5892c991`. The interval compiler, C++ evaluator and receipt have SHA-256 prefixes `d43ccae5a9d5`, `06986761fb15` and `07bd1ec60840`, respectively. The smooth oriented knot is the outward minus \(n=2\) B43 material component in the original zero/one-handle boundary. [Request](REQUEST_M2C_E66_E68_MARKED_TESTS_20261203.md) · [Compiler](../../numerics/m2c_b44_intervals.py) · [Evaluator](../../numerics/m2c_b44_intervals.cpp) · [Census](../../numerics/m2c_b44_intervals.txt)

All 406 intervals were tested. Exactly **21** simultaneous conjugacy representatives, of total weight **2,280**, satisfy all 31 page closures. Four representatives of weight 480 also satisfy the \(x\)-filling. Every one of the 21 fails the literal \(y\)-filling. The direct late-braid replay and the compiled census agree on every row. [Literal representative replay](../../numerics/m2c_e68_interval_census.py)

## Coverage and weights

Let \(q_0,\ldots,q_{29}\) be the successive positive root meridians on \(R\). The marked generator \(q_0\) is 32, and each later \(q_j\) is the inverse of its raw `cup R/B` generator. The last root cap gives \(q_{29}=q_0\). In a representation the positive meridians of the one oriented knot are conjugate in the target by the image of a knot-exterior path. In particular, if \(h=q_0\) has nontrivial image and the root sequence changes exactly twice, a single distinct image \(k\) occurs on \(i\le s<j\) for a unique \(1\le i<j\le29\), and \(k\) lies in the \(A_5\)-conjugacy class of \(h\). The two marked hole images \(x,y\) are arbitrary. [Signed root labels and final cap](RETURN_M2C_E65_DUAL_BANDS_20261203.md#comparison-of-the-frozen-presentations) · [Oriented peripheral marks](RETURN_M2C_E64_PERIPHERAL_20261203.md)

The alternating conjugacy restriction on \((h,k)\) precedes orbit reduction. Simultaneous conjugation by any element of \(S_5\) preserves \(A_5\) and acts on every relator evaluation by the same group automorphism. In particular it takes both entries of a five-cycle pair to the other alternating conjugacy class together when it switches that class. For fixed normalized \((h,k)\), each orbit of hole pairs under its simultaneous stabilizer contributes its cardinality times the orbit size of \((h,k)\). Independently generating even permutations by cycle parity and partitioning the successive orbits recovered all 10 normalized root pairs and all 25,682 weighted hole-pair representatives. Per interval the total weight is

\[
60^2\bigl(20\cdot19+15\cdot14+24\cdot11\bigr)=3{,}074{,}400.
\]

Here the 3-cycle, double-transposition, and two 5-cycle classes have sizes 20, 15, and 12 each in \(A_5\). Across all \(\binom{29}{2}=406\) intervals the counts are 10,426,892 representatives and weight 1,248,206,400.

## Relator and transport audit

In the station quarter the low strand in every crossing is a root leg, a rail or a hole. Consequently every as-yet-unspliced donor has current label \(P_d m_dP_d^{-1}\), with \(P_d\) computed from the other colors. If the dying rail label is \(a\), the cap solves uniquely for the incoming page label at that station as \(P_d^{-1}a^{-1}P_d\). The new label is the continuing rail's label. The old left root has color \(h^{-1}\) throughout. The new right root gets the designated positive value, so the raw cup gets its inverse. These signed assignments include both donor signs and the final cap. [Frozen ordered movie](../../numerics/m2c_b44_exterior.py) · [Signed station comparison](RETURN_M2C_E65_DUAL_BANDS_20261203.md#the-actual-outgoing-attaching-circles)

In the interval evaluator only the stations at \(i\) and \(j\) can change the other page labels. For a donor whose cap lies after both changes, recover its initial color by undoing the second change and then the first. For a donor already spliced before both, carry its continuing color by the first and then the second. The product on the left of each conjugation follows this same order. The equal-root circuits give zero conjugating increments and equal input/output donor colors. The two hole accumulators also left-multiply, since the marked relators are the inverses of the oriented product longitudes. After the stationary quarter, each of the 31 final page labels must match its initial label at the killed basepoint seam, and each of the two longitude words must evaluate to the identity. [Peripherals and outer basepoint](RETURN_M2C_E64_PERIPHERAL_20261203.md) · [E61 zero fillings](RETURN_M2C_E61_SADDLE_QUOTIENT_20261203.md#page-comparison-signs-and-the-two-zero-fillings)

I reran the frozen evaluator and reproduced the receipt byte for byte. A separate diagnostic computed all 116 station modes directly from the marked crossing tape for every one of the 3,600 hole assignments at each of the 10 normalized root pairs. All 4,176,000 direct station effects agreed with the compiler on the required and continuing donor colors and each of the 31 multipliers. The alternate full census then used these direct effects and ran all 874 late crossings individually, bypassing the four-block late-braid acceleration. It reproduced the same 407-line receipt. For the 21 closed representatives the linked replay instead reconstructs each initial donor color from the raw cap equations, assigns each literal generator in order and evaluates every marked movie, closure and filling relator. It imports neither interval program. [Replay](../../numerics/m2c_e68_interval_census.py)

## The closed representatives and the surviving defects

The 14 intervals with at least one closed representative are below. All other intervals have zero closures. The independent E67 interval \((1,2)\) agrees with that zero. [Census rows](../../numerics/m2c_b44_intervals.txt)

| Stations \((i,j)\) | Closed representatives | Weight | Closed and \(x\)-filled weight |
| --- | ---: | ---: | ---: |
| \((2,3)\) | 1 | 120 | 0 |
| \((7,8)\) | 1 | 60 | 0 |
| \((7,9)\) | 1 | 60 | 0 |
| \((8,9)\) | 1 | 60 | 0 |
| \((10,11)\) | 3 | 300 | 240 |
| \((10,12)\) | 2 | 240 | 0 |
| \((10,13)\) | 2 | 240 | 0 |
| \((11,12)\) | 2 | 240 | 0 |
| \((11,13)\) | 2 | 240 | 0 |
| \((12,13)\) | 2 | 240 | 0 |
| \((13,15)\) | 1 | 120 | 120 |
| \((14,16)\) | 1 | 120 | 0 |
| \((15,16)\) | 1 | 120 | 120 |
| \((25,26)\) | 1 | 120 | 0 |
| **Total** | **21** | **2,280** | **480** |

For example, at \((10,11)\) use the one-line values \((h,k,x,y)=(\texttt{01342},\texttt{02431},\texttt{01234},\texttt{01342})\), with composition from right to left. Each literal cusp closure holds. The literal inverse longitude words have images `01234` and `01423`. Thus the preferred positive \(y\)-longitude has image `01342`, of order three. All 21 tuples and both defects are recoverable from the replay. For these particular representatives the inverse \(y\)-longitude values have the following spectrum.

| Exported inverse \(y\)-longitude image | Order | Representatives | Weight |
| --- | ---: | ---: | ---: |
| `01423` | 3 | 12 | 1,440 |
| `02143` | 2 | 5 | 360 |
| `04132` | 3 | 1 | 120 |
| `34012` | 5 | 2 | 240 |
| `32410` | 5 | 1 | 120 |

The interval census excludes nonconstant positive-root sequences with two changes in \(A_5\) on the frozen marked exterior. Since a single change is impossible at the root cap, the equal-root comparison with E61 covers the remaining case with at most two changes. This leaves the full outgoing meridian test open, including \(A_5\) assignments with more root changes. [Equal-root quotient and marking](RETURN_M2C_E65_DUAL_BANDS_20261203.md) · [E61 and its \(A_5\) result](RETURN_M2C_E61_SADDLE_QUOTIENT_20261203.md)
