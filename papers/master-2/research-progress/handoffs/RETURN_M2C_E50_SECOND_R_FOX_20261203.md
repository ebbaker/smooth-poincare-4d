# E50 · Integral Fox determinants at the second R access

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance on checkout `54ac9cca2b03`. The packet specified a bounded gpt-6.2-sol/ultra reader under the selected Astra/ultra lead. The actual serving variant and realized effort are unavailable. The setting is the smooth oriented regular three-sphere of signed positive row 1 of #75. The input is the six-component R41 freeze, SHA-256 `b07620766095e6ec3b0af1fb19659fc0968b74f100b2dbf22c3fafe309aa8404`. The all-integer result uses the framed relative stacking at the retained R40 gate and the fixed R41 exterior. [Issued scope](REQUEST_M2C_E49_E51_SECOND_R_20261203.md) · [R41 chart freeze](../../numerics/m2c_rim/second_r_freeze.json) · [R40 framed stacking](../../notes/M2C_INTEGER_R_WINDING_20261203.md#the-framed-five-strand-tangle)

The drilled determinant is $d(n)=16$ for every integer winding. Its own $U_1$ deletion gives $e(n)=8$ on even powers and $e(n)=72$ on odd powers. The necessary equality $d=2e$ holds exactly on $2\mathbb Z$. Both presentations have full column rank for every integer $n$.

## Intact calibrations

The signed visit cycles, PD edges, connected planar face counts and both checkerboards replay directly on the intact projected diagrams. The drilled projection uses $(1,2,3)=(U_1,R,K)$ and has 1,955 crossings in each control. The deletion uses $(2,3)=(R,K)$ and has 1,849 crossings. Both projections are connected through $K$. Each color variable is labelled by the next incoming crossing visit in the component direction. At an overpass identify the incoming and outgoing colors. At an underpass impose $x_{\mathrm{in}}+x_{\mathrm{out}}=2x_{\mathrm{over}}$, the integral Fox relation for meridians acting by reflections. The color immediately after `10.0` on $K$ is zero.

| Winding | Drilled signed Goeritz determinants | Deleted signed Goeritz determinants | Based Fox $(d,e)$ |
| ---: | ---: | ---: | ---: |
| $0$ | $-16,16$ | $-8,-8$ | $16,8$ |
| $+1$ | $-16,16$ | $-72,-72$ | $16,72$ |
| $-1$ | $-16,16$ | $-72,-72$ | $16,72$ |

The determinant calculation uses the absolute Goeritz determinant for each shading. Traldi's Theorem 15 identifies the Fox coloring group over an abelian coefficient group with the kernel of the unreduced Goeritz matrix when the shaded checkerboard graph is connected. Splitting off the constant coloring and using the Goeritz row and column sums recovers the based kernel from a reduced matrix. The intact Fox calculations instead use the gcd of all integral maximal minors of the based presentations after unit elimination. [Traldi, Theorem 15](https://arxiv.org/pdf/1701.04308v4#page=14) · [Signed matrices and raw Fox receipts](../../numerics/m2c_rim/second_r_fox.json)

## Changed exteriors and the rank-one update

Cut the five walks of crossings 1814–1821 in each projected $K$ cycle. The copy runs between the visits `145.1` and `142.0` of the full carrier. The two reversed lanes are 0 and 2. The numbers after dots in the table are incoming slots at the nearest surviving exterior visit on each end in gluing order. The exterior rows and numbered ends agree exactly across the three intact charts. Both R41 exterior row hashes differ from their R40 counterparts. [R40 Fox exterior](RETURN_M2C_E46_INTEGER_R_FOX_20261203.md) · [R41 Fox exterior](../../numerics/m2c_rim/second_r_fox.json)

