# QAF-E95 · Symplectic disks with a movable comparison footprint

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded analytical E95 under B23 on checkout **0c921172d494**. The [R40 request](REQUEST_R40_E95_E97_20261201.md) **eea5b6617f0e** designates GPT-6.2 Sol/ultra. Exact serving settings are unavailable. Read the [R39 handoff](../../continuation-notes/RESUME_CORE_FLIGHTS_AND_UPPER_ARCS_20261201.md) **0e8e73e7f9ac**, [E94](RETURN_E94_MIDDLE_ARC_REPLAY_20261201.md) **c71ae3ffa58e6**, [E91](RETURN_E91_RESIDUAL_TRANSPORT_20261201.md) **998d94ebbbfd**, [E67](RETURN_E67_MOVING_CUT_20261201.md) **2b62d0b6fbf2**, [E70](RETURN_E70_ISOFLUX_PATH_20261201.md) **4b76a0d54311**, [E78](RETURN_E78_TERMINAL_INTERVAL_20261201.md) **383af7298dcb**, and [E79](RETURN_E79_COLLAR_CONTINUATION_20261201.md) **0114b97a5e5d** on the same fixed data.

The original E70 path carries actual small symplectic disks from E78 into the E79 comparison collar. A sufficiently small disk in any prescribed interior native symplectic disk germ can land in any prescribed interior comparison symplectic disk germ. Its comparison footprint and boundary labels are determined by the construction. One relative gauge works on the displaced disk and a closed ambient neighborhood. For a prescribed larger disk family, area matching and reparametrization give an exact jet when the boundary can slide. A family filling a three-dimensional region has additional mixed compatibility beyond the individual disk area tests.

## The full relative surface jet and boundary action

