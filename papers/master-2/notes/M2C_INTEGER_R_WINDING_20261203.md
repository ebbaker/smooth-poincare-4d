# Every integer winding at the fixed R gate on signed #75

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Session configuration gpt-6.2-astra/ultra. Bounded E45–E48 readings dispatched to gpt-6.2-sol/ultra readers. Independent serving telemetry is unavailable. The input is positive signed row 1 at checkout `e10e5fe0e49b`. The hash of the R39 six-component R freeze begins `541f32ad3784c65f`. [R40 predictions](../research-progress/02_PROGRESS.md#r40--integer-winding-at-the-fixed-r-gate) · [Frozen R geometry](../numerics/m2c_rim/physical_R_freeze.json) · [R39 proof and separate U0 freeze](M2C_PHYSICAL_LOWER_PARALLEL_20261203.md)

**Theorem for the fixed access.** Let $K_n$ be the marked attaching knot obtained by winding the four tracks of the R39 whisker $n\in\mathbb Z$ times around its physical lower parallel inside the fixed window, before its negative R cap. In the oriented smooth regular three-sphere of signed #75, a smooth embedded disk bounded by $U_1$, transverse to $K_n$ and disjoint from R, has at least two positive and one negative $K_n$ intersections. This holds even when the stationary framed attachments and $U_0$ are omitted. In particular the marked one-hit disk and the corresponding outgoing annulus are excluded for every integer on this access. The complete family is decided by seven named affine characters over $\mathbb F_7$. The ordinary determinant alone excludes precisely the odd powers.

## The framed five-strand tangle

The window is $(5/8,3/4)$ along the oriented K edge `145.3→142.0`. The distinct zero-framed stationary lower runs along `139.3→138.0`. Both R39 launches, the previously lowered m portal at 1518–1521, the cap signs $+U_0,-R$, the positive trefoil turn and both original feet remain fixed. Cut just outside the eight local crossing labels 1814–1821. Write $A$ for the positive meridian of the copy and $X_j$ for the **positive K meridian** on width track $j$. Stack longitudinally on the copy and outward on all four tracks. The incoming and outgoing stubs below are the actual boundary half-edges of the full carrier in stacking order. [Direct chart reading](../research-progress/handoffs/RETURN_M2C_E47_INTEGER_R_GEOMETRY_20261203.md)

| Strand | Input stub | Output stub | Physical K traversal relative to stacking |
| --- | --- | --- | --- |
| Copy $A$ | 145.3 | 142.0 | forward |
| $X_0$ | 1810.1 | 1822.1 | reverse |
| $X_1$ | 1811.1 | 1823.1 | forward |
| $X_2$ | 1812.1 | 1824.1 | reverse |
| $X_3$ | 1813.1 | 1825.1 | forward |

Take a thin tube in the three-dimensional product collar of the copy, disjoint from the stationary lower, both feet, the other station and the R cap. In coordinates $(x,y,z)$ on that tube the copy is the $x$-axis. Represent the winding guide by a graph $(x,y(x),z(x))$ whose normal projection winds in a punctured disk relative to fixed end germs. The four ordered tracks extend along it with a transverse section, for example $(-y'(x),1,0)$ after straightening the end collars. Small offsets in this section realize the observed order on each mouth. Ascending $x$ separates different turns. Any fixed finite number of cells fits by longitudinal rescaling and shrinking the width. The transverse section glues at the ends without a framing twist. A turn followed by a reversed turn contracts through such graphs relative to its collars, carrying the width. The two-high-mouth control realizes the zero class. This constructs each signed integer as a framed tangle in the original support.

At the positive cell the copy goes under the four lanes at 1814–1817 in increasing order. The signs on these crossings are $-,+,-,+$. It next passes over them in reverse order 1821–1818. In the chart convention an underpass with writhe $s$ sends its positive meridian $x$ to $o^{-s}xo^s$. When reading a reversed lane outward, the traversal reversal reverses that transport as well. Set $L=X_0^{-1}X_1 X_2^{-1}X_3$. The positive action is
\[
 A'=L^{-1}AL,\qquad X'_j=(A')^{-1}X_j A'.
\]
In the negative cell the lanes first become $\widetilde X_j=AX_jA^{-1}$. Reading the returning mouth on the copy gives $\widetilde L A\widetilde L^{-1}$, with $\widetilde L=ALA^{-1}$. Substitution recovers the inverse of the displayed action. In the control the two successive conjugators on the copy cancel.

There is also a nonabelian expression for all powers. The total product $P=AL$ is invariant since $L'=(A')^{-1}LA'$ and $A'L'=LA'=AL$. Hence $A_n=P^{-n}AP^n$. Write $C_n=L^{-n}P^n$. Then $C_0=1$ and $C_{n+1}=C_n A_{n+1}$ for every integer $n$. Consequently $X_{j,n}=C_n^{-1}X_jC_n$. This derivation keeps the order of the four width tracks and the lift relative to K.

## From the cut to the two closed systems

Take the actual component cycles of the R freeze and erase crossings incident to omitted components. The drilled exterior keeps $(U_1,R,K)$, while its own $U_1$ deletion keeps $(R,K)$. Cut the five runs of local visits from the oriented K word and split the arc at each cut. Every exterior crossing retains its signed Wirtinger relation. Each of the five outputs is equated to the corresponding component of the tangle action on the five inputs, swapping the two physical ends on lanes 0 and 2 as in the table. In the archived solver's arc labels the inputs/outputs are $(146,-10),(-11,1849),(2217,-12),(-13,1848),(2225,-14)$. Here the five negative labels name the positive K arcs just after the cuts in **K traversal**. Both projections use these labels. Their exterior presentations have respectively 1,952 generators with 1,947 crossing rows and 1,846 generators with 1,841 crossing rows before the five gluings. The marked K arc comes just after `10.0`. [Two independent exterior extractions](../research-progress/handoffs/RETURN_M2C_E45_INTEGER_R_AFFINE_20261203.md) · [Explicit gluing and finite-field replay](../numerics/m2c_rim/integer_r_residues.py)

For each named multiplier character, send a positive meridian to $z\mapsto t z+b$. On the five local strands the common multiplier is $t=t_K$. Let $a$ and $b_j$ be the copy and lane translations, put $q=t^{-1}$ and $h=b_1-b_0+b_3-b_2$. Then $L$ acts by translation $qh$. The one-cell action and its power, with $Q=q^n$, are
\[
\begin{aligned}
 a'&=a+(1-q)h, & b'_j&=q b_j+(1-q)a', & h'&=qh,\\
 a_n&=a+(1-Q)h, &
 b_{j,n}&=Qb_j+(1-Q)(a+h)-n(1-q)Qh .
\end{aligned}
\]
The formula gives the identity at zero and satisfies the one-step recurrence for increasing and decreasing integers since $q$ is a unit. The two outside meridional multipliers $t_{U_1},t_R$ enter through the exterior rows. If a one-hit disk existed, a ball about it would give a Hopf summand on K. Van Kampen would adjoin to the deletion group a meridian $y$ commuting with the positive K meridian. With $y$ carrying the $U_1$ multiplier the extra translation row is $(1-t_{U_1})b_{\mu_K}+(t_K-1)b_y=0$. For $t_K\ne1$ over a field, each deletion solution extends uniquely. An oriented marked local meridian therefore gives equal dimensions on the actual and centralizing systems for every character. [Topological implication](M2C_OUTGOING_ANNULUS_20261203.md#what-the-annulus-would-imply)

**Controls before extrapolation.** The intact R charts give $(d,e)=(16,8)$ at zero and $(16,72)$ at both signed unit powers. The cut systems with the identity, positive and negative cells reproduce all three pairs and all 18 previously named R affine comparisons. This includes 49/7 affine assignments at zero and 7/49 at $-1$ for $(t_{U_1},t_R,t_K)=(2,4,2)$ over $\mathbb F_7$. At $+1$ that character gives 7/7, while $(2,2,4)$ over $\mathbb F_5$ gives 5/25. The direct six-component constructor also reproduces all three frozen chart hashes, including the drawn control with both mouths high. [Integral controls](../numerics/m2c_rim/integer_r_fox.json) · [Affine controls](../numerics/m2c_rim/integer_r_affine.json) · [Direct charts](../numerics/m2c_rim/integer_r_geometry.json)

## What the determinant sees

Set all meridional multipliers to $-1$ over $\mathbb Z$ and base the K color at zero. On even $n$ the local action fixes $a$ and sends $b_j$ to $b_j-2nh$. On odd $n$ it sends $a$ to $a+2h$ and $b_j$ to $2a-b_j+2(n+1)h$. After integral unit elimination on the exterior, retaining the ten named boundary colors, the five gluing rows thus give a rank-one change $M(n)=B+nuv^{\mathsf T}$ within each parity. An undercrossing imposes the usual Fox relation $x_{\rm in}+x_{\rm out}=2x_{\rm over}$. For the connected checkerboards, fixing the constant color identifies the order of the based coloring presentation with the absolute determinant. [Traldi, Theorem 15](https://arxiv.org/pdf/1701.04308v4#page=14) · [Integral audit and source hypotheses](../research-progress/handoffs/RETURN_M2C_E46_INTEGER_R_FOX_20261203.md)

The drilled residual matrix has size $14\times13$ and the deletion has size $13\times12$. For each square maximal submatrix its determinant is affine in $n$ by multilinearity and the common rank-one update. The coefficient is the negative bordered determinant of $\left(\begin{smallmatrix}B_I&u_I\\v^{\mathsf T}&0\end{smallmatrix}\right)$. Exact elimination gives zero for **each** such coefficient. Every one of the 14 drilled maximal minors has absolute constant 16 on both parities. All 13 deletion minors have absolute constant 8 on the even branch and 72 on the odd branch. Taking the gcd of all maximal minors yields the integral index and proves full column rank throughout. This calculation includes the boundary rows and every remaining relation. [Matrices, maximal minors and coefficients](../numerics/m2c_rim/integer_r_fox.json)

| Winding | Drilled $d$ | Own deletion $e$ | Required $2e$ |
| --- | ---: | ---: | ---: |
| Even | 16 | 8 | 16 |
| Odd | 16 | 72 | 144 |

As a separate diagram check, both checkerboard shadings give 16/8 at $+2,-2$ and 16/72 at $+3,-3$. The general statement comes from the maximal minors above. [Direct calculations](../research-progress/handoffs/RETURN_M2C_E47_INTEGER_R_GEOMETRY_20261203.md)

## A finite certificate for all integers

The six R39 characters by themselves separate 381 of 420 residue classes in their common period. All 39 others are even. They survive both that stencil and the ordinary determinant. The decision needs additional characters on the **same** diagrams. [Original multipliers, periods and uncovered classes](../research-progress/handoffs/RETURN_M2C_E45_INTEGER_R_AFFINE_20261203.md)

Over $\mathbb F_7$, $q^6=1$ for every nonzero multiplier and $42=0$ in the field. The power formula therefore gives $T^{42}=I$ on the entire five-dimensional boundary space, also when $q=1$. Since the exterior rows and the marked model row are fixed, the two nullities are periodic in $n$ with period dividing 42. Here this is a period of a linear coloring test. It asserts no periodicity of the physical tangles.

The table partitions the 42 residues. At each listed triple in the order $(U_1,R,K)$, the first residue column gives actual/model counts 49/7 and the second gives 7/49. A dash denotes an empty set. To reproduce a cell, form the five output-minus-input-action rows, append them to each corresponding exterior, include the marked commutator row for the model, and compute the two exact ranks over $\mathbb F_7$. The solution count is $7^{\text{nullity}}$. [Seven-character receipt](../numerics/m2c_rim/integer_r_seven.json)

| Multipliers | Residues giving 49 / 7 | Residues giving 7 / 49 |
| --- | --- | --- |
| (2,4,2) | 0, 16, 21, 37 | 2, 5, 8, 11, 14, 20, 23, 26, 29, 32, 35, 41 |
| (3,6,2) | 6, 27 | 1, 4, 7, 10, 17, 19, 22, 25, 28, 31, 38, 40 |
| (6,6,3) | 24 | 34 |
| (2,2,2) | 18, 39 | — |
| (2,3,3) | 12, 13 | — |
| (3,4,5) | 30 | 3, 9, 15, 33 |
| (2,2,6) | 36 | — |

A second implementation constructs full signed six-component diagrams for the representatives $-20,\ldots,21$. It reads the intact drilled presentation and its own deletion directly and compares them at the assigned characters. The first-witness table and the seven-character table both reproduce on these diagrams. This check shares the R freeze and crossing convention with the boundary calculation. [Direct-diagram replay](../research-progress/handoffs/RETURN_M2C_E48_INTEGER_R_REPLAY_20261203.md) · [First-witness certificate](../numerics/m2c_rim/integer_r_residues.json)

For every integer there is thus a marked affine count incompatible with a local meridian. Since $\operatorname{lk}(U_1,K_n)=+1$, the positive and negative intersection counts of any transverse disk satisfy $p-m=1$. Excluding $(p,m)=(1,0)$ gives the stated bounds $p\ge2,m\ge1$. A joint diagram inheriting any one of these projected links on filling inherits its obstruction. There is no R survivor to assemble with U0. Other exterior access paths require their own test.

## Signed material and four-dimensional scope

All local crossings are on K. Their signed sum is zero cell by cell. The local normal product misses the stationary lower and the marked exterior, so the 21 material positions, four seams, 26 old rail pieces and the two meridional basings remain fixed for every finite $n$. The inverse framed slide excises the entire band with its winding, rejoins the two original feet and removes the actual physical lower copy. Every new local crossing has a visit on the excised tracks. This recovers the signed raw 128-crossing chart. Both stationary coefficients are zero and the slid coefficient is $3+0+2\operatorname{lk}(m,\gamma_\ell)=3$. The original proper disk for the signed 28-crossing J stays in its coordinate puncture, with its sewn dual $-m$ at $+3$. At the restored chart the inherited identification uses three terminal maps and four sewing legs of lengths 62, 42, 37 and 41. The archived exterior identification retains its ordinary-precision provenance. Ordinary sliceness of J, smooth recognition of closed #75, and smooth SPC4 remain open. [Material and inverse proof](../research-progress/handoffs/RETURN_M2C_E47_INTEGER_R_GEOMETRY_20261203.md) · [Original signed sewing replay](../research-progress/handoffs/RETURN_M2C_E42_PHYSICAL_MATERIAL_20261203.md)