| Walk | Drilled input / output | Deleted input / output |
| --- | --- | --- |
| Copy | `144.1` / `143.0` | `149.3` / `148.1` |
| Lane 0 | `1810.1` / `1822.3` | `1810.1` / `1822.3` |
| Lane 1 | `1811.3` / `1823.1` | `1811.3` / `1823.1` |
| Lane 2 | `1812.1` / `1824.3` | `1812.1` / `1824.3` |
| Lane 3 | `1813.3` / `1825.1` | `1813.3` / `1825.1` |

Keep all ten boundary colors during integral elimination. The drilled exterior has 3,895 rows and 3,899 columns, with 3,886 unit pivots. The deletion has 3,683 rows and 3,687 columns, with 3,675 unit pivots. Appending five local gluing rows leaves matrices of size $14\times13$ and $13\times12$. Reading the incoming crossing slots in each intact chart produces the identity, the positive transfer $F$ and the negative transfer $F^{-1}$. The exterior glued using each transfer gives the corresponding intact determinant in both projections.

For copy input $a$ and lane inputs $b_j$, let $h=b_1-b_0+b_3-b_2$. The positive transfer sends $a$ to $a+2h$ and each $b_j$ to $2(a+2h)-b_j$. Under $F$, $h$ changes to $-h$. Thus $F^2$ fixes $a,h$ and subtracts $4h$ from each $b_j$. Inverting this shift and composing with $F$ gives the two formulas for all integers.

$$
F^n(a,(b_j))=
\begin{cases}
(a,(b_j-2nh)),& n\text{ even},\\
(a+2h,(2a-b_j+2(n+1)h)),& n\text{ odd}.
\end{cases}
$$

Each local relation solves integrally for its output color. Eliminating the stack therefore gives the five gluing equations for $F^n$. Within each parity the reduced matrix equals $M_0+nuv^{\mathsf T}$, where $M_0$ is the constant part of that parity's formula, $v^{\mathsf T}$ reads $h$, and $u$ is supported on the four lane gluing rows with entries $2$ on the even branch and $-2$ on the odd branch. For each omitted row $i$, the associated signed maximal minor has constant $\det M_{0,\hat i}$. By determinant multilinearity its coefficient of $n$ is

$$
-\det\begin{pmatrix}M_{0,\hat i}&u_{\hat i}\\v^{\mathsf T}&0\end{pmatrix}.
$$

This formula includes singular constant submatrices and zero slopes. Exact Bareiss elimination gives the following complete lists by multiplicity. A separate rational Gaussian elimination reproduced all 108 signed constant and bordered determinant evaluations. The signed values computed by the glued controls agree with the evaluated minors at $0,+1,-1$.

| Gluing | Parity | Constant terms with multiplicity | All slopes | Gcd |
| --- | --- | --- | --- | ---: |
| Drilled | Even | $11\times(-16),3\times16$ | $0$ | 16 |
| Drilled | Odd | $11\times(-16),3\times16$ | $0$ | 16 |
| $U_1$-deleted | Even | $3\times(-8),10\times8$ | $0$ | 8 |
| $U_1$-deleted | Odd | $3\times(-72),10\times72$ | $0$ | 72 |

Every maximal minor stays nonzero on its parity, so there are no rank drops or exceptional parameters. The difference $d-2e$ is $0$ on the even powers and $-128$ on the odd powers. A disk for $U_1$ meeting $K$ once positively and missing $R$ would give a local meridian on this marked link. Its based sign-color presentation would append an independent relation $2b_{U_1}=0$ to the deletion and force $d=2e$. This excludes each odd power. The even powers pass this necessary determinant comparison. [One-hit disk implication](../../notes/M2C_OUTGOING_ANNULUS_20261203.md#what-the-annulus-would-imply)

## Replay

```sh
set -o pipefail
python3 -B papers/master-2/numerics/m2c_rim/second_r_fox.py \
  | cmp - papers/master-2/numerics/m2c_rim/second_r_fox.json
```

[Program](../../numerics/m2c_rim/second_r_fox.py) · [Exact receipt](../../numerics/m2c_rim/second_r_fox.json)
