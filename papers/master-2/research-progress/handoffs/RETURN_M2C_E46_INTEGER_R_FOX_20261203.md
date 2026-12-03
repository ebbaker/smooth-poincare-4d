# SP4-M2C E46 · Integral Fox determinants for the integer R winding

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance on checkout `e10e5fe0e49b`. The issued E46 packet specifies a bounded gpt-6.2-sol/ultra reader under the selected Astra/ultra lead. Independent serving and realized effort telemetry are unavailable. This calculation concerns the smooth oriented regular three-sphere of signed positive row 1 of #75, the fixed oriented R gate and its integer repetitions. The inputs are the frozen R drawing (SHA-256 `541f32ad3784c65f53a1b332c4d1c04b8c9e2b1bddab355f4cc4f0b1e5c6e486`) and the E43 receipt (SHA-256 `520f37fae157876d93b45e4a70a864463a704b69714e24c3138fc5678b1ad795`). The all-integer result uses the framed stacking and fixed exterior specified in R40. [Issued E46 scope](REQUEST_M2C_E45_E47_INTEGER_R_20261203.md) · [Frozen R drawing](../../numerics/m2c_rim/physical_R_freeze.json) · [E43 controls](RETURN_M2C_E43_PHYSICAL_DETERMINANTS_20261203.md)

For every integer $n$, the drilled determinant is $d(n)=16$. Deleting $U_1$ from the same drawing gives $e(n)=8$ for even $n$ and $e(n)=72$ for odd $n$. Thus the necessary one-hit disk condition $d=2e$ holds exactly on $2\mathbb Z$. All four parity presentations have full column rank throughout their integer classes.

## Calibration and the fixed exterior

The raw Fox presentations recover the E43 pairs $(d,e)=(16,8),(16,72),(16,72)$ at $n=0,+1,-1$, respectively, before using the parity action. The drilled projection uses slots $(1,2,3)=(U_1,R,K)$ and 1,955 crossings. The deletion uses slots $(2,3)$ and 1,849 crossings. Based colors set the edge immediately after `10.0` on $K$ to zero. Crossings 5 and 2 connect $U_1$ and $R$, respectively, to $K$ when those components are retained, so both projections are connected. The program reuses E43's rotation validator and obtains its determinant data from separate Fox presentations. [E43 calibration](RETURN_M2C_E43_PHYSICAL_DETERMINANTS_20261203.md#released-r-carrier)

Each edge variable is labelled by its next incoming crossing visit in the component orientation. At an overpass identify incoming and outgoing variables. At an underpass impose $x_{\rm in}+x_{\rm out}=2y$, with $y$ the overpass color. The reflection with translation $x$ is $z\mapsto -z+x$, its own inverse, so conjugation by the reflection with translation $y$ gives the underpass color $2y-x$ for either sign. These equations give the $t=-1$ Fox presentation over $\mathbb Z$. For a connected planar diagram, the shaded checkerboard graph is connected, so Traldi's Theorem 15 identifies unbased Fox colorings over each abelian group with the kernel of the unreduced Goeritz matrix. Setting a single color to zero splits off the constant color. The Goeritz row and column sums give an integral reduction to the reduced matrix plus one zero row and column. The based Fox and reduced Goeritz kernel counts therefore agree over every $\mathbb Z/m$. The Smith invariants recover the same determinant, with value zero in the rank-deficient case. [Traldi, Theorem 15](https://arxiv.org/pdf/1701.04308v4#page=14)

On $K$, the copy visits the labels $1814,1815,1816,1817,1821,1820,1819,1818$ in order between `145.1` and `142.0` of the full carrier. Lane $j$ visits $1814+j,1818+j$ in outward order. Lanes 0 and 2 reverse the component traversal. The five walks are consecutive on the projected $K$ cycle in every control. Each number after a dot in the table denotes the incoming slot at the exterior visit adjacent to a cut.

| Walk | Drilled input side | Drilled output side | Deleted input side | Deleted output side |
| --- | --- | --- | --- | --- |
| Copy | 144.1 | 143.0 | 149.3 | 148.1 |
| Lane 0 | 1810.1 | 1822.3 | 1810.1 | 1822.3 |
| Lane 1 | 1811.3 | 1823.1 | 1811.3 | 1823.1 |
| Lane 2 | 1812.1 | 1824.3 | 1812.1 | 1824.3 |
| Lane 3 | 1813.3 | 1825.1 | 1813.3 | 1825.1 |

