# Supporting computations — Third master

4 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session. Setup baseline `03d016df`; the session's files are uncommitted.

The computations in this folder support the [manuscript](../manuscript/README.md). None of them is a step of a proof. Each folder keeps its script, the output of the run that is quoted, and a note that says what kind of check it is.

| Folder | What is checked | Kind of check | Kept output |
| --- | --- | --- | --- |
| [claude/spherical_cases](claude/spherical_cases/README.md) | The finite statements of Theorem 6.4 and Proposition 6.5(i) of the manuscript for small parameters: orders, commutator subgroups, freeness, normal generators and the classes in the weight coset | Exhaustive enumeration of each group in floating-point arithmetic. A machine check of finite statements. It is not an independently checked certificate and not a proof for general parameters | [runs/spherical_cases.txt](claude/spherical_cases/runs/spherical_cases.txt) |

Scripts use the Python standard library and are run with `python3 -B`. Numbers quoted in the manuscript and in the [register](../research-progress/REGISTER.md) are taken from the kept outputs. The group computations behind the candidate recognition at orders seventeen and eleven belong to the [program review of 3 December](../../master-2/reviews/claude/PROGRAM_REVIEW_20261203.md) and its [numerics](../../master-2/numerics/claude/program_review_20261203/README.md). They were not rerun for this draft.

## Stage A and B

The [E03 independent signed-action checker](e03/verify.py) and [dataset](e03/signed_actions.json) cover the frozen range. E04's [signed right actions](E04_SIGNED_RIGHT_ACTIONS.tsv) accompany the marked hand argument. For E05 the [coordinate diagram](e05/diagram.py) produces the marked presentations; the [finite terminal verifier](e05/verify_terminals.py) proves the exact orders from signed actions by eliminating the full stabilizer. Each mathematical scope is stated in the [sole register](../research-progress/REGISTER.md).

## Set 03

With Regina 7.4.1 on Python's import path, run the [three-subdivision reconstruction](refined_q.py) for the labelled cap and the [bounded searches](relative_q_moves.py) for the relative path and the single-vertex intervention. Run the latter with no argument for E24 and with the single-star option for E27. The [census sibling](../../investigations-3/03_census_spheres/notes/01_E17_NATIVE_Q.md) holds the native and marked-graph replays. Counts and mathematical scopes are in the [set 03 register](../research-progress/03_PROGRESS.md).
