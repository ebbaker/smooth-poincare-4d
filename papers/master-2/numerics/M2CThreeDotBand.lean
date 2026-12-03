import Mathlib.Algebra.Group.Basic

/-! Signed #75 dotted-link word certificate. The integer source words in
`m2c_rim/three_dots.json` use u = x19, a = x29 and q = x4. The
32-letter prefix, six-letter forward comparison, and two whiskers are
recorded in `m2c_rim/exact_band.json`. The chart identification and
geometric meaning of these elements are inputs to the application. -/

namespace M2CThreeDotBand

variable {G : Type*} [g : Group G]

local instance : Inv G := g.toDivInvMonoid.toInv

private def conjBy (h x : G) : G := h * x * h⁻¹

def trefoil (u a q : G) : G :=
    u⁻¹ * q * a * q⁻¹ * a * q⁻¹ * u⁻¹ * q *
    a * q⁻¹ * a * q * a⁻¹ * q⁻¹ * u⁻¹ * q *
    a * q⁻¹ * a⁻¹ * q * a⁻¹ * q⁻¹ * u * q *
    q * a⁻¹ * q⁻¹ * u * q * q * a⁻¹ * q⁻¹ *
    u * q * a * q⁻¹ * q⁻¹

def lower (u a q : G) : G :=
    q * a⁻¹ * q⁻¹ * u⁻¹ * q * a * q⁻¹ * a *
    q * a⁻¹ * q⁻¹ * u * q * a * q⁻¹ * a⁻¹ *
    q * a⁻¹ * q⁻¹ * u

def prefix32 (u a q : G) : G :=
    u⁻¹ * q * a * q⁻¹ * a * q⁻¹ * u⁻¹ * q *
    a * q⁻¹ * a * q * a⁻¹ * q⁻¹ * u⁻¹ * q *
    a * q⁻¹ * a⁻¹ * q * a⁻¹ * q⁻¹ * u * q *
    q * a⁻¹ * q⁻¹ * u * q * q * a⁻¹ * q⁻¹

def forward (u a q : G) : G :=
    u⁻¹ * q * a * q⁻¹ * a * q⁻¹

def oldDotWhisker (u a q : G) : G :=
    u⁻¹ * q * a * q⁻¹ * q⁻¹ * u⁻¹ * q * a *
    q⁻¹

def rimWhisker (u a q : G) : G :=
    u⁻¹ * q * a * q⁻¹ * a

/-- The based slide is the marked conjugate of the positive U1 meridian. -/
theorem positiveMeridian (u a q : G) :
    trefoil u a q * conjBy (forward u a q) (lower u a q) =
      conjBy (prefix32 u a q) u := by
  simp only [trefoil, lower, forward, prefix32, conjBy, mul_inv_rev, inv_inv,
    mul_assoc, inv_mul_cancel_left, mul_inv_cancel_left, -eq_self]
  rfl

/-- One positive old-dot detour followed by one negative rim detour. -/
theorem twoDetours (u a q : G) :
    conjBy (oldDotWhisker u a q) a * conjBy (rimWhisker u a q) q⁻¹ =
      forward u a q * lower u a q := by
  simp only [oldDotWhisker, rimWhisker, forward, lower, conjBy, mul_inv_rev,
    inv_inv, mul_assoc, inv_mul_cancel_left, mul_inv_cancel_left, -eq_self]
  rfl

#print axioms positiveMeridian
#print axioms twoDetours

end M2CThreeDotBand