The ten boundary colors are named before elimination. In each gluing, the exterior rows and the numbered exterior ends agree exactly across all three controls. The integer local action reconstructed from the crossing slots retrieves the full raw determinant for both projections in all three cases. The receipt records both direct and glued maximal minors, with independent pivot orders. [Rotation data and controls](../../numerics/m2c_rim/integer_r_fox.json)

## Integer action and all maximal minors

Let $a$ be the input color of the copy and $b_0,\ldots,b_3$ the outward input colors of the lanes. Put $h=b_1-b_0+b_3-b_2$. At the first positive mouth the copy goes under the four lanes and leaves with color $a'=a+2h$. At the second mouth the lanes go under the copy and each leaves with color $2a'-b_j$. For the negative drawing the lanes first pass under the copy, and their alternating sum reverses. The copy then leaves with $a-2h$. In the high control the copy passes under the same four unchanged lanes, first in one order and then in reverse order, giving the identity. These three transfers come directly from the frozen crossing slots. Reflections are their own inverses, so the crossing equations also apply in the outward direction on lanes 0 and 2. The lanes' orientation determines which ends glue to which exterior variables.

For the positive transfer $F$, the alternating sum becomes $-h$. Hence $F^2$ fixes $a,h$ and sends each $b_j$ to $b_j-4h$. Inverting this shift and composing with $F$ gives the powers for every integer $n$.

$$
F^n(a,(b_j)_{j=0}^3)=
\begin{cases}
(a,(b_j-2nh)_{j=0}^3), & n\ \text{even},\\
(a+2h,(2a-b_j+2(n+1)h)_{j=0}^3), & n\ \text{odd}.
\end{cases}
$$

Each crossing equation determines its outgoing color in the stack with unit coefficient. Eliminating the interior of the stacked tangle over $\mathbb Z$ leaves the five rows equating its exterior output colors to $F^n$ of its inputs. To reduce the fixed exterior, a unit pivot clears its column by integral row additions. Column additions then isolate the unit block. The program splits off that block and retains all residual rows. Reserving the ten boundary columns throughout leaves the five gluing rows intact. The exterior has 3,895 rows and 3,899 columns when drilled and 3,683 rows and 3,687 columns when deleted. Respectively 3,886 and 3,675 exterior unit pivots lead, after adjoining the five gluing rows, to matrices of size $14\times13$ and $13\times12$. The based module's determinant is the gcd of **all** maximal minors. This includes the integral index and detects any exceptional rank drop.

Within each parity the reduced matrix is $M(n)=M_0+nuv^{\mathsf T}$, where $v^{\mathsf T}$ reads $h$ and $u$ has its four nonzero entries on the lane gluing rows. Those entries are $2$ for even $n$ and $-2$ for odd $n$. For each omitted row $i$, the constant term is $\det M_{0,\hat i}$. The negative determinant of the matrix below gives the linear coefficient.

$$
\begin{pmatrix}M_{0,\hat i}&u_{\hat i}\\v^{\mathsf T}&0\end{pmatrix}.
$$

Multilinearity gives this identity even when the constant matrix is singular. Exact integer elimination gives the following signed-minor magnitudes and coefficients. The receipt includes every signed value, unreduced-exterior hashes, the residual column labels and row indices, and both factors of each update. An independent rational Gaussian elimination reproduced all 108 signed constant and bordered determinants.

| Gluing | Parity | Number of maximal minors | Magnitude of each constant term | Linear coefficients | Determinantal divisor |
| --- | --- | ---: | ---: | --- | ---: |
| Drilled | Even | 14 | 16 | All 0 | 16 |
| Drilled | Odd | 14 | 16 | All 0 | 16 |
| $U_1$-deleted | Even | 13 | 8 | All 0 | 8 |
| $U_1$-deleted | Odd | 13 | 72 | All 0 | 72 |

This gives $d-2e=0$ on the even powers and $-128$ on the odd powers. The odd powers violate the necessary condition for a one-hit disk. The geometric identification of arbitrary powers with the framed physical gate and the additional affine obstructions are the separate E47 and E45 questions. [One-hit disk implication](../../notes/M2C_OUTGOING_ANNULUS_20261203.md#what-the-annulus-would-imply)

## Replay

```sh
set -o pipefail
python3 -B papers/master-2/numerics/m2c_rim/integer_r_fox.py \
  | cmp - papers/master-2/numerics/m2c_rim/integer_r_fox.json
```

[Program](../../numerics/m2c_rim/integer_r_fox.py) · [Exact receipt](../../numerics/m2c_rim/integer_r_fox.json)
