import SmoothPoincare

/-! Public audit for Edward B. Baker III, 3 December 2026. M2F-19-E02,
R05 at 67d962dafe80 plus the R04 input. OpenAI Codex assistance.
Realized serving model and effort telemetry unavailable. -/

open SmoothPoincare.MasterTwo.OneSurvivor

#check Horizontal
#print axioms Horizontal
#check Point
#print axioms Point
#check square
#print axioms square
#check offset
#print axioms offset
#check exchange
#print axioms exchange
#check foot
#print axioms foot
#check offset_nonneg
#print axioms offset_nonneg
#check exchange_square
#print axioms exchange_square
#check exchange_offset
#print axioms exchange_offset
#check exchange_involutive
#print axioms exchange_involutive
#check exchange_height_nonneg_iff
#print axioms exchange_height_nonneg_iff
#check exchange_interiorBall
#print axioms exchange_interiorBall
#check exchange_smooth
#print axioms exchange_smooth
#check foot_smooth
#print axioms foot_smooth
#check foot_north
#print axioms foot_north
#check foot_of_exchange
#print axioms foot_of_exchange
#check square_smul
#print axioms square_smul
#check offset_ne_of_square_ne_one
#print axioms offset_ne_of_square_ne_one
#check markedRadialCollar
#print axioms markedRadialCollar
#check sourceBlock
#print axioms sourceBlock
#check targetBlock
#print axioms targetBlock
#check sourceBlock_regular
#print axioms sourceBlock_regular
#check targetBlock_regular
#print axioms targetBlock_regular
#check exchange_mem_targetBlock_iff
#print axioms exchange_mem_targetBlock_iff
#check blockHomeomorph
#print axioms blockHomeomorph
#check reverseHeight
#print axioms reverseHeight
#check footInv
#print axioms footInv
#check foot_footInv
#print axioms foot_footInv
#check footInv_foot
#print axioms footInv_foot
#check footInv_smooth
#print axioms footInv_smooth
#print blockHomeomorph
#print markedRadialCollar

-- The pole of the inverse lies inside the excised interior ball.
example : (0, 1) ∉ targetBlock := by norm_num [targetBlock, square, offset]

-- Both ends of the inner diameter and the external wall remain distinct.
example : exchange (0, 2) = (0, 3) := by norm_num [exchange, square, offset]
example : exchange (0, -2) = (0, 1/3) := by norm_num [exchange, square, offset]
example : exchange (0, -1) = (0, 0) := by norm_num [exchange, square, offset]
example : (0, -1) ∈ sourceBlock := by norm_num [sourceBlock, square, offset]
example : foot (exchange (0, 4)) = (0, 1) := by
  norm_num [foot, exchange, square, offset]
