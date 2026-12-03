# E47 · Geometry and direct crossings of the integer R family

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance on checkout `e10e5fe0e49b`. The bounded request specified gpt-6.2-sol/ultra. Independent serving variant and realized effort are unavailable. The carrier is the smooth oriented regular three-sphere of signed positive #75. Its six printed directions are ordered $U_0,U_1,R,K,\gamma_u,\gamma_\ell$. This return covers the fixed R39 gate and its marked integer stacks. [Request](REQUEST_M2C_E45_E47_INTEGER_R_20261203.md) · [Frozen chart](../../numerics/m2c_rim/physical_R_freeze.json) · [R39 material](../../notes/M2C_PHYSICAL_LOWER_PARALLEL_20261203.md)

## Boundary and signs recovered from the charts

The eight gate labels form exactly five consecutive blocks, all in slot 3. The following are the exterior darts at the cuts, listed in the gluing direction. The arrow on the copy is its positive printed direction. For the lanes the gluing direction follows the outward whisker, so tracks 0 and 2 run opposite to the printed direction of $K$. Removing the eight labels gives identical oriented exterior words in the three archives. Reconstructing each of the three from those words and its five blocks gives the exact archived canonical PD, component cycles and sign hash. [Replay](../../numerics/m2c_rim/integer_r_geometry.json)

| Strand | Entry and exit exterior darts | Actual direction | First mouth | Second mouth |
| --- | --- | --- | --- | --- |
| Copy | `145.3`, `142.0` | longitudinal forward | `1814,1815,1816,1817` | `1821,1820,1819,1818` |
| 0 | `1810.1`, `1822.1` | inward | `1814` | `1818` |
| 1 | `1811.1`, `1823.1` | outward | `1815` | `1819` |
| 2 | `1812.1`, `1824.1` | inward | `1816` | `1820` |
| 3 | `1813.1`, `1825.1` | outward | `1817` | `1821` |

Each pair of slot numbers below gives the copy's incoming slot and the lane's incoming slot **in the gluing directions**. Reverse the lane slot by two on 0 and 2 to recover the printed orientation. Signs are printed crossing signs in lane order $0,1,2,3$ within each mouth. At the minus gate every dart shifts by one quarter turn from plus. The control shifts only the second mouth. This includes the darts attached to the copy.

| Winding | First slots | Second slots | First signs | Second signs |
| ---: | --- | --- | --- | --- |
| $+1$ | $0,3$ | $1,2$ | $-,+,-,+$ | $-,+,-,+$ |
| $-1$ | $1,0$ | $2,3$ | $+,-,+,-$ | $+,-,+,-$ |
| $0$ | $0,3$ | $2,3$ | $-,+,-,+$ | $+,-,+,-$ |

## Framed composition and based action

