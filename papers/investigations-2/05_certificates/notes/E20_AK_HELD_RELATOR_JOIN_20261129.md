# CERT-E20 · Target-side held-relator join

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. Serving model variant and reasoning effort are unavailable. The bounded E packet used checkout `7088ed5` and the working E16–E18 graph and basis conventions. [Target traversal](../numerics/e20_ak_join.cpp) · [Word and quotient checks](../numerics/e20_ak_join.py) · [Receipt](../numerics/e20_ak_join_receipt.json)

**Bounded computation and explicit quotient obstruction, pending independent replay.** The target-side height-22 traversal reached its cap of 80,000 discoveries. None contained the native first relator of $P_1$ up to signed conjugacy and change of free basis. Seven discovered states shared the selected one-move near-neighbor relator. One homomorphism to $S_5$ excludes every join from that near neighbor with that relator held fixed. The smooth recognition question remains open.

## Search and original held class

Use the ordered generators $x,y$, with capitals for inverses. The input pairs are `(XyyxYYY,YxxyXXX)` and `(xyxYXY,xxxYYYY)`. This is the symmetric $n=2$ source and the native $\mathrm{AK}(3)$ target from the [master handoff](../../../master-2/research-progress/handoffs/TO_CERT_N2_EQUIVALENCE_20261129.md). Shehper et al. §3.3 report the equivalence for the source whose second word is `XXXYxxy`, a rotation of `YxxyXXX`. [Shehper et al., arXiv:2408.15332v2, §3.3](https://arxiv.org/html/2408.15332v2#S3.SS3)

Start at `(XXXyyyy,XYXyxy)` and run the [E16 graph](E16_N2_CONJUGACY_HEIGHT.md) breadth-first. Each vertex consists of two cyclic words taken up to conjugation, inversion and interchange. An edge is one multiplication using signed conjugates of the current relators, leaving one of their classes fixed. Its resulting pair must have total canonical cyclic length at most 22. The E16 traversal considers both overlapping axes and disjoint axes connected by a reduced bridge. It uses ascending unchanged index, ASCII-ordered signed rotations and depth-first bridge order on `xXyY`. The discovery cap interrupts the expansion that reached it. The frontier count includes that expansion.

| Discovered | Fully expanded | Frontier | Emissions | Sorted state FNV-1a 64 |
| ---: | ---: | ---: | ---: | --- |
| 80,000 | 68,748 | 11,252 | 2,911,164 | `c507a9972c5fe14d` |

The native canonical held word `XYYxyyy` has length seven, exponent row $(0,1)$ and two $x^{\pm1}$ letters. All seven distinct discovered relators of length seven and exponent row $(0,\pm1)$ have four $x^{\pm1}$ letters. These counts are invariant under rotation and inversion.

The stronger basis test replaces $x,y$ by a free basis $u,v$. The exponent row of the image of `XyyxYYY` is the negative of that of $v$. It is primitive and has $\ell^1$-norm at most 21 because the other relator has positive cyclic length. For each such row $b$, take a complementary integer row $a$ with determinant $+1$. Every complementary row is of the form $\pm a+kb$ for some integer $k$, since $(a,b)$ is an integer basis. Lift $(a,b)$ and $(-a,b)$ separately by the Euclidean Nielsen procedure used in E18. Two lifts of the same row matrix are simultaneously conjugate by the rank-two result applied in E17–E18. For a representative lift $(u,v)$, the image with basis $(uv^k,v)$ satisfies
$$
r(uv^k,v)=v^{-k}r(u,v)v^k,\qquad r(u,v)=u^{-1}v^2uv^{-3}.
$$
Both signs of $a$ and all 560 eligible $b$ were tested. Forty distinct signed cyclic classes have length at most 21. The receipt lists each class with one basis that realizes it. The intersection with the discovered AK relators is empty. There was no partner to compare in $BS(2,3)=\langle x,y\mid x^{-1}y^2x=y^3\rangle$. [Kassel–Reutenauer, arXiv:math/0507219v1, Theorem 3.2 and Corollary 3.3(a)](https://arxiv.org/pdf/math/0507219#page=16)

## One near-neighbor and seven quotient comparisons

Try one alternate held class by changing the first relator of $P_1$ and keeping the second. A disjoint-axes product from the native pair has height at least $7+2\cdot7+2=23$. Among common new held classes obtained from the signed-rotation products at height 22, choose the shortest, then the ASCII-first canonical word. The chosen word $h$ is `XXXYxyyxYY`.

The native path is one product. Rotate `YxxyXXX` past its first three letters `Yxx` to get `yXXXYxx`. Right multiplication of `XyyxYYY` by `yXXXYxx` freely reduces to `XyyxYYXXXYxx` and cyclically reduces to `yyxYYXXXYx`. Rotating this last word past `yyxYY` gives $h$. Undo the conjugation of the second relator to restore the native partner `YxxyXXX`.

For the join, work in $Q=F(x,y)/\langle\!\langle h\rangle\!\rangle$. Every multiplication on the other relator by a conjugate of $h^{\pm1}$ preserves its value in $Q$. Conjugations and inversions preserve its conjugacy class up to inversion in $Q$, and choosing any signed conjugate of $h$ to represent the held class preserves the quotient. Therefore such a join requires the two partners to be conjugate up to inversion in $Q$.

On $\{0,1,2,3,4\}$ take $x=(2\ 3\ 4)$ and $y=(0\ 1\ 2\ 3\ 4)$, composing right to left. The held word evaluates to the identity, so this assignment defines a homomorphism from $Q$ to $S_5$. The native partner evaluates in one-line notation to `[0,3,1,2,4]`, of cycle type $(1,1,3)$. Every discovered AK partner with held word $h$ evaluates to a 5-cycle.

| Zero-based AK discovery index | Partner | AK path length | Image in one-line notation |
| ---: | --- | ---: | --- |
| 15148 | `XXYxyxY` | 8 | `[4,0,3,1,2]` |
| 15175 | `XYxYxyy` | 8 | `[4,2,0,1,3]` |
| 15215 | `XXXYxyXyxxY` | 8 | `[1,2,4,0,3]` |
| 27331 | `XYXyXYxyyxY` | 9 | `[2,3,1,4,0]` |
| 27386 | `XXXXyxxYY` | 9 | `[2,3,1,4,0]` |
| 27387 | `XXYYXyyyxYY` | 9 | `[3,4,0,1,2]` |
| 39262 | `XXXyyxYYXYY` | 10 | `[2,3,1,4,0]` |

Cycle type is invariant under conjugation and inversion in $S_5$. This rules out each indicated join at any height while holding $h$ fixed in this basis. The permutation test used zero rewrite-search states. The receipt records explicit paths to all seven AK pairs, with the unchanged index, signed rotations, bridge and cyclic product at each step.

The cap leaves further target states untested. The quotient comparison applies to the selected $h$ and the seven pairs in the stated basis. The existence of an AC chain and the corresponding smooth recognition remain open.

## Reproduction

The recorded run used Apple Clang 15.0.0 and Python 3.10.0 on arm64 macOS. The run after compilation took 6.101 seconds. The fixed E16 traversal and E18 basis-lift sources have SHA-256 `98de70fc82559361951874608202857cc79b85eb0022a043a9890e99e193bede` and `6f794f767d727cb4b149af2764b4f40accdf8ae2d1cf5cc0fccafac11c2cfb36`.

```sh
c++ -std=c++17 -O3 -Wall -Wextra -Wpedantic \
  papers/investigations-2/05_certificates/numerics/e20_ak_join.cpp \
  -o /tmp/sp4-cert-e20-join
python3 -B papers/investigations-2/05_certificates/numerics/e20_ak_join.py \
  /tmp/sp4-cert-e20-join
```
