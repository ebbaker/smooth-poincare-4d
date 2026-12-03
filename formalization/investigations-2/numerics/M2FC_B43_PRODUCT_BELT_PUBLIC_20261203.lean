import SmoothPoincare

/-! # Frozen B43 upper vertical product-belt arithmetic

3 December 2026, for Edward B. Baker III with OpenAI Codex assistance.
The bounded input starts from checkout `8d5b15381d80`. Independent serving-model
and effort telemetry is unavailable.

The elaborator reads both repository JSON files directly and quotes their
integer data into the definitions. The input SHA-256 digests are
`124f44695686b8b9b6c2e92feb3ef8dddc3b1c0657232188e95b18f1cd0c67a1`
for `papers/master-2/numerics/m2c_b43_material.json` and
`f898a239259886909d3831361a4fc93c908ac7198e65dd1bf4f3750d26fe5f21`
for CERT's `e06_handles.json`. The B42 note specifies the equatorial section
offsets. The B43 freeze specifies the additional positive-X station offset,
the forward lower rail and return upper rail, and the signed donor splice.

The kernel checks finite intersections with X = 1 and Y > 1/4. The leftward
crossing is positive. The donor arithmetic uses the positively oriented unit
circles of CERT's flat slots, with the frozen translations and signs.
The interpretation on the smoothed framed knot uses the geometric freeze
and replay. This arithmetic does not establish a bound over other page arcs,
a result for arbitrary isotopies, or a result about the knot exterior.
-/

namespace M2FCB43ProductBeltReplay

open Lean

abbrev Point := ℤ × ℤ

structure Band where
  station : ℤ
  donor : ℕ
  sign : ℤ
  finalTime : ℕ
  vertices : List Point
  deriving ToExpr

structure Material where
  grid : ℤ
  dyadicExponent : ℕ
  frontOffsets : List Point
  splitY : ℤ
  bands : List Band
  deriving ToExpr

private def materialJson : String :=
  include_str ".."/".."/".."/"papers"/"master-2"/"numerics"/"m2c_b43_material.json"

private def sectionJson : String :=
  include_str ".."/".."/".."/"papers"/"investigations-2"/"05_certificates"/"numerics"/"e06_handles.json"

private def readPoint (p : List ℤ) : Except String Point :=
  match p with
  | [x, y] => .ok (x, y)
  | _ => .error "expected a planar coordinate pair"

private def readBand (j : Json) : Except String Band := do
  let station ← j.getObjValAs? ℤ "station"
  let donor ← j.getObjValAs? ℕ "donor"
  let sign ← j.getObjValAs? ℤ "sign"
  let [_, finalTime] ← j.getObjValAs? (List ℕ) "time_ends_over_256"
    | throw "expected the two foot times"
  let vertices ← (← j.getObjValAs? (List (List ℤ)) "vertices_xy").mapM readPoint
  pure ⟨station, donor, sign, finalTime, vertices⟩

private def readMaterial : Except String Material := do
  let j ← Json.parse materialJson
  unless (← j.getObjValAs? String "format") = "M2C-B43 material ribbon charts v1" do
    throw "unexpected ribbon geometry format"
  unless (← j.getObjValAs? String "ledger_sha256") =
      "0fb5da6ebdfa081d436e9ae04f3fdb31cd882c62f0afea15d187d914b9de5a96" do
    throw "unexpected B42 ledger reference"
  unless (← j.getObjValAs? String "side_vectors") =
      "root +e_t, every interior vertex +e_X, donor -sign*e_t" do
    throw "unexpected ribbon direction convention"
  unless (← j.getObjValAs? String "front_schedule") =
      "native phase 0 on [0,1/4], (4t-1)/3 on [1/4,1]" ∧
      (← j.getObjValAs? String "parallel_offset_xy") =
        "[station,0] in the donor's planar normal chart in grid units" do
    throw "unexpected donor parametrization"
  let grid ← j.getObjValAs? ℤ "xy_denominator"
  let exponent ← j.getObjValAs? ℤ "ribbon_halfwidth_power_of_two"
  unless grid = 32768 ∧ exponent = -64 do throw "unexpected material scale"
  let offsets ← (← j.getObjValAs? (List (List ℤ)) "front_offsets_xy").mapM readPoint
  let splitY ← (← j.getObjVal? "split_rectangle").getObjValAs? ℤ "y"
  let bands ← (← j.getObjValAs? (List Json) "bands").mapM readBand
  pure ⟨grid, (-exponent).toNat, offsets, splitY, bands⟩

