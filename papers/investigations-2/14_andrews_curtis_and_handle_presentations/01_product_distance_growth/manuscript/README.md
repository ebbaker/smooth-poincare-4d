# Manuscript sources

The standalone draft [Product distance for an ordered braid-relator family](andrews_curtis_product_distance_growth.tex) proves the counting and returning-row lower bounds and constructs a logarithmic path to the literal partner \(x[H,y]^k\) with \(y\) in the first slot. Restoring \(H\) with both slots movable remains the open distance problem. The draft includes the linear bound for up to three changes of the returning slot, the four-change scalar calculation, the reversible first block on the two quadratic subsequences, and the scoped word obstructions.

The [SP4-ACG register](../research-progress/REGISTER.md) records the proofs and prose replays. The [parent manuscript](../../manuscript/README.md) gives the inherited held-slot results. The [fourth-power handoff](../../02_six_product_paths/research-progress/handoffs/TO_ACP_FOURTH_POWER_20261202.md) supplies the positive-four exact control.

Build from this directory with:

~~~sh
latexmk -pdf -interaction=nonstopmode -halt-on-error \
  -outdir="$(mktemp -d)" andrews_curtis_product_distance_growth.tex
~~~
