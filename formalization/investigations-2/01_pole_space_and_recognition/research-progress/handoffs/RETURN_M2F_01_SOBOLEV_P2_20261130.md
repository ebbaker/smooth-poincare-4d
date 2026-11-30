# M2F-01-E03-P2 · Midpoint adjoint scalar energy

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen request specifies GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable. Input checkout `2369602547e459b0f671792466ac364995da1868` and the checked E03-P radial cutoff. [Frozen request](REQUEST_M2F_01_SOBOLEV_ADJOINT_20261130.md) · [Primal cutoff and its derivative](RETURN_M2F_01_SOBOLEV_P_20261130.md)

## Localized energy

Let $(F,\beta)$ be a physical midpoint weak adjoint null whose real scalar $F$ is smooth on the original puncture. The scalar equation is tested using the exact one-form of $\chi^2 F$, with $\chi$ any smooth compact cutoff there. Green's identity and the gradient product rule give
\[
\int \chi^2 |dF|_h^2\,dV_h
  =-2\int \chi F\,\langle dF,d\chi\rangle_h\,dV_h .
\]
The nonnegative square of $\chi\,dF+2F\,d\chi$ gives the integrated bound with constant four in `midpoint_adjoint_scalar_caccioppoli`. Each integral is supported by the scalar cutoff or its derivative. This uses the punctured boundaryless Riemannian metric and finite measure on compact sets. [Lean module](../../../../SmoothPoincare/MasterTwo/WeightedAdjointScalarEnergy.lean)

The original mixed target mass controls $\int r^{-1} F^2\,dV_h$. The exact weight is obtained from the $r^{-4}$ density and the square of $r^{3/2}$. For the actual radius cutoff $\chi_R$, the cutoff derivative vanishes beyond $2R$ and its squared length is bounded by $(K/R)^2$. Thus $F^2 |d\chi_R|_h^2$ has integral at most $(2K^2/R)\int r^{-1} F^2\,dV_h$. Combining this with the localized bound gives $\int \chi_R^2 |dF|_h^2\,dV_h\to0$. A fixed compact localization is dominated by every sufficiently large one. Continuity and positivity of volume on open sets give $dF=0$. The intermediate theorem `midpoint_adjoint_scalar_gradient_zero_of_radial_cutoff_bound` retains the explicit eventual $K/R$ bound.

## Exclusion of the constant

On the actual marked cylinder, $r^{-1}dV_h$ becomes $e^{3z}\rho(z,\theta)\,dz\,d\sigma$. The normal germ gives $\rho\ge1/2$ eventually and $e^{3z}\ge1$ on the sufficiently distant half-line. Its length measure is infinite and the spherical measure has positive total mass. This gives $\int r^{-1}\,dV_h=+\infty$ as a nonnegative integral, using the original coordinate and volume change. Thus a constant with finite scalar mass is zero. [Marked cylinder integral](../../../../SmoothPoincare/MasterTwo/WeightedPhysicalCylinder.lean)

`midpoint_adjoint_scalar_zero_of_weighted_energy` returns $F(x)=0$ at every puncture point. It assumes compact $M$, a sigma-compact preconnected puncture, the original smooth boundaryless Hausdorff manifold and Hausdorff tangent bundle, the actual marked Cartesian atlas and orthonormal normal germ, and the given physical weak adjoint null with a smooth scalar slot. The radial derivative bound follows from those geometric inputs. Identifying an arbitrary completed adjoint null with such a smooth scalar and extending the negative form across the compact pole are separate dependencies.

## Verification

`lake build +SmoothPoincare.MasterTwo.WeightedAdjointScalarEnergy` succeeded. The localized inequality, conditional gradient vanishing and geometric scalar vanishing types were inspected with `#check`. The axiom reports for all three declarations and the public radial cutoff support and plateau facts contain `propext`, `Classical.choice` and `Quot.sound`.
