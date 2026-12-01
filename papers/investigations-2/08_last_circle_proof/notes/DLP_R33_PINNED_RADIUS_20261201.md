# Two obstructions on the offset disk of the physical attachment

1 December 2026, America/New_York. E75 for Edward B. Baker III with OpenAI Codex. Selected lead retained, exact serving settings unavailable. Input 726be8d23549 and working [R32 physical construction](DLP_R32_OFFSET_RETURN_20261201.md), [frozen R33 comparisons](../research-progress/handoffs/DLP_R33_PINNED_RADIUS_20261201.md), [original disk-flux relation](DLP_B17_FOLDED_DISK_20261201.md#a-flux-constraint-on-attempts-with-larger-swept-area), and [two-edge identity](DLP_B17_ANNULAR_TWIST_20261201.md#a-whole-radial-band-and-one-turn-returns). Both comparisons keep the original physical volume, exact self-dual form, prepared zero circle, marked ball, fold and R30 attachment conjugacy. They concern smooth graphs for which these physical hypotheses hold.

## The central disk pins one value on an interior radial circle

Use \(0<I_-=|e|^2/2<I_+=r_2^2/2\) and the outward convention of R32. On the non-echo portion of a turn allow any time-dependent radial height \(H_s(I)\) fitting the two-sided marking. In the end intervals keep the prescribed \(v+l(h-v)\); set \(H_s^{\rm eff}=v\) there. Require the actual graph at \(y=0\) to preserve the central disk at all times, and take the total height zero near the outer wall. Then
\[
 U(I)=\int_0^\ell H_s^{\rm eff}(I)\,ds,\qquad
 U(I_-)=\ell\delta^4,\qquad U(I_+)=0 .
\]
Indeed the material point \(y=0\) lies at radius \(I_-\); its actual height is \(\delta^4\) also during the end loops because \(h(0)=v(I_-)=\delta^4\). Each autonomous \(l(h-v)\) excursion has zero parameter and action on return to its end section. The commuting \(v\) flow is accounted for in \(H_s^{\rm eff}\). Therefore the section map rotates through \(-U'(I)\) and its outward action in a single matched gauge is \(C+U-IU'\). The split into equal half actions was special to the R32 pulse. The full formula holds for arbitrary time dependence here.

Suspend \(I^{-2}dI\,d\theta\) on the annulus for the actual physical roof \(T(y)\). At intermediate times the weight is the inverse square of the **launch** action-coordinate \(I\) transported along the characteristic; inside an end loop it can differ from the inverse square of the instantaneous radius. The map at the seam preserves the launch weight. Both material walls are tangent throughout their transport and both endpoint circles have zero mass. With \(d=I_-^{-1}-I_+^{-1}\), define \(\overline T_w=(2\pi d)^{-1}\int T(y)I^{-2}dI\,d\theta\). The normalized physical mean is
\[
 \begin{aligned}
 \overline T_w\mathcal A_w
  &= C+\frac{U(I_-)/I_- - U(I_+)/I_+}{d}\\
  &= C+\frac{\ell\delta^4}{1-I_-/I_+}
   =\frac{-\Phi'-C I_-/I_+}{1-I_-/I_+}<0.
 \end{aligned}
\]
The wall terms follow from \((U-IU')/I^2=-(U/I)'\). The strict inequality is precisely \(I_-/I_+<\Phi'/(-C)\). Here \(I_-/I_+<1/4\), \(\delta^4\le p_*/64,\ -C\ge\ell(a-13p_*/8)\), and \(p_*\le a/128\). In particular the positive signed flux of the central disk is used together with the measured ratio of the two radii. This probability gives its full mass to the open annulus, so it also detects an interior radial action below zero. The result needs no derivative estimate on the changed radial heights. Even a proposed positive ordinary area mean would have to coexist with this other invariant probability. No existence of such a positive ordinary mean in the narrow physical plateau is assumed.

## A ceiling for nonradial changes that preserve the outer disk

Retain only the marked outer disk \(D=\overline B(e,r_2)\) and its R30 embedded attachment track. On the reference pre-fold graph write
\[
 p=p_*-\mu |y|^2/\delta^2+H(s,y),\quad \mu=p_*/4.
\]
Use any smooth total \(H\) on it, compactly supported away from its rim in space, preserving the same seam and disk marking, with a genuine positive physical one-flight roof \(T_H\). Arbitrary time dependence and mixing within the disk are allowed. Assume the initial graph values on the entire disk lie on the R26 plateau \(3p_*/4\le p\le9p_*/4\), with the actual fold and original attachment map valid there. The material generator is \(\partial_s+J\nabla H\). Thus its time slices preserve area and take \(D\) onto itself. In the physical embedding the entire wall follows the rotation, translation, shear and attachment map.

On any family of smooth material sections \(D_s\) returning to \(D_0\), writing \(z=y-e\) in the centered planar primitive gives the area numerator
\[
 N=C|D_0|+\int_0^\ell\left(2\int_{D_s}H\,dA
        -\tfrac12\oint_{\partial D_s} H\,z\cdot n_s\,d\sigma\right)ds.
\]
In fact the outward signed increment is \(H-\tfrac12 z\cdot\nabla H\), plus the true endpoints. Planar divergence on *each transported section* gives both integral terms. Endpoints of the shear, center shift and Hamiltonian attachment cancel under the area-preserving return. The moving translation contributes \(-\tfrac12\int[q,q']ds=\pi\delta^2\) to \(C\); this includes its wall contribution even if \(H=0\) there. The denominator is \(\int_{D_0}T_H\,dA\) in physical time. For the full offset disk its reference sections are \(D_s=D\) and its residual \(H\)-wall term vanishes by hypothesis. Its exact necessary threshold for a positive area probability is consequently
\[
 \int_0^\ell\int_D H\,dA\,ds>-C|D|/2.
\]
There is one return of the entire offset disk here. E.9 instead presupposes two alternating packets and one compact receiving visit per circuit.

On this particular geometric class \(r_2+|e|<R_*<\delta\), so the physical upper plateau gives everywhere
\[
 H\le9p_*/4-p_*+\mu |y|^2/\delta^2<3p_*/2.
\]
It follows that
\[
 \mathcal A_D=\frac{C+2|D|^{-1}\int H\,dA\,ds}{\overline T_H}
       \ <\ \frac{\ell(37p_*/8-a)}{\overline T_H}<0,\qquad
 \overline T_H=|D|^{-1}\int_D T_H\,dA .
\]
In height units, positivity would require \(\langle H\rangle>-C/(2\ell)=a/2-9p_*/16-\pi\delta^2/(2\ell)\ge1011p_*/16\); the available ceiling is \(3p_*/2\). Here \(\langle\cdot\rangle\) averages over one material turn and all of \(D\).

The estimate rules out positivity on the entire marked boundary even for nonradial mixing of all the old packets **inside this material disk**. It uses the explicit height and wall of the pre-fold model. A different physical attachment whose pullback does not have this graph, a transition crossing the outer wall, or changed longitudinal action must supply its own wall, signed height and roof. The original signed native pole still requires its separate form-specific enclosure and compact exterior exclusion.

The independent [radial-wall replay](../reviews/DLP_R33_PINNED_RADIUS_REPLAY_20261201.md) checks the two edge terms and the physical transport of the weight. The separate [nonradial height replay](../reviews/DLP_R33_NONRADIAL_HEIGHT_REPLAY_20261201.md) checks the signed threshold and the retained translating-wall term.