abbrev SectionSlot := ℤ × ℤ

private def readSlot (j : Json) : Except String SectionSlot := do
  let [name, sign, _, _] := (← j.getArr?).toList | throw "expected four slot entries"
  let center ← match ← name.getStr? with
    | "x" => pure (-1)
    | "y" => pure 1
    | _ => throw "unexpected generator"
  let orientation ← sign.getInt?
  unless orientation = 1 ∨ orientation = -1 do throw "unexpected slot orientation"
  pure (center, orientation)

private def readSections : Except String (List (List SectionSlot)) := do
  let j ← Json.parse sectionJson
  unless (← j.getObjValAs? String "format") = "sp4-cert-e06-5d-v1" do
    throw "unexpected section format"
  let geometry ← j.getObjVal? "geometry"
  unless (← geometry.getObjValAs? String "positive_core_radius") = "1" do
    throw "unexpected radius of a section slot"
  let setting ← j.getObjVal? "setting"
  unless (← setting.getObjValAs? String "hole_radius") = "1/4" do
    throw "unexpected y-ray endpoint height"
  let [x, y] ← j.getObjValAs? (List Json) "one_handles" | throw "expected x and y handles"
  unless (← x.getObjValAs? String "generator") = "x" ∧
      (← x.getObjValAs? String "center_x") = "-1" ∧
      (← y.getObjValAs? String "generator") = "y" ∧
      (← y.getObjValAs? String "center_x") = "1" do
    throw "unexpected x and y centres"
  let [r₁, r₂] ← j.getObjValAs? (List Json) "two_handles" | throw "expected two sections"
  unless (← r₁.getObjValAs? String "id") = "r1" ∧ (← r₂.getObjValAs? String "id") = "r2" do
    throw "unexpected section order"
  [r₁, r₂].mapM fun r => do
    (← r.getObjValAs? (List Json) "slots").mapM readSlot

elab "materialRibbonInput" : term => do
  match readMaterial with
  | .ok input => pure (toExpr input)
  | .error message => throwError "B43 material JSON: {message}"

elab "equatorialSectionInput" : term => do
  match readSections with
  | .ok input => pure (toExpr input)
  | .error message => throwError "CERT E06 section JSON: {message}"

set_option maxRecDepth 20000 in
set_option maxHeartbeats 3000000 in
/-- The exact band vertices and scales quoted from the frozen JSON. -/
def material : Material := materialRibbonInput

/-- The signed slots of the two actual section paths. -/
def sectionSlots : List (List SectionSlot) := equatorialSectionInput

structure Counts where
  positive : ℕ
  negative : ℕ
  deriving DecidableEq

def Counts.add (a b : Counts) : Counts := ⟨a.positive + b.positive, a.negative + b.negative⟩

def Counts.total (a : Counts) : ℕ := a.positive + a.negative

def Counts.signed (a : Counts) : ℤ := (a.positive : ℤ) - a.negative

private def zeroCounts : Counts := ⟨0, 0⟩

private def countSigns (signs : List ℤ) : Counts := ⟨signs.count 1, signs.count (-1)⟩

private def countBandSigns (signs : Band → List ℤ) (bands : List Band) : Counts :=
  bands.foldl (fun total band => total.add (countSigns (signs band))) zeroCounts

private def scale : ℤ := 2 ^ material.dyadicExponent

private def rayX : ℤ := scale * material.grid

private def rayY : ℤ := scale * (material.grid / 4)

private def spansX (p q : Point) : Bool := decide (p.1 < rayX ∧ rayX < q.1)

private def intersectionAbove (p q : Point) : Bool :=
  decide (p.2 * (q.1 - rayX) + q.2 * (rayX - p.1) > rayY * (q.1 - p.1))

private def segmentSign (p q : Point) : ℤ :=
  if spansX p q && intersectionAbove p q then -1
  else if spansX q p && intersectionAbove q p then 1
  else 0

private def segments (path : List Point) : List (Point × Point) := path.zip (path.drop 1)

private def railPolygon (band : Band) (side : ℤ) : List Point :=
  band.vertices.zipIdx.map fun (p, i) =>
    let dx := if i = 0 ∨ i + 1 = band.vertices.length then 0 else side * material.grid
    (scale * p.1 + dx, scale * p.2)

private def forwardSigns (band : Band) : List ℤ :=
  (segments (railPolygon band (-1))).map fun (p, q) => segmentSign p q

private def returnSigns (band : Band) : List ℤ :=
  (segments (railPolygon band 1).reverse).map fun (p, q) => segmentSign p q

