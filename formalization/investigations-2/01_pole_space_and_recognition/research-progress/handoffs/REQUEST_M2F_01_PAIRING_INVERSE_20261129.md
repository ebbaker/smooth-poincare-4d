# M2F-01-E01-PAIRING-INVERSE · Frozen request r1

29 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI
Codex assistance. Selected lead retained; actual serving configuration unavailable.
Bounded helper requested as gpt-6.2-sol/ultra. Baseline 85c17134fcae03c981d31955dcdd28e75a893079,
unchanged Lake pins; intake hashes in ../../../numerics/NORMALIZED_INTAKE_20261129.json.

For real normed finite-dimensional F (or complete F as far as needed), a manifold
parameter x, and smoothly varying continuous linear metric pairing G(x):F→L F*,
pointwise invertible, and wedge pairing W(x):F→L F*, prove smoothness of
G(x)^{-1}∘W(x), both as an operator and applied to a varying smooth form.
Prefer ContMDiffAt and ContMDiffOn statements so actual bundle charts can use
these directly. No desired star-smoothness premise. Use the pinned theorem
contDiffAt_map_inverse and composition. A companion algebraic uniqueness law
G(x)(S(x)a)=W(x)a implies S=G^{-1}W is useful. This is a primitive pairing
lemma; it does not instantiate the geometric metric, normalization or volume.

Own only new formalization/SmoothPoincare/MasterTwo/SmoothPairingInverse.lean
and RETURN_M2F_01_PAIRING_INVERSE_20261129.md. Read root AGENTS, model workflow,
01 B01 covariant decision and CovariantHodge first. Fixed E route, no geometry
redesign. No shared files, pins or commits. Completion: targeted Lean build,
public names and actual hypotheses. Escalate any changed metric/pole contract
to root. Finite scope is these local inverse and application lemmas.