Keep the fixed smooth oriented twice-punctured minus Miller–Schupp specimen, E38 exterior \(A'\), same E57 ball \(B_U\), E59 physical inlet, and original flat-normalized E70 path \(A_v\) from \(B_U\) to \(A'\). Preserve \(q=((0,3),e_3)\), \(s=1/128\), \(I=r^2/2\), \(I_0=s^2/2\), the whole rounded held set \(C\), the comparison center \(J\), the original mark, end, and both attachments and cap germs. The smooth real exact curvatures \(F_v=d_xA_v\) have positive square. Use \(u=1-v\), and let \(j_u:\Sigma\to (I_-,I_+)\times\operatorname{int}Z\) be a smooth family of embedded compact patches with a short extension across any smooth boundary, with jointly compact clearance inside the physical E59 box. In this section \(\Sigma\) can be a compact smooth orientable surface with boundary. Its prescribed velocity is \(V_u=\partial_u j_u\) at fixed parameter on \(\Sigma\). The full covector on its image required by the backward Moser equation is
\[
       \alpha_u=\dot A_{1-u}-\iota_{V_u}F_{1-u},\qquad
       d_x f_u|_{j_u(\Sigma)}=\alpha_u ,
\]
where the dot is the forward-\(v\) derivative. This is precisely the condition \(\Xi_u^f\circ j_u=V_u\) for \(\iota_{\Xi_u^f}F_{1-u}=\dot A_{1-u}-d_xf_u\). The restriction is exact precisely when its exterior derivative and all periods vanish. Cartan's formula gives
\[
 \begin{split}
 \partial_u(j_u^*F_{1-u})&=-d_\Sigma(j_u^*\alpha_u),\\
 \partial_u(j_u^*A_{1-u})
    &=-j_u^*\alpha_u+d_\Sigma\big(A_{1-u}(V_u)\circ j_u\big).
 \end{split}
 \tag{1}
\]
Thus a prescribed parametrized sheet needs its *full pulled-back two-form* constant, and the periods of its primitive on every fixed closed material loop constant. A disk has no extra loop test after closedness. A closed orientable surface with positive pulled-back area everywhere is impossible here by exactness of \(F_v\) and Stokes. [E94 arc jet](RETURN_E94_MIDDLE_ARC_REPLAY_20261201.md#recompute-the-full-first-jet-and-its-support) · [E67 Moser sign](RETURN_E67_MOVING_CUT_20261201.md#signed-radial-motion)

The conditions are sufficient for one smooth relative gauge on a free disjoint family of such surfaces. Integrate the exact \(j_u^*\alpha_u\) using one base value per connected component, with smooth dependence on \(u\) by local integration and path independence. In tubular coordinates add the linear normal part of the ambient \(\alpha_u\) to that scalar and multiply by a cutoff equal to one near the closed sheet. Across a disk boundary the scalar extends smoothly, for example by radially integrating a smooth extension of the tangential one-form in the disk parameters. Its derivative on the disk up to the boundary is unchanged. Joint compactness and disjointness give uniform disjoint tubular neighborhoods before the cutoff. If \(V_u=\Xi_u^0\) on open parameter end germs and on the extended sheets there, then the whole prescribed \(\alpha_u\) vanishes and the base-value-zero scalar gives the zero gauge on those ends.

On a surface joining fixed gauge-zero collars, the full ambient \(\alpha_u\) must vanish in their relative arc or surface germs. Prescribing zero scalar values on distinct anchored components adds the directed test \(\int_\gamma j_u^*\alpha_u=0\) for a material chord \(\gamma\) between each pair of anchored components. With the loop tests in force this depends only on the selected endpoints, and their values are constant along each anchored component. These tests allow the scalar to be normalized to zero on the required patch germs. A supported extension also needs distance from the fixed collars wherever that first jet is nonzero. For general prescribed anchored scalar values the integral equals their difference. Equation (1) gives the boundary transfer and the individual chord correction
\[
 \frac{d}{du}\int_\Sigma j_u^*F_{1-u}
     =-\int_{\partial\Sigma}j_u^*\alpha_u,\qquad
 \frac{d}{du}\int_\gamma j_u^*A_{1-u}
     =-\int_\gamma j_u^*\alpha_u+
                  [A_{1-u}(V_u)]_{\rm in}^{\rm out}.
 \tag{2}
\]
A boundary following the zero-gauge field has zero transfer in the first formula. For a three-dimensional cut patch swept by the common gauge, its flux transfer is \(\int_{\partial j_u(\mathrm{patch})}(A_{1-u}(\Xi_u^f)-f_u)F_{1-u}\). Transfers cancel on shared edges when the same smooth transport and gauge are used there. [E94 fixed anchors](RETURN_E94_MIDDLE_ARC_REPLAY_20261201.md#fixed-anchors-and-scope) · [E91 moving-edge flux](RETURN_E91_RESIDUAL_TRANSPORT_20261201.md#necessary-volume-balance-for-a-sphere-patch-with-a-fixed-edge)

## An exact adjustable footprint and reparametrization

Suppose actual oriented embeddings \(K_u\) of a common closed planar disk \(D_\rho\) have positive pullback \(\mu_u=K_u^*F_{1-u}\) and stay strictly in the physical box through \([a,b]\). Suppose they agree with the genuine zero-gauge disk families near both ends of this interval. The boundary in this test is movable in the interior of the box. For positive \(R\le\rho\) write
\[
 \mathcal A(u,R)=\int_{D_R}\mu_u .
\]
This function starts at zero and has \(\partial_R\mathcal A>0\) at \(R>0\), since in polar coordinates its derivative is \(R\) times the integral of the positive Cartesian area density on the circle of radius \(R\). For any target area
\[
                         0<A_*<\min_{u\in[a,b]}\mathcal A(u,\rho)
 \tag{3}
\]
there is one smooth interior footprint \(R(u)\in(0,\rho)\) with \(\mathcal A(u,R(u))=A_*\). The prescribed native radius is retained if \(A_*\) is its native area. At the comparison end this selects the actual comparison radius. The radial and angular margins in this statement concern the whole images of \(K_u(D_\rho)\). Along either true end flow \(\mu_u\) is constant in its material coordinates, so \(R(u)\) is constant near that join. For a possibly larger preassigned footprint the local budget is exactly (3) within the stated strict nested family. Its signed rate is \(\dot R=-\partial_u\mathcal A/\partial_R\mathcal A\), where the numerator at fixed \(R\) is the boundary term in (2) applied to \(K_u|_{D_R}\).

Let \(\widehat K_u(z)=K_u(R(u)z)\) on the closed unit disk and \(\sigma_u=\widehat K_u^*F_{1-u}\). Its total area is independent of \(u\). A disk Moser reparametrization gives \(j_u=\widehat K_u\circ\varphi_u\) with \(j_u^*F_{1-u}=\sigma_a\). Here is a boundary and center preserving construction. For \(\partial_u\sigma_u=q_u(x,y)\,dx\wedge dy\), the radial primitive
\[
    \theta^0_u=(x\,dy-y\,dx)\int_0^1 t q_u(tx,ty)\,dt
\]
satisfies \(d\theta^0_u=\partial_u\sigma_u\). Its tangential restriction to the boundary circle has zero integral by the area equality. Subtract the differential of a smooth extension of its boundary antiderivative, supported in a boundary annulus and equal to that antiderivative on the boundary circle. This gives \(\theta_u\) with \(d\theta_u=\partial_u\sigma_u\), zero tangential boundary restriction and \(\theta_u(0)=0\). The field \(\iota_{Y_u}\sigma_u=-\theta_u\) is tangent to the boundary and fixes the center. Its smooth flow \(\varphi_u\), with \(\varphi_a=\mathrm{id}\), preserves the boundary as a set and has \(\varphi_u^*\sigma_u=\sigma_a\) by Cartan's formula. There is a smooth extension to a neighborhood of the closed disk since the coefficients extend across the boundary and the boundary is invariant. The derivative \(\partial_u\sigma_u\) vanishes on the true end germs, hence \(\theta_u=0\) and \(\varphi_u\) is constant there. In particular the final boundary labeling is the one defined by \(\varphi_b\). Requiring a specified absolute comparison parametrization adds the pointwise two-form test in (1) and a relative join for that parametrization. Reparametrization alone leaves an unequal total area unchanged. If prescribed boundary collars must be pointwise fixed, the two-forms must already coincide there for an identity reparametrization, and the full anchor jet tests still apply.

Apply the disk jet construction to \(j_u\). Its frozen pullback makes \(j_u^*\alpha_u\) exact. Its endpoint velocities follow the base field with the constant reparametrizations there. This gives one supported relative gauge on the actual path with the two required parameter joins. [E78 actual incoming interval](RETURN_E78_TERMINAL_INTERVAL_20261201.md#the-original-e70-terminal-interval) · [E79 comparison end](RETURN_E79_COLLAR_CONTINUATION_20261201.md#supremum-of-widths-first-loss-and-the-terminal-overlap)

## Producing the actual small disks on the fixed path

Choose any native and comparison center in the interior of the free physical cut, with prescribed smooth disk germs through those points whose tangent pairs are positive for the respective endpoint curvature. Such germs exist at each point, because the restriction of a symplectic form to a three-dimensional hyperplane has rank two. They may have different centers or positive tangent planes. At the native and comparison ends their true zero-gauge tracks are available in the E78 and short E79 intervals. With \(a,b\) strictly inside those verified intervals as in E94, choose a smooth center path that follows these two exact tracks near \(a,b\). Retrace each short track to its undeformed center away from the corresponding join, and connect the centers inside the open physical box. These operations stay strictly inside all its faces. For several pairs of distinct centers choose disjoint simultaneous paths by connecting the two finite ordered configurations inside the connected open product. One can move the centers through temporary distinct locations one at a time, avoiding the other finitely many centers in dimension four. Compactness gives uniform separation at each common parameter. Preserving additional known tracks requires the chosen center paths and the later disk and gauge support to stay strictly away from those tracks. The literal physical collars are already outside the support. [E94 genuine end germs](RETURN_E94_MIDDLE_ARC_REPLAY_20261201.md#actual-entering-arcs-target-and-gauge-joins)

There is a smooth positive tangent pair \(E_u\) along each center path \(p(u)\), agreeing with the derivative pair of the genuine endpoint disk tracks on smaller parameter germs. In the physical chart let \(\Omega_u\) be the invertible skew matrix of \(F_{1-u}\) at \(p(u)\). The linear equation
\[
            S_u'=-\tfrac12\Omega_u^{-1}\Omega_u' S_u
\]
identifies these forms with a fixed one, since \(\partial_u(S_u^\mathsf{T}\Omega_u S_u)=0\). For a fixed form the oriented pairs with positive pairing are smoothly path connected. The first vector varies in \(\mathbb R^4\setminus\{0\}\), and for each first vector the second lies in a convex open half-space with a canonical positive choice given by the Euclidean dual of its contraction. Connect the endpoint pair germs there with fixed end joins and transport back by \(S_u\). The resulting pairs have a uniform positive pairing on the compact interval.

Use affine disks \(p(u)+E_u z\) in the middle. Near each end add the smooth remainder of the transported actual disk after subtracting its center and derivative, with a parameter cutoff equal to one on the respective join. Each such remainder has size \(O(|z|^2)\) and spatial derivative \(O(|z|)\), uniformly on the compact parameter support. The patch in the middle stays affine. For small common \(\rho>0\) the resulting \(K_u\) are embedded with \(\mu_u>0\) on \(D_\rho\). Indeed the minimum singular value of \(E_u\) is positive and the remainder derivative can be made smaller than half this minimum on the convex planar disk, giving a strict lower Lipschitz bound. The curvature pairing is positive at the centers with uniform slack and remains positive by continuity on the small family. Radial and angular clearance for the full images, and mutual separation, follow by uniformly shrinking \(\rho\).

Now take any sufficiently small native radius in its selected germ. Its positive area satisfies (3), since the minimum of the enclosing areas on the compact parameter interval is positive. Equations (3) and (1) then construct the disk transport in the actual path into the selected comparison germ, with no selection of new primitives. The center arrives at its prescribed comparison point because the disk reparametrization fixes the center. The disk boundary moves according to the footprint and the label flow. The actual track has positive inward, outward and lateral clearance. A closed ambient neighborhood follows the same gauge by continuous dependence and the compact clearance, after shrinking its entering width. This gives a strict regional separator and exact curvature and relative primitive pullback by the E94 same-flow construction. The support retains the original curved-box, held and later-slot germs. [E94 closed separator and pullback](RETURN_E94_MIDDLE_ARC_REPLAY_20261201.md#closed-regional-separator-and-relative-primitive)

## Obstruction to joining only leafwise tests

For a family meant to fill a three-dimensional cut region, suppose even that the disk embeddings have been assembled into a common map \(j_u(\lambda,z)\) in one transverse label \(\lambda\) and disk coordinates \(z\). Write the restriction of the required covector as
\[
       j_u^*\alpha_u=B_\lambda\,d\lambda+\vartheta_\lambda .
\]
Leafwise frozen pullback makes \(\vartheta_\lambda=d_zg_\lambda\) on each disk; choose the leafwise scalar smoothly by fixing its center value. An ambient single scalar must additionally satisfy
\[
             d_z\big(B_\lambda-\partial_\lambda g_\lambda\big)=0 .
 \tag{4}
\]
This follows from the mixed component of \(d(j_u^*\alpha_u)=0\), and is independent of the leafwise base values. If (4) holds on an interval of labels, the remaining coefficient depends only on \(\lambda\); integrating it supplies the missing scalar function of \(\lambda\), subject to any anchor conditions. A circular label adds its period. In the curvature formulation, (4) is preservation of the mixed label–disk curvature coefficients, beyond preservation of the leafwise area. For overlapping ambient sheet constructions the full cotangent jets must agree there, and their scalar normalizations must be compatible. Pointwise volume, areas, and the global cut flux give no such mixed or relative identity on the original residual.

The distinction is visible even on a literal subproduct of the original end germ. Propose \(j_u(\lambda,x,y)=(I_0+\varepsilon q(u)x,\lambda,x,y)\) there, with positive small \(\varepsilon\) and smooth \(q\) supported strictly in a stationary parameter interval. Its whole track remains inside the radial width after shrinking \(\varepsilon\). Each leaf has the unchanged \(dx\wedge dy\), whereas the full pullback of \(dI\wedge dt+dx\wedge dy\) is \(dx\wedge dy+\varepsilon q(u)\,dx\wedge d\lambda\). At \(q'(u)\ne0\) equation (4) fails. This rejects that prescribed sheet motion as a common flow and leaves the original primitive and path intact.

The small-disk construction gives actual open regional comparison sets on the fixed member. Its positive width depends on the selected germs and the common gauge. For an already specified larger surface the available actual pullback forms, full radius or footprint family, periods, anchored chords, and signed clearances still have to be verified. The original E64 middle coefficients and these mixed conditions on the whole compact residual have no supplied evaluation data. This leaves a full common middle sweep and the E40/E41 release requirements open. [R39 continuation](../../continuation-notes/RESUME_CORE_FLIGHTS_AND_UPPER_ARCS_20261201.md) · [Sole register](../REGISTER.md)