private def offset (band : Band) : Point := material.frontOffsets[band.donor - 1]?.getD (0, 0)

private def sectionDistances (band : Band) (slot : SectionSlot) : Point :=
  let (dx, cy) := offset band
  let cx := material.grid * slot.1 + dx + band.station
  (material.grid - cx, material.grid / 4 - cy)

private def sectionSign (band : Band) (slot : SectionSlot) : ℤ :=
  let (xDist, yDist) := sectionDistances band slot
  if 0 < yDist ∧ xDist ^ 2 + yDist ^ 2 < material.grid ^ 2 then band.sign * slot.2 else 0

private def bandSlots (band : Band) : List SectionSlot := sectionSlots[band.donor - 1]?.getD []

private def sectionSigns (band : Band) : List ℤ :=
  (bandSlots band).map (sectionSign band)

private def controlSectionCircle (band : Band) (slot : SectionSlot) : Bool :=
  let (xDist, yDist) := sectionDistances band slot
  decide (0 < yDist ∧ (offset band).2 + material.grid < 2 * material.grid ∧
    xDist ^ 2 ≠ material.grid ^ 2 ∧ xDist ^ 2 + yDist ^ 2 ≠ material.grid ^ 2)

private def controlBand (band : Band) : Bool :=
  let path := railPolygon band 0
  let safeEnd := fun (p : Point) => p.2 < rayY && p.1 < rayX
  decide ((band.donor = 1 ∨ band.donor = 2) ∧ (band.sign = 1 ∨ band.sign = -1) ∧
    band.finalTime < 63) &&
  (path.head?.any safeEnd) && (path.getLast?.any safeEnd) &&
  ([path, railPolygon band (-1), railPolygon band 1].all fun rail =>
    rail.all (fun p => p.1 != rayX) &&
    ((segments rail).zipIdx.all fun ((p, q), i) =>
      if spansX p q || spansX q p then
        decide (p.2 = q.2 ∧ p.2 ≠ rayY ∧ p.2 < 2 * rayX ∧ 0 < i ∧ i + 2 < rail.length)
      else true))

set_option maxRecDepth 20000 in
set_option maxHeartbeats 10000000 in
/-- All rail spans lie on horizontal edges with interior side vectors. Both feet
avoid the upper ray and the terminal foot is in the initial stationary phase. -/
theorem rayEdgeControls :
    material.splitY < 0 ∧ material.bands.length = 29 ∧ sectionSlots.map List.length = [7, 7] ∧
      material.bands.all controlBand = true := by decide

set_option maxRecDepth 20000 in
/-- The circle centres are below the start of the ray and their top edges are below
Y = 2. The vertical line is never tangent and its start never lies on a circle. -/
theorem sectionCircleControls :
    material.frontOffsets = [(0, 0), (2048, 2048)] ∧
      (material.bands.all fun band => (bandSlots band).all (controlSectionCircle band)) = true := by
  decide

def forwardReceipt : Counts := countBandSigns forwardSigns material.bands

def returnReceipt : Counts := countBandSigns returnSigns material.bands

def donorReceipt (donor : ℕ) : Counts :=
  countBandSigns sectionSigns (material.bands.filter fun band => band.donor == donor)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 10000000 in
/-- Both oriented rails and the two signed donor families, computed separately. -/
theorem componentReceipts :
    forwardReceipt = ⟨44, 19⟩ ∧ returnReceipt = ⟨19, 44⟩ ∧
      donorReceipt 1 = ⟨8, 7⟩ ∧ donorReceipt 2 = ⟨26, 26⟩ := by decide

/-- Positive, negative, total and signed intersections on the frozen upper ray. -/
theorem verticalRayReceipt :
    let rails := forwardReceipt.add returnReceipt
    let donors := (donorReceipt 1).add (donorReceipt 2)
    let total := rails.add donors
    rails = ⟨63, 63⟩ ∧ donors = ⟨34, 33⟩ ∧ total = ⟨97, 96⟩ ∧
      total.total = 193 ∧ total.signed = 1 := by
  rcases componentReceipts with ⟨hf, hr, h₁, h₂⟩
  rw [hf, hr, h₁, h₂]
  decide

#check rayEdgeControls
#print axioms rayEdgeControls
#check sectionCircleControls
#print axioms sectionCircleControls
#check componentReceipts
#print axioms componentReceipts
#check verticalRayReceipt
#print axioms verticalRayReceipt

end M2FCB43ProductBeltReplay
