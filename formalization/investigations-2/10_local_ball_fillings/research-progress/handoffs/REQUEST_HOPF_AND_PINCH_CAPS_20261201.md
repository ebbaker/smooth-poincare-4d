# Preliminary cap packets for the two single-sphere tests

1 December 2026, for Edward B. Baker III with OpenAI Codex. Checkout `f9af8d1a`. Selected lead GPT-6.2 Astra/ultra. Three disjoint implementation slots use GPT-6.2 Sol/ultra. Read the [source inventory and pins](../../../research-overview/02_OVERVIEW.md) and [E03 interface](../../../continuation-notes/02_AFTER_TWO_SIDED_COLLAR_20261201.md). The ball section blob is `4a3643f7b428e49e70e662b4ac0bc6f01343a342`.

* E04, HopfRayScale. From s>0 and smooth positive h on the unit round link, construct k₀>0 and a smooth Cartesian scalar a with a≥k₀, Da(x)[x]≥0, a=k₀ for |x|<s/4, and a(rn)=√h(n)/s for r≥s/2. Return the cut specialization at r=s.
* E04, HopfRayDensity. For smooth a and any constant two-form F, prove that a²λ_F is the actual pullback along x↦a(x)x, and that its oriented curvature square equals a³(a+Da[x]) times the square of F. Include the underlying Jacobian and smoothness.
* E05, PinchRadialCap. For a constant Euler model and smooth angular error primitive η, compute the radial ramp cap in Cartesian coordinates. Keep the center plateau, both angular slots and the logarithmic derivative term in its mixed component. The contact estimate and E03 application belong to the lead.

Each implementer writes only the designated module and its own dated return. The lead fixes the Hopf normalization, verifies the trace in the given chart and integrates the marked results. Inputs must stay on the same exterior, with the whole sphere quantified. The parent retains responsibility for selecting that exterior after the prescribed disk and scale. No dependency changes.

## Dependent packets

* E04, HopfReebTest. In the frame with first tangent vector Jn and Reeb vector 2Jn, recover h from the actual quotient of angular three-forms and compare each horizontal Reeb component with −dh. Prove the reverse implication on the whole tangent space. Use HopfSphere and HopfFrame. The scale helper owns this module and its return.
* E05, HopfContactBounds. In the same outward physical frame compute the three cyclic terms of each contact product. From π/10 and 1/10 in the actual one-form and two-form unit-round bounds prove the strict 73/700 and 121/350 inequalities for all t∈[0,1]. The ray-density helper owns this module and its return.
* Independent readback, one dated return in owner 10. Check the two released endpoints through public imports, both numeric bounds and actual extraction of the rim, held end, open restriction and center germ from the returned marked witness. The radial-cap helper also replays the independent integrated density/center/trace example. Neither check changes the implementation.