Use a regular product box over a closed subinterval of the copy edge, within its separated collar. Its meridian coordinates are $(y,z)$, with $z$ the height over the projection, and the copy is $(x,0,0)$ for increasing longitudinal $x$. The gate window $(5/8,3/4)$ contains precisely the eight copy contacts. Their first-mouth copy coordinates are $(76,77,78,79)/120$, the second-mouth coordinates in copy direction $(86,87,88,89)/120$. The intervals and the orders identify a small across-face pocket and an interval of the access face at each end. Inside this box a smooth graph $(x,y(x),z(x))$ can cross the projected copy once each way in the two mouths, with the height on the prescribed side at each crossing. Use the fixed-width product $(x,y(x)+u,z(x)+v)$ for small $(u,v)$, taking the four lanes in order at $v=0$ and increasing $u$. With $y$ decreasing at the first mouth and increasing at the second, this gives the two opposite transverse orders. Choose the slopes near the zeros to realize the archived rational crossing positions and interpolate to the common straight collars. The two planar mouth rectangles and pocket contain no other strands. The ordered strips can be straightened inside those rectangles and the pocket with convex changes of the face chords and the common height changes of R39. This realizes the same framed arcs relative to the collars. [Earlier separated width and cap](RETURN_M2C_E42_PHYSICAL_MATERIAL_20261203.md#lifted-paths-widths-and-cap-signs)

In the punctured normal disk, the two opposite height choices give opposite once-around loops, with $+1$ defined by the frozen plus chart. The high control is homotopic to the constant path in this punctured disk rel the collars. Fit finitely many subboxes successively into the original window by an increasing longitudinal reparametrization. Concatenation adds the winding numbers. A homotopy of the normal disk path relative to the collars has positive minimum distance from the origin on its compact parameter domain. A sufficiently small common width and height neighborhood therefore carries the same four distinct lanes and the full product framing throughout. The transverse coordinates are constant along the collars and the copy stays fixed. Width can be tapered inside the box to match the fixed ends. This gives a smooth isotopy of the framed stack relative to the exterior, including cancellation of adjacent opposite cells and removal of the control cell. Its support misses the stationary lower attachment and all protected regions. The composition law is an equality of relative framed isotopy classes.

Use the convention $g_{\mathrm{out}}=h^{-\epsilon}g_{\mathrm{in}}h^{\epsilon}$ at an underpass with printed sign $\epsilon$. Give $A,X_0,X_1,X_2,X_3$ the positive meridian orientations of the actual printed $K$, even on the two backwards lanes. In the plus first mouth the copy is under and reads $(-1,1,-1,1)$ in increasing lane order, so $A'=L^{-1}AL$ with $L=X_0^{-1}X_1X_2^{-1}X_3$. It stays above all lanes during the second mouth. For lane 0 or 2 the crossing sign and the traversal both reverse. Thus all four lanes give $X_j'=A'^{-1} X_j A'$. In the minus first mouth all four outward updates give $\widetilde X_j=AX_jA^{-1}$. In its second mouth the copy receives the reversed lane order and reads $\widetilde L^{-1}$, where $\widetilde L=\widetilde X_0^{-1}\widetilde X_1\widetilde X_2^{-1}\widetilde X_3$. The resulting copy output is $\widetilde L A\widetilde L^{-1}$. This is inverse to the plus update in both orders, also checked by reduction in the free group on the five input meridians. In the control the copy is under twice with reverse signs and order, so the two conjugators cancel while the lanes stay above. Both ends of every strand are included by gluing the actual component cycles as above. Consequently the action of the geometric $n$-stack is the $n$-th power of the positive action. For common multiplier $t$, the translation of $L$ is $q h$ with $q=t^{-1}$ and $h=b_1-b_0+b_3-b_2$. The update is $a'=a+(1-q)h$, $b_j'=q b_j+(1-q)a'$. [Signed Wirtinger convention](RETURN_M2C_E44_PHYSICAL_CHARACTERS_20261203.md)

## Material, inverse and sewing

The copy edge `145.3→142.0` corresponds to the fixed lower edge `139.3→138.0` through the marked E139 copy map. There is no subdivision of the fixed lower edge and no crossing shared with the stationary lower by the two guide walks. In a regular projection collar the lower arc has positive distance from the compact gate window. Choose the box and transverse width below that separation and keep its normal product disjoint from the lower attachment. The change is supported in the whisker away from the unchanged positive $U_0$ and negative $R$ cap pockets. The replay preserves all 21 names, four seam joins, 26 rail pieces, both based arcs, and all self-writhes and signed linking numbers. Disk-1 stays at $79/154$ on `1766.3→35.0` in the R carrier. [Original marks and copy](../../../investigations-2/09_embedded_surface_disproof/reviews/E144_MARKED_GATE.md) · [Archived material replay](../../numerics/m2c_rim/physical_material.json)

Perform the framed inverse with the actual band of the chosen winding. Excise the entire joining strip, reclose the old trefoil at `51.1→70.0`, and reclose the detached parallel at `143.2→144.1` while keeping the stationary lower and its foot `140.2→141.1` held. After the cut all of the new local visits disappear and the parallel has the same four positively copied visits. Identifying and removing that oriented copy, with labels 142–145, gives the exact raw signed 128-crossing rotation. The general restoration follows because every new visit is a crossing of the copy with the removable strip, and all exterior words and foot germs were fixed. The code reconstructs that inverse independently on the seven finite cases. Zero original linking with the zero-framed lower gives $3+0+2\operatorname{lk}(m,\gamma_\ell)=3$. The two stationary framings are zero. [Kirby, §1, Operation 2](https://math.berkeley.edu/~kirby/papers/Kirby%20-%20A%20calculus%20for%20framed%20links%20in%20S%5E3%20-%20MR0467753.pdf#page=2)

The relative inverse identifies the original attaching data through the archived signed sewing, with oriented dual $-m$ at $+3$. The original proper disk for the signed 28-crossing $J$ and its outward collar remain in the coordinate puncture. The code checks the recovered raw attachment against its pinned source and imports the archived three terminal map and inverse checks and 182 move checks. The historical smooth exterior identification retains its ordinary-precision qualification. These statements concern the original disk through the restored data. They supply no spanning disk for $U_1$ in a carrier retaining $R$. [Original puncture and signed sewing](../../../investigations-2/09_embedded_surface_disproof/03_marked_disk_witnesses/research-progress/handoffs/TO_ESD_MARKED_SEWING_20261202.md) · [Manolescu–Piccirillo v3, Lemma 3.3](https://arxiv.org/pdf/2102.04391v3#page=8)

## Direct determinant checks

First build and validate the three archived diagrams, including signed rotation and both determinants from each of the two Goeritz shadings in E43. Then insert the selected signed crossing words independently, concatenating blocks in the gluing directions and reversing the whole lane word at the two actual return lanes. The frozen control keeps its eight high-mouth crossings and the empty local identity drawing gives the same pair. The common outside words, the named deletion, and the bounded results are as follows. [E43](RETURN_M2C_E43_PHYSICAL_DETERMINANTS_20261203.md) · [Gordon and Litherland, §§0–1, Theorem 3 and §5](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/gordlith.pdf)

| $n$ | Crossings in $U_1,R,K$ | Crossings in own $R,K$ deletion | $d$ | $e$ |
| ---: | ---: | ---: | ---: | ---: |
| $0$ | 1955 | 1849 | 16 | 8 |
| $+1,-1$ | 1955 | 1849 | 16 | 72 |
| $+2,-2$ | 1963 | 1857 | 16 | 8 |
| $+3,-3$ | 1971 | 1865 | 16 | 72 |

The two-shading measurements are finite controls. The further equality or obstruction analysis on all powers requires the separate exact matrix or group arguments in the other packets.

```sh
set -o pipefail
python3 -B papers/master-2/numerics/m2c_rim/integer_r_geometry.py \
  | cmp - papers/master-2/numerics/m2c_rim/integer_r_geometry.json
```
